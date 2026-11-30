---@meta
--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.Items.Components

---@class Barotrauma.Items.Components.DockingPort: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Items.Components.IDrawableComponent, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field List System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.DockingPort>
---@field DockingDir System.Int32
---@field DistanceTolerance Microsoft.Xna.Framework.Vector2
---@field DockedDistance System.Single
---@field IsHorizontal System.Boolean
---@field MainDockingPort System.Boolean
---@field ApplyEffectsOnDocking System.Boolean
---@field ForceDockingDirection Barotrauma.Items.Components.DockingPort.DirectionType
---@field WasDocked System.Boolean
---@field DockingTarget Barotrauma.Items.Components.DockingPort
---@field AtStartExit System.Boolean
---@field AtEndExit System.Boolean
---@field Door Barotrauma.Items.Components.Door
---@field Docked System.Boolean
---@field IsLocked System.Boolean
---@field AnotherPortInProximity System.Boolean
---@field private overlaySprite Barotrauma.Sprite
---@field private dockingState System.Single
---@field private joint FarseerPhysics.Dynamics.Joints.Joint
---@field private hulls Barotrauma.Hull[]
---@field private gap Barotrauma.Gap
---@field private bodies FarseerPhysics.Dynamics.Body[]
---@field private outsideBlocker FarseerPhysics.Dynamics.Fixture
---@field private doorBody FarseerPhysics.Dynamics.Body
---@field private dockingCooldown System.Single
---@field private docked System.Boolean
---@field private obstructedWayPointsDisabled System.Boolean
---@field private forceLockTimer System.Single
---@field private outpostAutoDockingPromptShown System.Boolean
---@field private allowOutpostAutoDocking Barotrauma.Items.Components.DockingPort.AllowOutpostAutoDocking
---@field private initialized System.Boolean
---@field private list System.Collections.Generic.List<Barotrauma.Items.Components.DockingPort>
---@field private ForceLockDelay System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.DockingPort
CS.Barotrauma.Items.Components.DockingPort = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.DockingPort.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.DockingPort.ServerEventRead(msg, c) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.DockingPort.FlipX(relativeToSub) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.DockingPort.FlipY(relativeToSub) end

---@private
---@nodiscard
---@return Barotrauma.Items.Components.DockingPort
function CS.Barotrauma.Items.Components.DockingPort.FindAdjacentPort() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.AttemptDock() end

---@param target Barotrauma.Items.Components.DockingPort
function CS.Barotrauma.Items.Components.DockingPort.Dock(target) end

---@param isNetworkMessage System.Boolean
---@param applyEffects? System.Boolean
---@param moveSubs? System.Boolean
function CS.Barotrauma.Items.Components.DockingPort.Lock(isNetworkMessage, applyEffects, moveSubs) end

---@private
---@param useWeldJoint System.Boolean
function CS.Barotrauma.Items.Components.DockingPort.CreateJoint(useWeldJoint) end

---@nodiscard
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.DockingPort.GetDockedOffset() end

---@nodiscard
---@param subPort Barotrauma.Items.Components.DockingPort
---@param targetPort Barotrauma.Items.Components.DockingPort
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.DockingPort.GetSubPositionForDockingFromBelow(subPort, targetPort) end

---@private
---@nodiscard
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.DockingPort.GetDockedOffsetFromThisPort() end

---@nodiscard
---@param dockingTarget? Barotrauma.Items.Components.DockingPort
---@return System.Int32
function CS.Barotrauma.Items.Components.DockingPort.GetDir(dockingTarget) end

---@private
---@nodiscard
---@return System.Int32
function CS.Barotrauma.Items.Components.DockingPort.GetForcedDockingDir() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.ConnectWireBetweenPorts() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.CreateDoorBody() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.CreateHulls() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.LinkHullsToGaps() end

---@param applyEffects? System.Boolean
function CS.Barotrauma.Items.Components.DockingPort.Undock(applyEffects) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.DockingPort.Update(deltaTime, cam) end

---@protected
function CS.Barotrauma.Items.Components.DockingPort.RemoveComponentSpecific() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.InitializeLinks() end

function CS.Barotrauma.Items.Components.DockingPort.OnMapLoaded() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.DockingPort.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.DockingPort
function CS.Barotrauma.Items.Components.DockingPort.__new(item, element) end

---@class Barotrauma.Items.Components.Door: Barotrauma.Items.Components.Pickable, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Items.Components.IDrawableComponent, Barotrauma.Items.Components.IRepairToolDamageable
---@field DoorList System.Collections.Generic.IReadOnlyCollection<Barotrauma.Items.Components.Door>
---@field IsJammed System.Boolean
---@field IsStuck System.Boolean
---@field CanBeTraversed System.Boolean
---@field IsBroken System.Boolean
---@field Body Barotrauma.PhysicsBody
---@field private RepairThreshold System.Single
---@field Stuck System.Single
---@field OpeningSpeed System.Single
---@field ClosingSpeed System.Single
---@field ToggleCoolDown System.Single
---@field PredictedState System.Boolean | nil
---@field LinkedGap Barotrauma.Gap
---@field IsHorizontal System.Boolean
---@field IsConvexHullHorizontal System.Boolean
---@field Window Microsoft.Xna.Framework.Rectangle
---@field IsOpen System.Boolean
---@field ShouldBeOpen System.Boolean
---@field IsClosed System.Boolean
---@field IsFullyOpen System.Boolean
---@field IsFullyClosed System.Boolean
---@field HasWindow System.Boolean
---@field HasIntegratedButtons System.Boolean
---@field ToggleWhenClicked System.Boolean
---@field OpenState System.Single
---@field Impassable System.Boolean
---@field UseBetweenOutpostModules System.Boolean
---@field BotsShouldKeepOpen System.Boolean
---@field private linkedGap Barotrauma.Gap
---@field private isOpen System.Boolean
---@field private openState System.Single
---@field private lastOpenState System.Single
---@field private doorSprite Barotrauma.Sprite
---@field private weldedSprite Barotrauma.Sprite
---@field private brokenSprite Barotrauma.Sprite
---@field private scaleBrokenSprite System.Boolean
---@field private fadeBrokenSprite System.Boolean
---@field private autoOrientGap System.Boolean
---@field private isJammed System.Boolean
---@field private isStuck System.Boolean
---@field private resetPredictionTimer System.Single
---@field private toggleCooldownTimer System.Single
---@field private lastUser Barotrauma.Character
---@field private damageSoundCooldown System.Single
---@field private lastBrokenTime System.Double
---@field private doorRect Microsoft.Xna.Framework.Rectangle
---@field private isBroken System.Boolean
---@field OutsideSubmarineFixture FarseerPhysics.Dynamics.Fixture
---@field CanBeWelded System.Boolean
---@field private stuck System.Single
---@field private accessDeniedTxt Barotrauma.LocalizedString
---@field private cannotOpenText Barotrauma.LocalizedString
---@field private itemPosErrorShown System.Boolean
---@field private characterPosErrorShown System.Collections.Generic.HashSet<Barotrauma.Character>
---@field private doorList System.Collections.Generic.HashSet<Barotrauma.Items.Components.Door>
---@field private StuckReductionOnOpen System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Door
CS.Barotrauma.Items.Components.Door = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Door.ServerEventWrite(msg, c, extraData) end

---@private
function CS.Barotrauma.Items.Components.Door.GetLinkedGap() end

function CS.Barotrauma.Items.Components.Door.OnItemLoaded() end

---@param amount Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? System.Boolean
function CS.Barotrauma.Items.Components.Door.Move(amount, ignoreContacts) end

---@nodiscard
---@param character Barotrauma.Character
---@param addMessage System.Boolean
---@param msg? Barotrauma.LocalizedString
---@return System.Boolean
function CS.Barotrauma.Items.Components.Door.HasRequiredItems(character, addMessage, msg) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Door.Pick(picker) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Door.OnPicked(picker) end

---@private
---@param actionType Barotrauma.ActionType
---@param user Barotrauma.Character
function CS.Barotrauma.Items.Components.Door.ToggleState(actionType, user) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Door.Select(character) end

---@nodiscard
---@param position Microsoft.Xna.Framework.Vector2
---@param maxPerpendicularDistance? System.Single
---@return System.Boolean
function CS.Barotrauma.Items.Components.Door.IsPositionOnWindow(position, maxPerpendicularDistance) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Door.Update(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Door.UpdateBroken(deltaTime, cam) end

---@param isDisabled System.Boolean
function CS.Barotrauma.Items.Components.Door.SetDisabled(isDisabled) end

---@private
function CS.Barotrauma.Items.Components.Door.EnableBody() end

---@private
function CS.Barotrauma.Items.Components.Door.DisableBody() end

function CS.Barotrauma.Items.Components.Door.RefreshLinkedGap() end

function CS.Barotrauma.Items.Components.Door.OnMapLoaded() end

function CS.Barotrauma.Items.Components.Door.OnScaleChanged() end

---@protected
function CS.Barotrauma.Items.Components.Door.RemoveComponentSpecific() end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Door.CheckSubmarinesInDoorWay() end

---@private
function CS.Barotrauma.Items.Components.Door.PushCharactersAway() end

---@private
---@nodiscard
---@param c Barotrauma.Character
---@param body Barotrauma.PhysicsBody
---@param dir System.Int32
---@param doorRectSimPos Microsoft.Xna.Framework.Vector2
---@param doorRectSimSize Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.Items.Components.Door.PushBodyOutOfDoorway(c, body, dir, doorRectSimPos, doorRectSimSize) end

---@param repairTool Barotrauma.Items.Components.RepairTool
---@param user Barotrauma.Character
---@param hitPosition Microsoft.Xna.Framework.Vector2
---@param damage System.Single
---@param deltaTime System.Single
---@param degreeOfSuccess System.Single
---@param targetBody FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Items.Components.Door.OnDamageRepairTool(repairTool, user, hitPosition, damage, deltaTime, degreeOfSuccess, targetBody) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Door.HasAccess(character) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Door.ReceiveSignal(signal, connection) end

---@param open System.Boolean
---@param isNetworkMessage System.Boolean
---@param sendNetworkMessage? System.Boolean
function CS.Barotrauma.Items.Components.Door.TrySetState(open, isNetworkMessage, sendNetworkMessage) end

---@private
---@param open System.Boolean
---@param isNetworkMessage System.Boolean
---@param sendNetworkMessage System.Boolean
---@param forcedOpen System.Boolean
function CS.Barotrauma.Items.Components.Door.SetState(open, isNetworkMessage, sendNetworkMessage, forcedOpen) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Door
function CS.Barotrauma.Items.Components.Door.__new(item, element) end

---@class Barotrauma.Items.Components.GeneticMaterial: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field Effect System.String
---@field TaintedEffect Barotrauma.Identifier
---@field Tainted System.Boolean
---@field SetTaintedOnDeath System.Boolean
---@field CanBeUntainted System.Boolean
---@field SelectedTaintedEffect Barotrauma.Identifier
---@field ConditionIncreaseOnCombineMin System.Single
---@field ConditionIncreaseOnCombineMax System.Single
---@field ConditionIncreaseOnLowQualityCombine System.Single
---@field ConditionIncreaseOnHighQualityCombine System.Single
---@field private AllMaterialTypes System.Collections.Generic.IEnumerable<Barotrauma.ItemPrefab>
---@field private NestedMaterial Barotrauma.Items.Components.GeneticMaterial
---@field private IsCombined System.Boolean
---@field private materialName Barotrauma.LocalizedString
---@field private targetCharacter Barotrauma.Character
---@field private selectedEffect Barotrauma.AfflictionPrefab
---@field private selectedTaintedEffect Barotrauma.AfflictionPrefab
---@field private tainted System.Boolean
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.GeneticMaterial
CS.Barotrauma.Items.Components.GeneticMaterial = {}

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.GeneticMaterial.OnLoadCharacterInventory(character) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.GeneticMaterial.ServerEventWrite(msg, c, extraData) end

---@private
---@nodiscard
---@param otherGeneticMaterial Barotrauma.Items.Components.GeneticMaterial
---@return System.Boolean
function CS.Barotrauma.Items.Components.GeneticMaterial.SharesTypeWith(otherGeneticMaterial) end

---@private
---@nodiscard
---@param otherGeneticMaterial Barotrauma.Items.Components.GeneticMaterial
---@return Barotrauma.ItemPrefab
function CS.Barotrauma.Items.Components.GeneticMaterial.GetSharedTypeOrDefault(otherGeneticMaterial) end

---@private
---@nodiscard
---@param otherGeneticMaterial Barotrauma.Items.Components.GeneticMaterial
---@return Barotrauma.Items.Components.GeneticMaterial.CombineResult
function CS.Barotrauma.Items.Components.GeneticMaterial.GetCombineRefineResult(otherGeneticMaterial) end

---@nodiscard
---@param otherGeneticMaterial Barotrauma.Items.Components.GeneticMaterial
---@return System.Boolean
function CS.Barotrauma.Items.Components.GeneticMaterial.CanBeCombinedWith(otherGeneticMaterial) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.GeneticMaterial.Equip(character) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.GeneticMaterial.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.GeneticMaterial.Deactivate() end

---@nodiscard
---@param otherGeneticMaterial Barotrauma.Items.Components.GeneticMaterial
---@param user Barotrauma.Character
---@return Barotrauma.Items.Components.GeneticMaterial.CombineResult
---@return Barotrauma.Item # itemToDestroy
function CS.Barotrauma.Items.Components.GeneticMaterial.Combine(otherGeneticMaterial, user) end

---@private
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.GeneticMaterial.GetCombinedEffectStrength() end

---@private
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.GeneticMaterial.GetCombinedTaintedEffectStrength() end

---@private
---@nodiscard
---@param otherGeneticMaterial Barotrauma.Items.Components.GeneticMaterial
---@param user Barotrauma.Character
---@return System.Single
function CS.Barotrauma.Items.Components.GeneticMaterial.GetTaintedProbabilityOnRefine(otherGeneticMaterial, user) end

---@private
---@nodiscard
---@param user Barotrauma.Character
---@return System.Single
function CS.Barotrauma.Items.Components.GeneticMaterial.GetTaintedProbabilityOnCombine(user) end

---@param newValue System.Boolean
---@param affectsNestedGene? System.Boolean
function CS.Barotrauma.Items.Components.GeneticMaterial.SetTainted(newValue, affectsNestedGene) end

---@nodiscard
---@param prefab Barotrauma.ItemPrefab
---@param element System.Xml.Linq.XElement
---@return Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.GeneticMaterial.TryCreateName(prefab, element) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.GeneticMaterial
function CS.Barotrauma.Items.Components.GeneticMaterial.__new(item, element) end

---@class Barotrauma.Items.Components.Growable: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field GrownPlantName Barotrauma.LocalizedString
---@field GrowthInterval System.Single
---@field GrowthIntervalModified System.Single
---@field ProductInterval System.Single
---@field ProductIntervalModified System.Single
---@field Health System.Single
---@field MaxHealth System.Single
---@field HealthPerVine System.Single
---@field OptimalHealthRecovery System.Single
---@field SalinityEffect System.Single
---@field SaltAbsorption System.Single
---@field TooDryThreshold System.Single
---@field DrynessDamage System.Single
---@field OverwaterThreshold System.Single
---@field OverwaterDamage System.Single
---@field WaterUsedPerVine System.Single
---@field UnderfertilizedThreshold System.Single
---@field UnderfertilizedDamage System.Single
---@field OverfertilizedThreshold System.Single
---@field OverfertilizedDamage System.Single
---@field FertilizerUsedPerVine System.Single
---@field OxygenPerVine System.Single
---@field MinimumPlanterSize System.Int32
---@field SeedSpawnChance System.Single
---@field ProductSpawnChance System.Single
---@field MutationProbability System.Single
---@field FlowerTint Microsoft.Xna.Framework.Color
---@field FlowerQuantity System.Int32
---@field BaseFlowerScale System.Single
---@field BaseLeafScale System.Single
---@field MinFlowerScale System.Single
---@field MaxFlowerScale System.Single
---@field MinLeafScale System.Single
---@field MaxLeafScale System.Single
---@field MinFlowerRotation System.Single
---@field MaxFlowerRotation System.Single
---@field MinLeafRotation System.Single
---@field MaxLeafRotation System.Single
---@field LeafTint Microsoft.Xna.Framework.Color
---@field LeafProbability System.Single
---@field VineTint Microsoft.Xna.Framework.Color
---@field MaximumVines System.Int32
---@field VineScale System.Single
---@field VineTileSize System.Int32
---@field DeadTint Microsoft.Xna.Framework.Color
---@field GrowthWeights Microsoft.Xna.Framework.Vector4
---@field FireVulnerability System.Single
---@field NotEnoughLightThreshold System.Single
---@field NotEnoughLightDamage System.Single
---@field TooMuchLightThreshold System.Single
---@field TooMuchLightDamage System.Single
---@field LinearProductAndSeedMultiplierBeforeFullyGrown Microsoft.Xna.Framework.Vector2
---@field RequiredVinePercentageForProducts System.Single
---@field TooDryColor Microsoft.Xna.Framework.Color
---@field OverwateredColor Microsoft.Xna.Framework.Color
---@field UnderfertilizedColor Microsoft.Xna.Framework.Color
---@field OverfertilizedColor Microsoft.Xna.Framework.Color
---@field DrawOffset Microsoft.Xna.Framework.Vector2
---@field Decayed System.Boolean
---@field FullyGrown System.Boolean
---@field GrowthProgress System.Single
---@field private serverUpdateTimer System.Single
---@field FailedRectangles System.Collections.Generic.HashSet<Microsoft.Xna.Framework.Rectangle>
---@field private health System.Single
---@field private flowerVariants System.Int32
---@field private leafVariants System.Int32
---@field private flowerTiles System.Int32[]
---@field private secondsSinceProduct System.Single
---@field private secondsSinceGrowth System.Single
---@field private fireCheckCooldown System.Single
---@field ProducedItems System.Collections.Generic.List<Barotrauma.Items.Components.ProducedItem>
---@field Vines System.Collections.Generic.List<Barotrauma.Items.Components.VineTile>
---@field private ProducedSeed Barotrauma.Items.Components.ProducedItem
---@field private ServerUpdateDelay System.Single
---@field private VineChunkSize System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Growable
CS.Barotrauma.Items.Components.Growable = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Growable.ServerEventWrite(msg, c, extraData) end

---@nodiscard
---@param growthProgress? System.Single | nil
---@return System.Single
function CS.Barotrauma.Items.Components.Growable.GetProductSpawnChanceMultiplier(growthProgress) end

---@private
---@param element Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Growable.LoadBackwardsCompatibilityValues(element) end

function CS.Barotrauma.Items.Components.Growable.OnItemLoaded() end

---@private
---@param random? System.Random
function CS.Barotrauma.Items.Components.Growable.GenerateFlowerTiles(random) end

---@private
---@param element Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Growable.LoadVines(element) end

---@param planter Barotrauma.Items.Components.Planter
---@param slot Barotrauma.Items.Components.PlantSlot
---@param tickDuration System.Single
function CS.Barotrauma.Items.Components.Growable.OnGrowthTick(planter, slot, tickDuration) end

---@nodiscard
---@param planter Barotrauma.Items.Components.Planter
---@return System.Single
function CS.Barotrauma.Items.Components.Growable.CurrentSalinityEffect(planter) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Growable.UpdateBroken(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.Growable.UpdateVineHealthVisuals() end

---@nodiscard
---@param growthProgress? System.Single | nil
---@return System.Boolean
function CS.Barotrauma.Items.Components.Growable.CanGenerateProducts(growthProgress) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Growable.CanGenerateVines() end

---@private
---@param planter Barotrauma.Items.Components.Planter
---@param slot Barotrauma.Items.Components.PlantSlot
---@param tickDuration System.Single
function CS.Barotrauma.Items.Components.Growable.TryGenerateProduct(planter, slot, tickDuration) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Growable.CheckPlantState() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Growable.Update(deltaTime, cam) end

---@private
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Growable.UpdateFires(deltaTime) end

---@private
---@param planter Barotrauma.Items.Components.Planter
---@param slot Barotrauma.Items.Components.PlantSlot
---@param tickDuration System.Single
function CS.Barotrauma.Items.Components.Growable.TickVineGrowth(planter, slot, tickDuration) end

---@param growthAttempts System.Int32
function CS.Barotrauma.Items.Components.Growable.GrowVinesImmediately(growthAttempts) end

---@private
---@param planter Barotrauma.Items.Components.Planter
---@param slot Barotrauma.Items.Components.PlantSlot
---@param steps System.Int32
---@param growImmediately? System.Boolean
function CS.Barotrauma.Items.Components.Growable.GrowVines(planter, slot, steps, growImmediately) end

function CS.Barotrauma.Items.Components.Growable.GenerateStem() end

---@param planter Barotrauma.Items.Components.Planter
---@param slot Barotrauma.Items.Components.PlantSlot
---@param random? System.Random
---@param flowerRandom? System.Random
function CS.Barotrauma.Items.Components.Growable.TryGenerateBranches(planter, slot, random, flowerRandom) end

---@private
function CS.Barotrauma.Items.Components.Growable.UpdateMaxHealth() end

function CS.Barotrauma.Items.Components.Growable.RestoreFullHealth() end

---@private
---@nodiscard
---@param rect Microsoft.Xna.Framework.Rectangle
---@param planter Barotrauma.Items.Components.Planter
---@param slot Barotrauma.Items.Components.PlantSlot
---@return System.Boolean
function CS.Barotrauma.Items.Components.Growable.CollidesWithWorld(rect, planter, slot) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Growable.Save(parentElement) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Growable.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@private
---@param componentElement Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Growable.LoadVineTiles(componentElement) end

---@nodiscard
---@return Barotrauma.Items.Components.Planter
function CS.Barotrauma.Items.Components.Growable.GetPlanter() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Growable.CanGrowMore() end

---@nodiscard
---@param min System.Int32
---@param max System.Int32
---@param random? System.Random
---@return System.Int32
function CS.Barotrauma.Items.Components.Growable.RandomInt(min, max, random) end

---@nodiscard
---@param min System.Double
---@param max System.Double
---@param random? System.Random
---@return System.Double
function CS.Barotrauma.Items.Components.Growable.RandomDouble(min, max, random) end

---@nodiscard
---@overload fun(growable: Barotrauma.Items.Components.Growable, planter: Barotrauma.Items.Components.Planter): System.Boolean
---@param planter Barotrauma.Items.Components.Planter
---@return System.Boolean
function CS.Barotrauma.Items.Components.Growable.HasOptimalConditions(planter) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Growable
function CS.Barotrauma.Items.Components.Growable.__new(item, element) end

---@class Barotrauma.Items.Components.Holdable: Barotrauma.Items.Components.Pickable, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field IsAttached System.Boolean
---@field AttachTargetStructure Barotrauma.Structure
---@field DeattachedDuringRound System.Boolean
---@field TemporarilyDisableDetaching System.Boolean
---@field Pusher Barotrauma.PhysicsBody
---@field CanPush System.Boolean
---@field Body Barotrauma.PhysicsBody
---@field Attached System.Boolean
---@field Aimable System.Boolean
---@field CameraAimOffset System.Single
---@field ControlPose System.Boolean
---@field UseHandRotationForHoldAngle System.Boolean
---@field Attachable System.Boolean
---@field Reattachable System.Boolean
---@field LimitedAttachable System.Boolean
---@field AttachesToFloor System.Boolean
---@field MaxAttachedPerSub System.Int32
---@field MaxAttachedPerHull System.Int32
---@field MaxAttachedPerOutpostModule System.Int32
---@field MaxAttachedPerOutpost System.Int32
---@field AllowAttachInsideDoors System.Boolean
---@field AllowInGameSpriteDepthEditing System.Boolean
---@field AllowInGameFlipping System.Boolean
---@field MinSpriteDepth System.Single
---@field MaxSpriteDepth System.Single
---@field DefaultSpriteDepth System.Single
---@field DisallowAttachingOverTags System.String
---@field DisallowAttachingOverSize Microsoft.Xna.Framework.Point
---@field AttachedByDefault System.Boolean
---@field AttachAsIdentifier Barotrauma.Identifier
---@field AttachTags System.String
---@field AllowAttachingInOtherTeamsSubs System.Boolean
---@field DisableContainerAlwaysSpawnedItems System.Boolean
---@field HoldPos Microsoft.Xna.Framework.Vector2
---@field AimPos Microsoft.Xna.Framework.Vector2
---@field HoldAngle System.Single
---@field AimAngle System.Single
---@field EquipRotationDegrees System.Single
---@field EquipRotationDuration System.Single
---@field SwingAmount Microsoft.Xna.Framework.Vector2
---@field SwingSpeed System.Single
---@field SwingWhenHolding System.Boolean
---@field SwingWhenAiming System.Boolean
---@field SwingWhenUsing System.Boolean
---@field DisableHeadRotation System.Boolean
---@field DisableWhenRangedWeaponEquipped System.Boolean
---@field SpriteDepthWhenDropped System.Single
---@field MsgWhenDropped System.String
---@field CanBeUnheld System.Boolean
---@field Handle1 Microsoft.Xna.Framework.Vector2
---@field Handle2 Microsoft.Xna.Framework.Vector2
---@field OnAttached fun()
---@field OnDeattached fun()
---@field protected handlePos Microsoft.Xna.Framework.Vector2[]
---@field private scaledHandlePos Microsoft.Xna.Framework.Vector2[]
---@field private prevPickKey Barotrauma.InputType
---@field private prevMsg Barotrauma.LocalizedString
---@field private prevRequiredItems System.Collections.Generic.Dictionary<Barotrauma.RelatedItem.RelationType, System.Collections.Generic.List<Barotrauma.RelatedItem>>
---@field private swingState System.Single
---@field private prevEquipper Barotrauma.Character
---@field private attachable System.Boolean
---@field private attached System.Boolean
---@field private attachedByDefault System.Boolean
---@field private attachTargetCell Voronoi2.VoronoiCell
---@field private originalBody Barotrauma.PhysicsBody
---@field HoldableStatValues System.Collections.Immutable.ImmutableDictionary<Barotrauma.StatTypes, System.Single>
---@field private currentHorizontalFlipState System.Boolean
---@field private increaseSpriteDepthKeyHeldTimer System.Single
---@field private decreaseSpriteDepthKeyHeldTimer System.Single
---@field private disallowAttachingOverTags System.Collections.Generic.HashSet<Barotrauma.Identifier>
---@field protected holdPos Microsoft.Xna.Framework.Vector2
---@field protected aimPos Microsoft.Xna.Framework.Vector2
---@field protected holdAngle System.Single
---@field protected aimAngle System.Single
---@field private equipRotationRad System.Single
---@field protected equipRotationTimer System.Single
---@field private swingAmount Microsoft.Xna.Framework.Vector2
---@field private secondHandlePosDefined System.Boolean
---@field private loadedFromInstance System.Boolean
---@field private MaxAttachDistance System.Single
---@field private FloorAttachRaycastLength System.Single
---@field MinDefaultSpriteDepthEdit System.Single
---@field MaxDefaultSpriteDepthEdit System.Single
---@field private SpriteDepthEditStep System.Single
---@field private SpriteDepthEditHoldDelay System.Single
---@field private SpriteDepthEditHoldSpeed System.Single
---@field private tempOverlappingItems System.Collections.Generic.List<Barotrauma.Item>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Holdable
CS.Barotrauma.Items.Components.Holdable = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Holdable.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Holdable.ServerEventRead(msg, c) end

---@private
---@nodiscard
---@param sender FarseerPhysics.Dynamics.Fixture
---@param other FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.OnPusherCollision(sender, other, contact) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Holdable.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.Holdable.Drop(dropper, setTransform) end

---@private
---@param dropConnectedWires System.Boolean
---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.Holdable.Drop(dropConnectedWires, dropper, setTransform) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Holdable.Equip(character) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Holdable.Unequip(character) end

---@nodiscard
---@param user Barotrauma.Character
---@param showMessage? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.CanBeAttached(user, showMessage) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.CanBeFlippedInGame() end

---@private
---@nodiscard
---@param user Barotrauma.Character
---@param showMessage? System.Boolean
---@return System.Boolean
---@return System.Collections.Generic.IEnumerable<Barotrauma.Item> # overlappingItems
function CS.Barotrauma.Items.Components.Holdable.CanBeAttached(user, showMessage) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.CanBeDeattached() end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.Pick(picker) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.OnPicked(picker) end

---@nodiscard
---@return Barotrauma.Item
function CS.Barotrauma.Items.Components.Holdable.AttachToWall() end

---@private
---@param attachItem Barotrauma.Item
function CS.Barotrauma.Items.Components.Holdable.ApplyAttachInGameProperties(attachItem) end

---@private
---@param itemToAttach Barotrauma.Item
function CS.Barotrauma.Items.Components.Holdable.CheckAttachTargets(itemToAttach) end

function CS.Barotrauma.Items.Components.Holdable.DeattachFromWall() end

function CS.Barotrauma.Items.Components.Holdable.ParseMsg() end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.Use(deltaTime, character) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.SecondaryUse(deltaTime, character) end

---@private
---@nodiscard
---@param user Barotrauma.Character
---@param useWorldCoordinates? System.Boolean
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Holdable.GetAttachPosition(user, useWorldCoordinates) end

---@private
---@nodiscard
---@param user Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.ShouldSnapToGrid(user) end

---@private
---@nodiscard
---@param offset Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.IsWithinAttachReach(offset) end

---@private
---@nodiscard
---@param maxDist System.Single
---@return Voronoi2.VoronoiCell
function CS.Barotrauma.Items.Components.Holdable.GetAttachTargetCell(maxDist) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Holdable.UpdateBroken(deltaTime, cam) end

---@nodiscard
---@return Barotrauma.Items.Components.Rope
function CS.Barotrauma.Items.Components.Holdable.GetRope() end

---@protected
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Holdable.GetEquipRotationOffset() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Holdable.Update(deltaTime, cam) end

---@param deltaTime System.Single
---@return nil
---@return Microsoft.Xna.Framework.Vector2 # swingPos
function CS.Barotrauma.Items.Components.Holdable.UpdateSwingPos(deltaTime) end

---@protected
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Holdable.UsageDisabledByRangedWeapon(character) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Holdable.ReceiveSignal(signal, connection) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Holdable.FlipX(relativeToSub) end

function CS.Barotrauma.Items.Components.Holdable.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Holdable.OnMapLoaded() end

---@protected
function CS.Barotrauma.Items.Components.Holdable.RemoveComponentSpecific() end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Holdable.Save(parentElement) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Holdable
function CS.Barotrauma.Items.Components.Holdable.__new(item, element) end

---@class Barotrauma.Items.Components.LevelResource: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field DeattachDuration System.Single
---@field DeattachTimer System.Single
---@field RandomOffsetFromWall System.Single
---@field Attached System.Boolean
---@field private lastSentDeattachTimer System.Single
---@field private trigger Barotrauma.PhysicsBody
---@field private holdable Barotrauma.Items.Components.Holdable
---@field private deattachTimer System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.LevelResource
CS.Barotrauma.Items.Components.LevelResource = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.LevelResource.ServerEventWrite(msg, c, extraData) end

---@param amount Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? System.Boolean
function CS.Barotrauma.Items.Components.LevelResource.Move(amount, ignoreContacts) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.LevelResource.Update(deltaTime, cam) end

function CS.Barotrauma.Items.Components.LevelResource.OnItemLoaded() end

---@private
function CS.Barotrauma.Items.Components.LevelResource.CreateTriggerBody() end

---@protected
function CS.Barotrauma.Items.Components.LevelResource.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.LevelResource
function CS.Barotrauma.Items.Components.LevelResource.__new(item, element) end

---@class Barotrauma.Items.Components.ItemComponent: System.Object, Barotrauma.ISerializableEntity
---@field DrawInLightMap System.Collections.Generic.IReadOnlyCollection<Barotrauma.Items.Components.IDrawableComponent>
---@field HasAnyStatusEffects System.Boolean
---@field Parent Barotrauma.Items.Components.ItemComponent
---@field InheritParentIsActive System.Boolean
---@field DontTransferInventoryBetweenSubs System.Boolean
---@field DisallowSellingItemsFromContainer System.Boolean
---@field PickingTime System.Single
---@field PickingMsg System.String
---@field SerializableProperties System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.SerializableProperty>
---@field IsActive System.Boolean
---@field IsActiveConditionalComparison Barotrauma.PropertyConditional.LogicalOperatorType
---@field Drawable System.Boolean
---@field CanBePicked System.Boolean
---@field DrawHudWhenEquipped System.Boolean
---@field LockGuiFramePosition System.Boolean
---@field GuiFrameOffset Microsoft.Xna.Framework.Point
---@field CanBeSelected System.Boolean
---@field CanBeCombined System.Boolean
---@field RemoveOnCombined System.Boolean
---@field CharacterUsable System.Boolean
---@field AutoActivateOnUse System.Boolean
---@field AllowInGameEditing System.Boolean
---@field OffsetOnSelectedMultiplier System.Single
---@field PickKey Barotrauma.InputType
---@field SelectKey Barotrauma.InputType
---@field DeleteOnUse System.Boolean
---@field Item Barotrauma.Item
---@field Name System.String
---@field Identifier Barotrauma.Identifier
---@field Msg System.String
---@field DisplayMsg Barotrauma.LocalizedString
---@field CombatPriority System.Single
---@field ManuallySelectedSound System.Int32
---@field IgnoreSignals System.Boolean
---@field Speed System.Single
---@field ShouldCauseDeterioration System.Boolean
---@field AIOperateRemotely System.Boolean
---@field AIOperateAllowedOutside System.Boolean
---@field UpdateWhenInactive System.Boolean
---@field UpdateWhenBroken System.Boolean
---@field protected item Barotrauma.Item
---@field protected name System.String
---@field private isActive System.Boolean
---@field protected characterUsable System.Boolean
---@field protected canBePicked System.Boolean
---@field protected canBeSelected System.Boolean
---@field protected canBeCombined System.Boolean
---@field protected removeOnCombined System.Boolean
---@field WasUsed System.Boolean
---@field WasSecondaryUsed System.Boolean
---@field private statusEffectLists System.Collections.Generic.Dictionary<Barotrauma.ActionType, System.Collections.Generic.List<Barotrauma.StatusEffect>>
---@field RequiredItems System.Collections.Generic.Dictionary<Barotrauma.RelatedItem.RelationType, System.Collections.Generic.List<Barotrauma.RelatedItem>>
---@field DisabledRequiredItems System.Collections.Generic.List<Barotrauma.RelatedItem>
---@field RequiredSkills System.Collections.Generic.List<Barotrauma.Skill>
---@field private parent Barotrauma.Items.Components.ItemComponent
---@field originalElement Barotrauma.ContentXElement
---@field protected delayedCorrectionCoroutine Barotrauma.CoroutineHandle
---@field OnActiveStateChanged fun(obj: System.Boolean)
---@field private drawable System.Boolean
---@field IsActiveConditionals System.Collections.Generic.List<Barotrauma.PropertyConditional>
---@field OnUsed Barotrauma.NamedEvent<Barotrauma.Items.Components.ItemComponent.ItemUseInfo>
---@field InheritStatusEffects System.Boolean
---@field protected aiUpdateTimer System.Single
---@field protected _drawInLightMap System.Collections.Generic.HashSet<Barotrauma.Items.Components.IDrawableComponent>
---@field protected CorrectionDelay System.Single
---@field protected AIUpdateInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ItemComponent
CS.Barotrauma.Items.Components.ItemComponent = {}

---@private
---@nodiscard
---@param subElement Barotrauma.ContentXElement
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.LoadElemProjSpecific(subElement) end

---@nodiscard
---@return Barotrauma.Items.Components.ItemComponent.IEventData
function CS.Barotrauma.Items.Components.ItemComponent.ServerGetEventData() end

---@nodiscard
---@return System.Collections.Generic.Dictionary<Barotrauma.ActionType, System.Collections.Generic.List<Barotrauma.StatusEffect>>
function CS.Barotrauma.Items.Components.ItemComponent.GetRawStatusEffectLists() end

---@nodiscard
---@param type Barotrauma.ActionType
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasStatusEffectsOfType(type) end

---@nodiscard
---@param type Barotrauma.ActionType
---@return Barotrauma.Items.Components.StatusEffectEnumerable
function CS.Barotrauma.Items.Components.ItemComponent.GetStatusEffectsOfType(type) end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.StatusEffect>
function CS.Barotrauma.Items.Components.ItemComponent.GetAllStatusEffects() end

---@param isDisabled System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.SetDisabled(isDisabled) end

---@private
---@param isActive System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.SetActiveState(isActive) end

---@param itemToEquip Barotrauma.Item
---@param force? System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.AttemptToFreeHands(itemToEquip, force) end

---@param element Barotrauma.ContentXElement
---@param allowEmpty? System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.SetRequiredItems(element, allowEmpty) end

---@param amount Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.Move(amount, ignoreContacts) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.Pick(picker) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.Select(character) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.Drop(dropper, setTransform) end

---@nodiscard
---@param deltaTime System.Single
---@param character Barotrauma.Character
---@param objective Barotrauma.AIObjectiveOperateItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.CrewAIOperate(deltaTime, character, objective) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemComponent.Update(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemComponent.UpdateBroken(deltaTime, cam) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.Use(deltaTime, character) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.SecondaryUse(deltaTime, character) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemComponent.Equip(character) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemComponent.Unequip(character) end

---@nodiscard
---@param character Barotrauma.Character
---@param item Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.BypassNonInteractableItem(character, item) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ItemComponent.ReceiveSignal(signal, connection) end

---@nodiscard
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.Combine(item, user) end

function CS.Barotrauma.Items.Components.ItemComponent.Remove() end

function CS.Barotrauma.Items.Components.ItemComponent.ShallowRemove() end

---@protected
function CS.Barotrauma.Items.Components.ItemComponent.ShallowRemoveComponentSpecific() end

---@protected
function CS.Barotrauma.Items.Components.ItemComponent.RemoveComponentSpecific() end

---@protected
---@nodiscard
---@param subElement Barotrauma.ContentXElement
---@return System.String
function CS.Barotrauma.Items.Components.ItemComponent.GetTextureDirectory(subElement) end

---@nodiscard
---@overload fun(character: Barotrauma.Character): System.Boolean, Barotrauma.Skill
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasRequiredSkills(character) end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.ItemComponent.GetSkillMultiplier() end

---@nodiscard
---@overload fun(character: Barotrauma.Character, requiredSkills: System.Collections.Generic.List<Barotrauma.Skill>): System.Single
---@param character Barotrauma.Character
---@return System.Single
function CS.Barotrauma.Items.Components.ItemComponent.DegreeOfSuccess(character) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.FlipX(relativeToSub) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.FlipY(relativeToSub) end

---@nodiscard
---@param user Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.IsEmpty(user) end

---@nodiscard
---@param user Barotrauma.Character
---@param addMessage System.Boolean
---@param msg? Barotrauma.LocalizedString
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasRequiredContainedItems(user, addMessage, msg) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasAccess(character) end

---@private
---@nodiscard
---@param relatedItem Barotrauma.RelatedItem
---@param idCard Barotrauma.Items.Components.IdCard
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.CheckIdCardAccess(relatedItem, idCard) end

---@nodiscard
---@param character Barotrauma.Character
---@param addMessage System.Boolean
---@param msg? Barotrauma.LocalizedString
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasRequiredItems(character, addMessage, msg) end

---@param type Barotrauma.ActionType
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@param targetLimb? Barotrauma.Limb
---@param useTarget? Barotrauma.Entity
---@param user? Barotrauma.Character
---@param worldPosition? Microsoft.Xna.Framework.Vector2 | nil
---@param attackMultiplier? System.Single
function CS.Barotrauma.Items.Components.ItemComponent.ApplyStatusEffects(type, deltaTime, character, targetLimb, useTarget, user, worldPosition, attackMultiplier) end

---@nodiscard
---@overload fun(componentElement: Barotrauma.ContentXElement, usePrefabValues: System.Boolean, idRemap: Barotrauma.IdRemap, isItemSwap: System.Boolean)
---@param element Barotrauma.ContentXElement
---@param item Barotrauma.Item
---@param errorMessages? System.Boolean
---@return Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.ItemComponent.Load(element, item, errorMessages) end

function CS.Barotrauma.Items.Components.ItemComponent.OnMapLoaded() end

function CS.Barotrauma.Items.Components.ItemComponent.OnItemLoaded() end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemComponent.OnLoadCharacterInventory(character) end

---@param original Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.ItemComponent.Clone(original) end

function CS.Barotrauma.Items.Components.ItemComponent.OnScaleChanged() end

function CS.Barotrauma.Items.Components.ItemComponent.OnItemBroken() end

function CS.Barotrauma.Items.Components.ItemComponent.OnInventoryChanged() end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.ItemComponent.Save(parentElement) end

function CS.Barotrauma.Items.Components.ItemComponent.Reset() end

---@private
---@param element Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ItemComponent.OverrideRequiredItems(element) end

function CS.Barotrauma.Items.Components.ItemComponent.ParseMsg() end

---@nodiscard
---@param data Barotrauma.Networking.NetEntityEvent.IData
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemComponent.ValidateEventData(data) end

---@protected
---@nodiscard
---@generic T : Barotrauma.Items.Components.ItemComponent.IEventData
---@param generic0 userdata
---@param data Barotrauma.Networking.NetEntityEvent.IData
---@return T
function CS.Barotrauma.Items.Components.ItemComponent.ExtractEventData(generic0, data) end

---@protected
---@nodiscard
---@generic T
---@param generic0 userdata
---@param data Barotrauma.Networking.NetEntityEvent.IData
---@return System.Boolean
---@return T # componentData
function CS.Barotrauma.Items.Components.ItemComponent.TryExtractEventData(generic0, data) end

---@protected
---@nodiscard
---@generic T : Barotrauma.Items.Components.ItemComponent
---@param generic0 userdata
---@param container Barotrauma.Items.Components.ItemContainer
---@param character Barotrauma.Character
---@param currentObjective Barotrauma.AIObjective
---@param itemCount System.Int32
---@param equip System.Boolean
---@param removeEmpty System.Boolean
---@param spawnItemIfNotFound? System.Boolean
---@param dropItemOnDeselected? System.Boolean
---@return Barotrauma.AIObjectiveContainItem
function CS.Barotrauma.Items.Components.ItemComponent.AIContainItems(generic0, container, character, currentObjective, itemCount, equip, removeEmpty, spawnItemIfNotFound, dropItemOnDeselected) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.ItemComponent.__new(item, element) end

---@class Barotrauma.Items.Components.ItemLabel: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Items.Components.IDrawableComponent, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field Text System.String
---@field IgnoreLocalization System.Boolean
---@field TextColor Microsoft.Xna.Framework.Color
---@field TextScale System.Single
---@field Padding Microsoft.Xna.Framework.Vector4
---@field DrawSize Microsoft.Xna.Framework.Vector2
---@field private sendStateCoroutine Barotrauma.CoroutineHandle
---@field private lastSentText System.String
---@field private sendStateTimer System.Single
---@field private prevColorSignal System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ItemLabel
CS.Barotrauma.Items.Components.ItemLabel = {}

---@param amount Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? System.Boolean
function CS.Barotrauma.Items.Components.ItemLabel.Move(amount, ignoreContacts) end

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Items.Components.ItemLabel.SendStateAfterDelay() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ItemLabel.ServerEventWrite(msg, c, extraData) end

---@private
function CS.Barotrauma.Items.Components.ItemLabel.OnStateChanged() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ItemLabel.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ItemLabel
function CS.Barotrauma.Items.Components.ItemLabel.__new(item, element) end

---@class Barotrauma.Items.Components.LightComponent: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Items.Components.IDrawableComponent
---@field Range System.Single
---@field Rotation System.Single
---@field CastShadows System.Boolean
---@field DrawBehindSubs System.Boolean
---@field ZapSoundTag System.String
---@field IsOn System.Boolean
---@field Flicker System.Single
---@field FlickerSpeed System.Single
---@field PulseFrequency System.Single
---@field PulseAmount System.Single
---@field BlinkFrequency System.Single
---@field LightColor Microsoft.Xna.Framework.Color
---@field IgnoreContinuousToggle System.Boolean
---@field AlphaBlend System.Boolean
---@field LightOffset Microsoft.Xna.Framework.Vector2
---@field PlantLight System.Single
---@field LightWorldPosition Microsoft.Xna.Framework.Vector2
---@field IsEmittingPlantLight System.Boolean
---@field IsRed System.Boolean
---@field IsGreen System.Boolean
---@field IsBlue System.Boolean
---@field ShouldCauseDeterioration System.Boolean
---@field IsActive System.Boolean
---@field private sendStateCoroutine Barotrauma.CoroutineHandle
---@field private lastSentState System.Boolean
---@field private sendStateTimer System.Single
---@field private lightColor Microsoft.Xna.Framework.Color
---@field private lightBrightness System.Single
---@field private blinkFrequency System.Single
---@field private pulseFrequency System.Single
---@field private pulseAmount System.Single
---@field private range System.Single
---@field private flicker System.Single
---@field private flickerSpeed System.Single
---@field private castShadows System.Boolean
---@field private drawBehindSubs System.Boolean
---@field private lastToggleSignalTime System.Double
---@field private prevColorSignal System.String
---@field ParentBody Barotrauma.PhysicsBody
---@field private isOn System.Boolean
---@field private turret Barotrauma.Items.Components.Turret
---@field private rotation System.Single
---@field private plantLight System.Single
---@field TemporaryFlickerTimer System.Single
---@field ActivePlantLightSources System.Collections.Generic.HashSet<Barotrauma.Items.Components.LightComponent>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.LightComponent
CS.Barotrauma.Items.Components.LightComponent = {}

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Items.Components.LightComponent.SendStateAfterDelay() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.LightComponent.ServerEventWrite(msg, c, extraData) end

---@protected
function CS.Barotrauma.Items.Components.LightComponent.RemoveComponentSpecific() end

---@param amount Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? System.Boolean
function CS.Barotrauma.Items.Components.LightComponent.Move(amount, ignoreContacts) end

function CS.Barotrauma.Items.Components.LightComponent.OnItemLoaded() end

function CS.Barotrauma.Items.Components.LightComponent.OnMapLoaded() end

function CS.Barotrauma.Items.Components.LightComponent.CheckIfNeedsUpdate() end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.LightComponent.IsVisibleInInventory() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.LightComponent.Update(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.LightComponent.UpdateBroken(deltaTime, cam) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.LightComponent.Use(deltaTime, character) end

---@private
function CS.Barotrauma.Items.Components.LightComponent.OnStateChanged() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.LightComponent.ReceiveSignal(signal, connection) end

---@private
---@param target Barotrauma.AITarget
function CS.Barotrauma.Items.Components.LightComponent.UpdateAITarget(target) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.LightComponent.Drop(dropper, setTransform) end

function CS.Barotrauma.Items.Components.LightComponent.SetLightSourceTransform() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.LightComponent
function CS.Barotrauma.Items.Components.LightComponent.__new(item, element) end

---@class Barotrauma.Items.Components.Controller: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field Direction Barotrauma.Direction
---@field User Barotrauma.Character
---@field UserPos Microsoft.Xna.Framework.Vector2
---@field LimbPositions System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.LimbPos>
---@field IsToggle System.Boolean
---@field Output System.String
---@field FalseOutput System.String
---@field State System.Boolean
---@field HideHUD System.Boolean
---@field HideAllItemComponentHUDs System.Boolean
---@field UsableIn Barotrauma.Items.Components.Controller.UseEnvironment
---@field DrawUserBehind System.Boolean
---@field AllowSelectingWhenSelectedByOther System.Boolean
---@field AllowSelectingWhenSelectedByBot System.Boolean
---@field AllowPuttingInOtherCharacters System.Boolean
---@field CanBeSelectedByCharacters System.Boolean
---@field SelectingKicksCharacterOut System.Boolean
---@field KickOutCharacterMsg System.String
---@field PutOtherCharacterMsg System.String
---@field SpawnItemOnSelected Barotrauma.Identifier
---@field ControlCharacterPose System.Boolean
---@field UserInCorrectPosition System.Boolean
---@field AllowAiming System.Boolean
---@field NonInteractableWhenFlippedX System.Boolean
---@field NonInteractableWhenFlippedY System.Boolean
---@field RequirePower System.Boolean
---@field IsSecondaryItem System.Boolean
---@field ForceUserToStayAttached System.Boolean
---@field PermanentSaveId System.Int32
---@field private limbPositions System.Collections.Generic.List<Barotrauma.Items.Components.LimbPos>
---@field private dir Barotrauma.Direction
---@field private userPos Microsoft.Xna.Framework.Vector2
---@field private cam Barotrauma.Camera
---@field private user Barotrauma.Character
---@field private focusTarget Barotrauma.Item
---@field private targetRotation System.Single
---@field private output System.String
---@field private falseOutput System.String
---@field private state System.Boolean
---@field private teleportTransition System.Single
---@field private teleportStartPosition Microsoft.Xna.Framework.Vector2
---@field private spawnItemOnSelectedPrefab Barotrauma.ItemPrefab
---@field private containerToSpawnOnSelectedItem Barotrauma.Items.Components.ItemContainer
---@field private spawnedItemOnSelected Barotrauma.Item
---@field private forceSelectNextFrame System.Boolean
---@field private userCanInteractCheckTimer System.Single
---@field private lastUsed System.Double
---@field private TeleportTransitionSpeed System.Single
---@field private UserCanInteractCheckInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Controller
CS.Barotrauma.Items.Components.Controller = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Controller.ServerEventWrite(msg, c, extraData) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Controller.Update(deltaTime, cam) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.IsSpawnContainerFull() end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.CheckSpawnItem() end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.CheckUserCanInteract() end

---@nodiscard
---@param deltaTime System.Single
---@param activator? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.Use(deltaTime, activator) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.SecondaryUse(deltaTime, character) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.IsOutOfPower() end

---@nodiscard
---@return Barotrauma.Item
function CS.Barotrauma.Items.Components.Controller.GetFocusTarget() end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.Pick(picker) end

---@private
---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Controller.CancelUsing(character) end

---@nodiscard
---@param activator Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.Select(activator) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.IsAttachedUser(character) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Controller.FlipX(relativeToSub) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Controller.FlipY(relativeToSub) end

---@nodiscard
---@param character Barotrauma.Character
---@param addMessage System.Boolean
---@param msg? Barotrauma.LocalizedString
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.HasRequiredItems(character, addMessage, msg) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.HasAccess(character) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@param showMessage? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.Controller.CanPutSelectedCharacterInside(character, showMessage) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Controller.Save(parentElement) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Controller.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@private
---@nodiscard
---@param element System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Controller.SaveLimbPositions(element) end

---@private
---@param element Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Controller.LoadLimbPositions(element) end

---@private
function CS.Barotrauma.Items.Components.Controller.FlipLimbPositions() end

function CS.Barotrauma.Items.Components.Controller.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Controller.Reset() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Controller
function CS.Barotrauma.Items.Components.Controller.__new(item, element) end

---@class Barotrauma.Items.Components.Deconstructor: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field InputContainer Barotrauma.Items.Components.ItemContainer
---@field OutputContainer Barotrauma.Items.Components.ItemContainer
---@field DeconstructItemsSimultaneously System.Boolean
---@field DeconstructionSpeed System.Single
---@field ShouldCauseDeterioration System.Boolean
---@field private progressTimer System.Single
---@field private progressState System.Single
---@field private user Barotrauma.Character
---@field private userDeconstructorSpeedMultiplier System.Single
---@field private inputContainer Barotrauma.Items.Components.ItemContainer
---@field private outputContainer Barotrauma.Items.Components.ItemContainer
---@field RelocateOutputToMainSub System.Boolean
---@field private TinkeringSpeedIncrease System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Deconstructor
CS.Barotrauma.Items.Components.Deconstructor = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Deconstructor.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Deconstructor.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.Deconstructor.OnItemLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Deconstructor.Update(deltaTime, cam) end

---@private
---@param targetItem Barotrauma.Item
---@param inputItems System.Collections.Generic.IEnumerable<Barotrauma.Item>
---@param validDeconstructItems System.Collections.Generic.List<Barotrauma.DeconstructItem>
---@param allowRemove? System.Boolean
function CS.Barotrauma.Items.Components.Deconstructor.ProcessItem(targetItem, inputItems, validDeconstructItems, allowRemove) end

---@private
---@param spawnedItem Barotrauma.Item
function CS.Barotrauma.Items.Components.Deconstructor.TryMoveItemToOutputContainers(spawnedItem) end

---@private
function CS.Barotrauma.Items.Components.Deconstructor.PutItemsToLinkedContainer() end

---@private
---@param targetItem Barotrauma.Item
---@param type Barotrauma.ActionType
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Deconstructor.ApplyDeconstructionStatusEffects(targetItem, type, deltaTime) end

---@private
function CS.Barotrauma.Items.Components.Deconstructor.MoveInputQueue() end

---@private
---@nodiscard
---@param checkRequiredOtherItems? System.Boolean
---@return System.Collections.Generic.IEnumerable<System.ValueTuple<Barotrauma.Item, Barotrauma.DeconstructItem>>
function CS.Barotrauma.Items.Components.Deconstructor.GetAvailableOutputs(checkRequiredOtherItems) end

---@param active System.Boolean
---@param user? Barotrauma.Character
---@param createNetworkEvent? System.Boolean
function CS.Barotrauma.Items.Components.Deconstructor.SetActive(active, user, createNetworkEvent) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Deconstructor
function CS.Barotrauma.Items.Components.Deconstructor.__new(item, element) end

---@class Barotrauma.Items.Components.Engine: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable, Barotrauma.Items.Components.IDeteriorateUnderStress
---@field MaxForce System.Single
---@field PropellerPos Microsoft.Xna.Framework.Vector2
---@field DisablePropellerDamage System.Boolean
---@field DisablePropellerParticles System.Boolean
---@field RotationAffectsThrustDirection System.Boolean
---@field AllowBackwardsThrust System.Boolean
---@field Force System.Single
---@field CurrentVolume System.Single
---@field CurrentBrokenVolume System.Single
---@field private MinThrust System.Single
---@field CurrentStress System.Single
---@field IsOperating System.Boolean
---@field ShouldCauseDeterioration System.Boolean
---@field private Rotation System.Single
---@field private force System.Single
---@field private turret Barotrauma.Items.Components.Turret
---@field private lastReceivedTargetForce System.Single | nil
---@field private targetForce System.Single
---@field private maxForce System.Single
---@field private propellerDamage Barotrauma.Attack
---@field private damageTimer System.Single
---@field private hasPower System.Boolean
---@field private prevVoltage System.Single
---@field private controlLockTimer System.Single
---@field User Barotrauma.Character
---@field private ForceToPowerExponent System.Single
---@field private PowerToForceExponent System.Single
---@field private MaxThrust System.Single
---@field private TinkeringForceIncrease System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Engine
CS.Barotrauma.Items.Components.Engine = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Engine.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Engine.ServerEventRead(msg, c) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Engine.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Engine.OnItemLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Engine.Update(deltaTime, cam) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.Engine.GetCurrentPowerConsumption(connection) end

---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Engine.GridResolved(connection) end

---@private
---@param noise System.Single
function CS.Barotrauma.Items.Components.Engine.UpdateAITargets(noise) end

---@private
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Engine.UpdatePropellerDamage(deltaTime) end

---@private
---@nodiscard
---@param vector Microsoft.Xna.Framework.Vector2
---@param onlyIfRotationAffectsThrustDirection? System.Boolean
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Engine.GetRotatedVector(vector, onlyIfRotationAffectsThrustDirection) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Engine.UpdateBroken(deltaTime, cam) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Engine.FlipX(relativeToSub) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Engine.FlipY(relativeToSub) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Engine.ReceiveSignal(signal, connection) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Engine.Save(parentElement) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Engine
function CS.Barotrauma.Items.Components.Engine.__new(item, element) end

---@class Barotrauma.Items.Components.Fabricator: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field FabricationSpeed System.Single
---@field SkillRequirementMultiplier System.Single
---@field AmountToFabricate System.Int32
---@field private State Barotrauma.Items.Components.Fabricator.FabricatorState
---@field InputContainer Barotrauma.Items.Components.ItemContainer
---@field OutputContainer Barotrauma.Items.Components.ItemContainer
---@field ShouldCauseDeterioration System.Boolean
---@field private serverEventId System.UInt64
---@field private fabricationRecipes System.Collections.Immutable.ImmutableDictionary<System.UInt32, Barotrauma.FabricationRecipe>
---@field private fabricatedItem Barotrauma.FabricationRecipe
---@field private timeUntilReady System.Single
---@field private requiredTime System.Single
---@field private savedFabricatedItem System.String
---@field private savedTimeUntilReady System.Single
---@field private savedRequiredTime System.Single
---@field private availableIngredients System.Collections.Generic.Dictionary<Barotrauma.Identifier, System.Collections.Generic.List<Barotrauma.Item>>
---@field private chosenIngredients System.Collections.Generic.List<Barotrauma.Item>
---@field private refreshIngredientsTimer System.Single
---@field private hasPower System.Boolean
---@field private user Barotrauma.Character
---@field private inputContainer Barotrauma.Items.Components.ItemContainer
---@field private outputContainer Barotrauma.Items.Components.ItemContainer
---@field private amountToFabricate System.Int32
---@field private amountRemaining System.Int32
---@field private state Barotrauma.Items.Components.Fabricator.FabricatorState
---@field private progressState System.Single
---@field private fabricationLimits System.Collections.Generic.Dictionary<System.UInt32, System.Int32>
---@field OnItemFabricated fun(arg1: Barotrauma.Item, arg2: Barotrauma.Character)
---@field private usedIngredients System.Collections.Generic.HashSet<Barotrauma.Item>
---@field private ingredientFlexibilityCache System.Collections.Generic.Dictionary<Barotrauma.ItemPrefab, System.Int32>
---@field private linkedInventories System.Collections.Generic.HashSet<Barotrauma.Inventory>
---@field private MaxAmountToFabricate System.Int32
---@field private RefreshIngredientsInterval System.Single
---@field private TinkeringSpeedIncrease System.Single
---@field PlusOneQualityBonusThreshold System.Int32
---@field PlusTwoQualityBonusThreshold System.Int32
---@field PlusOneTarget System.Int32
---@field PlusTwoTarget System.Int32
---@field PlusOneLerp System.Single
---@field PlusTwoLerp System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Fabricator
CS.Barotrauma.Items.Components.Fabricator = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Fabricator.ServerEventRead(msg, c) end

---@nodiscard
---@return Barotrauma.Items.Components.ItemComponent.IEventData
function CS.Barotrauma.Items.Components.Fabricator.ServerGetEventData() end

---@nodiscard
---@param data Barotrauma.Networking.NetEntityEvent.IData
---@return System.Boolean
function CS.Barotrauma.Items.Components.Fabricator.ValidateEventData(data) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Fabricator.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.Fabricator.OnItemLoaded() end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Fabricator.Select(character) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Fabricator.Pick(picker) end

---@param allowedIdentifiers System.Collections.Generic.IEnumerable<Barotrauma.Identifier>
function CS.Barotrauma.Items.Components.Fabricator.RemoveFabricationRecipes(allowedIdentifiers) end

---@private
---@param selectedItem Barotrauma.FabricationRecipe
---@param user Barotrauma.Character
---@param addToServerLog? System.Boolean
function CS.Barotrauma.Items.Components.Fabricator.StartFabricating(selectedItem, user, addToServerLog) end

---@private
---@param user? Barotrauma.Character
function CS.Barotrauma.Items.Components.Fabricator.CancelFabricating(user) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Fabricator.Update(deltaTime, cam) end

---@private
---@nodiscard
---@return Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Fabricator.GetUsingClient() end

---@private
function CS.Barotrauma.Items.Components.Fabricator.Fabricate() end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.Fabricator.GetCurrentPowerConsumption(connection) end

---@nodiscard
---@param skillLevel System.Single
---@param target System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.Fabricator.CalculateBonusRollPercentage(skillLevel, target) end

---@private
---@nodiscard
---@param fabricatedItem Barotrauma.FabricationRecipe
---@param user Barotrauma.Character
---@return Barotrauma.Items.Components.Fabricator.QualityResult
function CS.Barotrauma.Items.Components.Fabricator.GetFabricatedItemQuality(fabricatedItem, user) end

---@private
---@nodiscard
---@param user Barotrauma.Character
---@param item Barotrauma.ItemPrefab
---@return System.Boolean
function CS.Barotrauma.Items.Components.Fabricator.AnyOneHasRecipeForItem(user, item) end

---@nodiscard
---@param fabricableItem Barotrauma.FabricationRecipe
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Fabricator.MissingRequiredRecipe(fabricableItem, character) end

---@private
---@nodiscard
---@param fabricableItem Barotrauma.FabricationRecipe
---@param availableIngredients System.Collections.Generic.IReadOnlyDictionary<Barotrauma.Identifier, System.Collections.Generic.List<Barotrauma.Item>>
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Fabricator.CanBeFabricated(fabricableItem, availableIngredients, character) end

---@private
---@nodiscard
---@param fabricableItem Barotrauma.FabricationRecipe
---@param user Barotrauma.Character
---@return System.Single
function CS.Barotrauma.Items.Components.Fabricator.GetRequiredTime(fabricableItem, user) end

---@nodiscard
---@param character Barotrauma.Character
---@param skills System.Collections.Immutable.ImmutableArray<Barotrauma.Skill>
---@return System.Single
function CS.Barotrauma.Items.Components.Fabricator.FabricationDegreeOfSuccess(character, skills) end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Fabricator.GetSkillMultiplier() end

---@private
function CS.Barotrauma.Items.Components.Fabricator.RefreshAvailableIngredients() end

---@private
---@nodiscard
---@param items System.Collections.Generic.IEnumerable<Barotrauma.Item>
---@return System.Collections.Generic.IEnumerable<Barotrauma.Item>
function CS.Barotrauma.Items.Components.Fabricator.SortIngredients(items) end

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Item>
function CS.Barotrauma.Items.Components.Fabricator.GetSortedSuitableIngredients() end

---@private
---@param targetItem Barotrauma.FabricationRecipe
function CS.Barotrauma.Items.Components.Fabricator.MoveIngredientsToInputContainer(targetItem) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Fabricator.Save(parentElement) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Fabricator.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Fabricator.OnMapLoaded() end

---@protected
function CS.Barotrauma.Items.Components.Fabricator.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Fabricator
function CS.Barotrauma.Items.Components.Fabricator.__new(item, element) end

---@class Barotrauma.Items.Components.Pump: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable, Barotrauma.Items.Components.IDeteriorateUnderStress
---@field Hijacked System.Boolean
---@field CurrentBrokenVolume System.Single
---@field FlowPercentage System.Single
---@field MaxFlow System.Single
---@field Disabled System.Boolean
---@field IsOn System.Boolean
---@field CanCauseLethalPressure System.Boolean
---@field CurrFlow System.Single
---@field IsHullFull System.Boolean
---@field HasPower System.Boolean
---@field IsAutoControlled System.Boolean
---@field UpdateWhenInactive System.Boolean
---@field ShouldCauseDeterioration System.Boolean
---@field CurrentStress System.Single
---@field private networkUpdateTimer System.Single
---@field private flowPercentage System.Single
---@field private maxFlow System.Single
---@field TargetLevel System.Single | nil
---@field private hijacked System.Boolean
---@field private pumpSpeedLockTimer System.Single
---@field private isActiveLockTimer System.Single
---@field private disabled System.Boolean
---@field private currFlow System.Single
---@field private linkedHulls System.Collections.Generic.List<Barotrauma.Hull>
---@field private NetworkUpdateInterval System.Single
---@field private TinkeringSpeedIncrease System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Pump
CS.Barotrauma.Items.Components.Pump = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Pump.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Pump.ServerEventWrite(msg, c, extraData) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Pump.Update(deltaTime, cam) end

---@param identifier Barotrauma.Identifier
---@param allowMultiplePerShip? System.Boolean
function CS.Barotrauma.Items.Components.Pump.InfectBallast(identifier, allowMultiplePerShip) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.Pump.GetCurrentPowerConsumption(connection) end

---@private
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Pump.UpdateNetworking(deltaTime) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Pump.ReceiveSignal(signal, connection) end

---@nodiscard
---@param deltaTime System.Single
---@param character Barotrauma.Character
---@param objective Barotrauma.AIObjectiveOperateItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.Pump.CrewAIOperate(deltaTime, character, objective) end

---@protected
function CS.Barotrauma.Items.Components.Pump.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Pump
function CS.Barotrauma.Items.Components.Pump.__new(item, element) end

---@class Barotrauma.Items.Components.Reactor: Barotrauma.Items.Components.ReactorBase, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field AllowTemperatureBoost System.Boolean
---@field MeltdownDelay System.Single
---@field FireDelay System.Single
---@field Temperature System.Single
---@field FissionRate System.Single
---@field TurbineOutput System.Single
---@field TemperatureCritical System.Boolean
---@field TargetFissionRate System.Single
---@field TargetTurbineOutput System.Single
---@field CorrectTurbineOutput System.Single
---@field ExplosionDamagesOtherSubs System.Boolean
---@field MeltedDownThisRound System.Boolean
---@field protected TargetPowerGenerationRate System.Single
---@field protected TargetOutputControlRate System.Single
---@field protected PowerGenerationRate System.Single
---@field protected OutputControlRate System.Single
---@field CurrentlyControlledBySignals System.Boolean
---@field ShouldCauseDeterioration System.Boolean
---@field private blameOnBroken Barotrauma.Networking.Client
---@field private nextServerLogWriteTime System.Single | nil
---@field private lastServerLogWriteTime System.Single
---@field private fissionRate System.Single
---@field private turbineOutput System.Single
---@field private temperature System.Single
---@field private meltDownTimer System.Single
---@field private meltDownDelay System.Single
---@field private fireTimer System.Single
---@field private fireDelay System.Single
---@field private optimalTemperature Microsoft.Xna.Framework.Vector2
---@field private allowedTemperature Microsoft.Xna.Framework.Vector2
---@field private optimalFissionRate Microsoft.Xna.Framework.Vector2
---@field private allowedFissionRate Microsoft.Xna.Framework.Vector2
---@field private optimalTurbineOutput Microsoft.Xna.Framework.Vector2
---@field private allowedTurbineOutput Microsoft.Xna.Framework.Vector2
---@field private signalControlledTargetFissionRate System.Single | nil
---@field private signalControlledTargetTurbineOutput System.Single | nil
---@field private lastReceivedFissionRateSignalTime System.Double
---@field private lastReceivedTurbineOutputSignalTime System.Double
---@field private temperatureBoost System.Single
---@field private NetworkUpdateIntervalLow System.Single
---@field private TemperatureBoostAmount System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Reactor
CS.Barotrauma.Items.Components.Reactor = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Reactor.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Reactor.ServerEventWrite(msg, c, extraData) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Reactor.Update(deltaTime, cam) end

---@nodiscard
---@param conn Barotrauma.Items.Components.Connection
---@param load System.Single
---@return Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.Reactor.MinMaxPowerOut(conn, load) end

---@private
---@nodiscard
---@param fissionRate System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.Reactor.GetGeneratedHeat(fissionRate) end

---@protected
---@nodiscard
---@param minimumOutputRatio System.Single
---@param minCondition? System.Single
---@return System.Boolean
function CS.Barotrauma.Items.Components.Reactor.NeedMoreFuel(minimumOutputRatio, minCondition) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Reactor.TooMuchFuel() end

---@private
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Reactor.UpdateFailures(deltaTime) end

---@param speed System.Single
---@param deltaTime System.Single
---@param operatingCharacter? Barotrauma.Character
function CS.Barotrauma.Items.Components.Reactor.UpdateAutoTemp(speed, deltaTime, operatingCharacter) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Reactor.UpdateBroken(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.Reactor.MeltDown() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Reactor.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Reactor
function CS.Barotrauma.Items.Components.Reactor.__new(item, element) end

---@class Barotrauma.Items.Components.Steering: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field MaintainPos System.Boolean
---@field LevelStartSelected System.Boolean
---@field LevelEndSelected System.Boolean
---@field UnsentChanges System.Boolean
---@field ControlledSub Barotrauma.Submarine
---@field AIRamTimer System.Single
---@field AutoPilot System.Boolean
---@field NeutralBallastLevel System.Single
---@field DockingAssistThreshold System.Single
---@field TargetVelocity Microsoft.Xna.Framework.Vector2
---@field TargetVelocityLengthSquared System.Single
---@field SteeringInput Microsoft.Xna.Framework.Vector2
---@field SteeringPath Barotrauma.SteeringPath
---@field PosToMaintain Microsoft.Xna.Framework.Vector2 | nil
---@field DockingModeEnabled System.Boolean
---@field UseAutoDocking System.Boolean
---@field private targetVelocity Microsoft.Xna.Framework.Vector2
---@field private steeringInput Microsoft.Xna.Framework.Vector2
---@field private autoPilot System.Boolean
---@field private posToMaintain Microsoft.Xna.Framework.Vector2 | nil
---@field private posToMaintainRefreshPending System.Boolean
---@field private steeringPath Barotrauma.SteeringPath
---@field private pathFinder Barotrauma.PathFinder
---@field private networkUpdateTimer System.Single
---@field private unsentChanges System.Boolean
---@field private autopilotRayCastTimer System.Single
---@field private autopilotRecalculatePathTimer System.Single
---@field private avoidStrength Microsoft.Xna.Framework.Vector2
---@field private neutralBallastLevel System.Single
---@field private steeringAdjustSpeed System.Single
---@field private user Barotrauma.Character
---@field private sonar Barotrauma.Items.Components.Sonar
---@field private controlledSub Barotrauma.Submarine
---@field private aiTacticalTarget Microsoft.Xna.Framework.Vector2 | nil
---@field private navigateTactically System.Boolean
---@field private showIceSpireWarning System.Boolean
---@field private connectedSubs System.Collections.Generic.List<Barotrauma.Submarine>
---@field private connectedSubUpdateTimer System.Single
---@field private lastReceivedSteeringSignalTime System.Double
---@field private debugDrawObstacles System.Collections.Generic.List<Barotrauma.Items.Components.Steering.ObstacleDebugInfo>
---@field DockingSources System.Collections.Generic.List<Barotrauma.Items.Components.DockingPort>
---@field private searchedConnectedDockingPort System.Boolean
---@field private dockingModeEnabled System.Boolean
---@field AutopilotMinDistToPathNode System.Single
---@field private AutopilotRayCastInterval System.Single
---@field private RecalculatePathInterval System.Single
---@field private AutoPilotSteeringLerp System.Single
---@field private AutoPilotMaxSpeed System.Single
---@field private AIPilotMaxSpeed System.Single
---@field PressureWarningThreshold System.Single
---@field private DefaultSteeringAdjustSpeed System.Single
---@field private ConnectedSubUpdateInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Steering
CS.Barotrauma.Items.Components.Steering = {}

---@protected
function CS.Barotrauma.Items.Components.Steering.RemoveComponentSpecific() end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Steering.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Steering.ServerEventWrite(msg, c, extraData) end

---@private
function CS.Barotrauma.Items.Components.Steering.FindConnectedDockingPort() end

function CS.Barotrauma.Items.Components.Steering.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Steering.RefreshPosToMaintain() end

---@private
function CS.Barotrauma.Items.Components.Steering.RefreshControlledSub() end

function CS.Barotrauma.Items.Components.Steering.OnMapLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Steering.Update(deltaTime, cam) end

---@private
---@param user Barotrauma.Character
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Steering.IncreaseSkillLevel(user, deltaTime) end

---@nodiscard
---@param worldPosition Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.Items.Components.Steering.CanSeePosition(worldPosition) end

---@private
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Steering.UpdateAutoPilot(deltaTime) end

---@private
---@nodiscard
---@param node Barotrauma.PathNode
---@param nextNode Barotrauma.PathNode
---@return System.Single | nil
function CS.Barotrauma.Items.Components.Steering.GetNodePenalty(node, nextNode) end

---@private
function CS.Barotrauma.Items.Components.Steering.UpdatePath() end

function CS.Barotrauma.Items.Components.Steering.SetDestinationLevelStart() end

function CS.Barotrauma.Items.Components.Steering.SetDestinationLevelEnd() end

---@param targetPosition Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Items.Components.Steering.SetDestinationTactical(targetPosition) end

function CS.Barotrauma.Items.Components.Steering.SetMaintainPosition() end

---@private
---@nodiscard
---@param worldPosition Microsoft.Xna.Framework.Vector2
---@param slowdownAmount System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Steering.GetSteeringVelocity(worldPosition, slowdownAmount) end

---@nodiscard
---@param deltaTime System.Single
---@param character Barotrauma.Character
---@param objective Barotrauma.AIObjectiveOperateItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.Steering.CrewAIOperate(deltaTime, character, objective) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Steering.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Steering
function CS.Barotrauma.Items.Components.Steering.__new(item, element) end

---@class Barotrauma.Items.Components.Planter: Barotrauma.Items.Components.Pickable, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Items.Components.IDrawableComponent, Barotrauma.Networking.IClientSerializable
---@field private NeedsUpdate System.Boolean
---@field protected DefaultAllowedSlot Barotrauma.InvSlotType
---@field HasBeenPlaced System.Boolean
---@field CurrentWater System.Single
---@field MaxWater System.Single
---@field WateringWhenFlooded System.Single
---@field ShowTargetWaterLevel System.Boolean
---@field TargetWaterLevel System.Single
---@field WaterAboveTarget System.Boolean
---@field SaltAbsorptionRate System.Single
---@field Salinity System.Single
---@field private PlantLightRecalculationInterval System.Single
---@field PlantLightAmount System.Single
---@field Fertilizer System.Single
---@field FertilizerCapacity System.Single
---@field NormalizedWaterLevel System.Single
---@field NormalizedFertilizerLevel System.Single
---@field HasPower System.Boolean
---@field DontTransferInventoryBetweenSubs System.Boolean
---@field private serverUpdateTimer System.Single
---@field private lastSentWater System.Single
---@field private lastSentFertilizer System.Single
---@field private lastSentSalinity System.Single
---@field private lastSentTargetWaterLevel System.Single
---@field PlantSlots System.Collections.Generic.Dictionary<System.Int32, Barotrauma.Items.Components.PlantSlot>
---@field private pendingAction Barotrauma.Items.Components.PickerAction
---@field private dragDroppedItem Barotrauma.Item
---@field private water System.Single
---@field private targetWaterLevel System.Single
---@field private salinity System.Single
---@field private cachedPlantLightAmount System.Single
---@field private plantLightRecalculationTimer System.Single
---@field private lastKnownHull Barotrauma.Hull
---@field private growablesAverageMidpoint Microsoft.Xna.Framework.Vector2
---@field private fertilizer System.Single
---@field GrowableSeeds Barotrauma.Items.Components.Growable[]
---@field private SuitableSeeds System.Collections.Generic.List<Barotrauma.RelatedItem>
---@field private container Barotrauma.Items.Components.ItemContainer
---@field private growthTickTimer System.Single
---@field private poweredComponent Barotrauma.Items.Components.Powered
---@field private hasConnectionPanel System.Boolean
---@field private prevSentWaterPercent System.Int32
---@field private waterPercentSignal System.String
---@field private prevSentFertilizerPercent System.Int32
---@field private fertilizerPercentSignal System.String
---@field private prevSentSalinityFixed System.Int32
---@field private salinitySignal System.String
---@field private prevSentLight System.Int32
---@field private lightSignal System.String
---@field private prevSentHealthPercent System.Int32
---@field private healthPercentSignal System.String
---@field private ServerUpdateDelay System.Single
---@field NullSlot Barotrauma.Items.Components.PlantSlot
---@field private NullItem Barotrauma.Items.Components.SuitablePlantItem
---@field private MsgInspectPlant System.String
---@field private MsgPlanterTooSmall System.String
---@field private MsgUprooting System.String
---@field private MsgPlanting System.String
---@field private MsgEmptying System.String
---@field GrowthTickDelay System.Single
---@field DebugGrowthMultiplier System.Single | nil
---@field SeawaterSalinity System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Planter
CS.Barotrauma.Items.Components.Planter = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Planter.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Planter.ServerEventRead(msg, c) end

---@private
function CS.Barotrauma.Items.Components.Planter.ServerUpdateNow() end

---@private
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Planter.CalculatePlantLight() end

function CS.Barotrauma.Items.Components.Planter.UpdatePlantMidpoint() end

function CS.Barotrauma.Items.Components.Planter.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Planter.OnMapLoaded() end

---@nodiscard
---@param character Barotrauma.Character
---@param addMessage System.Boolean
---@param msg? Barotrauma.LocalizedString
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.HasRequiredItems(character, addMessage, msg) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.Pick(character) end

---@nodiscard
---@param potentialGrowable Barotrauma.Item
---@param user Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.TryPlantItem(potentialGrowable, user) end

---@nodiscard
---@param potentialGrowable Barotrauma.Item
---@param user Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.CanPlantItem(potentialGrowable, user) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@param knownSuitableSeed? Barotrauma.Items.Components.SuitablePlantItem | nil
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.StartUprootingOrPlanting(character, knownSuitableSeed) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.StartEmptying(character) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.OnPicked(character) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.HasGrowables() end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.HasAnythingToEmpty() end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.TryUpRoot(character) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.EmptyPlanter(character) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Planter.Update(deltaTime, cam) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@param overridingItem? Barotrauma.Item
---@return Barotrauma.Items.Components.SuitablePlantItem
function CS.Barotrauma.Items.Components.Planter.GetSuitableItem(character, overridingItem) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Planter.HasAnyFinishedGrowing() end

---@param waterAmount System.Single
---@param user Barotrauma.Character
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Planter.AddWater(waterAmount, user, deltaTime) end

---@param fertilizerAmount System.Single
---@param user Barotrauma.Character
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Planter.AddFertilizer(fertilizerAmount, user, deltaTime) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Planter.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Planter
function CS.Barotrauma.Items.Components.Planter.__new(item, element) end

---@class Barotrauma.Items.Components.PowerContainer: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Items.Components.IDrawableComponent, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field protected Priority Barotrauma.Items.Components.PowerPriority
---@field CurrPowerOutput System.Single
---@field IndicatorPosition Microsoft.Xna.Framework.Vector2
---@field IndicatorSize Microsoft.Xna.Framework.Vector2
---@field IsHorizontal System.Boolean
---@field MaxOutPut System.Single
---@field Capacity System.Single
---@field Charge System.Single
---@field ChargePercentage System.Single
---@field MaxRechargeSpeed System.Single
---@field RechargeSpeed System.Single
---@field ExponentialRechargeSpeed System.Boolean
---@field Efficiency System.Single
---@field FlipIndicator System.Boolean
---@field OutputDisabled System.Boolean
---@field RechargeRatio System.Single
---@field HasBeenTuned System.Boolean
---@field ShouldCauseDeterioration System.Boolean
---@field private capacity System.Single
---@field private adjustedCapacity System.Single
---@field private charge System.Single
---@field private prevCharge System.Single
---@field private maxRechargeSpeed System.Single
---@field private rechargeSpeed System.Single
---@field private lastSentCharge System.Single
---@field protected indicatorPosition Microsoft.Xna.Framework.Vector2
---@field protected indicatorSize Microsoft.Xna.Framework.Vector2
---@field protected isHorizontal System.Boolean
---@field private currPowerOutput System.Single
---@field private efficiency System.Single
---@field private flipIndicator System.Boolean
---@field private isRunning System.Boolean
---@field aiRechargeTargetRatio System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.PowerContainer
CS.Barotrauma.Items.Components.PowerContainer = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.PowerContainer.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerContainer.ServerEventWrite(msg, c, extraData) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.PowerContainer.Pick(picker) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerContainer.Update(deltaTime, cam) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.PowerContainer.GetCurrentPowerConsumption(connection) end

---@nodiscard
---@param connection Barotrauma.Items.Components.Connection
---@param load? System.Single
---@return Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.PowerContainer.MinMaxPowerOut(connection, load) end

---@nodiscard
---@param connection Barotrauma.Items.Components.Connection
---@param power System.Single
---@param minMaxPower Barotrauma.Items.Components.PowerRange
---@param load System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.PowerContainer.GetConnectionPowerOut(connection, power, minMaxPower, load) end

---@param conn Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerContainer.GridResolved(conn) end

---@nodiscard
---@param deltaTime System.Single
---@param character Barotrauma.Character
---@param objective Barotrauma.AIObjectiveOperateItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.PowerContainer.CrewAIOperate(deltaTime, character, objective) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerContainer.ReceiveSignal(signal, connection) end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.PowerContainer.GetCapacity() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.PowerContainer
function CS.Barotrauma.Items.Components.PowerContainer.__new(item, element) end

---@class Barotrauma.Items.Components.PowerDistributor: Barotrauma.Items.Components.PowerTransfer, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field protected Priority Barotrauma.Items.Components.PowerPriority
---@field private powerGroups System.Collections.Generic.List<Barotrauma.Items.Components.PowerDistributor.PowerGroup>
---@field private cachedGroupData System.Collections.Generic.List<System.Xml.Linq.XElement>
---@field private MaxNameLength System.Int32
---@field private SupplyRatioSteps System.Int32
---@field private SupplyRatioStep System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.PowerDistributor
CS.Barotrauma.Items.Components.PowerDistributor = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.PowerDistributor.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerDistributor.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.PowerDistributor.OnItemLoaded() end

---@param original Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.PowerDistributor.Clone(original) end

---@protected
function CS.Barotrauma.Items.Components.PowerDistributor.SendSignals() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerDistributor.ReceiveSignal(signal, connection) end

---@private
---@nodiscard
---@param conn Barotrauma.Items.Components.Connection
---@return System.Boolean
function CS.Barotrauma.Items.Components.PowerDistributor.IsShortCircuited(conn) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.PowerDistributor.GetCurrentPowerConsumption(connection) end

---@private
---@nodiscard
---@param group Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@return System.Single
function CS.Barotrauma.Items.Components.PowerDistributor.CalculatePowerOut(group) end

---@nodiscard
---@param connection Barotrauma.Items.Components.Connection
---@param power System.Single
---@param minMaxPower Barotrauma.Items.Components.PowerRange
---@param load System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.PowerDistributor.GetConnectionPowerOut(connection, power, minMaxPower, load) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.PowerDistributor.Save(parentElement) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.PowerDistributor.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@private
---@param msg Barotrauma.Networking.IWriteMessage
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerDistributor.SharedEventWrite(msg, extraData) end

---@private
---@param msg Barotrauma.Networking.IReadMessage
---@return nil
---@return Barotrauma.Items.Components.PowerDistributor.EventType # eventType
---@return Barotrauma.Items.Components.PowerDistributor.PowerGroup # powerGroup
---@return System.String # newName
---@return System.Single # newRatio
function CS.Barotrauma.Items.Components.PowerDistributor.SharedEventRead(msg) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.PowerDistributor
function CS.Barotrauma.Items.Components.PowerDistributor.__new(item, element) end

---@class Barotrauma.Items.Components.Projectile: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field SpreadCounter System.Byte
---@field Attack Barotrauma.Attack
---@field User Barotrauma.Character
---@field Attacker Barotrauma.Character
---@field Hits System.Collections.Generic.IEnumerable<FarseerPhysics.Dynamics.Body>
---@field LaunchImpulse System.Single
---@field ImpulseSpread System.Single
---@field LaunchRotation System.Single
---@field LaunchRotationRadians System.Single
---@field DoesStick System.Boolean
---@field StickToCharacters System.Boolean
---@field StickToStructures System.Boolean
---@field StickToItems System.Boolean
---@field StickToDoors System.Boolean
---@field StickToDeflective System.Boolean
---@field StickToLightTargets System.Boolean
---@field GoThroughLightTargets System.Boolean
---@field LightTargetMassThreshold System.Single
---@field Hitscan System.Boolean
---@field HitScanCount System.Int32
---@field MaxTargetsToHit System.Int32
---@field HitScanMaxRange System.Single
---@field MaxStructuresToHit System.Int32
---@field MaxCharactersToHit System.Int32
---@field RemoveOnHit System.Boolean
---@field Spread System.Single
---@field StaticSpread System.Boolean
---@field FriendlyFire System.Boolean
---@field DeactivationTimer System.Single
---@field DeactivationTime System.Single
---@field StickDuration System.Single
---@field MaxJointTranslation System.Single
---@field JointBreakPoint System.Single
---@field Prismatic System.Boolean
---@field IgnoreProjectilesWhileActive System.Boolean
---@field IgnoreProjectilesOfSameTypeWhileActive System.Boolean
---@field StickTarget FarseerPhysics.Dynamics.Body
---@field DamageDoors System.Boolean
---@field DamageUser System.Boolean
---@field IsStuckToTarget System.Boolean
---@field ProjectileActive System.Boolean
---@field private launchRot System.Single
---@field private impactQueue System.Collections.Generic.Queue<Barotrauma.Items.Components.Projectile.Impact>
---@field private removePending System.Boolean
---@field private spreadIndex System.Byte
---@field private currentHitScanIndex System.Int32
---@field private stickJoint FarseerPhysics.Dynamics.Joints.Joint
---@field private jointAxis Microsoft.Xna.Framework.Vector2
---@field private launchPos Microsoft.Xna.Framework.Vector2
---@field LaunchSub Barotrauma.Submarine
---@field private hits System.Collections.Generic.HashSet<FarseerPhysics.Dynamics.Body>
---@field IgnoredBodies System.Collections.Generic.List<FarseerPhysics.Dynamics.Body>
---@field Launcher Barotrauma.Item
---@field private stickTargetCharacter Barotrauma.Character
---@field private _user Barotrauma.Character
---@field protected deactivationTimer System.Single
---@field private stickTimer System.Single
---@field private maxJointTranslationInSimUnits System.Single
---@field private projectileActive System.Boolean
---@field private originalCollisionCategories FarseerPhysics.Dynamics.Category
---@field private originalCollisionTargets FarseerPhysics.Dynamics.Category
---@field private targets System.Collections.Generic.List<Barotrauma.ISerializableEntity>
---@field private lastTarget FarseerPhysics.Dynamics.Fixture
---@field private spreadPool System.Collections.Immutable.ImmutableArray<System.Single>
---@field WaterDragCoefficient System.Single
---@field protected ContinuousCollisionThreshold System.Single
---@field HitScanAbsoluteMaxRange System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Projectile
CS.Barotrauma.Items.Components.Projectile = {}

---@nodiscard
---@param data Barotrauma.Networking.NetEntityEvent.IData
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.ValidateEventData(data) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Projectile.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.Projectile.ResetSpreadCounter() end

function CS.Barotrauma.Items.Components.Projectile.OnItemLoaded() end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Projectile.GetSpreadFromPool() end

---@private
---@param user Barotrauma.Character
---@param simPosition Microsoft.Xna.Framework.Vector2
---@param rotation System.Single
---@param damageMultiplier? System.Single
---@param launchImpulseModifier? System.Single
function CS.Barotrauma.Items.Components.Projectile.Launch(user, simPosition, rotation, damageMultiplier, launchImpulseModifier) end

---@param user Barotrauma.Character
---@param weaponPos Microsoft.Xna.Framework.Vector2
---@param spawnPos Microsoft.Xna.Framework.Vector2
---@param rotation System.Single
---@param ignoredBodies System.Collections.Generic.List<FarseerPhysics.Dynamics.Body>
---@param createNetworkEvent System.Boolean
---@param damageMultiplier? System.Single
---@param launchImpulseModifier? System.Single
function CS.Barotrauma.Items.Components.Projectile.Shoot(user, weaponPos, spawnPos, rotation, ignoredBodies, createNetworkEvent, damageMultiplier, launchImpulseModifier) end

---@nodiscard
---@overload fun(deltaTime: System.Single, character?: Barotrauma.Character): System.Boolean
---@param character? Barotrauma.Character
---@param launchImpulseModifier? System.Single
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.Use(character, launchImpulseModifier) end

---@private
---@nodiscard
---@param unmodifiedLaunchRotation System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.Projectile.GetLaunchRotation(unmodifiedLaunchRotation) end

---@protected
---@param impulse Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.DoLaunch(impulse) end

---@private
---@param dir Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.DoHitscan(dir) end

---@private
---@nodiscard
---@param rayStart Microsoft.Xna.Framework.Vector2
---@param rayEnd Microsoft.Xna.Framework.Vector2
---@param submarine Barotrauma.Submarine
---@return System.Collections.Generic.List<Barotrauma.Items.Components.Projectile.HitscanResult>
function CS.Barotrauma.Items.Components.Projectile.DoRayCast(rayStart, rayEnd, submarine) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.Projectile.Drop(dropper, setTransform) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Projectile.Update(deltaTime, cam) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.StickTargetRemoved() end

---@private
---@nodiscard
---@param f1 FarseerPhysics.Dynamics.Fixture
---@param target FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.OnProjectileCollision(f1, target, contact) end

---@private
---@nodiscard
---@param fixture FarseerPhysics.Dynamics.Fixture
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreCharacterFixture(fixture) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreCharacterCollision(character) end

---@nodiscard
---@param target FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreSubmarineCollision(target, contact) end

---@private
---@nodiscard
---@param target FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
---@return FarseerPhysics.Dynamics.Fixture # target
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreSubmarineCollision(target, contact) end

---@private
---@nodiscard
---@param hits System.Collections.Generic.IEnumerable<FarseerPhysics.Dynamics.Body>
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.MaxTargetsToHitReached(hits) end

---@private
---@nodiscard
---@param target FarseerPhysics.Dynamics.Fixture
---@param collisionNormal Microsoft.Xna.Framework.Vector2
---@param velocity Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.HandleProjectileCollision(target, collisionNormal, velocity) end

---@private
function CS.Barotrauma.Items.Components.Projectile.HideItem() end

---@private
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Projectile.GetLightTargetMassThreshold() end

---@private
function CS.Barotrauma.Items.Components.Projectile.EnableProjectileCollisions() end

---@private
function CS.Barotrauma.Items.Components.Projectile.DisableProjectileCollisions() end

---@nodiscard
---@param body Barotrauma.PhysicsBody
---@return System.Boolean
function CS.Barotrauma.Items.Components.Projectile.IsAttachedTo(body) end

---@private
---@param targetBody FarseerPhysics.Dynamics.Body
---@param axis Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.StickToTarget(targetBody, axis) end

function CS.Barotrauma.Items.Components.Projectile.Unstick() end

---@protected
function CS.Barotrauma.Items.Components.Projectile.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Projectile
function CS.Barotrauma.Items.Components.Projectile.__new(item, element) end

---@class Barotrauma.Items.Components.Repairable: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field ForceDeteriorationTimer System.Single
---@field CauseDeterioration System.Boolean
---@field DeteriorationSpeed System.Single
---@field MinDeteriorationDelay System.Single
---@field MaxDeteriorationDelay System.Single
---@field MinDeteriorationCondition System.Single
---@field MinSabotageCondition System.Single
---@field SabotageDeteriorationDuration System.Single
---@field RepairThreshold System.Single
---@field MaxStressDeteriorationMultiplier System.Single
---@field StressDeteriorationThreshold System.Single
---@field StressDeteriorationIncreaseSpeed System.Single
---@field StressDeteriorationDecreaseSpeed System.Single
---@field FixDurationLowSkill System.Single
---@field FixDurationHighSkill System.Single
---@field SkillRequirementMultiplier System.Single
---@field IsTinkering System.Boolean
---@field CurrentFixer Barotrauma.Character
---@field StressDeteriorationMultiplier System.Single
---@field TinkeringStrength System.Single
---@field TinkeringPowersDevices System.Boolean
---@field IsBelowRepairThreshold System.Boolean
---@field IsBelowRepairIconThreshold System.Boolean
---@field CurrentFixerAction Barotrauma.Items.Components.Repairable.FixActions
---@field private prevLoggedFixer Barotrauma.Character
---@field private prevLoggedFixAction Barotrauma.Items.Components.Repairable.FixActions
---@field private header Barotrauma.LocalizedString
---@field private deteriorationTimer System.Single
---@field private updateDeteriorationCounter System.Int32
---@field private prevSentConditionValue System.Int32
---@field private conditionSignal System.String
---@field private wasBroken System.Boolean
---@field private wasGoodCondition System.Boolean
---@field LastActiveTime System.Single
---@field private skillRequirementMultiplier System.Single
---@field private isTinkering System.Boolean
---@field private currentRepairItem Barotrauma.Item
---@field private tinkeringDuration System.Single
---@field private tinkeringStrength System.Single
---@field private tinkeringPowersDevices System.Boolean
---@field private currentFixerAction Barotrauma.Items.Components.Repairable.FixActions
---@field private UpdateDeteriorationInterval System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Repairable
CS.Barotrauma.Items.Components.Repairable = {}

function CS.Barotrauma.Items.Components.Repairable.OnMapLoaded() end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Repairable.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Repairable.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.Repairable.OnItemLoaded() end

---@nodiscard
---@param character Barotrauma.Character
---@param bestRepairItem Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.Repairable.CheckCharacterSuccess(character, bestRepairItem) end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Repairable.GetSkillMultiplier() end

---@nodiscard
---@param character Barotrauma.Character
---@param skills System.Collections.Generic.List<Barotrauma.Skill>
---@return System.Single
function CS.Barotrauma.Items.Components.Repairable.RepairDegreeOfSuccess(character, skills) end

---@param qteSuccess System.Boolean
function CS.Barotrauma.Items.Components.Repairable.RepairBoost(qteSuccess) end

---@nodiscard
---@param character Barotrauma.Character
---@param action Barotrauma.Items.Components.Repairable.FixActions
---@return System.Boolean
function CS.Barotrauma.Items.Components.Repairable.StartRepairing(character, action) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return Barotrauma.Item
function CS.Barotrauma.Items.Components.Repairable.GetBestRepairItem(character) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Repairable.StopRepairing(character) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Repairable.UpdateBroken(deltaTime, cam) end

function CS.Barotrauma.Items.Components.Repairable.ResetDeterioration() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Repairable.Update(deltaTime, cam) end

---@private
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Repairable.UpdateDeterioration(deltaTime) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return System.Single
function CS.Barotrauma.Items.Components.Repairable.GetMaxRepairConditionMultiplier(character) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Repairable.IsTinkerable(character) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return Barotrauma.Affliction
function CS.Barotrauma.Items.Components.Repairable.GetTinkerExhaustion(character) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Repairable.CanTinker(character) end

---@param powerConsumption System.Single
---@return nil
---@return System.Single # powerConsumption
function CS.Barotrauma.Items.Components.Repairable.AdjustPowerConsumption(powerConsumption) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Repairable.ShouldDeteriorate() end

---@private
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Repairable.GetDeteriorationDelayMultiplier() end

---@private
---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Repairable.UpdateFixAnimation(character) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Repairable.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Repairable
function CS.Barotrauma.Items.Components.Repairable.__new(item, element) end

---@class Barotrauma.Items.Components.Rope: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field SnapAnimDuration System.Single
---@field ProjectilePullForce System.Single
---@field TargetPullForce System.Single
---@field SourcePullForce System.Single
---@field MaxLength System.Single
---@field MinPullDistance System.Single
---@field MaxAngle System.Single
---@field SnapOnCollision System.Boolean
---@field SnapWhenNotAimed System.Boolean
---@field SnapWhenWeaponFiredAgain System.Boolean
---@field BarrelLengthMultiplier System.Single
---@field TargetMinMass System.Single
---@field LerpForces System.Boolean
---@field IncreaseForceForEscapingTargets System.Boolean
---@field Snapped System.Boolean
---@field private source Barotrauma.ISpatialEntity
---@field private target Barotrauma.Item
---@field private launchDir Microsoft.Xna.Framework.Vector2 | nil
---@field private currentRopeLength System.Single
---@field private snapTimer System.Single
---@field private raycastTimer System.Single
---@field private isReelingIn System.Boolean
---@field private snapped System.Boolean
---@field private RayCastInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Rope
CS.Barotrauma.Items.Components.Rope = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Rope.ServerEventWrite(msg, c, extraData) end

---@private
---@param source Barotrauma.ISpatialEntity
function CS.Barotrauma.Items.Components.Rope.SetSource(source) end

---@private
function CS.Barotrauma.Items.Components.Rope.ResetSource() end

function CS.Barotrauma.Items.Components.Rope.Snap() end

---@param source Barotrauma.ISpatialEntity
---@param target Barotrauma.Item
function CS.Barotrauma.Items.Components.Rope.Attach(source, target) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Rope.Update(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Rope.UpdateBroken(deltaTime, cam) end

---@private
---@nodiscard
---@param useDrawPosition? System.Boolean
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Rope.GetSourcePos(useDrawPosition) end

---@private
---@nodiscard
---@param target Barotrauma.ISpatialEntity
---@return Barotrauma.PhysicsBody
function CS.Barotrauma.Items.Components.Rope.GetBodyToPull(target) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Rope
function CS.Barotrauma.Items.Components.Rope.__new(item, element) end

---@class Barotrauma.Items.Components.Scanner: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field private LastSentScanTimer System.Single
---@field ScanDuration System.Single
---@field ScanTimer System.Single
---@field ScanRadius System.Single
---@field AlwaysDisplayProgressBar System.Boolean
---@field private Holdable Barotrauma.Items.Components.Holdable
---@field DisplayProgressBar System.Boolean
---@field private IsScanCompleted System.Boolean
---@field private scanTimer System.Single
---@field OnScanStarted fun(obj: Barotrauma.Items.Components.Scanner)
---@field OnScanCompleted fun(obj: Barotrauma.Items.Components.Scanner)
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Scanner
CS.Barotrauma.Items.Components.Scanner = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Scanner.ServerEventWrite(msg, c, extraData) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Scanner.Update(deltaTime, cam) end

function CS.Barotrauma.Items.Components.Scanner.OnItemLoaded() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Scanner
function CS.Barotrauma.Items.Components.Scanner.__new(item, element) end

---@class Barotrauma.Items.Components.ButtonTerminal: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IClientSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IServerSerializable
---@field Signals System.String[]
---@field ActivatingItems System.String
---@field private Container Barotrauma.Items.Components.ItemContainer
---@field private ActivatingItemPrefabs System.Collections.Generic.HashSet<Barotrauma.ItemPrefab>
---@field private IsActivated System.Boolean
---@field private requiredSignalCount System.Int32
---@field private buttonSignalDefinitions System.Collections.Generic.IReadOnlyList<System.String>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ButtonTerminal
CS.Barotrauma.Items.Components.ButtonTerminal = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.ButtonTerminal.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ButtonTerminal.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.ButtonTerminal.OnItemLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ButtonTerminal.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.ButtonTerminal.LoadSignals() end

---@private
function CS.Barotrauma.Items.Components.ButtonTerminal.LoadActivatingItems() end

function CS.Barotrauma.Items.Components.ButtonTerminal.Reset() end

---@private
---@nodiscard
---@param signalIndex System.Int32
---@param sender Barotrauma.Character
---@param ignoreState? System.Boolean
---@param overrideSignal? System.String
---@return System.Boolean
function CS.Barotrauma.Items.Components.ButtonTerminal.SendSignal(signalIndex, sender, ignoreState, overrideSignal) end

---@nodiscard
---@param data Barotrauma.Networking.NetEntityEvent.IData
---@return System.Boolean
function CS.Barotrauma.Items.Components.ButtonTerminal.ValidateEventData(data) end

---@private
---@param msg Barotrauma.Networking.IWriteMessage
---@param extraData Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ButtonTerminal.Write(msg, extraData) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ButtonTerminal
function CS.Barotrauma.Items.Components.ButtonTerminal.__new(item, element) end

---@class Barotrauma.Items.Components.CircuitBox: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IClientSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IServerSerializable
---@field IsActive System.Boolean
---@field DontTransferInventoryBetweenSubs System.Boolean
---@field DisallowSellingItemsFromContainer System.Boolean
---@field ComponentContainer Barotrauma.Items.Components.ItemContainer
---@field WireContainer Barotrauma.Items.Components.ItemContainer
---@field IsFull System.Boolean
---@field Locked System.Boolean
---@field private needsServerInitialization System.Boolean
---@field Inputs System.Collections.Immutable.ImmutableArray<Barotrauma.CircuitBoxInputConnection>
---@field Outputs System.Collections.Immutable.ImmutableArray<Barotrauma.CircuitBoxOutputConnection>
---@field Components System.Collections.Generic.List<Barotrauma.CircuitBoxComponent>
---@field InputOutputNodes System.Collections.Generic.List<Barotrauma.CircuitBoxInputOutputNode>
---@field Labels System.Collections.Generic.List<Barotrauma.CircuitBoxLabelNode>
---@field Wires System.Collections.Generic.List<Barotrauma.CircuitBoxWire>
---@field containers Barotrauma.Items.Components.ItemContainer[]
---@field TemporarilyLocked System.Boolean
---@field private delayedElementToLoad Barotrauma.Option<Barotrauma.ContentXElement>
---@field UnrealiableOpcodes System.Collections.Immutable.ImmutableHashSet<Barotrauma.CircuitBoxOpcode>
---@field private ComponentContainerIndex System.Int32
---@field private WireContainerIndex System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.CircuitBox
CS.Barotrauma.Items.Components.CircuitBox = {}

function CS.Barotrauma.Items.Components.CircuitBox.MarkServerRequiredInitialization() end

---@param data Barotrauma.INetSerializableStruct
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.ServerRead(data, c) end

---@private
---@param data Barotrauma.NetCircuitBoxCursorInfo
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.RelayCursorState(data, sender) end

---@param opcode Barotrauma.CircuitBoxOpcode
---@param data Barotrauma.INetSerializableStruct
---@param targetClient Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.SendToClient(opcode, data, targetClient) end

---@param opcode Barotrauma.CircuitBoxOpcode
---@param data Barotrauma.INetSerializableStruct
---@param predicate? fun(arg: Barotrauma.Networking.Client): System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.SendToAll(opcode, data, predicate) end

---@private
---@nodiscard
---@param opcode Barotrauma.CircuitBoxOpcode
---@param data Barotrauma.INetSerializableStruct
---@return System.ValueTuple<Barotrauma.Networking.IWriteMessage, Barotrauma.Networking.DeliveryMethod>
function CS.Barotrauma.Items.Components.CircuitBox.PrepareToSend(opcode, data) end

---@param data Barotrauma.INetSerializableStruct
function CS.Barotrauma.Items.Components.CircuitBox.CreateServerEvent(data) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.CircuitBox.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.ServerEventRead(msg, c) end

function CS.Barotrauma.Items.Components.CircuitBox.CreateInitializationEvent() end

---@private
---@param message System.String
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.ThrowError(message, c) end

---@private
function CS.Barotrauma.Items.Components.CircuitBox.BroadcastSelectionStatus() end

---@nodiscard
---@overload fun(connection: Barotrauma.Items.Components.Connection): Barotrauma.Option<Barotrauma.CircuitBoxConnection>
---@param connectionName Barotrauma.Identifier
---@return Barotrauma.Option<Barotrauma.CircuitBoxConnection>
function CS.Barotrauma.Items.Components.CircuitBox.FindInputOutputConnection(connectionName) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.CircuitBox.OnInventoryChanged() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.CircuitBox.Update(deltaTime, cam) end

function CS.Barotrauma.Items.Components.CircuitBox.OnMapLoaded() end

---@private
function CS.Barotrauma.Items.Components.CircuitBox.TryInitializeNodes() end

---@param loadElement Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.CircuitBox.LoadFromXML(loadElement) end

---@param original Barotrauma.Items.Components.CircuitBox
---@param clonedContainedItems System.Collections.Generic.Dictionary<System.UInt16, Barotrauma.Item>
function CS.Barotrauma.Items.Components.CircuitBox.CloneFrom(original, clonedContainedItems) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.CircuitBox.Save(parentElement) end

---@param c Barotrauma.Character
function CS.Barotrauma.Items.Components.CircuitBox.OnDeselected(c) end

---@nodiscard
---@param one Barotrauma.CircuitBoxConnection
---@param two Barotrauma.CircuitBoxConnection
---@param onCreated fun(obj: Barotrauma.Items.Components.CircuitBox.CreatedWire)
---@param selectedWirePrefab Barotrauma.ItemPrefab
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.Connect(one, two, onCreated, selectedWirePrefab) end

---@private
---@nodiscard
---@param one Barotrauma.CircuitBoxConnection
---@param two Barotrauma.CircuitBoxConnection
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.VerifyConnection(one, two) end

---@private
---@param id System.UInt16
---@param color Microsoft.Xna.Framework.Color
---@param pos Microsoft.Xna.Framework.Vector2
---@param header Barotrauma.NetLimitedString
---@param body Barotrauma.NetLimitedString
function CS.Barotrauma.Items.Components.CircuitBox.AddLabelInternal(id, color, pos, header, body) end

---@private
---@param ids System.Collections.Generic.IReadOnlyCollection<System.UInt16>
function CS.Barotrauma.Items.Components.CircuitBox.RemoveLabelInternal(ids) end

---@private
---@param id System.UInt16
---@param pos Microsoft.Xna.Framework.Vector2
---@param size Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.ResizeLabelInternal(id, pos, size) end

---@private
---@param type Barotrauma.CircuitBoxInputOutputNode.Type
---@param overrides System.Collections.Generic.Dictionary<System.String, System.String>
function CS.Barotrauma.Items.Components.CircuitBox.RenameConnectionLabelsInternal(type, overrides) end

---@private
---@nodiscard
---@param conn Barotrauma.CircuitBoxConnection
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsExternalConnection(conn) end

---@private
---@param one Barotrauma.CircuitBoxConnection
---@param two Barotrauma.CircuitBoxConnection
---@param id System.UInt16
---@param prefab Barotrauma.ItemPrefab
function CS.Barotrauma.Items.Components.CircuitBox.CreateWireWithoutItem(one, two, id, prefab) end

---@private
---@overload fun(one: Barotrauma.CircuitBoxConnection, two: Barotrauma.CircuitBoxConnection, prefab: Barotrauma.ItemPrefab, wireId: System.UInt16, onItemSpawned: (fun(obj: Barotrauma.Item)))
---@param one Barotrauma.CircuitBoxConnection
---@param two Barotrauma.CircuitBoxConnection
---@param wireId System.UInt16
---@param it Barotrauma.Item
function CS.Barotrauma.Items.Components.CircuitBox.CreateWireWithItem(one, two, wireId, it) end

---@private
---@param id System.UInt16
---@param prefab Barotrauma.ItemPrefab
---@param backingItem Barotrauma.Option<Barotrauma.Item>
---@param one Barotrauma.CircuitBoxConnection
---@param two Barotrauma.CircuitBoxConnection
function CS.Barotrauma.Items.Components.CircuitBox.AddWireDirect(id, prefab, backingItem, one, two) end

---@private
---@param id System.UInt16
---@param color Microsoft.Xna.Framework.Color
---@param header Barotrauma.NetLimitedString
---@param body Barotrauma.NetLimitedString
function CS.Barotrauma.Items.Components.CircuitBox.RenameLabelInternal(id, color, header, body) end

---@private
---@nodiscard
---@param id System.UInt16
---@param prefab Barotrauma.ItemPrefab
---@param usedResource Barotrauma.ItemPrefab
---@param pos Microsoft.Xna.Framework.Vector2
---@param user Barotrauma.Character
---@param onItemSpawned fun(obj: Barotrauma.Item)
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.AddComponentInternal(id, prefab, usedResource, pos, user, onItemSpawned) end

---@private
---@param id System.UInt16
---@param backingItem Barotrauma.Item
---@param usedResource Barotrauma.ItemPrefab
---@param pos Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.AddComponentInternalUnsafe(id, backingItem, usedResource, pos) end

---@private
---@param characterId System.UInt16
---@param nodes System.Collections.Generic.IReadOnlyCollection<Barotrauma.CircuitBoxSelectable>
function CS.Barotrauma.Items.Components.CircuitBox.ClearSelectionFor(characterId, nodes) end

---@private
---@param characterId System.UInt16
function CS.Barotrauma.Items.Components.CircuitBox.ClearAllSelectionsInternal(characterId) end

---@private
---@param ids System.Collections.Generic.IReadOnlyCollection<System.UInt16>
---@param characterId System.UInt16
---@param overwrite System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectLabelsInternal(ids, characterId, overwrite) end

---@private
---@param ids System.Collections.Generic.IReadOnlyCollection<System.UInt16>
---@param characterId System.UInt16
---@param overwrite System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectComponentsInternal(ids, characterId, overwrite) end

---@private
---@param nodeIds System.Collections.Immutable.ImmutableDictionary<System.UInt16, Barotrauma.Option<System.UInt16>>
---@param wireIds System.Collections.Immutable.ImmutableDictionary<System.UInt16, Barotrauma.Option<System.UInt16>>
---@param inputOutputs System.Collections.Immutable.ImmutableDictionary<Barotrauma.CircuitBoxInputOutputNode.Type, Barotrauma.Option<System.UInt16>>
---@param labels System.Collections.Immutable.ImmutableDictionary<System.UInt16, Barotrauma.Option<System.UInt16>>
function CS.Barotrauma.Items.Components.CircuitBox.UpdateSelections(nodeIds, wireIds, inputOutputs, labels) end

---@private
---@param ids System.Collections.Generic.IReadOnlyCollection<System.UInt16>
---@param characterId System.UInt16
---@param overwrite System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectWiresInternal(ids, characterId, overwrite) end

---@private
---@param io System.Collections.Generic.IReadOnlyCollection<Barotrauma.CircuitBoxInputOutputNode.Type>
---@param characterId System.UInt16
---@param overwrite System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectInputOutputInternal(io, characterId, overwrite) end

---@private
---@param ids System.Collections.Generic.IReadOnlyCollection<System.UInt16>
function CS.Barotrauma.Items.Components.CircuitBox.RemoveComponentInternal(ids) end

---@private
---@param ids System.Collections.Generic.IReadOnlyCollection<System.UInt16>
function CS.Barotrauma.Items.Components.CircuitBox.RemoveWireInternal(ids) end

---@param wireItem Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.CircuitBox.RemoveWire(wireItem) end

---@private
---@param wire Barotrauma.CircuitBoxWire
function CS.Barotrauma.Items.Components.CircuitBox.RemoveWireCollectionUnsafe(wire) end

---@private
---@param ids System.Collections.Generic.IReadOnlyCollection<System.UInt16>
---@param ios System.Collections.Generic.IReadOnlyCollection<Barotrauma.CircuitBoxInputOutputNode.Type>
---@param labels System.Collections.Generic.IReadOnlyCollection<System.UInt16>
---@param moveAmount Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.MoveNodesInternal(ids, ios, labels, moveAmount) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.Select(character) end

function CS.Barotrauma.Items.Components.CircuitBox.OnViewUpdateProjSpecific() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.CircuitBox.ReceiveSignal(signal, connection) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsRoundRunning() end

---@nodiscard
---@param itemId System.UInt16
---@param componentIndex System.Byte
---@return Barotrauma.Option<Barotrauma.Items.Components.CircuitBox>
function CS.Barotrauma.Items.Components.CircuitBox.FindCircuitBox(itemId, componentIndex) end

---@private
---@nodiscard
---@param index System.Int32
---@return Barotrauma.Items.Components.ItemContainer
function CS.Barotrauma.Items.Components.CircuitBox.GetContainerOrNull(index) end

---@param ids System.Collections.Generic.IReadOnlyCollection<System.UInt16>
---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.CircuitBox.CreateRefundItemsForUsedResources(ids, character) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.Item>
function CS.Barotrauma.Items.Components.CircuitBox.GetSortedCircuitBoxItemsFromPlayer(character) end

---@nodiscard
---@param item Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.CanItemBeAccessed(item) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsLocked() end

---@nodiscard
---@overload fun(prefab: Barotrauma.ItemPrefab, playerItems: System.Collections.Immutable.ImmutableArray<Barotrauma.Item>): Barotrauma.Option<Barotrauma.Item>
---@param prefab Barotrauma.ItemPrefab
---@param character Barotrauma.Character
---@return Barotrauma.Option<Barotrauma.Item>
function CS.Barotrauma.Items.Components.CircuitBox.GetApplicableResourcePlayerHas(prefab, character) end

---@param prefab Barotrauma.ItemPrefab
---@param user Barotrauma.Character
---@param container Barotrauma.Items.Components.ItemContainer
---@param onSpawned fun(obj: Barotrauma.Item)
function CS.Barotrauma.Items.Components.CircuitBox.SpawnItem(prefab, user, container, onSpawned) end

---@param item Barotrauma.Item
function CS.Barotrauma.Items.Components.CircuitBox.RemoveItem(item) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsInGame() end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsCircuitBoxSelected(character) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.CircuitBox
function CS.Barotrauma.Items.Components.CircuitBox.__new(item, element) end

---@class Barotrauma.Items.Components.ConnectionPanel: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field AlwaysAllowRewiring System.Boolean
---@field Locked System.Boolean
---@field TemporarilyLocked System.Boolean
---@field IsActive System.Boolean
---@field User Barotrauma.Character
---@field Connections System.Collections.Generic.List<Barotrauma.Items.Components.Connection>
---@field private user Barotrauma.Character
---@field DisconnectedWires System.Collections.Generic.HashSet<Barotrauma.Items.Components.Wire>
---@field private disconnectedWireIds System.Collections.Generic.List<System.UInt16>
---@field private temporarilyLocked System.Boolean
---@field TemporarilyLockedInNonPlayerOutpost System.Boolean
---@field private linksInitialized System.Boolean
---@field private MaxConnectionCount System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ConnectionPanel
CS.Barotrauma.Items.Components.ConnectionPanel = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.ConnectionPanel.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ConnectionPanel.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.ConnectionPanel.OnMapLoaded() end

function CS.Barotrauma.Items.Components.ConnectionPanel.InitializeLinks() end

function CS.Barotrauma.Items.Components.ConnectionPanel.OnItemLoaded() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.Wire>
function CS.Barotrauma.Items.Components.ConnectionPanel.GetAllWires() end

---@param amount Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.ConnectionPanel.MoveConnectedWires(amount) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ConnectionPanel.Update(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ConnectionPanel.UpdateBroken(deltaTime, cam) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.CanRewire() end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.Select(picker) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.Use(deltaTime, character) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.CheckCharacterSuccess(character) end

---@param element Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.Load(element, usePrefabValues, idRemap, isItemSwap) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.ConnectionPanel.Save(parentElement) end

---@protected
function CS.Barotrauma.Items.Components.ConnectionPanel.ShallowRemoveComponentSpecific() end

---@protected
function CS.Barotrauma.Items.Components.ConnectionPanel.RemoveComponentSpecific() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ConnectionPanel.ReceiveSignal(signal, connection) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ConnectionPanel.ClientEventWrite(msg, extraData) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ConnectionPanel
function CS.Barotrauma.Items.Components.ConnectionPanel.__new(item, element) end

---@class Barotrauma.Items.Components.ConnectionSelectorComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field SelectedConnection System.Int32
---@field WrapAround System.Boolean
---@field SkipEmptyConnections System.Boolean
---@field protected InputNameSetConnection System.String
---@field protected InputNameMoveInput System.String
---@field private sendStateCoroutine Barotrauma.CoroutineHandle
---@field private lastSentConnectionIndex System.Int32
---@field private sendStateTimer System.Single
---@field protected selectedConnectionIndex System.Int32
---@field protected selectedConnectionIndexStr System.String
---@field protected selectedConnectionName System.String
---@field private connectionCount System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ConnectionSelectorComponent
CS.Barotrauma.Items.Components.ConnectionSelectorComponent = {}

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.SendStateAfterDelay() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.ServerEventWrite(msg, c, extraData) end

---@private
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.OnStateChanged() end

---@protected
---@nodiscard
---@param connectionIndex System.Int32
---@return System.String
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.GetConnectionName(connectionIndex) end

---@protected
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.Connection>
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.GetConnections() end

function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.OnItemLoaded() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ConnectionSelectorComponent
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.__new(item, element) end

---@class Barotrauma.Items.Components.CustomInterface: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IClientSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IServerSerializable
---@field Labels System.String
---@field Signals System.String
---@field ElementStates System.String
---@field ShowInsufficientPowerWarning System.Boolean
---@field IsEnabled System.Boolean
---@field GetKeyBinds System.Collections.Generic.IEnumerable<Barotrauma.InputType>
---@field private labels System.String[]
---@field private signals System.String[]
---@field private elementStates System.Boolean[]
---@field private customInterfaceElementList System.Collections.Generic.List<Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.CustomInterface
CS.Barotrauma.Items.Components.CustomInterface = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CustomInterface.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.CustomInterface.ServerEventWrite(msg, c, extraData) end

---@private
---@param newLabels System.String[]
function CS.Barotrauma.Items.Components.CustomInterface.UpdateLabels(newLabels) end

---@private
---@param newSignals System.String[]
function CS.Barotrauma.Items.Components.CustomInterface.UpdateSignals(newSignals) end

---@private
---@param element Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
function CS.Barotrauma.Items.Components.CustomInterface.SetPropertyValueToSignal(element) end

---@private
---@param element Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
function CS.Barotrauma.Items.Components.CustomInterface.SetSignalToPropertyValue(element) end

function CS.Barotrauma.Items.Components.CustomInterface.OnItemLoaded() end

---@private
---@param btnElement Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param user Barotrauma.Character
function CS.Barotrauma.Items.Components.CustomInterface.ButtonClicked(btnElement, user) end

---@private
---@param tickBoxElement Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param state System.Boolean
function CS.Barotrauma.Items.Components.CustomInterface.TickBoxToggled(tickBoxElement, state) end

---@private
---@param textElement Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param text System.String
function CS.Barotrauma.Items.Components.CustomInterface.TextChanged(textElement, text) end

---@private
---@overload fun(numberInputElement: Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement, value: System.Single)
---@param numberInputElement Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param value System.Int32
function CS.Barotrauma.Items.Components.CustomInterface.ValueChanged(numberInputElement, value) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.CustomInterface.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.CustomInterface.ReceiveSignal(signal, connection) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.CustomInterface.UpdateBroken(deltaTime, cam) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.CustomInterface.Save(parentElement) end

---@private
---@nodiscard
---@param s System.String
---@return System.Boolean
---@return System.Single # f
function CS.Barotrauma.Items.Components.CustomInterface.TryParseFloatInvariantCulture(s) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.CustomInterface
function CS.Barotrauma.Items.Components.CustomInterface.__new(item, element) end

---@class Barotrauma.Items.Components.MemoryComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field MaxValueLength System.Int32
---@field Value System.String
---@field Writeable System.Boolean
---@field private sendStateCoroutine Barotrauma.CoroutineHandle
---@field private lastSentValue System.String
---@field private sendStateTimer System.Single
---@field private maxValueLength System.Int32
---@field private value System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.MemoryComponent
CS.Barotrauma.Items.Components.MemoryComponent = {}

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Items.Components.MemoryComponent.SendStateAfterDelay() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.MemoryComponent.ServerEventWrite(msg, c, extraData) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.MemoryComponent.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.MemoryComponent.OnStateChanged() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.MemoryComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.MemoryComponent
function CS.Barotrauma.Items.Components.MemoryComponent.__new(item, element) end

---@class Barotrauma.Items.Components.Terminal: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IClientSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IServerSerializable
---@field DisplayedWelcomeMessage Barotrauma.LocalizedString
---@field WelcomeMessage System.String
---@field ShowMessage System.String
---@field UseMonospaceFont System.Boolean
---@field AutoHideScrollbar System.Boolean
---@field WelcomeMessageDisplayed System.Boolean
---@field TextColor Microsoft.Xna.Framework.Color
---@field LineStartSymbol System.String
---@field Readonly System.Boolean
---@field AutoScrollToBottom System.Boolean
---@field private OutputValue System.String
---@field private messageHistory System.Collections.Generic.List<Barotrauma.Items.Components.TerminalMessage>
---@field private welcomeMessage System.String
---@field private textColor Microsoft.Xna.Framework.Color
---@field private _readonly System.Boolean
---@field private prevColorSignal System.String
---@field private MaxMessageLength System.Int32
---@field private MaxMessages System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Terminal
CS.Barotrauma.Items.Components.Terminal = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Terminal.ServerEventRead(msg, c) end

function CS.Barotrauma.Items.Components.Terminal.SyncHistory() end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Terminal.OnLoadCharacterInventory(character) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Terminal.ServerEventWrite(msg, c, extraData) end

---@private
---@param input System.String
---@param addToHistory System.Boolean
---@param color Microsoft.Xna.Framework.Color
---@param isWelcomeMessage System.Boolean
function CS.Barotrauma.Items.Components.Terminal.ShowOnDisplay(input, addToHistory, color, isWelcomeMessage) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Terminal.ReceiveSignal(signal, connection) end

function CS.Barotrauma.Items.Components.Terminal.OnItemLoaded() end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Terminal.Save(parentElement) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Terminal.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Terminal
function CS.Barotrauma.Items.Components.Terminal.__new(item, element) end

---@class Barotrauma.Items.Components.WifiComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field TeamID Barotrauma.CharacterTeamType
---@field Range System.Single
---@field Channel System.Int32
---@field AllowCrossTeamCommunication System.Boolean
---@field LinkToChat System.Boolean
---@field MinChatMessageInterval System.Single
---@field DiscardDuplicateChatMessages System.Boolean
---@field JamTimer System.Single
---@field private networkReceivedChannelMemory System.Int32[]
---@field private range System.Single
---@field private channel System.Int32
---@field private chatMsgCooldown System.Single
---@field private prevSignal System.String
---@field private channelMemory System.Int32[]
---@field private signalInConnection Barotrauma.Items.Components.Connection
---@field private signalOutConnection Barotrauma.Items.Components.Connection
---@field private jamTimer System.Single
---@field private list System.Collections.Generic.List<Barotrauma.Items.Components.WifiComponent>
---@field private ChannelMemorySize System.Int32
---@field private MinChannel System.Int32
---@field private MaxChannel System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.WifiComponent
CS.Barotrauma.Items.Components.WifiComponent = {}

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.WifiComponent.OnLoadCharacterInventory(character) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.WifiComponent.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.WifiComponent.ServerEventRead(msg, c) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.WifiComponent.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.WifiComponent.OnItemLoaded() end

---@nodiscard
---@overload fun(sender: Barotrauma.Items.Components.WifiComponent): System.Boolean
---@param ignoreJamming? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.WifiComponent.CanTransmit(ignoreJamming) end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.WifiComponent>
function CS.Barotrauma.Items.Components.WifiComponent.GetReceiversInRange() end

---@nodiscard
---@param sender Barotrauma.Items.Components.WifiComponent
---@return System.Boolean
function CS.Barotrauma.Items.Components.WifiComponent.CanReceive(sender) end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.WifiComponent>
function CS.Barotrauma.Items.Components.WifiComponent.GetTransmittersInRange() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.WifiComponent.Update(deltaTime, cam) end

---@nodiscard
---@param index System.Int32
---@return System.Int32
function CS.Barotrauma.Items.Components.WifiComponent.GetChannelMemory(index) end

---@param index System.Int32
---@param value System.Int32
function CS.Barotrauma.Items.Components.WifiComponent.SetChannelMemory(index, value) end

---@param signal Barotrauma.Items.Components.Signal
---@param sentFromChat System.Boolean
function CS.Barotrauma.Items.Components.WifiComponent.TransmitSignal(signal, sentFromChat) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.WifiComponent.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.WifiComponent.RemoveComponentSpecific() end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.WifiComponent.Save(parentElement) end

---@protected
---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Items.Components.WifiComponent.SharedEventWrite(msg) end

---@protected
---@param msg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Items.Components.WifiComponent.SharedEventRead(msg) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.WifiComponent
function CS.Barotrauma.Items.Components.WifiComponent.__new(item, element) end

---@class Barotrauma.Items.Components.Wire: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Items.Components.IDrawableComponent, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field MinNodePosition Microsoft.Xna.Framework.Vector2
---@field MaxNodePosition Microsoft.Xna.Framework.Vector2
---@field Locked System.Boolean
---@field Connections Barotrauma.Items.Components.Connection[]
---@field Length System.Single
---@field Width System.Single
---@field MaxLength System.Single
---@field HiddenInGame System.Boolean
---@field NoAutoLock System.Boolean
---@field UseSpriteDepth System.Boolean
---@field DropOnConnect System.Boolean
---@field private shouldClearConnections System.Boolean
---@field private nodes System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2>
---@field private sections System.Collections.Generic.List<Barotrauma.Items.Components.Wire.WireSection>
---@field private connections Barotrauma.Items.Components.Connection[]
---@field private canPlaceNode System.Boolean
---@field private newNodePos Microsoft.Xna.Framework.Vector2
---@field private currLength System.Single
---@field Hidden System.Boolean
---@field private editNodeDelay System.Single
---@field private locked System.Boolean
---@field private MaxAttachDistance System.Single
---@field private MinNodeDistance System.Single
---@field private MaxNodeCount System.Int32
---@field private MaxNodesPerNetworkEvent System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Wire
CS.Barotrauma.Items.Components.Wire = {}

function CS.Barotrauma.Items.Components.Wire.CreateNetworkEvent() end

---@nodiscard
---@param data Barotrauma.Networking.NetEntityEvent.IData
---@return System.Boolean
function CS.Barotrauma.Items.Components.Wire.ValidateEventData(data) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Wire.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Wire.ServerEventRead(msg, c) end

---@nodiscard
---@param connection Barotrauma.Items.Components.Connection
---@return Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Wire.OtherConnection(connection) end

---@nodiscard
---@param item Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.Wire.IsConnectedTo(item) end

---@overload fun(connection: Barotrauma.Items.Components.Connection)
---@param item Barotrauma.Item
function CS.Barotrauma.Items.Components.Wire.RemoveConnection(item) end

---@nodiscard
---@param newConnection Barotrauma.Items.Components.Connection
---@param addNode? System.Boolean
---@param sendNetworkEvent? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.Wire.TryConnect(newConnection, addNode, sendNetworkEvent) end

---@nodiscard
---@param newConnection Barotrauma.Items.Components.Connection
---@param connectionIndex System.Int32
---@param addNode? System.Boolean
---@param sendNetworkEvent? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.Wire.Connect(newConnection, connectionIndex, addNode, sendNetworkEvent) end

---@private
---@param newConnection Barotrauma.Items.Components.Connection
---@param selectedIndex System.Int32
function CS.Barotrauma.Items.Components.Wire.AddNode(newConnection, selectedIndex) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Wire.Equip(character) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Wire.Unequip(character) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.Wire.Drop(dropper, setTransform) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Wire.Update(deltaTime, cam) end

---@private
---@nodiscard
---@param user Barotrauma.Character
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.GetAttachPosition(user) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Wire.Use(deltaTime, character) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Wire.SecondaryUse(deltaTime, character) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Wire.Pick(picker) end

---@nodiscard
---@return System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.Items.Components.Wire.GetNodes() end

---@param nodes System.Collections.Generic.IEnumerable<Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.Items.Components.Wire.SetNodes(nodes) end

---@param index System.Int32
---@param amount Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.MoveNode(index, amount) end

---@param amount Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.MoveNodes(amount) end

function CS.Barotrauma.Items.Components.Wire.UpdateSections() end

---@private
function CS.Barotrauma.Items.Components.Wire.CalculateExtents() end

---@param user? Barotrauma.Character
function CS.Barotrauma.Items.Components.Wire.ClearConnections(user) end

---@private
---@nodiscard
---@param position Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.RoundNode(position) end

function CS.Barotrauma.Items.Components.Wire.SetConnectedDirty() end

---@private
function CS.Barotrauma.Items.Components.Wire.CleanNodes() end

function CS.Barotrauma.Items.Components.Wire.FixNodeEnds() end

---@private
---@nodiscard
---@param pos Microsoft.Xna.Framework.Vector2
---@param maxDist System.Single
---@return System.Int32
---@return System.Single # closestDist
function CS.Barotrauma.Items.Components.Wire.GetClosestNodeIndex(pos, maxDist) end

---@private
---@nodiscard
---@param mousePos Microsoft.Xna.Framework.Vector2
---@param maxDist System.Single
---@return System.Int32
---@return System.Single # closestDist
function CS.Barotrauma.Items.Components.Wire.GetClosestSectionIndex(mousePos, maxDist) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Wire.FlipX(relativeToSub) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Wire.FlipY(relativeToSub) end

---@nodiscard
---@param element System.Xml.Linq.XElement
---@return System.Collections.Generic.IEnumerable<Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.Items.Components.Wire.ExtractNodes(element) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Wire.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Wire.Save(parentElement) end

---@protected
function CS.Barotrauma.Items.Components.Wire.ShallowRemoveComponentSpecific() end

---@protected
function CS.Barotrauma.Items.Components.Wire.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Wire.__new(item, element) end

---@class Barotrauma.Items.Components.TriggerComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field Force System.Single
---@field DirectionalForce Microsoft.Xna.Framework.Vector2
---@field RelativeDirectionalForce System.Boolean
---@field VerticalForce System.Boolean
---@field HorizontalForce System.Boolean
---@field DistanceBasedForce System.Boolean
---@field ForceFluctuation System.Boolean
---@field MaxVelocity System.Single
---@field ForceFluctuationStrength System.Single
---@field ForceFluctuationFrequency System.Single
---@field ForceFluctuationInterval System.Single
---@field PhysicsBody Barotrauma.PhysicsBody
---@field Radius System.Single
---@field Width System.Single
---@field Height System.Single
---@field BodyOffset Microsoft.Xna.Framework.Vector2
---@field private RadiusInDisplayUnits System.Single
---@field private TriggeredOnce System.Boolean
---@field private CurrentForceFluctuation System.Single
---@field TriggerActive System.Boolean
---@field private ForceFluctuationTimer System.Single
---@field private TimeInLevel System.Single
---@field ApplyEffectsToCharactersInsideSub System.Boolean
---@field MoveOutsideSub System.Boolean
---@field IsActive System.Boolean
---@field private radius System.Single
---@field private width System.Single
---@field private height System.Single
---@field private currentRadius System.Single
---@field private currentWidth System.Single
---@field private currentHeight System.Single
---@field private bodyOffset Microsoft.Xna.Framework.Vector2
---@field private triggeredBy Barotrauma.LevelTrigger.TriggererType
---@field private triggerSpeciesOrGroup Barotrauma.Identifier
---@field private conditionals Barotrauma.PropertyConditional.LogicalComparison
---@field private triggerers System.Collections.Generic.HashSet<Barotrauma.Entity>
---@field private triggerOnce System.Boolean
---@field private statusEffectTargets System.Collections.Generic.List<Barotrauma.ISerializableEntity>
---@field private statusEffects System.Collections.Generic.List<Barotrauma.StatusEffect>
---@field private attacks System.Collections.Generic.List<Barotrauma.Attack>
---@field private forceFluctuationStrength System.Single
---@field private forceFluctuationFrequency System.Single
---@field private forceFluctuationInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.TriggerComponent
CS.Barotrauma.Items.Components.TriggerComponent = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.TriggerComponent.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.TriggerComponent.OnItemLoaded() end

---@private
function CS.Barotrauma.Items.Components.TriggerComponent.RefreshPhysicsBodySize() end

---@param ignoreContacts? System.Boolean
function CS.Barotrauma.Items.Components.TriggerComponent.SetPhysicsBodyPosition(ignoreContacts) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.TriggerComponent.FlipX(relativeToSub) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.TriggerComponent.FlipY(relativeToSub) end

function CS.Barotrauma.Items.Components.TriggerComponent.OnMapLoaded() end

---@private
---@nodiscard
---@param sender FarseerPhysics.Dynamics.Fixture
---@param other FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
function CS.Barotrauma.Items.Components.TriggerComponent.OnCollision(sender, other, contact) end

---@private
---@param sender FarseerPhysics.Dynamics.Fixture
---@param other FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
function CS.Barotrauma.Items.Components.TriggerComponent.OnSeparation(sender, other, contact) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.TriggerComponent.Update(deltaTime, cam) end

---@private
---@param body Barotrauma.PhysicsBody
---@param multiplier? System.Single
function CS.Barotrauma.Items.Components.TriggerComponent.ApplyForce(body, multiplier) end

---@param amount Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? System.Boolean
function CS.Barotrauma.Items.Components.TriggerComponent.Move(amount, ignoreContacts) end

---@protected
function CS.Barotrauma.Items.Components.TriggerComponent.RemoveComponentSpecific() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.TriggerComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.TriggerComponent
function CS.Barotrauma.Items.Components.TriggerComponent.__new(item, element) end

---@class Barotrauma.Items.Components.ElectricalDischarger: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field List System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.ElectricalDischarger>
---@field IsActive System.Boolean
---@field Range System.Single
---@field RangeMultiplierInWalls System.Single
---@field RaycastRange System.Single
---@field DischargeDuration System.Single
---@field Reload System.Single
---@field MainArcVariance System.Single
---@field ChildArcVariance System.Single
---@field ChildArcVarianceAcrossStructures System.Single
---@field OutdoorsOnly System.Boolean
---@field IgnoreUser System.Boolean
---@field Nodes System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.ElectricalDischarger.Node>
---@field Attack Barotrauma.Attack
---@field private CurrentRange System.Single
---@field private CurrentRaycastRange System.Single
---@field private CurrentRangeMultiplierInWalls System.Single
---@field private CurrentDischargeDuration System.Single
---@field private CurrentMainArcVariance System.Single
---@field private CurrentChildArcVariance System.Single
---@field private nodes System.Collections.Generic.List<Barotrauma.Items.Components.ElectricalDischarger.Node>
---@field private originalAttack Barotrauma.Attack
---@field private charactersInRange System.Collections.Generic.List<System.ValueTuple<Barotrauma.Character, Barotrauma.Items.Components.ElectricalDischarger.Node>>
---@field private charging System.Boolean
---@field private timer System.Single
---@field private user Barotrauma.Character
---@field private reloadTimer System.Single
---@field private dischargeAmmo Barotrauma.Items.Components.TurretAmmo
---@field private list System.Collections.Generic.List<Barotrauma.Items.Components.ElectricalDischarger>
---@field private MaxNodes System.Int32
---@field private MaxNodeDistance System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ElectricalDischarger
CS.Barotrauma.Items.Components.ElectricalDischarger = {}

---@private
---@nodiscard
---@return Barotrauma.Items.Components.TurretAmmo
function CS.Barotrauma.Items.Components.ElectricalDischarger.GetTurretAmmo() end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ElectricalDischarger.Use(deltaTime, character) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ElectricalDischarger.Update(deltaTime, cam) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.ElectricalDischarger.CheckPower() end

---@private
function CS.Barotrauma.Items.Components.ElectricalDischarger.TakePower() end

---@nodiscard
---@param conn? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.ElectricalDischarger.GetCurrentPowerConsumption(conn) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ElectricalDischarger.UpdateBroken(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.ElectricalDischarger.Discharge() end

---@param worldPosition Microsoft.Xna.Framework.Vector2
---@param range System.Single
function CS.Barotrauma.Items.Components.ElectricalDischarger.FindNodes(worldPosition, range) end

---@private
---@param entitiesInRange System.Collections.Generic.List<Barotrauma.Entity>
---@param currPos Microsoft.Xna.Framework.Vector2
---@param parentNodeIndex System.Int32
---@param currentRange System.Single
function CS.Barotrauma.Items.Components.ElectricalDischarger.FindNodes(entitiesInRange, currPos, parentNodeIndex, currentRange) end

---@private
---@nodiscard
---@param worldPosition Microsoft.Xna.Framework.Vector2
---@return System.Int32
---@return System.Single # closestNodeDist
function CS.Barotrauma.Items.Components.ElectricalDischarger.FindClosestNode(worldPosition) end

---@private
---@param currPos Microsoft.Xna.Framework.Vector2
---@param targetPos Microsoft.Xna.Framework.Vector2
---@param variance System.Single
---@param parentNodeIndex System.Int32
---@return nil
---@return System.Int32 # parentNodeIndex
function CS.Barotrauma.Items.Components.ElectricalDischarger.AddNodesBetweenPoints(currPos, targetPos, variance, parentNodeIndex) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ElectricalDischarger.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.ElectricalDischarger.RemoveComponentSpecific() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ElectricalDischarger.ServerEventWrite(msg, c, extraData) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ElectricalDischarger
function CS.Barotrauma.Items.Components.ElectricalDischarger.__new(item, element) end

---@class Barotrauma.Items.Components.EntitySpawnerComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Items.Components.IDrawableComponent
---@field ItemIdentifier System.String
---@field SpeciesName System.String
---@field OnlySpawnWhenCrewInRange System.Boolean
---@field CrewAreaShape Barotrauma.Items.Components.EntitySpawnerComponent.AreaShape
---@field CrewAreaBounds Microsoft.Xna.Framework.Vector2
---@field CrewAreaRadius System.Single
---@field CrewAreaOffset Microsoft.Xna.Framework.Vector2
---@field SpawnAreaShape Barotrauma.Items.Components.EntitySpawnerComponent.AreaShape
---@field SpawnAreaBounds Microsoft.Xna.Framework.Vector2
---@field SpawnAreaRadius System.Single
---@field SpawnAreaOffset Microsoft.Xna.Framework.Vector2
---@field SpawnTimerRange Microsoft.Xna.Framework.Vector2
---@field SpawnAmountRange Microsoft.Xna.Framework.Vector2
---@field MaximumAmount System.Int32
---@field MaximumAmountInArea System.Int32
---@field MaximumAmountRangePadding System.Single
---@field CanSpawn System.Boolean
---@field PreloadCharacter System.Boolean
---@field AffectedByPvPSpawnMonstersSetting System.Boolean
---@field private DisabledByByPvPSpawnMonstersSetting System.Boolean
---@field private spawnTimer System.Single
---@field private spawnTimerGoal System.Single | nil
---@field private spawnedAmount System.Int32
---@field private preloadedCharacter Barotrauma.Character
---@field private preloadInitiated System.Boolean
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.EntitySpawnerComponent
CS.Barotrauma.Items.Components.EntitySpawnerComponent = {}

function CS.Barotrauma.Items.Components.EntitySpawnerComponent.OnItemLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.ReceiveSignal(signal, connection) end

---@private
---@nodiscard
---@param size Microsoft.Xna.Framework.Vector2
---@param offset Microsoft.Xna.Framework.Vector2
---@param draw System.Boolean
---@return Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.GetAreaRectangle(size, offset, draw) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.CanSpawnMore() end

---@private
---@nodiscard
---@param worldPos Microsoft.Xna.Framework.Vector2
---@param crewArea? System.Boolean
---@param rangePad? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.IsInRange(worldPos, crewArea, rangePad) end

function CS.Barotrauma.Items.Components.EntitySpawnerComponent.Spawn() end

---@private
---@param pos Microsoft.Xna.Framework.Vector2
---@param onSpawn? fun(obj: Barotrauma.Character)
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.SpawnCharacter(pos, onSpawn) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.EntitySpawnerComponent
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.__new(item, element) end

---@class Barotrauma.Items.Components.ProducedItem: System.Object
---@field Probability System.Single
---@field ProbabilityAtMinCondition System.Single
---@field ProbabilityAtMaxCondition System.Single
---@field FertilizerConsumedPerFruiting System.Single
---@field StatusEffects System.Collections.Generic.List<Barotrauma.StatusEffect>
---@field Producer Barotrauma.Item
---@field Prefab Barotrauma.ItemPrefab
---@overload fun(producer: Barotrauma.Item, prefab: Barotrauma.ItemPrefab): Barotrauma.Items.Components.ProducedItem
---@overload fun(producer: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ProducedItem
CS.Barotrauma.Items.Components.ProducedItem = {}

---@private
---@param element Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ProducedItem.LoadSubElements(element) end

---@overload fun(producer: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ProducedItem
---@param producer Barotrauma.Item
---@param prefab Barotrauma.ItemPrefab
---@return Barotrauma.Items.Components.ProducedItem
function CS.Barotrauma.Items.Components.ProducedItem.__new(producer, prefab) end

---@enum Barotrauma.Items.Components.VineTileType
CS.Barotrauma.Items.Components.VineTileType = {
    Stem = 0,
    StumpTop = 1,
    StumpLeft = 2,
    TurnTopLeft = 3,
    StumpBottom = 4,
    VerticalLine = 5,
    HorizontalLane = 5,
    TurnBottomLeft = 6,
    TSectionLeft = 7,
    StumpRight = 8,
    TurnTopRight = 9,
    VerticalLane = 10,
    HorizontalLine = 10,
    TSectionTop = 11,
    TurnBottomRight = 12,
    TSectionRight = 13,
    TSectionBottom = 14,
    CrossJunction = 15,
}

---@enum Barotrauma.Items.Components.TileSide
CS.Barotrauma.Items.Components.TileSide = {
    None = 0,
    Top = 1,
    Left = 2,
    Bottom = 4,
    Right = 8,
}

---@class Barotrauma.Items.Components.FoliageConfig: System.ValueType
---@field Variant System.Int32
---@field Rotation System.Single
---@field Scale System.Single
---@field RotationRad System.Single
---@field EmptyConfig Barotrauma.Items.Components.FoliageConfig
---@overload fun(Variant: System.Int32, Rotation: System.Single, Scale: System.Single): Barotrauma.Items.Components.FoliageConfig
CS.Barotrauma.Items.Components.FoliageConfig = {}

---@param rotationMin System.Single
---@param rotationMax System.Single
---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Items.Components.FoliageConfig.WriteFoliageConfig(rotationMin, rotationMax, msg) end

---@nodiscard
---@param rotationMin System.Single
---@param rotationMax System.Single
---@param msg Barotrauma.Networking.IReadMessage
---@return Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.FoliageConfig.ReadFoliageConfig(rotationMin, rotationMax, msg) end

---@nodiscard
---@param element System.Xml.Linq.XElement
---@return Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.FoliageConfig.FromXML(element) end

---@nodiscard
---@param name System.String
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.FoliageConfig.ToXML(name) end

---@nodiscard
---@param maxVariants System.Int32
---@param minScale System.Single
---@param maxScale System.Single
---@param random? System.Random
---@param minRotation? System.Single
---@param maxRotation? System.Single
---@return Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.FoliageConfig.CreateRandomConfig(maxVariants, minScale, maxScale, random, minRotation, maxRotation) end

---@param Variant System.Int32
---@param Rotation System.Single
---@param Scale System.Single
---@return Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.FoliageConfig.__new(Variant, Rotation, Scale) end

---@class Barotrauma.Items.Components.LegacyFoliageConfig: System.ValueType
---@field Variant System.Int32
---@field Rotation System.Single
---@field Scale System.Single
---@field EmptyConfig Barotrauma.Items.Components.LegacyFoliageConfig
---@field EmptyConfigValue System.Int32
CS.Barotrauma.Items.Components.LegacyFoliageConfig = {}

---@nodiscard
---@return Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.LegacyFoliageConfig.ToNewFormat() end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Items.Components.LegacyFoliageConfig.Serialize() end

---@nodiscard
---@param value System.Int32
---@return Barotrauma.Items.Components.LegacyFoliageConfig
function CS.Barotrauma.Items.Components.LegacyFoliageConfig.Deserialize(value) end

---@class Barotrauma.Items.Components.VineTile: System.Object
---@field GrowthStep System.Single
---@field Sides Barotrauma.Items.Components.TileSide
---@field BlockedSides Barotrauma.Items.Components.TileSide
---@field FlowerConfig Barotrauma.Items.Components.FoliageConfig
---@field LeafConfig Barotrauma.Items.Components.FoliageConfig
---@field FailedGrowthAttempts System.Int32
---@field Rect Microsoft.Xna.Framework.Rectangle
---@field Position Microsoft.Xna.Framework.Vector2
---@field private diameter System.Single
---@field offset Microsoft.Xna.Framework.Vector2
---@field Type Barotrauma.Items.Components.VineTileType
---@field AdjacentPositions System.Collections.Generic.Dictionary<Barotrauma.Items.Components.TileSide, Microsoft.Xna.Framework.Vector2>
---@field VineStep System.Single
---@field FlowerStep System.Single
---@field private growthStep System.Single
---@field HealthColor Microsoft.Xna.Framework.Color
---@field DecayDelay System.Single
---@field private Parent Barotrauma.Items.Components.Growable
---@field Size System.Int32
---@field VineGrownFloweringStarted System.Single
---@field FullyGrownWithFlowers System.Single
---@overload fun(parent: Barotrauma.Items.Components.Growable, position: Microsoft.Xna.Framework.Vector2, type: Barotrauma.Items.Components.VineTileType, flowerConfig?: Barotrauma.Items.Components.FoliageConfig | nil, leafConfig?: Barotrauma.Items.Components.FoliageConfig | nil, rect?: Microsoft.Xna.Framework.Rectangle | nil): Barotrauma.Items.Components.VineTile
CS.Barotrauma.Items.Components.VineTile = {}

---@param deltaTime System.Single
---@param growthInterval System.Single
function CS.Barotrauma.Items.Components.VineTile.UpdateScale(deltaTime, growthInterval) end

---@nodiscard
---@param planter Barotrauma.Items.Components.Planter
---@param slotOffset Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.VineTile.GetWorldPosition(planter, slotOffset) end

function CS.Barotrauma.Items.Components.VineTile.UpdateType() end

---@nodiscard
---@param random? System.Random
---@return Barotrauma.Items.Components.TileSide
function CS.Barotrauma.Items.Components.VineTile.GetRandomFreeSide(random) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.VineTile.CanGrowMore() end

---@nodiscard
---@param side Barotrauma.Items.Components.TileSide
---@return System.Boolean
function CS.Barotrauma.Items.Components.VineTile.IsSideBlocked(side) end

---@nodiscard
---@overload fun(pos: Microsoft.Xna.Framework.Vector2, growable: Barotrauma.Items.Components.Growable): Microsoft.Xna.Framework.Rectangle
---@param pos Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Items.Components.VineTile.CreatePlantRect(pos) end

---@param parent Barotrauma.Items.Components.Growable
---@param position Microsoft.Xna.Framework.Vector2
---@param type Barotrauma.Items.Components.VineTileType
---@param flowerConfig? Barotrauma.Items.Components.FoliageConfig | nil
---@param leafConfig? Barotrauma.Items.Components.FoliageConfig | nil
---@param rect? Microsoft.Xna.Framework.Rectangle | nil
---@return Barotrauma.Items.Components.VineTile
function CS.Barotrauma.Items.Components.VineTile.__new(parent, position, type, flowerConfig, leafConfig, rect) end

---@class Barotrauma.Items.Components.GrowthSideExtension: System.Object
CS.Barotrauma.Items.Components.GrowthSideExtension = {}

---@nodiscard
---@param side Barotrauma.Items.Components.TileSide
---@return System.Int32
function CS.Barotrauma.Items.Components.GrowthSideExtension.Count(side) end

---@nodiscard
---@param side Barotrauma.Items.Components.TileSide
---@return Barotrauma.Items.Components.TileSide
function CS.Barotrauma.Items.Components.GrowthSideExtension.GetOppositeSide(side) end

---@class Barotrauma.Items.Components.IdCard: Barotrauma.Items.Components.Pickable, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field TeamID Barotrauma.CharacterTeamType
---@field SubmarineSpecificID System.Int32
---@field RestrictToSpecificSubmarine System.Boolean
---@field OwnerTags System.String
---@field Description System.String
---@field OwnerTagSet System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@field OwnerName System.String
---@field OwnerNameLocalized System.String
---@field OwnerJobId Barotrauma.Identifier
---@field OwnerJob Barotrauma.JobPrefab
---@field OwnerHairIndex System.Int32
---@field OwnerBeardIndex System.Int32
---@field OwnerMoustacheIndex System.Int32
---@field OwnerFaceAttachmentIndex System.Int32
---@field OwnerHairColor Microsoft.Xna.Framework.Color
---@field OwnerFacialHairColor Microsoft.Xna.Framework.Color
---@field OwnerSkinColor Microsoft.Xna.Framework.Color
---@field OwnerSheetIndex Microsoft.Xna.Framework.Vector2
---@field private ownerNameLocalized System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.IdCard
CS.Barotrauma.Items.Components.IdCard = {}

---@param spawnPoint Barotrauma.WayPoint
---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.IdCard.Initialize(spawnPoint, character) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.IdCard.Equip(character) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.IdCard.Unequip(character) end

function CS.Barotrauma.Items.Components.IdCard.OnItemLoaded() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.IdCard
function CS.Barotrauma.Items.Components.IdCard.__new(item, element) end

---@class Barotrauma.Items.Components.MeleeWeapon: Barotrauma.Items.Components.Holdable, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field Attack Barotrauma.Attack
---@field User Barotrauma.Character
---@field Range System.Single
---@field Reload System.Single
---@field AllowHitMultiple System.Boolean
---@field HitOnlyCharacters System.Boolean
---@field Swing System.Boolean
---@field SwingPos Microsoft.Xna.Framework.Vector2
---@field SwingForce Microsoft.Xna.Framework.Vector2
---@field Hitting System.Boolean
---@field private hitPos System.Single
---@field private hitting System.Boolean
---@field private range System.Single
---@field private reload System.Single
---@field private reloadTimer System.Single
---@field private originalAttack Barotrauma.Attack
---@field private hitTargets System.Collections.Generic.HashSet<Barotrauma.Entity>
---@field private impactQueue System.Collections.Generic.Queue<FarseerPhysics.Dynamics.Fixture>
---@field PreferredContainedItems System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@field private serverLogger System.Text.StringBuilder
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.MeleeWeapon
CS.Barotrauma.Items.Components.MeleeWeapon = {}

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.MeleeWeapon.Equip(character) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.MeleeWeapon.Use(deltaTime, character) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.MeleeWeapon.SecondaryUse(deltaTime, character) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.MeleeWeapon.Drop(dropper, setTransform) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.MeleeWeapon.UpdateBroken(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.MeleeWeapon.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.MeleeWeapon.ActivateNearbySleepingCharacters() end

---@private
---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.MeleeWeapon.SetUser(character) end

---@private
function CS.Barotrauma.Items.Components.MeleeWeapon.EndHit() end

---@private
function CS.Barotrauma.Items.Components.MeleeWeapon.RestoreCollision() end

---@private
---@nodiscard
---@param f1 FarseerPhysics.Dynamics.Fixture
---@param f2 FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
function CS.Barotrauma.Items.Components.MeleeWeapon.OnCollision(f1, f2, contact) end

---@private
---@param targetFixture FarseerPhysics.Dynamics.Fixture
function CS.Barotrauma.Items.Components.MeleeWeapon.HandleImpact(targetFixture) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.MeleeWeapon
function CS.Barotrauma.Items.Components.MeleeWeapon.__new(item, element) end

---@class Barotrauma.Items.Components.Pickable: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field IsAttached System.Boolean
---@field protected DefaultAllowedSlot Barotrauma.InvSlotType
---@field AllowedSlots System.Collections.Generic.IReadOnlyList<Barotrauma.InvSlotType>
---@field PickingDone System.Boolean
---@field protected IsPickInProgress System.Boolean
---@field Picker Barotrauma.Character
---@field protected picker Barotrauma.Character
---@field protected allowedSlots System.Collections.Generic.List<Barotrauma.InvSlotType>
---@field private pickTimer System.Single
---@field private activePicker Barotrauma.Character
---@field private pickingCoroutine Barotrauma.CoroutineHandle
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Pickable
CS.Barotrauma.Items.Components.Pickable = {}

---@param slots System.Collections.Generic.IEnumerable<Barotrauma.InvSlotType>
function CS.Barotrauma.Items.Components.Pickable.SetAllowedSlots(slots) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Pickable.Pick(picker) end

---@nodiscard
---@overload fun(picker: Barotrauma.Character, pickDroppedStack: System.Boolean, playSound?: System.Boolean): System.Boolean
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Pickable.OnPicked(picker) end

---@private
---@nodiscard
---@param picker Barotrauma.Character
---@param requiredTime System.Single
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Items.Components.Pickable.WaitForPick(picker, requiredTime) end

---@protected
---@param picker Barotrauma.Character
function CS.Barotrauma.Items.Components.Pickable.StopPicking(picker) end

---@protected
---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Pickable.DropConnectedWires(character) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.Pickable.Drop(dropper, setTransform) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Pickable.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param sendingTime System.Single
function CS.Barotrauma.Items.Components.Pickable.ClientEventRead(msg, sendingTime) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Pickable
function CS.Barotrauma.Items.Components.Pickable.__new(item, element) end

---@class Barotrauma.Items.Components.AbilityItemPickingTime: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityValue, Barotrauma.Abilities.IAbilityItemPrefab
---@field Value System.Single
---@field ItemPrefab Barotrauma.ItemPrefab
---@overload fun(pickingTime: System.Single, itemPrefab: Barotrauma.ItemPrefab): Barotrauma.Items.Components.AbilityItemPickingTime
CS.Barotrauma.Items.Components.AbilityItemPickingTime = {}

---@param pickingTime System.Single
---@param itemPrefab Barotrauma.ItemPrefab
---@return Barotrauma.Items.Components.AbilityItemPickingTime
function CS.Barotrauma.Items.Components.AbilityItemPickingTime.__new(pickingTime, itemPrefab) end

---@class Barotrauma.Items.Components.Propulsion: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field UsableIn Barotrauma.Items.Components.Propulsion.UseEnvironment
---@field Force System.Single
---@field FixedForce Microsoft.Xna.Framework.Vector2
---@field MaxVelocity System.Single
---@field ApplyToHands System.Boolean
---@field private useState System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Propulsion
CS.Barotrauma.Items.Components.Propulsion = {}

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Propulsion.Use(deltaTime, character) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Propulsion.Update(deltaTime, cam) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Propulsion
function CS.Barotrauma.Items.Components.Propulsion.__new(item, element) end

---@class Barotrauma.Items.Components.RangedWeapon: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field ReloadTimer System.Single
---@field BarrelPos System.String
---@field Reload System.Single
---@field ReloadSkillRequirement System.Single
---@field ReloadNoSkill System.Single
---@field HoldTrigger System.Boolean
---@field AIHoldAimTimer System.Single
---@field ProjectileCount System.Int32
---@field Spread System.Single
---@field UnskilledSpread System.Single
---@field LaunchImpulse System.Single
---@field Penetration System.Single
---@field WeaponDamageModifier System.Single
---@field MaxChargeTime System.Single
---@field DualWieldReloadTimePenaltyMultiplier System.Single
---@field DualWieldAccuracyPenalty System.Single
---@field CurrentChargingState Barotrauma.Items.Components.RangedWeapon.ChargingState
---@field TransformedBarrelPos Microsoft.Xna.Framework.Vector2
---@field LastProjectile Barotrauma.Items.Components.Projectile
---@field CurrentChargeTime System.Single
---@field private reload System.Single
---@field private barrelPos Microsoft.Xna.Framework.Vector2
---@field private suitableProjectiles System.Collections.Generic.IReadOnlySet<Barotrauma.Identifier>
---@field private tryingToCharge System.Boolean
---@field private ignoredBodies System.Collections.Generic.List<FarseerPhysics.Dynamics.Body>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.RangedWeapon
CS.Barotrauma.Items.Components.RangedWeapon = {}

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.RangedWeapon.Equip(character) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.RangedWeapon.Update(deltaTime, cam) end

---@private
---@nodiscard
---@param user Barotrauma.Character
---@return System.Single
function CS.Barotrauma.Items.Components.RangedWeapon.GetSpread(user) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@param originalPenalty System.Single
---@param neutralValue System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.RangedWeapon.ApplyDualWieldPenaltyReduction(character, originalPenalty, neutralValue) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.RangedWeapon.Use(deltaTime, character) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.RangedWeapon.SecondaryUse(deltaTime, character) end

---@nodiscard
---@param triggerOnUseOnContainers? System.Boolean
---@return Barotrauma.Items.Components.Projectile
function CS.Barotrauma.Items.Components.RangedWeapon.FindProjectile(triggerOnUseOnContainers) end

---@private
---@nodiscard
---@param projectile Barotrauma.Items.Components.Projectile
---@return System.Boolean
function CS.Barotrauma.Items.Components.RangedWeapon.IsSuitableProjectile(projectile) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.RangedWeapon
function CS.Barotrauma.Items.Components.RangedWeapon.__new(item, element) end

---@class Barotrauma.Items.Components.AbilityRangedWeapon: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityItem
---@field Item Barotrauma.Item
---@overload fun(item: Barotrauma.Item): Barotrauma.Items.Components.AbilityRangedWeapon
CS.Barotrauma.Items.Components.AbilityRangedWeapon = {}

---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.AbilityRangedWeapon
function CS.Barotrauma.Items.Components.AbilityRangedWeapon.__new(item) end

---@class Barotrauma.Items.Components.IRepairToolDamageable
CS.Barotrauma.Items.Components.IRepairToolDamageable = {}

---@param repairTool Barotrauma.Items.Components.RepairTool
---@param user Barotrauma.Character
---@param hitPosition Microsoft.Xna.Framework.Vector2
---@param damage System.Single
---@param deltaTime System.Single
---@param degreeOfSuccess System.Single
---@param targetBody FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Items.Components.IRepairToolDamageable.OnDamageRepairTool(repairTool, user, hitPosition, damage, deltaTime, degreeOfSuccess, targetBody) end

---@class Barotrauma.Items.Components.RepairTool: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field UsableIn Barotrauma.Items.Components.RepairTool.UseEnvironment
---@field DisallowUsingByCharacters System.Boolean
---@field Range System.Single
---@field Spread System.Single
---@field UnskilledSpread System.Single
---@field StructureFixAmount System.Single
---@field FireDamage System.Single
---@field LevelWallFixAmount System.Single
---@field ExtinguishAmount System.Single
---@field WaterAmount System.Single
---@field FertilizerAmount System.Single
---@field BarrelPos Microsoft.Xna.Framework.Vector2
---@field RepairThroughWalls System.Boolean
---@field RepairMultiple System.Boolean
---@field RepairMultipleWalls System.Boolean
---@field RepairThroughHoles System.Boolean
---@field MaxOverlappingWallDist System.Single
---@field DeattachSpeed System.Single
---@field HitItems System.Boolean
---@field HitBrokenDoors System.Boolean
---@field IgnoreCharacters System.Boolean
---@field FireProbability System.Single
---@field TargetForce System.Single
---@field BarrelRotation System.Single
---@field TransformedBarrelPos Microsoft.Xna.Framework.Vector2
---@field private TurretRotation System.Single
---@field private fixableEntities System.Collections.Generic.HashSet<Barotrauma.Identifier>
---@field private nonFixableEntities System.Collections.Generic.HashSet<Barotrauma.Identifier>
---@field private pickedPosition Microsoft.Xna.Framework.Vector2
---@field private activeTimer System.Single
---@field private turret Barotrauma.Items.Components.Turret
---@field private debugRayStartPos Microsoft.Xna.Framework.Vector2
---@field private debugRayEndPos Microsoft.Xna.Framework.Vector2
---@field private isFiring System.Boolean
---@field private ignoredBodies System.Collections.Generic.List<FarseerPhysics.Dynamics.Body>
---@field private hitCharacters System.Collections.Generic.HashSet<Barotrauma.Character>
---@field private fireSourcesInRange System.Collections.Generic.List<Barotrauma.FireSource>
---@field private lastPickedFraction System.Single
---@field private sinTime System.Single
---@field private repairTimer System.Single
---@field private previousGap Barotrauma.Gap
---@field private repairTimeOut System.Single
---@field private hitBodies System.Collections.Generic.List<FarseerPhysics.Dynamics.Body>
---@field private AbovePlanterHeight System.Single
---@field private currentTargets System.Collections.Generic.List<Barotrauma.ISerializableEntity>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.RepairTool
CS.Barotrauma.Items.Components.RepairTool = {}

function CS.Barotrauma.Items.Components.RepairTool.OnItemLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.RepairTool.Update(deltaTime, cam) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.RepairTool.Use(deltaTime, character) end

---@private
---@param rayStart Microsoft.Xna.Framework.Vector2
---@param rayEnd Microsoft.Xna.Framework.Vector2
---@param deltaTime System.Single
---@param user Barotrauma.Character
---@param degreeOfSuccess System.Single
---@param ignoredBodies System.Collections.Generic.List<FarseerPhysics.Dynamics.Body>
---@param maxFraction? System.Single
function CS.Barotrauma.Items.Components.RepairTool.Repair(rayStart, rayEnd, deltaTime, user, degreeOfSuccess, ignoredBodies, maxFraction) end

---@private
---@param rayStart Microsoft.Xna.Framework.Vector2
---@param collisionCategories FarseerPhysics.Dynamics.Category
---@param watering System.Boolean
---@param fertilizing System.Boolean
---@param deltaTime System.Single
---@param user Barotrauma.Character
function CS.Barotrauma.Items.Components.RepairTool.ApplySprayToPlanters(rayStart, collisionCategories, watering, fertilizing, deltaTime, user) end

---@private
---@nodiscard
---@param user Barotrauma.Character
---@param hitPosition Microsoft.Xna.Framework.Vector2
---@param deltaTime System.Single
---@param degreeOfSuccess System.Single
---@param targetBody FarseerPhysics.Dynamics.Body
---@return System.Boolean
function CS.Barotrauma.Items.Components.RepairTool.FixBody(user, hitPosition, deltaTime, degreeOfSuccess, targetBody) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Single
function CS.Barotrauma.Items.Components.RepairTool.CalculateReach(character) end

---@nodiscard
---@param deltaTime System.Single
---@param character Barotrauma.Character
---@param objective Barotrauma.AIObjectiveOperateItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.RepairTool.CrewAIOperate(deltaTime, character, objective) end

---@private
---@param user Barotrauma.Character
---@param deltaTime System.Single
---@param actionType Barotrauma.ActionType
---@param targetItem? Barotrauma.Item
---@param character? Barotrauma.Character
---@param limb? Barotrauma.Limb
---@param structure? Barotrauma.Structure
function CS.Barotrauma.Items.Components.RepairTool.ApplyStatusEffectsOnTarget(user, deltaTime, actionType, targetItem, character, limb, structure) end

---@private
---@param statusEffect Barotrauma.StatusEffect
---@param user Barotrauma.Character
---@param deltaTime System.Single
---@param actionType Barotrauma.ActionType
---@param targetItem Barotrauma.Item
---@param character Barotrauma.Character
---@param limb Barotrauma.Limb
---@param structure Barotrauma.Structure
function CS.Barotrauma.Items.Components.RepairTool.ApplyStatusEffectOnTarget(statusEffect, user, deltaTime, actionType, targetItem, character, limb, structure) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.RepairTool
function CS.Barotrauma.Items.Components.RepairTool.__new(item, element) end

---@class Barotrauma.Items.Components.Sprayer: Barotrauma.Items.Components.RangedWeapon, Barotrauma.ISerializableEntity
---@field Range System.Single
---@field SprayStrength System.Single
---@field CleanStrength System.Single
---@field LiquidContainer Barotrauma.Items.Components.ItemContainer
---@field LiquidColors System.Collections.Immutable.ImmutableDictionary<Barotrauma.Identifier, Microsoft.Xna.Framework.Color>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Sprayer
CS.Barotrauma.Items.Components.Sprayer = {}

function CS.Barotrauma.Items.Components.Sprayer.OnItemLoaded() end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Sprayer.Use(deltaTime, character) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Sprayer
function CS.Barotrauma.Items.Components.Sprayer.__new(item, element) end

---@class Barotrauma.Items.Components.Throwable: Barotrauma.Items.Components.Holdable, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field CurrentThrower Barotrauma.Character
---@field ThrowForce System.Single
---@field private throwAngle System.Single
---@field private midAir System.Boolean
---@field private throwState Barotrauma.Items.Components.Throwable.ThrowState
---@field private ignoredBodies System.Collections.Generic.List<FarseerPhysics.Dynamics.Body>
---@field private ThrowAngleStart System.Single
---@field private ThrowAngleEnd System.Single
---@field private ContinuousCollisionThreshold System.Single
---@field WaterDragCoefficient System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Throwable
CS.Barotrauma.Items.Components.Throwable = {}

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Throwable.Use(deltaTime, character) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Throwable.SecondaryUse(deltaTime, character) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.Throwable.Drop(dropper, setTransform) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Throwable.UpdateBroken(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Throwable.Update(deltaTime, cam) end

---@private
---@nodiscard
---@param fixtureA FarseerPhysics.Dynamics.Fixture
---@param fixtureB FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
function CS.Barotrauma.Items.Components.Throwable.OnCollision(fixtureA, fixtureB, contact) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Throwable
function CS.Barotrauma.Items.Components.Throwable.__new(item, element) end

---@class Barotrauma.Items.Components.IDrawableComponent
CS.Barotrauma.Items.Components.IDrawableComponent = {}

---@class Barotrauma.Items.Components.ItemContainer: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Items.Components.IDrawableComponent
---@field AlwaysContainedItemsSpawned System.Boolean
---@field Capacity System.Int32
---@field MainContainerCapacity System.Int32
---@field MaxStackSize System.Int32
---@field HideItems System.Boolean
---@field ItemPos Microsoft.Xna.Framework.Vector2
---@field ItemInterval Microsoft.Xna.Framework.Vector2
---@field ItemsPerRow System.Int32
---@field ItemsUseInventoryPlacement System.Boolean
---@field DrawInventory System.Boolean
---@field AllowDragAndDrop System.Boolean
---@field AllowSwappingContainedItems System.Boolean
---@field ShowSortButton System.Boolean
---@field ShowMergeButton System.Boolean
---@field ShowContainerType System.Boolean
---@field QuickUseMovesItemsInside System.Boolean
---@field AutoInteractWithContained System.Boolean
---@field AutoInteractWithContainedTags System.String
---@field AllowAccess System.Boolean
---@field AccessOnlyWhenBroken System.Boolean
---@field AllowAccessWhenDropped System.Boolean
---@field SlotsPerRow System.Int32
---@field ContainableRestrictions System.String
---@field AutoFill System.Boolean
---@field ItemRotation System.Single
---@field SpawnWithId System.String
---@field SpawnWithIdWhenBroken System.Boolean
---@field SpawnWithIdOnce System.Boolean
---@field AutoInject System.Boolean
---@field AutoInjectThreshold System.Single
---@field RemoveContainedItemsOnDeconstruct System.Boolean
---@field Locked System.Boolean
---@field ContainedItemCount System.Int32
---@field ContainedNonBrokenItemCount System.Int32
---@field ExtraStackSize System.Int32
---@field IsFull System.Boolean
---@field ContainableItemIdentifiers System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@field ContainableItems System.Collections.Generic.List<Barotrauma.RelatedItem>
---@field AllSubContainableItems System.Collections.Generic.List<Barotrauma.RelatedItem>
---@field OnContainedItemsChanged Barotrauma.NamedEvent<Barotrauma.Items.Components.ItemContainer>
---@field Inventory Barotrauma.ItemInventory
---@field private activeContainedItems System.Collections.Generic.List<Barotrauma.Items.Components.ItemContainer.ActiveContainedItem>
---@field private containedItems System.Collections.Generic.List<Barotrauma.Items.Components.ItemContainer.ContainedItem>
---@field private itemIds System.Collections.Generic.List<System.UInt16>[]
---@field private capacity System.Int32
---@field private maxStackSize System.Int32
---@field private hideItems System.Boolean
---@field private autoInteractWithContainedTags System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@field private containableRestrictions System.Collections.Generic.HashSet<Barotrauma.Identifier>
---@field private itemRotation System.Single
---@field private slotRestrictions System.Collections.Immutable.ImmutableArray<Barotrauma.Items.Components.ItemContainer.SlotRestrictions>
---@field private targets System.Collections.Generic.List<Barotrauma.ISerializableEntity>
---@field private prevContainedItemRefreshRotation System.Single
---@field private prevContainedItemRefreshPosition Microsoft.Xna.Framework.Vector2
---@field private autoInjectCooldown System.Single
---@field private subContainersCanAutoInject System.Boolean
---@field private containableItemIdentifiers System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@field HasSubContainers System.Boolean
---@field hasSignalConnections System.Boolean
---@field private totalConditionValueString System.String
---@field private totalConditionPercentageString System.String
---@field private totalItemsString System.String
---@field private prevTotalConditionValue System.Single
---@field private prevTotalConditionPercentage System.Single
---@field private prevTotalItems System.Int32
---@field private initializingLoadedItems System.Boolean
---@field private AutoInjectInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ItemContainer
CS.Barotrauma.Items.Components.ItemContainer = {}

---@nodiscard
---@overload fun(item: Barotrauma.Item): System.Boolean, System.Boolean
---@param identifiersOrTags System.String[]
---@return System.Boolean
---@return System.Boolean # isRestrictionsDefined
function CS.Barotrauma.Items.Components.ItemContainer.ShouldBeContained(identifiersOrTags) end

---@param element Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ItemContainer.ReloadContainableRestrictions(element) end

---@nodiscard
---@param slotIndex System.Int32
---@return System.Int32
function CS.Barotrauma.Items.Components.ItemContainer.GetMaxStackSize(slotIndex) end

---@param containedItem Barotrauma.Item
---@param triggerOnInsertedEffects? System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.OnItemContained(containedItem, triggerOnInsertedEffects) end

---@param amount Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.Move(amount, ignoreContacts) end

---@param containedItem Barotrauma.Item
function CS.Barotrauma.Items.Components.ItemContainer.OnItemRemoved(containedItem) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.BlameEquipperForDeath() end

---@nodiscard
---@overload fun(itemPrefab: Barotrauma.ItemPrefab): System.Boolean
---@overload fun(item: Barotrauma.Item, index: System.Int32): System.Boolean
---@overload fun(itemPrefab: Barotrauma.ItemPrefab, index: System.Int32): System.Boolean
---@param item Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.CanBeContained(item) end

---@nodiscard
---@param item Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.ContainsItemsWithSameIdentifier(item) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.FlipX(relativeToSub) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemContainer.Update(deltaTime, cam) end

---@private
---@nodiscard
---@param activeContainedItem Barotrauma.Items.Components.ItemContainer.ActiveContainedItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.ShouldApplyEffects(activeContainedItem) end

---@private
function CS.Barotrauma.Items.Components.ItemContainer.SetContainedItemPositionsIfNeeded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemContainer.UpdateBroken(deltaTime, cam) end

---@nodiscard
---@param character Barotrauma.Character
---@param addMessage System.Boolean
---@param msg? Barotrauma.LocalizedString
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.HasRequiredItems(character, addMessage, msg) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.IsAccessible() end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.Select(character) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.Pick(picker) end

---@nodiscard
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.Combine(item, user) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.Drop(dropper, setTransform) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemContainer.Equip(character) end

---@private
---@nodiscard
---@param containedItem Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.CanAutoInteractWithContained(containedItem) end

---@private
---@param active System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.SetContainedActive(active) end

---@private
---@nodiscard
---@param item Barotrauma.Item
---@return Barotrauma.RelatedItem
function CS.Barotrauma.Items.Components.ItemContainer.FindContainableItem(item) end

---@nodiscard
---@param itemTagOrIdentifier Barotrauma.Identifier
---@return System.Int32 | nil
function CS.Barotrauma.Items.Components.ItemContainer.FindSuitableSubContainerIndex(itemTagOrIdentifier) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ItemContainer.ReceiveSignal(signal, connection) end

function CS.Barotrauma.Items.Components.ItemContainer.SetContainedItemPositions() end

---@private
---@nodiscard
---@param drawPosition System.Boolean
---@return Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2 # transformedItemIntervalHorizontal
---@return Microsoft.Xna.Framework.Vector2 # transformedItemIntervalVertical
---@return System.Boolean # flippedX
---@return System.Boolean # flippedY
function CS.Barotrauma.Items.Components.ItemContainer.GetContainedPosition(drawPosition) end

function CS.Barotrauma.Items.Components.ItemContainer.OnItemLoaded() end

function CS.Barotrauma.Items.Components.ItemContainer.OnMapLoaded() end

---@private
function CS.Barotrauma.Items.Components.ItemContainer.TrySpawnAlwaysContainedItems() end

---@protected
function CS.Barotrauma.Items.Components.ItemContainer.ShallowRemoveComponentSpecific() end

---@protected
function CS.Barotrauma.Items.Components.ItemContainer.RemoveComponentSpecific() end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.ItemContainer.Save(parentElement) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ItemContainer
function CS.Barotrauma.Items.Components.ItemContainer.__new(item, element) end

---@class Barotrauma.Items.Components.AbilityItemContainer: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityItem
---@field Item Barotrauma.Item
---@overload fun(item: Barotrauma.Item): Barotrauma.Items.Components.AbilityItemContainer
CS.Barotrauma.Items.Components.AbilityItemContainer = {}

---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.AbilityItemContainer
function CS.Barotrauma.Items.Components.AbilityItemContainer.__new(item) end

---@class Barotrauma.Items.Components.Ladder: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field List System.Collections.Generic.List<Barotrauma.Items.Components.Ladder>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Ladder
CS.Barotrauma.Items.Components.Ladder = {}

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Ladder.Select(character) end

---@protected
function CS.Barotrauma.Items.Components.Ladder.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Ladder
function CS.Barotrauma.Items.Components.Ladder.__new(item, element) end

---@class Barotrauma.Items.Components.LinkedControllerCharacterComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field MaxDeconstructTimeMultiplier System.Single
---@field RemoveItemIfCharacterNull System.Boolean
---@field Character Barotrauma.Character
---@field DoesBleed System.Boolean
---@field DeconstructTimeMultiplier System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.LinkedControllerCharacterComponent
CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.Update(deltaTime, cam) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.UpdateLinkedCharacter(character) end

---@param msg Barotrauma.Networking.IReadMessage
---@param sendingTime System.Single
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.ClientEventRead(msg, sendingTime) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.ServerEventWrite(msg, c, extraData) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.LinkedControllerCharacterComponent
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.__new(item, element) end

---@class Barotrauma.Items.Components.LimbPos: System.Object, Barotrauma.ISerializableEntity
---@field LimbType Barotrauma.LimbType
---@field Position Microsoft.Xna.Framework.Vector2
---@field Name System.String
---@field SerializableProperties System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.SerializableProperty>
---@field AllowUsingLimb System.Boolean
---@overload fun(limbType: Barotrauma.LimbType, position: Microsoft.Xna.Framework.Vector2, allowUsingLimb: System.Boolean): Barotrauma.Items.Components.LimbPos
CS.Barotrauma.Items.Components.LimbPos = {}

---@param limbType Barotrauma.LimbType
---@param position Microsoft.Xna.Framework.Vector2
---@param allowUsingLimb System.Boolean
---@return Barotrauma.Items.Components.LimbPos
function CS.Barotrauma.Items.Components.LimbPos.__new(limbType, position, allowUsingLimb) end

---@class Barotrauma.Items.Components.AbilityDeconstructedItem: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityItem, Barotrauma.Abilities.IAbilityCharacter
---@field Item Barotrauma.Item
---@field Character Barotrauma.Character
---@overload fun(item: Barotrauma.Item, character: Barotrauma.Character): Barotrauma.Items.Components.AbilityDeconstructedItem
CS.Barotrauma.Items.Components.AbilityDeconstructedItem = {}

---@param item Barotrauma.Item
---@param character Barotrauma.Character
---@return Barotrauma.Items.Components.AbilityDeconstructedItem
function CS.Barotrauma.Items.Components.AbilityDeconstructedItem.__new(item, character) end

---@class Barotrauma.Items.Components.AbilityItemCreationMultiplier: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityValue, Barotrauma.Abilities.IAbilityItemPrefab
---@field ItemPrefab Barotrauma.ItemPrefab
---@field Value System.Single
---@overload fun(itemPrefab: Barotrauma.ItemPrefab, itemAmountMultiplier: System.Single): Barotrauma.Items.Components.AbilityItemCreationMultiplier
CS.Barotrauma.Items.Components.AbilityItemCreationMultiplier = {}

---@param itemPrefab Barotrauma.ItemPrefab
---@param itemAmountMultiplier System.Single
---@return Barotrauma.Items.Components.AbilityItemCreationMultiplier
function CS.Barotrauma.Items.Components.AbilityItemCreationMultiplier.__new(itemPrefab, itemAmountMultiplier) end

---@class Barotrauma.Items.Components.AbilityItemDeconstructedInventory: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityItem, Barotrauma.Abilities.IAbilityItemPrefab
---@field ItemPrefab Barotrauma.ItemPrefab
---@field Item Barotrauma.Item
---@overload fun(itemPrefab: Barotrauma.ItemPrefab, item: Barotrauma.Item): Barotrauma.Items.Components.AbilityItemDeconstructedInventory
CS.Barotrauma.Items.Components.AbilityItemDeconstructedInventory = {}

---@param itemPrefab Barotrauma.ItemPrefab
---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.AbilityItemDeconstructedInventory
function CS.Barotrauma.Items.Components.AbilityItemDeconstructedInventory.__new(itemPrefab, item) end

---@class Barotrauma.Items.Components.InheritConditionFromLinkedWall: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field private linkedWalls System.Collections.Generic.List<Barotrauma.Structure>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.InheritConditionFromLinkedWall
CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall = {}

function CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall.OnMapLoaded() end

---@private
function CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall.UpdateCondition() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.InheritConditionFromLinkedWall
function CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall.__new(item, element) end

---@class Barotrauma.Items.Components.MiniMap: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity
---@field RequireWaterDetectors System.Boolean
---@field RequireOxygenDetectors System.Boolean
---@field ShowHullIntegrity System.Boolean
---@field EnableHullStatus System.Boolean
---@field EnableElectricalView System.Boolean
---@field EnableItemFinder System.Boolean
---@field private hasPower System.Boolean
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.MiniMap
CS.Barotrauma.Items.Components.MiniMap = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.MiniMap.Update(deltaTime, cam) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.MiniMap.GetCurrentPowerConsumption(connection) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.MiniMap.Pick(picker) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.MiniMap
function CS.Barotrauma.Items.Components.MiniMap.__new(item, element) end

---@class Barotrauma.Items.Components.OutpostTerminal: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.OutpostTerminal
CS.Barotrauma.Items.Components.OutpostTerminal = {}

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.OutpostTerminal
function CS.Barotrauma.Items.Components.OutpostTerminal.__new(item, element) end

---@class Barotrauma.Items.Components.OxygenGenerator: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity
---@field CurrFlow System.Single
---@field GeneratedAmount System.Single
---@field ShouldCauseDeterioration System.Boolean
---@field private generatedAmount System.Single
---@field private ventList System.Collections.Generic.List<System.ValueTuple<Barotrauma.Items.Components.Vent, System.Single>>
---@field private totalHullVolume System.Single
---@field private ventUpdateTimer System.Single
---@field private VentUpdateInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.OxygenGenerator
CS.Barotrauma.Items.Components.OxygenGenerator = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenGenerator.Update(deltaTime, cam) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.OxygenGenerator.GetCurrentPowerConsumption(connection) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenGenerator.UpdateBroken(deltaTime, cam) end

function CS.Barotrauma.Items.Components.OxygenGenerator.GetVents() end

---@private
---@param deltaOxygen System.Single
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.OxygenGenerator.UpdateVents(deltaOxygen, deltaTime) end

---@nodiscard
---@param targetVent Barotrauma.Items.Components.Vent
---@return System.Single
function CS.Barotrauma.Items.Components.OxygenGenerator.GetVentOxygenFlow(targetVent) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.OxygenGenerator
function CS.Barotrauma.Items.Components.OxygenGenerator.__new(item, element) end

---@class Barotrauma.Items.Components.ReactorBase: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field protected PowerGenerationRate System.Single
---@field protected OutputControlRate System.Single
---@field protected TargetPowerGenerationRate System.Single
---@field protected TargetOutputControlRate System.Single
---@field protected PowerGenerationRateWhenPoweredDown System.Single
---@field protected OutputRateWhenPoweredDown System.Single
---@field PowerOn System.Boolean
---@field protected Priority Barotrauma.Items.Components.PowerPriority
---@field LastAIUser Barotrauma.Character
---@field LastUserWasPlayer System.Boolean
---@field LastUser Barotrauma.Character
---@field MaxPowerOutput System.Single
---@field FuelConsumptionRate System.Single
---@field AutoTemp System.Boolean
---@field AvailableFuel System.Single
---@field Load System.Single
---@field CurrentlyControlledBySignals System.Boolean
---@field private autoTemp System.Boolean
---@field private fuelConsumptionRate System.Single
---@field private maxPowerOutput System.Single
---@field protected minUpdatePowerOut System.Single
---@field protected maxUpdatePowerOut System.Single
---@field protected unsentChanges System.Boolean
---@field protected sendUpdateTimer System.Single
---@field protected degreeOfSuccess System.Single
---@field private _powerOn System.Boolean
---@field private lastUserWasTryingToBlowUpReactor System.Boolean
---@field protected lastUser Barotrauma.Character
---@field protected prevAvailableFuel System.Single
---@field private NetworkUpdateIntervalHigh System.Single
---@field private NetworkUpdateIntervalLow System.Single
---@field protected SignalControlledAdjustmentSpeed System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ReactorBase
CS.Barotrauma.Items.Components.ReactorBase = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ReactorBase.Update(deltaTime, cam) end

---@private
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.ReactorBase.UpdateNetworkEvents(deltaTime) end

---@protected
---@nodiscard
---@param deltaTime System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.ReactorBase.GetCurrentFuelConsumption(deltaTime) end

---@protected
---@nodiscard
---@param current System.Single
---@param target System.Single
---@param speed System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.ReactorBase.AdjustValueWithoutOverShooting(current, target, speed) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.ReactorBase.GetCurrentPowerConsumption(connection) end

---@nodiscard
---@param conn Barotrauma.Items.Components.Connection
---@param power System.Single
---@param minMaxPower Barotrauma.Items.Components.PowerRange
---@param load System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.ReactorBase.GetConnectionPowerOut(conn, power, minMaxPower, load) end

---@param speed System.Single
---@param deltaTime System.Single
---@param operatingCharacter? Barotrauma.Character
function CS.Barotrauma.Items.Components.ReactorBase.UpdateAutoTemp(speed, deltaTime, operatingCharacter) end

---@protected
---@nodiscard
---@param minimumOutputRatio System.Single
---@param minCondition? System.Single
---@return System.Boolean
function CS.Barotrauma.Items.Components.ReactorBase.NeedMoreFuel(minimumOutputRatio, minCondition) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.ReactorBase.TooMuchFuel() end

function CS.Barotrauma.Items.Components.ReactorBase.PowerUpImmediately() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ReactorBase.UpdateBroken(deltaTime, cam) end

---@protected
function CS.Barotrauma.Items.Components.ReactorBase.BreakContainedItems() end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.ReactorBase.Pick(picker) end

---@nodiscard
---@param deltaTime System.Single
---@param character Barotrauma.Character
---@param objective Barotrauma.AIObjectiveOperateItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.ReactorBase.CrewAIOperate(deltaTime, character, objective) end

function CS.Barotrauma.Items.Components.ReactorBase.OnMapLoaded() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ReactorBase.ReceiveSignal(signal, connection) end

---@protected
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.ReactorBase.GetMaxOutput() end

---@protected
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.ReactorBase.GetFuelConsumption() end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.ReactorBase.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ReactorBase.ServerEventWrite(msg, c, extraData) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ReactorBase
function CS.Barotrauma.Items.Components.ReactorBase.__new(item, element) end

---@class Barotrauma.Items.Components.Sonar: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable, Barotrauma.Networking.IClientSerializable
---@field UseDirectionalPing System.Boolean
---@field ConnectedTransducers System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.SonarTransducer>
---@field Range System.Single
---@field DetectSubmarineWalls System.Boolean
---@field UseTransducers System.Boolean
---@field CenterOnTransducers System.Boolean
---@field HasMineralScanner System.Boolean
---@field UseMineralScanner System.Boolean
---@field Zoom System.Single
---@field CurrentMode Barotrauma.Items.Components.Sonar.Mode
---@field private range System.Single
---@field private currentMode Barotrauma.Items.Components.Sonar.Mode
---@field private activePings Barotrauma.Items.Components.Sonar.ActivePing[]
---@field private activePingsCount System.Int32
---@field private currentPingIndex System.Int32
---@field private zoom System.Single
---@field private useDirectionalPing System.Boolean
---@field private pingDirection Microsoft.Xna.Framework.Vector2
---@field private aiPingCheckPending System.Boolean
---@field private connectedTransducers System.Collections.Generic.List<Barotrauma.Items.Components.Sonar.ConnectedTransducer>
---@field private hasMineralScanner System.Boolean
---@field SonarList System.Collections.Generic.List<Barotrauma.Items.Components.Sonar>
---@field DefaultSonarRange System.Single
---@field PassivePowerConsumption System.Single
---@field private DirectionalPingSector System.Single
---@field private DirectionalPingDotProduct System.Single
---@field private PingFrequency System.Single
---@field private MinZoom System.Single
---@field private MaxZoom System.Single
---@field private targetGroups System.Collections.Generic.Dictionary<System.String, System.Collections.Generic.List<Barotrauma.Character>>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Sonar
CS.Barotrauma.Items.Components.Sonar = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Sonar.Update(deltaTime, cam) end

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.AITarget>
function CS.Barotrauma.Items.Components.Sonar.GetAITargets() end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.Sonar.GetCurrentPowerConsumption(connection) end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Sonar.Use(deltaTime, character) end

---@nodiscard
---@param deltaTime System.Single
---@param character Barotrauma.Character
---@param objective Barotrauma.AIObjectiveOperateItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.Sonar.CrewAIOperate(deltaTime, character, objective) end

---@private
---@nodiscard
---@param dir Microsoft.Xna.Framework.Vector2
---@return Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Sonar.GetDirectionName(dir) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Sonar.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.Sonar.RemoveComponentSpecific() end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Sonar.ServerEventRead(msg, c) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Sonar.ServerEventWrite(msg, c, extraData) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Sonar
function CS.Barotrauma.Items.Components.Sonar.__new(item, element) end

---@class Barotrauma.Items.Components.SonarTransducer: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity
---@field private sendSignalTimer System.Single
---@field ConnectedSonar Barotrauma.Items.Components.Sonar
---@field private SendSignalInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.SonarTransducer
CS.Barotrauma.Items.Components.SonarTransducer = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.SonarTransducer.Update(deltaTime, cam) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.SonarTransducer.GetCurrentPowerConsumption(connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.SonarTransducer
function CS.Barotrauma.Items.Components.SonarTransducer.__new(item, element) end

---@class Barotrauma.Items.Components.Vent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field MaxOxygenFlowToOtherVents System.Single
---@field ShouldOxygenFlowToHull System.Boolean
---@field FixedOxygenConsumptionFromOtherVents System.Single
---@field LinkWithOtherVentsIdOrTag System.String
---@field OxygenFlowBlockedTime System.Single
---@field OxygenFlow System.Single
---@field TotalOxygenFlow System.Single
---@field SmoothedTotalOxygenFlow System.Single
---@field private oxygenFlow System.Single
---@field private oxygenFlowFromOtherVents System.Single
---@field private hasAutomaticallyLinkedToVents System.Boolean
---@field private LastOxygenFlowTime System.Double
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Vent
CS.Barotrauma.Items.Components.Vent = {}

---@private
function CS.Barotrauma.Items.Components.Vent.LinkToVents() end

function CS.Barotrauma.Items.Components.Vent.OnMapLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Vent.Update(deltaTime, cam) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Vent
function CS.Barotrauma.Items.Components.Vent.__new(item, element) end

---@class Barotrauma.Items.Components.NameTag: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field WrittenName System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.NameTag
CS.Barotrauma.Items.Components.NameTag = {}

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.NameTag
function CS.Barotrauma.Items.Components.NameTag.__new(item, element) end

---@enum Barotrauma.Items.Components.PlantItemType
CS.Barotrauma.Items.Components.PlantItemType = {
    Seed = 0,
    Fertilizer = 1,
}

---@enum Barotrauma.Items.Components.PickerAction
CS.Barotrauma.Items.Components.PickerAction = {
    UprootOrPlant = 0,
    EmptyPlanter = 1,
}

---@class Barotrauma.Items.Components.SuitablePlantItem: System.ValueType
---@field Item Barotrauma.Item
---@field Type Barotrauma.Items.Components.PlantItemType | nil
---@field ProgressBarMessage System.String
---@field ErrorMessage System.String
---@overload fun(errorMessage?: System.String): Barotrauma.Items.Components.SuitablePlantItem
---@overload fun(item: Barotrauma.Item, type: Barotrauma.Items.Components.PlantItemType, progressBarMessage: System.String, errorMessage?: System.String): Barotrauma.Items.Components.SuitablePlantItem
CS.Barotrauma.Items.Components.SuitablePlantItem = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.SuitablePlantItem.IsNull() end

---@overload fun(item: Barotrauma.Item, type: Barotrauma.Items.Components.PlantItemType, progressBarMessage: System.String, errorMessage?: System.String): Barotrauma.Items.Components.SuitablePlantItem
---@param errorMessage? System.String
---@return Barotrauma.Items.Components.SuitablePlantItem
function CS.Barotrauma.Items.Components.SuitablePlantItem.__new(errorMessage) end

---@class Barotrauma.Items.Components.PlantSlot: System.ValueType
---@field Offset Microsoft.Xna.Framework.Vector2
---@field Size System.Int32
---@overload fun(element: Barotrauma.ContentXElement): Barotrauma.Items.Components.PlantSlot
---@overload fun(offset: Microsoft.Xna.Framework.Vector2, size: System.Int32): Barotrauma.Items.Components.PlantSlot
CS.Barotrauma.Items.Components.PlantSlot = {}

---@overload fun(offset: Microsoft.Xna.Framework.Vector2, size: System.Int32): Barotrauma.Items.Components.PlantSlot
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.PlantSlot
function CS.Barotrauma.Items.Components.PlantSlot.__new(element) end

---@enum Barotrauma.Items.Components.PowerPriority
CS.Barotrauma.Items.Components.PowerPriority = {
    Default = 0,
    Reactor = 1,
    Relay = 3,
    Battery = 5,
}

---@class Barotrauma.Items.Components.PowerRange: System.ValueType
---@field Min System.Single
---@field Max System.Single
---@field ReactorMaxOutput System.Single
---@field Zero Barotrauma.Items.Components.PowerRange
---@operator add(Barotrauma.Items.Components.PowerRange): Barotrauma.Items.Components.PowerRange
---@operator sub(Barotrauma.Items.Components.PowerRange): Barotrauma.Items.Components.PowerRange
---@overload fun(min: System.Single, max: System.Single): Barotrauma.Items.Components.PowerRange
---@overload fun(min: System.Single, max: System.Single, reactorMaxOutput: System.Single): Barotrauma.Items.Components.PowerRange
CS.Barotrauma.Items.Components.PowerRange = {}

---@overload fun(min: System.Single, max: System.Single, reactorMaxOutput: System.Single): Barotrauma.Items.Components.PowerRange
---@param min System.Single
---@param max System.Single
---@return Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.PowerRange.__new(min, max) end

---@class Barotrauma.Items.Components.Powered: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field PoweredList System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.Powered>
---@field protected powerOut Barotrauma.Items.Components.Connection
---@field protected powerInIsPowerOut System.Boolean
---@field protected Priority Barotrauma.Items.Components.PowerPriority
---@field MinVoltage System.Single
---@field PowerConsumption System.Single
---@field IsActive System.Boolean
---@field CurrPowerConsumption System.Single
---@field Voltage System.Single
---@field RelativeVoltage System.Single
---@field HasPower System.Boolean
---@field PoweredByTinkering System.Boolean
---@field ShouldCauseDeterioration System.Boolean
---@field VulnerableToEMP System.Boolean
---@field protected currPowerConsumption System.Single
---@field private voltage System.Single
---@field private minVoltage System.Single
---@field protected powerConsumption System.Single
---@field protected powerIn Barotrauma.Items.Components.Connection
---@field protected powerOuts System.Collections.Generic.List<Barotrauma.Items.Components.Connection>
---@field protected UpdateInterval System.Single
---@field private poweredList System.Collections.Generic.List<Barotrauma.Items.Components.Powered>
---@field ChangedConnections System.Collections.Generic.HashSet<Barotrauma.Items.Components.Connection>
---@field Grids System.Collections.Generic.Dictionary<System.Int32, Barotrauma.Items.Components.GridInfo>
---@field protected MaxOverVoltageFactor System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Powered
CS.Barotrauma.Items.Components.Powered = {}

---@protected
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Powered.UpdateOnActiveEffects(deltaTime) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Powered.Update(deltaTime, cam) end

function CS.Barotrauma.Items.Components.Powered.OnItemLoaded() end

---@param useCache? System.Boolean
function CS.Barotrauma.Items.Components.Powered.UpdateGrids(useCache) end

---@private
---@nodiscard
---@overload fun(conn: Barotrauma.Items.Components.Connection, gridID: System.Int32): Barotrauma.Items.Components.GridInfo
---@param conn Barotrauma.Items.Components.Connection
---@return Barotrauma.Items.Components.GridInfo
function CS.Barotrauma.Items.Components.Powered.PropagateGrid(conn) end

---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.Powered.UpdatePower(deltaTime) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.Powered.GetCurrentPowerConsumption(connection) end

---@nodiscard
---@param conn Barotrauma.Items.Components.Connection
---@param load? System.Single
---@return Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.Powered.MinMaxPowerOut(conn, load) end

---@nodiscard
---@param conn Barotrauma.Items.Components.Connection
---@param power System.Single
---@param minMaxPower Barotrauma.Items.Components.PowerRange
---@param load System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.Powered.GetConnectionPowerOut(conn, power, minMaxPower, load) end

---@param conn Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Powered.GridResolved(conn) end

---@nodiscard
---@param conn1 Barotrauma.Items.Components.Connection
---@param conn2 Barotrauma.Items.Components.Connection
---@return System.Boolean
function CS.Barotrauma.Items.Components.Powered.ValidPowerConnection(conn1, conn2) end

---@protected
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Powered.GetAvailableInstantaneousBatteryPower() end

---@protected
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.PowerContainer>
function CS.Barotrauma.Items.Components.Powered.GetDirectlyConnectedBatteries() end

---@protected
function CS.Barotrauma.Items.Components.Powered.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Powered
function CS.Barotrauma.Items.Components.Powered.__new(item, element) end

---@class Barotrauma.Items.Components.GridInfo: System.Object
---@field ID System.Int32
---@field Voltage System.Single
---@field Load System.Single
---@field Power System.Single
---@field Connections System.Collections.Generic.List<Barotrauma.Items.Components.Connection>
---@field PowerSourceGroups System.Collections.Generic.SortedList<Barotrauma.Items.Components.PowerPriority, Barotrauma.Items.Components.PowerSourceGroup>
---@overload fun(id: System.Int32): Barotrauma.Items.Components.GridInfo
CS.Barotrauma.Items.Components.GridInfo = {}

---@param c Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.GridInfo.RemoveConnection(c) end

---@param c Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.GridInfo.AddConnection(c) end

---@param c Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.GridInfo.AddSrc(c) end

---@param id System.Int32
---@return Barotrauma.Items.Components.GridInfo
function CS.Barotrauma.Items.Components.GridInfo.__new(id) end

---@class Barotrauma.Items.Components.PowerSourceGroup: System.Object
---@field MinMaxPower Barotrauma.Items.Components.PowerRange
---@field Connections System.Collections.Generic.List<Barotrauma.Items.Components.Connection>
---@overload fun(): Barotrauma.Items.Components.PowerSourceGroup
CS.Barotrauma.Items.Components.PowerSourceGroup = {}

---@return Barotrauma.Items.Components.PowerSourceGroup
function CS.Barotrauma.Items.Components.PowerSourceGroup.__new() end

---@class Barotrauma.Items.Components.PowerTransfer: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity
---@field PowerConnections System.Collections.Generic.List<Barotrauma.Items.Components.Connection>
---@field PowerLoad System.Single
---@field CanBeOverloaded System.Boolean
---@field OverloadVoltage System.Single
---@field FireProbability System.Single
---@field ZapSoundTag System.String
---@field Overload System.Boolean
---@field ExtraLoad System.Single
---@field CanTransfer System.Boolean
---@field IsActive System.Boolean
---@field ShouldCauseDeterioration System.Boolean
---@field private signalConnections System.Collections.Generic.HashSet<Barotrauma.Items.Components.Connection>
---@field private connectionDirty System.Collections.Generic.Dictionary<Barotrauma.Items.Components.Connection, System.Boolean>
---@field private connectedRecipients System.Collections.Generic.Dictionary<Barotrauma.Items.Components.Connection, System.Collections.Generic.HashSet<Barotrauma.Items.Components.Connection>>
---@field private overloadCooldownTimer System.Single
---@field protected powerLoad System.Single
---@field protected isBroken System.Boolean
---@field private extraLoad System.Single
---@field private extraLoadSetTime System.Single
---@field private canTransfer System.Boolean
---@field private prevSentPowerValue System.Int32
---@field private powerSignal System.String
---@field private prevSentLoadValue System.Int32
---@field private loadSignal System.String
---@field private OverloadCooldown System.Single
---@field private recipientsToRefresh System.Collections.Generic.HashSet<Barotrauma.Items.Components.PowerTransfer>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.PowerTransfer
CS.Barotrauma.Items.Components.PowerTransfer = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateBroken(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerTransfer.Update(deltaTime, cam) end

---@protected
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateExtraLoad(deltaTime) end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.SendSignals() end

---@protected
---@param deltaTime System.Single
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateOvervoltage(deltaTime) end

---@nodiscard
---@param conn Barotrauma.Items.Components.Connection
---@param power System.Single
---@param minMaxPower Barotrauma.Items.Components.PowerRange
---@param load System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.PowerTransfer.GetConnectionPowerOut(conn, power, minMaxPower, load) end

---@nodiscard
---@param picker Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.PowerTransfer.Pick(picker) end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.RefreshConnections() end

---@private
---@param c Barotrauma.Items.Components.Connection
---@param connected System.Collections.Generic.HashSet<Barotrauma.Items.Components.Connection>
function CS.Barotrauma.Items.Components.PowerTransfer.GetConnected(c, connected) end

function CS.Barotrauma.Items.Components.PowerTransfer.SetAllConnectionsDirty() end

---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerTransfer.SetConnectionDirty(connection) end

function CS.Barotrauma.Items.Components.PowerTransfer.OnItemLoaded() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerTransfer.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.PowerTransfer
function CS.Barotrauma.Items.Components.PowerTransfer.__new(item, element) end

---@class Barotrauma.Items.Components.Quality: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field QualityLevel System.Int32
---@field private statValues System.Collections.Generic.Dictionary<Barotrauma.Items.Components.Quality.StatType, System.Single>
---@field private qualityLevel System.Int32
---@field MaxQuality System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Quality
CS.Barotrauma.Items.Components.Quality = {}

---@nodiscard
---@param statType Barotrauma.Items.Components.Quality.StatType
---@return System.Single
function CS.Barotrauma.Items.Components.Quality.GetValue(statType) end

---@nodiscard
---@param submarine Barotrauma.Submarine
---@param level Barotrauma.Level
---@param randSync? Barotrauma.Rand.RandSync
---@return System.Int32
function CS.Barotrauma.Items.Components.Quality.GetSpawnedItemQuality(submarine, level, randSync) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Quality
function CS.Barotrauma.Items.Components.Quality.__new(item, element) end

---@class Barotrauma.Items.Components.RemoteController: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field Target Barotrauma.Identifier
---@field OnlyInOwnSub System.Boolean
---@field Range System.Single
---@field TargetItem Barotrauma.Item
---@field private currentTarget Barotrauma.Item
---@field private currentUser Barotrauma.Character
---@field private currentSub Barotrauma.Submarine
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.RemoteController
CS.Barotrauma.Items.Components.RemoteController = {}

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.RemoteController.Select(character) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.RemoteController.Equip(character) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.RemoteController.Update(deltaTime, cam) end

---@private
---@param user Barotrauma.Character
function CS.Barotrauma.Items.Components.RemoteController.FindTarget(user) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.RemoteController
function CS.Barotrauma.Items.Components.RemoteController.__new(item, element) end

---@class Barotrauma.Items.Components.IDeteriorateUnderStress
---@field CurrentStress System.Single
CS.Barotrauma.Items.Components.IDeteriorateUnderStress = {}

---@class Barotrauma.Items.Components.AbilityRepairable: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityItem
---@field Item Barotrauma.Item
---@overload fun(item: Barotrauma.Item): Barotrauma.Items.Components.AbilityRepairable
CS.Barotrauma.Items.Components.AbilityRepairable = {}

---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.AbilityRepairable
function CS.Barotrauma.Items.Components.AbilityRepairable.__new(item) end

---@class Barotrauma.Items.Components.SelectiveColliderComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field SpeciesAllowedToPass Barotrauma.Identifier[]
---@field ItemTagsAllowedToPass Barotrauma.Identifier[]
---@field AllowPassingIfSelectedByAnotherCharacter System.Boolean
---@field DisableColliderIfBroken System.Boolean
---@field DisableColliderIfNotAttached System.Boolean
---@field BlockClosestWayPoint System.Boolean
---@field ClosestWayPointDistance System.Single
---@field ColliderEnabled System.Boolean
---@field private colliderEnabled System.Boolean
---@field private collider Barotrauma.PhysicsBody
---@field private lastSimPosition Microsoft.Xna.Framework.Vector2
---@field private lastRotation System.Single
---@field private currentWayPoint Barotrauma.WayPoint
---@field private currentHull Barotrauma.Hull
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.SelectiveColliderComponent
CS.Barotrauma.Items.Components.SelectiveColliderComponent = {}

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.ShouldBlockCharacter(character) end

---@nodiscard
---@param item Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.ShouldBlockItem(item) end

---@private
---@nodiscard
---@param sender FarseerPhysics.Dynamics.Fixture
---@param other FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.OnCollision(sender, other, contact) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.Update(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.UpdateBroken(deltaTime, cam) end

---@protected
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.RemoveComponentSpecific() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.SelectiveColliderComponent
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.__new(item, element) end

---@class Barotrauma.Items.Components.AdderComponent: Barotrauma.Items.Components.ArithmeticComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.AdderComponent
CS.Barotrauma.Items.Components.AdderComponent = {}

---@protected
---@nodiscard
---@param signal1 System.Single
---@param signal2 System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.AdderComponent.Calculate(signal1, signal2) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.AdderComponent
function CS.Barotrauma.Items.Components.AdderComponent.__new(item, element) end

---@class Barotrauma.Items.Components.ArithmeticComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field ClampMax System.Single
---@field ClampMin System.Single
---@field TimeFrame System.Single
---@field protected timeSinceReceived System.Single[]
---@field protected receivedSignal System.Single[]
---@field protected timeFrame System.Single
---@field protected signalSender Barotrauma.Character[]
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ArithmeticComponent
CS.Barotrauma.Items.Components.ArithmeticComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ArithmeticComponent.Update(deltaTime, cam) end

---@protected
---@nodiscard
---@param signal1 System.Single
---@param signal2 System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.ArithmeticComponent.Calculate(signal1, signal2) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ArithmeticComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ArithmeticComponent
function CS.Barotrauma.Items.Components.ArithmeticComponent.__new(item, element) end

---@class Barotrauma.Items.Components.AndComponent: Barotrauma.Items.Components.BooleanOperatorComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.AndComponent
CS.Barotrauma.Items.Components.AndComponent = {}

---@protected
---@nodiscard
---@param numTrueInputs System.Int32
---@return System.Boolean
function CS.Barotrauma.Items.Components.AndComponent.GetOutput(numTrueInputs) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.AndComponent
function CS.Barotrauma.Items.Components.AndComponent.__new(item, element) end

---@class Barotrauma.Items.Components.BooleanOperatorComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field TimeFrame System.Single
---@field MaxOutputLength System.Int32
---@field Output System.String
---@field FalseOutput System.String
---@field protected output System.String
---@field protected falseOutput System.String
---@field protected timeSinceReceived System.Single[]
---@field protected timeFrame System.Single
---@field protected signalSender Barotrauma.Character[]
---@field private maxOutputLength System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.BooleanOperatorComponent
CS.Barotrauma.Items.Components.BooleanOperatorComponent = {}

---@protected
---@nodiscard
---@param numTrueInputs System.Int32
---@return System.Boolean
function CS.Barotrauma.Items.Components.BooleanOperatorComponent.GetOutput(numTrueInputs) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.BooleanOperatorComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.BooleanOperatorComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.BooleanOperatorComponent
function CS.Barotrauma.Items.Components.BooleanOperatorComponent.__new(item, element) end

---@class Barotrauma.Items.Components.OrComponent: Barotrauma.Items.Components.BooleanOperatorComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.OrComponent
CS.Barotrauma.Items.Components.OrComponent = {}

---@protected
---@nodiscard
---@param numTrueInputs System.Int32
---@return System.Boolean
function CS.Barotrauma.Items.Components.OrComponent.GetOutput(numTrueInputs) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.OrComponent
function CS.Barotrauma.Items.Components.OrComponent.__new(item, element) end

---@class Barotrauma.Items.Components.XorComponent: Barotrauma.Items.Components.BooleanOperatorComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.XorComponent
CS.Barotrauma.Items.Components.XorComponent = {}

---@protected
---@nodiscard
---@param numTrueInputs System.Int32
---@return System.Boolean
function CS.Barotrauma.Items.Components.XorComponent.GetOutput(numTrueInputs) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.XorComponent
function CS.Barotrauma.Items.Components.XorComponent.__new(item, element) end

---@class Barotrauma.Items.Components.ColorComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field UseHSV System.Boolean
---@field protected receivedSignal System.Single[]
---@field private output System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ColorComponent
CS.Barotrauma.Items.Components.ColorComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.ColorComponent.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.ColorComponent.UpdateOutput() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ColorComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ColorComponent
function CS.Barotrauma.Items.Components.ColorComponent.__new(item, element) end

---@class Barotrauma.Items.Components.ConcatComponent: Barotrauma.Items.Components.StringComponent, Barotrauma.ISerializableEntity
---@field MaxOutputLength System.Int32
---@field Separator System.String
---@field private maxOutputLength System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ConcatComponent
CS.Barotrauma.Items.Components.ConcatComponent = {}

---@protected
---@nodiscard
---@param signal1 System.String
---@param signal2 System.String
---@return System.String
function CS.Barotrauma.Items.Components.ConcatComponent.Calculate(signal1, signal2) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ConcatComponent
function CS.Barotrauma.Items.Components.ConcatComponent.__new(item, element) end

---@class Barotrauma.Items.Components.Connection: System.Object
---@field DisplayName Barotrauma.LocalizedString
---@field DefaultDisplayName Barotrauma.LocalizedString
---@field Wires System.Collections.Generic.IReadOnlyCollection<Barotrauma.Items.Components.Wire>
---@field LastSentSignal Barotrauma.Items.Components.Signal
---@field LastReceivedSignal Barotrauma.Items.Components.Signal
---@field IsPower System.Boolean
---@field Recipients System.Collections.Generic.List<Barotrauma.Items.Components.Connection>
---@field Item Barotrauma.Item
---@field ConnectionPanel Barotrauma.Items.Components.ConnectionPanel
---@field MaxPlayerConnectableWires System.Int32
---@field MaxWires System.Int32
---@field DisplayOrder System.Int32
---@field Name System.String
---@field private _displayName Barotrauma.LocalizedString
---@field DisplayNameOverride Barotrauma.LocalizedString
---@field private wires System.Collections.Generic.HashSet<Barotrauma.Items.Components.Wire>
---@field CircuitBoxConnections System.Collections.Generic.List<Barotrauma.CircuitBoxConnection>
---@field private enumeratingWires System.Boolean
---@field private removedWires System.Collections.Generic.HashSet<Barotrauma.Items.Components.Wire>
---@field private item Barotrauma.Item
---@field IsOutput System.Boolean
---@field Effects System.Collections.Generic.List<Barotrauma.StatusEffect>
---@field LoadedWires System.Collections.Generic.List<System.ValueTuple<System.UInt16, System.Int32 | nil>>
---@field Grid Barotrauma.Items.Components.GridInfo
---@field Priority Barotrauma.Items.Components.PowerPriority
---@field private recipientsDirty System.Boolean
---@field private recipients System.Collections.Generic.List<Barotrauma.Items.Components.Connection>
---@field private DefaultMaxWires System.Int32
---@overload fun(element: Barotrauma.ContentXElement, connectionIndex: System.Int32, connectionPanel: Barotrauma.Items.Components.ConnectionPanel, idRemap: Barotrauma.IdRemap, isItemSwap: System.Boolean): Barotrauma.Items.Components.Connection
CS.Barotrauma.Items.Components.Connection = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.Items.Components.Connection.ToString() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Connection.IsConnectedToSomething() end

function CS.Barotrauma.Items.Components.Connection.SetRecipientsDirty() end

---@private
function CS.Barotrauma.Items.Components.Connection.RefreshRecipients() end

---@nodiscard
---@param it Barotrauma.Item
---@return Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.FindWireByItem(it) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Connection.WireSlotsAvailable() end

---@nodiscard
---@param wire Barotrauma.Items.Components.Wire
---@return System.Boolean
function CS.Barotrauma.Items.Components.Connection.TryAddLink(wire) end

---@param wire Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.DisconnectWire(wire) end

---@param wire Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.ConnectWire(wire) end

---@param signal Barotrauma.Items.Components.Signal
function CS.Barotrauma.Items.Components.Connection.SendSignal(signal) end

---@param signal Barotrauma.Items.Components.Signal
---@param conn Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Connection.SendSignalIntoConnection(signal, conn) end

function CS.Barotrauma.Items.Components.Connection.ClearConnections() end

function CS.Barotrauma.Items.Components.Connection.InitializeFromLoaded() end

---@param parentElement System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Connection.Save(parentElement) end

---@param element Barotrauma.ContentXElement
---@param connectionIndex System.Int32
---@param connectionPanel Barotrauma.Items.Components.ConnectionPanel
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
---@return Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Connection.__new(element, connectionIndex, connectionPanel, idRemap, isItemSwap) end

---@class Barotrauma.Items.Components.DelayComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field Delay System.Single
---@field ResetWhenSignalReceived System.Boolean
---@field ResetWhenDifferentSignalReceived System.Boolean
---@field private signalQueueSize System.Int32
---@field private delayTicks System.Int32
---@field private signalQueue System.Collections.Generic.Queue<Barotrauma.Items.Components.DelayComponent.DelayedSignal>
---@field private prevQueuedSignal Barotrauma.Items.Components.DelayComponent.DelayedSignal
---@field private delay System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.DelayComponent
CS.Barotrauma.Items.Components.DelayComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.DelayComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.DelayComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.DelayComponent
function CS.Barotrauma.Items.Components.DelayComponent.__new(item, element) end

---@class Barotrauma.Items.Components.DemultiplexerComponent: Barotrauma.Items.Components.ConnectionSelectorComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field protected InputNameSetConnection System.String
---@field protected InputNameMoveInput System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.DemultiplexerComponent
CS.Barotrauma.Items.Components.DemultiplexerComponent = {}

function CS.Barotrauma.Items.Components.DemultiplexerComponent.OnItemLoaded() end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.DemultiplexerComponent.ReceiveSignal(signal, connection) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.DemultiplexerComponent.Update(deltaTime, cam) end

---@protected
---@nodiscard
---@param connectionIndex System.Int32
---@return System.String
function CS.Barotrauma.Items.Components.DemultiplexerComponent.GetConnectionName(connectionIndex) end

---@protected
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.Connection>
function CS.Barotrauma.Items.Components.DemultiplexerComponent.GetConnections() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.DemultiplexerComponent
function CS.Barotrauma.Items.Components.DemultiplexerComponent.__new(item, element) end

---@class Barotrauma.Items.Components.DivideComponent: Barotrauma.Items.Components.ArithmeticComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.DivideComponent
CS.Barotrauma.Items.Components.DivideComponent = {}

---@protected
---@nodiscard
---@param signal1 System.Single
---@param signal2 System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.DivideComponent.Calculate(signal1, signal2) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.DivideComponent
function CS.Barotrauma.Items.Components.DivideComponent.__new(item, element) end

---@class Barotrauma.Items.Components.EqualsComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field MaxOutputLength System.Int32
---@field Output System.String
---@field FalseOutput System.String
---@field Value1 System.String
---@field Value2 System.String
---@field TimeFrame System.Single
---@field protected output System.String
---@field protected falseOutput System.String
---@field protected timeSinceReceived System.Single[]
---@field protected receivedSignal System.String[]
---@field private signalSender Barotrauma.Character[]
---@field protected timeFrame System.Single
---@field private maxOutputLength System.Int32
---@field private value1 System.String
---@field private value2 System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.EqualsComponent
CS.Barotrauma.Items.Components.EqualsComponent = {}

---@protected
---@nodiscard
---@param index System.Int32
---@param value System.String
---@return System.String
function CS.Barotrauma.Items.Components.EqualsComponent.OnFixedValueChanged(index, value) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.EqualsComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.EqualsComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.EqualsComponent
function CS.Barotrauma.Items.Components.EqualsComponent.__new(item, element) end

---@class Barotrauma.Items.Components.ExponentiationComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field Exponent System.Single
---@field private exponent System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ExponentiationComponent
CS.Barotrauma.Items.Components.ExponentiationComponent = {}

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ExponentiationComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ExponentiationComponent
function CS.Barotrauma.Items.Components.ExponentiationComponent.__new(item, element) end

---@class Barotrauma.Items.Components.FunctionComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field Function Barotrauma.Items.Components.FunctionComponent.FunctionType
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.FunctionComponent
CS.Barotrauma.Items.Components.FunctionComponent = {}

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.FunctionComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.FunctionComponent
function CS.Barotrauma.Items.Components.FunctionComponent.__new(item, element) end

---@class Barotrauma.Items.Components.GreaterComponent: Barotrauma.Items.Components.EqualsComponent, Barotrauma.ISerializableEntity
---@field private receivedValue1 System.Single
---@field private receivedValue2 System.Single
---@field private fixedValue1 System.Single
---@field private fixedValue2 System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.GreaterComponent
CS.Barotrauma.Items.Components.GreaterComponent = {}

---@protected
---@nodiscard
---@param index System.Int32
---@param value System.String
---@return System.String
function CS.Barotrauma.Items.Components.GreaterComponent.OnFixedValueChanged(index, value) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.GreaterComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.GreaterComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.GreaterComponent
function CS.Barotrauma.Items.Components.GreaterComponent.__new(item, element) end

---@class Barotrauma.Items.Components.ModuloComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field Modulus System.Single
---@field private modulus System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.ModuloComponent
CS.Barotrauma.Items.Components.ModuloComponent = {}

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ModuloComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.ModuloComponent
function CS.Barotrauma.Items.Components.ModuloComponent.__new(item, element) end

---@class Barotrauma.Items.Components.MotionSensor: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field MotionDetected System.Boolean
---@field Target Barotrauma.Items.Components.MotionSensor.TargetType
---@field TargetCharacters System.String
---@field IgnoreDead System.Boolean
---@field RangeX System.Single
---@field RangeY System.Single
---@field DetectOffset Microsoft.Xna.Framework.Vector2
---@field TransformedDetectOffset Microsoft.Xna.Framework.Vector2
---@field UpdateInterval System.Single
---@field MaxOutputLength System.Int32
---@field Output System.String
---@field FalseOutput System.String
---@field MinimumVelocity System.Single
---@field DetectOwnMotion System.Boolean
---@field private rangeX System.Single
---@field private rangeY System.Single
---@field private detectOffset Microsoft.Xna.Framework.Vector2
---@field private updateTimer System.Single
---@field private triggerFromHumans System.Boolean
---@field private triggerFromMonsters System.Boolean
---@field private triggerFromPets System.Boolean
---@field private triggerFromWalls System.Boolean
---@field private triggerFromSubs System.Boolean
---@field private triggerFromOutposts System.Boolean
---@field private _target Barotrauma.Items.Components.MotionSensor.TargetType
---@field private targetCharacters System.Collections.Generic.HashSet<Barotrauma.Identifier>
---@field private maxOutputLength System.Int32
---@field private output System.String
---@field private falseOutput System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.MotionSensor
CS.Barotrauma.Items.Components.MotionSensor = {}

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.MotionSensor.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.MotionSensor.Update(deltaTime, cam) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.MotionSensor.TriggersOn(character) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@param triggerFromHumans System.Boolean
---@param triggerFromPets System.Boolean
---@param triggerFromMonsters System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.MotionSensor.TriggersOn(character, triggerFromHumans, triggerFromPets, triggerFromMonsters) end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.MotionSensor.Save(parentElement) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.MotionSensor
function CS.Barotrauma.Items.Components.MotionSensor.__new(item, element) end

---@class Barotrauma.Items.Components.MultiplexerComponent: Barotrauma.Items.Components.ConnectionSelectorComponent, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field protected InputNameSetConnection System.String
---@field protected InputNameMoveInput System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.MultiplexerComponent
CS.Barotrauma.Items.Components.MultiplexerComponent = {}

function CS.Barotrauma.Items.Components.MultiplexerComponent.OnItemLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.MultiplexerComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.MultiplexerComponent.ReceiveSignal(signal, connection) end

---@protected
---@nodiscard
---@param connectionIndex System.Int32
---@return System.String
function CS.Barotrauma.Items.Components.MultiplexerComponent.GetConnectionName(connectionIndex) end

---@protected
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.Connection>
function CS.Barotrauma.Items.Components.MultiplexerComponent.GetConnections() end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.MultiplexerComponent
function CS.Barotrauma.Items.Components.MultiplexerComponent.__new(item, element) end

---@class Barotrauma.Items.Components.MultiplyComponent: Barotrauma.Items.Components.ArithmeticComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.MultiplyComponent
CS.Barotrauma.Items.Components.MultiplyComponent = {}

---@protected
---@nodiscard
---@param signal1 System.Single
---@param signal2 System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.MultiplyComponent.Calculate(signal1, signal2) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.MultiplyComponent
function CS.Barotrauma.Items.Components.MultiplyComponent.__new(item, element) end

---@class Barotrauma.Items.Components.NotComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field ContinuousOutput System.Boolean
---@field private signalReceived System.Boolean
---@field private continuousOutput System.Boolean
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.NotComponent
CS.Barotrauma.Items.Components.NotComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.NotComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.NotComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.NotComponent
function CS.Barotrauma.Items.Components.NotComponent.__new(item, element) end

---@class Barotrauma.Items.Components.OscillatorComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field OutputType Barotrauma.Items.Components.OscillatorComponent.WaveType
---@field Frequency System.Single
---@field private frequency System.Single
---@field private phase System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.OscillatorComponent
CS.Barotrauma.Items.Components.OscillatorComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.OscillatorComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.OscillatorComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.OscillatorComponent
function CS.Barotrauma.Items.Components.OscillatorComponent.__new(item, element) end

---@class Barotrauma.Items.Components.OxygenDetector: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field OxygenSignal System.String
---@field private prevSentOxygenValue System.Int32
---@field LowOxygenPercentage System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.OxygenDetector
CS.Barotrauma.Items.Components.OxygenDetector = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenDetector.Update(deltaTime, cam) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.OxygenDetector
function CS.Barotrauma.Items.Components.OxygenDetector.__new(item, element) end

---@class Barotrauma.Items.Components.RegExFindComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field MaxOutputLength System.Int32
---@field Output System.String
---@field UseCaptureGroup System.Boolean
---@field OutputEmptyCaptureGroup System.Boolean
---@field FalseOutput System.String
---@field ContinuousOutput System.Boolean
---@field Expression System.String
---@field private stopwatch System.Diagnostics.Stopwatch
---@field private timedOut System.Boolean
---@field private timeOutsInARow System.Int32
---@field private expression System.String
---@field private receivedSignal System.String
---@field private previousReceivedSignal System.String
---@field private previousResult System.Boolean
---@field private previousGroups System.Text.RegularExpressions.GroupCollection
---@field private regex System.Text.RegularExpressions.Regex
---@field private nonContinuousOutputSent System.Boolean
---@field private maxOutputLength System.Int32
---@field private output System.String
---@field private timeout System.TimeSpan
---@field private shortTimeout System.TimeSpan
---@field private MaxTimeOutsInARow System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.RegExFindComponent
CS.Barotrauma.Items.Components.RegExFindComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.RegExFindComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.RegExFindComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.RegExFindComponent
function CS.Barotrauma.Items.Components.RegExFindComponent.__new(item, element) end

---@class Barotrauma.Items.Components.RelayComponent: Barotrauma.Items.Components.PowerTransfer, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field protected Priority Barotrauma.Items.Components.PowerPriority
---@field DisplayLoad System.Single
---@field MaxPower System.Single
---@field IsOn System.Boolean
---@field private maxPower System.Single
---@field private isOn System.Boolean
---@field private prevVoltage System.Single
---@field private newVoltage System.Single | nil
---@field private internalLoadBuffer System.Single
---@field private prevInternalLoad System.Single
---@field private prevExternalLoad System.Single
---@field private bufferDiff System.Single
---@field private thirdInverseMax System.Single
---@field private loadEqnConstant System.Single
---@field private connectionPairs System.Collections.Generic.Dictionary<System.String, System.String>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.RelayComponent
CS.Barotrauma.Items.Components.RelayComponent = {}

---@private
function CS.Barotrauma.Items.Components.RelayComponent.SetLoadFormulaValues() end

function CS.Barotrauma.Items.Components.RelayComponent.OnItemLoaded() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.RelayComponent.Update(deltaTime, cam) end

---@nodiscard
---@param connection? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.RelayComponent.GetCurrentPowerConsumption(connection) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.RelayComponent.RelayCanOutput() end

---@nodiscard
---@param connection Barotrauma.Items.Components.Connection
---@param load? System.Single
---@return Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.RelayComponent.MinMaxPowerOut(connection, load) end

---@nodiscard
---@param connection Barotrauma.Items.Components.Connection
---@param power System.Single
---@param minMaxPower Barotrauma.Items.Components.PowerRange
---@param load System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.RelayComponent.GetConnectionPowerOut(connection, power, minMaxPower, load) end

---@param conn Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.RelayComponent.GridResolved(conn) end

---@private
---@param addToBuffer System.Single
---@param newVoltage System.Single
function CS.Barotrauma.Items.Components.RelayComponent.UpdateBuffer(addToBuffer, newVoltage) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.RelayComponent.ReceiveSignal(signal, connection) end

---@param on System.Boolean
---@param isNetworkMessage System.Boolean
function CS.Barotrauma.Items.Components.RelayComponent.SetState(on, isNetworkMessage) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.RelayComponent.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param sendingTime System.Single
function CS.Barotrauma.Items.Components.RelayComponent.ClientEventRead(msg, sendingTime) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.RelayComponent
function CS.Barotrauma.Items.Components.RelayComponent.__new(item, element) end

---@class Barotrauma.Items.Components.Signal: System.ValueType
---@field TimeSinceCreated System.Double
---@field value System.String
---@field stepsTaken System.Int32
---@field sender Barotrauma.Character
---@field source Barotrauma.Item
---@field power System.Single
---@field strength System.Single
---@field CreationTime System.Double
CS.Barotrauma.Items.Components.Signal = {}

---@package
---@nodiscard
---@param stepsTaken System.Int32
---@return Barotrauma.Items.Components.Signal
function CS.Barotrauma.Items.Components.Signal.WithStepsTaken(stepsTaken) end

---@class Barotrauma.Items.Components.SignalCheckComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field MaxOutputLength System.Int32
---@field Output System.String
---@field FalseOutput System.String
---@field TargetSignal System.String
---@field private maxOutputLength System.Int32
---@field private output System.String
---@field private falseOutput System.String
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.SignalCheckComponent
CS.Barotrauma.Items.Components.SignalCheckComponent = {}

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.SignalCheckComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.SignalCheckComponent
function CS.Barotrauma.Items.Components.SignalCheckComponent.__new(item, element) end

---@class Barotrauma.Items.Components.SmokeDetector: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field FireInRange System.Boolean
---@field MaxOutputLength System.Int32
---@field Output System.String
---@field FalseOutput System.String
---@field private fireCheckTimer System.Single
---@field private maxOutputLength System.Int32
---@field private output System.String
---@field private falseOutput System.String
---@field private FireCheckInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.SmokeDetector
CS.Barotrauma.Items.Components.SmokeDetector = {}

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.SmokeDetector.IsFireInRange() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.SmokeDetector.Update(deltaTime, cam) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.SmokeDetector
function CS.Barotrauma.Items.Components.SmokeDetector.__new(item, element) end

---@class Barotrauma.Items.Components.StringComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field TimeFrame System.Single
---@field protected timeSinceReceived System.Single[]
---@field protected receivedSignal System.String[]
---@field protected timeFrame System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.StringComponent
CS.Barotrauma.Items.Components.StringComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.StringComponent.Update(deltaTime, cam) end

---@protected
---@nodiscard
---@param signal1 System.String
---@param signal2 System.String
---@return System.String
function CS.Barotrauma.Items.Components.StringComponent.Calculate(signal1, signal2) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.StringComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.StringComponent
function CS.Barotrauma.Items.Components.StringComponent.__new(item, element) end

---@class Barotrauma.Items.Components.SubtractComponent: Barotrauma.Items.Components.ArithmeticComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.SubtractComponent
CS.Barotrauma.Items.Components.SubtractComponent = {}

---@protected
---@nodiscard
---@param signal1 System.Single
---@param signal2 System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.SubtractComponent.Calculate(signal1, signal2) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.SubtractComponent
function CS.Barotrauma.Items.Components.SubtractComponent.__new(item, element) end

---@class Barotrauma.Items.Components.TerminalMessage: System.ValueType
---@field Text System.String
---@field Color Microsoft.Xna.Framework.Color
---@field IsWelcomeMessage System.Boolean
---@overload fun(text: System.String, color: Microsoft.Xna.Framework.Color, isWelcomeMessage: System.Boolean): Barotrauma.Items.Components.TerminalMessage
CS.Barotrauma.Items.Components.TerminalMessage = {}

---@return nil
---@return System.String # text
---@return Microsoft.Xna.Framework.Color # color
function CS.Barotrauma.Items.Components.TerminalMessage.Deconstruct() end

---@param text System.String
---@param color Microsoft.Xna.Framework.Color
---@param isWelcomeMessage System.Boolean
---@return Barotrauma.Items.Components.TerminalMessage
function CS.Barotrauma.Items.Components.TerminalMessage.__new(text, color, isWelcomeMessage) end

---@class Barotrauma.Items.Components.TrigonometricFunctionComponent: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field Function Barotrauma.Items.Components.TrigonometricFunctionComponent.FunctionType
---@field UseRadians System.Boolean
---@field private receivedSignal System.Single[]
---@field private timeSinceReceived System.Single[]
---@field protected signalSender Barotrauma.Character
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.TrigonometricFunctionComponent
CS.Barotrauma.Items.Components.TrigonometricFunctionComponent = {}

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.Update(deltaTime, cam) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.ReceiveSignal(signal, connection) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.TrigonometricFunctionComponent
function CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.__new(item, element) end

---@class Barotrauma.Items.Components.WaterDetector: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field MaxOutputLength System.Int32
---@field Output System.String
---@field FalseOutput System.String
---@field WaterDetected System.Boolean
---@field WaterPercentage System.Int32
---@field private prevSentWaterPercentageValue System.Int32
---@field private waterPercentageSignal System.String
---@field private isInWater System.Boolean
---@field private stateSwitchDelay System.Single
---@field private maxOutputLength System.Int32
---@field private output System.String
---@field private falseOutput System.String
---@field private StateSwitchInterval System.Single
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.WaterDetector
CS.Barotrauma.Items.Components.WaterDetector = {}

---@nodiscard
---@param hull Barotrauma.Hull
---@return System.Int32
function CS.Barotrauma.Items.Components.WaterDetector.GetWaterPercentage(hull) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.WaterDetector.Update(deltaTime, cam) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.WaterDetector
function CS.Barotrauma.Items.Components.WaterDetector.__new(item, element) end

---@class Barotrauma.Items.Components.StatusEffectEnumerable: System.ValueType
---@overload fun(list: System.Collections.Generic.List<Barotrauma.StatusEffect>, item: Barotrauma.Item): Barotrauma.Items.Components.StatusEffectEnumerable
CS.Barotrauma.Items.Components.StatusEffectEnumerable = {}

---@nodiscard
---@return Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator
function CS.Barotrauma.Items.Components.StatusEffectEnumerable.GetEnumerator() end

---@private
---@nodiscard
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<Barotrauma.StatusEffect>
function CS.Barotrauma.Items.Components.StatusEffectEnumerable.GetEnumerator() end

---@param list System.Collections.Generic.List<Barotrauma.StatusEffect>
---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.StatusEffectEnumerable
function CS.Barotrauma.Items.Components.StatusEffectEnumerable.__new(list, item) end

---@class Barotrauma.Items.Components.StatusHUD: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.StatusHUD
CS.Barotrauma.Items.Components.StatusHUD = {}

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.StatusHUD
function CS.Barotrauma.Items.Components.StatusHUD.__new(item, element) end

---@class Barotrauma.Items.Components.Turret: Barotrauma.Items.Components.Powered, Barotrauma.ISerializableEntity, Barotrauma.Items.Components.IDrawableComponent, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field ActiveProjectiles System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.Projectile>
---@field User Barotrauma.Character
---@field IsBeingActivelyUsed System.Boolean
---@field IsReloading System.Boolean
---@field BarrelRotation System.Single
---@field FixedFiringRotation System.Single
---@field FiringRotation System.Single
---@field FixedFiringPos Microsoft.Xna.Framework.Vector2
---@field TransformedBarrelPos Microsoft.Xna.Framework.Vector2
---@field DamageMultiplier System.Single
---@field ProjectileCount System.Int32
---@field LaunchWithoutProjectile System.Boolean
---@field LaunchWithoutRequiredItemsInLoaders System.Boolean
---@field FiringRotationSpeedModifier System.Single
---@field SingleChargedShot System.Boolean
---@field BaseRotation System.Single
---@field AIRange System.Single
---@field MaxAngleOffset System.Single
---@field AICurrentTargetPriorityMultiplier System.Single
---@field AIKeepAimingWhenProjectilesActive System.Boolean
---@field AIMinAimDistance System.Single
---@field AIMaxActiveProjectiles System.Int32
---@field MaxActiveProjectiles System.Int32
---@field LastFiredTime System.Single
---@field MaxActiveProjectilesReached System.Boolean
---@field AIMaxActiveProjectilesReached System.Boolean
---@field OffsetOnSelectedMultiplier System.Single
---@field Reload System.Single
---@field ReloadWhenOutOfPower System.Single
---@field ShotsPerBurst System.Int32
---@field DelayBetweenBursts System.Single
---@field RetractionDurationMultiplier System.Single
---@field RecoilTime System.Single
---@field RetractionDelay System.Single
---@field RotationLimits Microsoft.Xna.Framework.Vector2
---@field SpringStiffnessLowSkill System.Single
---@field SpringStiffnessHighSkill System.Single
---@field SpringDampingLowSkill System.Single
---@field SpringDampingHighSkill System.Single
---@field RotationSpeedLowSkill System.Single
---@field RotationSpeedHighSkill System.Single
---@field HudTint Microsoft.Xna.Framework.Color
---@field AutoOperate System.Boolean
---@field AllowAutoOperateWithWiring System.Boolean
---@field RandomAimAmount System.Single
---@field RandomAimMinTime System.Single
---@field RandomAimMaxTime System.Single
---@field RandomMovement System.Boolean
---@field AimDelay System.Boolean
---@field TargetCharacters System.Boolean
---@field TargetMonsters System.Boolean
---@field TargetHumans System.Boolean
---@field TargetSubmarines System.Boolean
---@field TargetItems System.Boolean
---@field FriendlyTag Barotrauma.Identifier
---@field FriendlyTeamType Barotrauma.Items.Components.Turret.TeamType
---@field BarrelPos Microsoft.Xna.Framework.Vector2
---@field MaxChargeTime System.Single
---@field CurrentMaxChargeTime System.Single
---@field FiringOffset Microsoft.Xna.Framework.Vector2
---@field AlternatingFiringOffset System.Boolean
---@field LaunchImpulse System.Single
---@field Spread System.Single
---@field LastLaunchedTurretAmmo Barotrauma.Items.Components.TurretAmmo
---@field private barrelSprite Barotrauma.Sprite
---@field private railSprite Barotrauma.Sprite
---@field private barrelSpriteBroken Barotrauma.Sprite
---@field private railSpriteBroken Barotrauma.Sprite
---@field private chargeSprites System.Collections.Generic.List<Barotrauma.Items.Components.Turret.ChargeSprite>
---@field private spinningBarrelSprites System.Collections.Generic.List<Barotrauma.Sprite>
---@field private barrelPos Microsoft.Xna.Framework.Vector2
---@field private transformedBarrelPos Microsoft.Xna.Framework.Vector2
---@field private targetRotation System.Single
---@field private reload System.Single
---@field private lastLaunchReload System.Single
---@field private shotCounter System.Int32
---@field private minRotation System.Single
---@field private maxRotation System.Single
---@field private cam Barotrauma.Camera
---@field private angularVelocity System.Single
---@field private failedLaunchAttempts System.Int32
---@field private currentChargeTime System.Single
---@field private tryingToCharge System.Boolean
---@field private lastLineOfSightCheck System.ValueTuple<FarseerPhysics.Dynamics.Body, FarseerPhysics.Dynamics.Body, System.Double>
---@field private lastCanSeeTargetCheck System.ValueTuple<Barotrauma.Character, System.Boolean, System.Double>
---@field private currentChargingState Barotrauma.Items.Components.Turret.ChargingState
---@field private activeProjectiles System.Collections.Generic.List<Barotrauma.Items.Components.Projectile>
---@field private _user Barotrauma.Character
---@field private resetUserTimer System.Single
---@field private resetActiveUserTimer System.Single
---@field private hasBeenActivelyUsed System.Boolean
---@field private aiFindTargetTimer System.Single
---@field private currentTarget Barotrauma.ISpatialEntity
---@field private projectileSpeed System.Single
---@field private previousAmmo Barotrauma.Item
---@field private currentLoaderIndex System.Int32
---@field private lightComponents System.Collections.Generic.List<Barotrauma.Items.Components.LightComponent>
---@field private lastProjectile Barotrauma.Items.Components.Projectile
---@field private isSlowTurret System.Boolean
---@field private barrelRotation System.Single
---@field private transformedFixedFiringPos Microsoft.Xna.Framework.Vector2
---@field private fixedFiringPos Microsoft.Xna.Framework.Vector2
---@field private useFixedFiringPos System.Boolean
---@field private prevScale System.Single
---@field private prevBaseRotation System.Single
---@field private _maxAngleOffset System.Single
---@field private flipFiringOffset System.Boolean
---@field private isUseBeingCalled System.Boolean
---@field private waitTimer System.Single
---@field private randomAimTimer System.Single
---@field private prevTargetRotation System.Single
---@field private updateTimer System.Single
---@field private updatePending System.Boolean
---@field private receivedPositionSignal System.Boolean
---@field private receivedPositionSignalPrevFrame System.Boolean
---@field private loadedRotationLimits Microsoft.Xna.Framework.Vector2 | nil
---@field private loadedBaseRotation System.Single | nil
---@field private loadedFriendlyTeamType Barotrauma.Items.Components.Turret.TeamType | nil
---@field private LaunchWithoutProjectileId System.UInt16
---@field private LineOfSightCheckInterval System.Single
---@field private ResetUserAfter System.Single
---@field private ResetActiveUseAfter System.Single
---@field private CrewAiFindTargetMaxInterval System.Single
---@field private CrewAIFindTargetMinInverval System.Single
---@field private MinimumProjectileVelocityForAimAhead System.Single
---@field private MaximumAimAhead System.Single
---@field private TinkeringPowerCostReduction System.Single
---@field private TinkeringDamageIncrease System.Single
---@field private TinkeringReloadDecrease System.Single
---@field private SetAutoOperateConnection System.String
---@field private ToggleAutoOperateConnection System.String
---@field private projectiles System.Collections.Generic.List<Barotrauma.Items.Components.Projectile>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Turret
CS.Barotrauma.Items.Components.Turret = {}

---@private
function CS.Barotrauma.Items.Components.Turret.UpdateTransformedBarrelPos() end

---@nodiscard
---@param rotationRad System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetTransformedBarrelPos(rotationRad) end

---@nodiscard
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetTransformedBarrelWorldPosition() end

---@nodiscard
---@param rotationRad System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetTransformedFixedFiringPos(rotationRad) end

function CS.Barotrauma.Items.Components.Turret.OnMapLoaded() end

---@private
function CS.Barotrauma.Items.Components.Turret.FindLightComponents() end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Turret.Update(deltaTime, cam) end

function CS.Barotrauma.Items.Components.Turret.UpdateLightComponents() end

---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.Use(deltaTime, character) end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Turret.GetPowerRequiredToShoot() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.HasPowerToShoot() end

---@nodiscard
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetFiringDirection() end

---@private
---@nodiscard
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetBarrelDirection() end

---@private
---@nodiscard
---@param deltaTime System.Single
---@param character? Barotrauma.Character
---@param ignorePower? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.TryLaunch(deltaTime, character, ignorePower) end

---@private
---@param projectile Barotrauma.Item
---@param user? Barotrauma.Character
---@param launchRotation? System.Single | nil
---@param tinkeringStrength? System.Single
function CS.Barotrauma.Items.Components.Turret.Launch(projectile, user, launchRotation, tinkeringStrength) end

---@private
---@param projectile Barotrauma.Items.Components.Projectile
function CS.Barotrauma.Items.Components.Turret.TryDetermineProjectileSpeed(projectile) end

---@private
---@param container Barotrauma.Items.Components.ItemContainer
function CS.Barotrauma.Items.Components.Turret.ShiftItemsInProjectileContainer(container) end

---@private
---@nodiscard
---@return System.Single
function CS.Barotrauma.Items.Components.Turret.GetTargetPriorityModifier() end

---@param deltaTime System.Single
---@param ignorePower System.Boolean
---@param friendlyTag? Barotrauma.Identifier
---@param ignoreTeam? System.Boolean
function CS.Barotrauma.Items.Components.Turret.UpdateAutoOperate(deltaTime, ignorePower, friendlyTag, ignoreTeam) end

---@nodiscard
---@param deltaTime System.Single
---@param character Barotrauma.Character
---@param objective Barotrauma.AIObjectiveOperateItem
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.CrewAIOperate(deltaTime, character, objective) end

---@private
---@nodiscard
---@param targetPos Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.IsPointingTowards(targetPos) end

---@private
---@nodiscard
---@param target Barotrauma.Item
---@param sqrDist System.Single
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.IsTargetItemCloseEnough(target, sqrDist) end

---@nodiscard
---@param conn? Barotrauma.Items.Components.Connection
---@return System.Single
function CS.Barotrauma.Items.Components.Turret.GetCurrentPowerConsumption(conn) end

---@private
---@nodiscard
---@param otherTeam Barotrauma.CharacterTeamType
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.IsFriendlyTeam(otherTeam) end

---@private
---@nodiscard
---@param target Barotrauma.ISpatialEntity
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.IsValidTarget(target) end

---@private
---@nodiscard
---@param sub Barotrauma.Submarine
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.ShouldAttackOutpost(sub) end

---@private
---@nodiscard
---@return Barotrauma.CharacterTeamType
function CS.Barotrauma.Items.Components.Turret.GetTurretTeam() end

---@private
---@nodiscard
---@param target Barotrauma.Character
---@param friendlyTag Barotrauma.Identifier
---@param ignoreTeam System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.IsValidTargetForAutoOperate(target, friendlyTag, ignoreTeam) end

---@private
---@nodiscard
---@param targetBody FarseerPhysics.Dynamics.Body
---@param friendlyTag? Barotrauma.Identifier
---@param targetSubmarines? System.Boolean
---@param allowShootingIfNothingInWay? System.Boolean
---@param ignoreTeam? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.CanShoot(targetBody, friendlyTag, targetSubmarines, allowShootingIfNothingInWay, ignoreTeam) end

---@private
---@nodiscard
---@param submarine Barotrauma.Submarine
---@param targetCharacter Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.IsAllowedToShootAtSub(submarine, targetCharacter) end

---@private
---@nodiscard
---@param start Microsoft.Xna.Framework.Vector2
---@param __end__ Microsoft.Xna.Framework.Vector2
---@return FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Items.Components.Turret.CheckLineOfSight(start, __end__) end

---@nodiscard
---@param useOffset? System.Boolean
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetBarrelFiringPosition(useOffset) end

---@nodiscard
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetFixedFiringPosition() end

---@nodiscard
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetFiringPosition() end

---@private
---@nodiscard
---@param targetRot System.Single
---@param chargeRatio System.Single
---@return System.Single
function CS.Barotrauma.Items.Components.Turret.CalculateChargeRotation(targetRot, chargeRatio) end

---@private
---@nodiscard
---@param offset Microsoft.Xna.Framework.Vector2
---@param rotation System.Single
---@param chargeRatio System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.CalculateChargePositionOffset(offset, rotation, chargeRatio) end

---@private
---@nodiscard
---@param angle System.Single
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.IsWithinAimingRadius(angle) end

---@nodiscard
---@overload fun(target: Microsoft.Xna.Framework.Vector2, targetSize: Microsoft.Xna.Framework.Vector2): System.Boolean
---@param target Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.Items.Components.Turret.IsWithinAimingRadius(target) end

---@protected
function CS.Barotrauma.Items.Components.Turret.RemoveComponentSpecific() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Item>
function CS.Barotrauma.Items.Components.Turret.GetLinkedLoaders() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Items.Components.Projectile>
function CS.Barotrauma.Items.Components.Turret.GetLoadedProjectiles() end

---@nodiscard
---@return Barotrauma.Items.Components.TurretAmmo
function CS.Barotrauma.Items.Components.Turret.GetActiveTurretAmmo() end

---@private
---@nodiscard
---@return Barotrauma.Item
function CS.Barotrauma.Items.Components.Turret.GetActiveAmmo() end

---@private
---@param projectileContainer Barotrauma.Item
---@param projectiles System.Collections.Generic.List<Barotrauma.Items.Components.Projectile>
---@return nil
---@return System.Boolean # stopSearching
function CS.Barotrauma.Items.Components.Turret.CheckProjectileContainer(projectileContainer, projectiles) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Turret.FlipX(relativeToSub) end

---@param relativeToSub System.Boolean
function CS.Barotrauma.Items.Components.Turret.FlipY(relativeToSub) end

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Turret.ReceiveSignal(signal, connection) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Turret.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Turret.OnItemLoaded() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Turret.ServerEventWrite(msg, c, extraData) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Turret
function CS.Barotrauma.Items.Components.Turret.__new(item, element) end

---@class Barotrauma.Items.Components.TurretAmmo: Barotrauma.Items.Components.ItemComponent, Barotrauma.ISerializableEntity
---@field ReloadMultiplier System.Single
---@field MaxChargeTimeMultiplier System.Single
---@field PowerConsumptionMultiplier System.Single
---@field StructureFixAmountMultiplier System.Single
---@field DischargeRangeMultiplier System.Single
---@field DischargeRaycastRangeMultiplier System.Single
---@field DischargeDurationMultiplier System.Single
---@field DischargeWallRangeMultiplier System.Single
---@field LineColor Microsoft.Xna.Framework.Color | nil
---@field LineWidthMultiplier System.Single
---@field LineParticle Barotrauma.Identifier
---@field DischargeColor1 Microsoft.Xna.Framework.Color | nil
---@field DischargeColor2 Microsoft.Xna.Framework.Color | nil
---@field DischargeSparkColor Microsoft.Xna.Framework.Color | nil
---@field DischargeElectricityScale Microsoft.Xna.Framework.Vector2 | nil
---@field DischargeMainArcVariance System.Single | nil
---@field DischargeChildArcVariance System.Single | nil
---@field private particleEmitterColors System.Collections.Generic.Dictionary<Barotrauma.Identifier, Microsoft.Xna.Framework.Color>
---@field private lightColors System.Collections.Generic.Dictionary<Barotrauma.Identifier, Microsoft.Xna.Framework.Color>
---@field private hitStatusEffects System.Collections.Generic.List<Barotrauma.StatusEffect>
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.TurretAmmo
CS.Barotrauma.Items.Components.TurretAmmo = {}

---@nodiscard
---@param emitterId Barotrauma.Identifier
---@return Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.TurretAmmo.GetParticleEmitterColor(emitterId) end

---@nodiscard
---@param lightComponentId Barotrauma.Identifier
---@return Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.TurretAmmo.GetLightColor(lightComponentId) end

---@nodiscard
---@param type Barotrauma.ActionType
---@return System.Collections.Generic.IEnumerable<Barotrauma.StatusEffect>
function CS.Barotrauma.Items.Components.TurretAmmo.GetHitStatusEffects(type) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.TurretAmmo
function CS.Barotrauma.Items.Components.TurretAmmo.__new(item, element) end

---@class Barotrauma.Items.Components.Wearable: Barotrauma.Items.Components.Pickable, Barotrauma.ISerializableEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field ProstheticsLimbTypes System.Collections.Generic.IEnumerable<Barotrauma.LimbType>
---@field ProstheticForLimbs System.Collections.Generic.IEnumerable<Barotrauma.Limb>
---@field DamageModifiers System.Collections.Generic.IEnumerable<Barotrauma.DamageModifier>
---@field AutoEquipWhenFull System.Boolean
---@field DisplayContainedStatus System.Boolean
---@field AllowUseWhenWorn System.Boolean
---@field Variant System.Int32
---@field private wearableElements Barotrauma.ContentXElement[]
---@field private wearableSprites Barotrauma.WearableSprite[]
---@field private limbType Barotrauma.LimbType[]
---@field private hadRequiredItems System.Boolean
---@field private prostheticsLimbTypes Barotrauma.LimbType[]
---@field private prostheticForLimbs System.Collections.Generic.List<Barotrauma.Limb>
---@field private damageModifiers System.Collections.Generic.List<Barotrauma.DamageModifier>
---@field SkillModifiers System.Collections.Generic.Dictionary<Barotrauma.Identifier, System.Single>
---@field WearableStatValues System.Collections.Generic.Dictionary<Barotrauma.StatTypes, System.Single>
---@field Variants System.Int32
---@field private variant System.Int32
---@field PressureProtection System.Single
---@field private loadedVariant System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement): Barotrauma.Items.Components.Wearable
CS.Barotrauma.Items.Components.Wearable = {}

---@overload fun(character: Barotrauma.Character, disableEquipEffects: System.Boolean)
---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Wearable.Equip(character) end

---@private
---@nodiscard
---@param character Barotrauma.Character
---@param disableEquipEffects? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Items.Components.Wearable.TryEquipProsthetic(character, disableEquipEffects) end

---@private
---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Wearable.UnequipProsthetic(character) end

---@param dropper Barotrauma.Character
---@param setTransform? System.Boolean
function CS.Barotrauma.Items.Components.Wearable.Drop(dropper, setTransform) end

---@param character Barotrauma.Character
function CS.Barotrauma.Items.Components.Wearable.Unequip(character) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Wearable.UpdateBroken(deltaTime, cam) end

---@param deltaTime System.Single
---@param cam Barotrauma.Camera
function CS.Barotrauma.Items.Components.Wearable.Update(deltaTime, cam) end

---@protected
function CS.Barotrauma.Items.Components.Wearable.RemoveComponentSpecific() end

---@nodiscard
---@param parentElement System.Xml.Linq.XElement
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Wearable.Save(parentElement) end

---@param componentElement Barotrauma.ContentXElement
---@param usePrefabValues System.Boolean
---@param idRemap Barotrauma.IdRemap
---@param isItemSwap System.Boolean
function CS.Barotrauma.Items.Components.Wearable.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Wearable.OnItemLoaded() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Wearable.ServerEventWrite(msg, c, extraData) end

---@param msg Barotrauma.Networking.IReadMessage
---@param sendingTime System.Single
function CS.Barotrauma.Items.Components.Wearable.ClientEventRead(msg, sendingTime) end

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Items.Components.Wearable
function CS.Barotrauma.Items.Components.Wearable.__new(item, element) end

---@enum Barotrauma.Items.Components.DockingPort.DirectionType
CS.Barotrauma.Items.Components.DockingPort.DirectionType = {
    None = 0,
    Top = 1,
    Bottom = 2,
    Left = 3,
    Right = 4,
}

---@enum Barotrauma.Items.Components.DockingPort.AllowOutpostAutoDocking
CS.Barotrauma.Items.Components.DockingPort.AllowOutpostAutoDocking = {
    Ask = 0,
    Yes = 1,
    No = 2,
}

---@class Barotrauma.Items.Components.Door.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field ForcedOpen System.Boolean
---@overload fun(forcedOpen: System.Boolean): Barotrauma.Items.Components.Door.EventData
CS.Barotrauma.Items.Components.Door.EventData = {}

---@param forcedOpen System.Boolean
---@return Barotrauma.Items.Components.Door.EventData
function CS.Barotrauma.Items.Components.Door.EventData.__new(forcedOpen) end

---@enum Barotrauma.Items.Components.GeneticMaterial.CombineResult
CS.Barotrauma.Items.Components.GeneticMaterial.CombineResult = {
    None = 0,
    Refined = 1,
    Combined = 2,
}

---@class Barotrauma.Items.Components.Growable.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field Offset System.Int32
---@field GrowImmediately System.Boolean
---@overload fun(offset: System.Int32, growImmediately?: System.Boolean): Barotrauma.Items.Components.Growable.EventData
CS.Barotrauma.Items.Components.Growable.EventData = {}

---@param offset System.Int32
---@param growImmediately? System.Boolean
---@return Barotrauma.Items.Components.Growable.EventData
function CS.Barotrauma.Items.Components.Growable.EventData.__new(offset, growImmediately) end

---@class Barotrauma.Items.Components.Holdable.AttachEventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field AttachPos Microsoft.Xna.Framework.Vector2
---@field Attacher Barotrauma.Character
---@overload fun(attachPos: Microsoft.Xna.Framework.Vector2, attacher: Barotrauma.Character): Barotrauma.Items.Components.Holdable.AttachEventData
CS.Barotrauma.Items.Components.Holdable.AttachEventData = {}

---@param attachPos Microsoft.Xna.Framework.Vector2
---@param attacher Barotrauma.Character
---@return Barotrauma.Items.Components.Holdable.AttachEventData
function CS.Barotrauma.Items.Components.Holdable.AttachEventData.__new(attachPos, attacher) end

---@class Barotrauma.Items.Components.ItemComponent.ItemUseInfo: System.ValueType
---@field Item Barotrauma.Item
---@field User Barotrauma.Character
---@overload fun(Item: Barotrauma.Item, User: Barotrauma.Character): Barotrauma.Items.Components.ItemComponent.ItemUseInfo
CS.Barotrauma.Items.Components.ItemComponent.ItemUseInfo = {}

---@param Item Barotrauma.Item
---@param User Barotrauma.Character
---@return Barotrauma.Items.Components.ItemComponent.ItemUseInfo
function CS.Barotrauma.Items.Components.ItemComponent.ItemUseInfo.__new(Item, User) end

---@class Barotrauma.Items.Components.ItemComponent.IEventData
CS.Barotrauma.Items.Components.ItemComponent.IEventData = {}

---@enum Barotrauma.Items.Components.Controller.UseEnvironment
CS.Barotrauma.Items.Components.Controller.UseEnvironment = {
    Air = 0,
    Water = 1,
    Both = 2,
}

---@class Barotrauma.Items.Components.Fabricator.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field ServerEventId System.UInt64
---@field State Barotrauma.Items.Components.Fabricator.FabricatorState
---@overload fun(serverEventId: System.UInt64, state: Barotrauma.Items.Components.Fabricator.FabricatorState): Barotrauma.Items.Components.Fabricator.EventData
CS.Barotrauma.Items.Components.Fabricator.EventData = {}

---@param serverEventId System.UInt64
---@param state Barotrauma.Items.Components.Fabricator.FabricatorState
---@return Barotrauma.Items.Components.Fabricator.EventData
function CS.Barotrauma.Items.Components.Fabricator.EventData.__new(serverEventId, state) end

---@enum Barotrauma.Items.Components.Fabricator.FabricatorState
CS.Barotrauma.Items.Components.Fabricator.FabricatorState = {
    Stopped = 0,
    Active = 1,
    Paused = 2,
}

---@class Barotrauma.Items.Components.Fabricator.QualityResult: System.ValueType
---@field Quality System.Int32
---@field HasRandomQuality System.Boolean
---@field PlusOnePercentage System.Single
---@field PlusTwoPercentage System.Single
---@field HasRandomQualityRollChance System.Boolean
---@field TotalPlusOnePercentage System.Single
---@field TotalPlusTwoPercentage System.Single
---@field Empty Barotrauma.Items.Components.Fabricator.QualityResult
---@overload fun(Quality: System.Int32, HasRandomQuality: System.Boolean, PlusOnePercentage: System.Single, PlusTwoPercentage: System.Single): Barotrauma.Items.Components.Fabricator.QualityResult
CS.Barotrauma.Items.Components.Fabricator.QualityResult = {}

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Items.Components.Fabricator.QualityResult.RollQuality() end

---@param Quality System.Int32
---@param HasRandomQuality System.Boolean
---@param PlusOnePercentage System.Single
---@param PlusTwoPercentage System.Single
---@return Barotrauma.Items.Components.Fabricator.QualityResult
function CS.Barotrauma.Items.Components.Fabricator.QualityResult.__new(Quality, HasRandomQuality, PlusOnePercentage, PlusTwoPercentage) end

---@class Barotrauma.Items.Components.Fabricator.AbilityFabricatorSkillGain: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityValue, Barotrauma.Abilities.IAbilitySkillIdentifier
---@field Value System.Single
---@field SkillIdentifier Barotrauma.Identifier
---@overload fun(skillIdentifier: Barotrauma.Identifier, skillAmount: System.Single): Barotrauma.Items.Components.Fabricator.AbilityFabricatorSkillGain
CS.Barotrauma.Items.Components.Fabricator.AbilityFabricatorSkillGain = {}

---@param skillIdentifier Barotrauma.Identifier
---@param skillAmount System.Single
---@return Barotrauma.Items.Components.Fabricator.AbilityFabricatorSkillGain
function CS.Barotrauma.Items.Components.Fabricator.AbilityFabricatorSkillGain.__new(skillIdentifier, skillAmount) end

---@class Barotrauma.Items.Components.Fabricator.AbilityFabricationItemAmount: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityValue, Barotrauma.Abilities.IAbilityItemPrefab
---@field Value System.Single
---@field ItemPrefab Barotrauma.ItemPrefab
---@overload fun(itemPrefab: Barotrauma.ItemPrefab, itemAmount: System.Single): Barotrauma.Items.Components.Fabricator.AbilityFabricationItemAmount
CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemAmount = {}

---@param itemPrefab Barotrauma.ItemPrefab
---@param itemAmount System.Single
---@return Barotrauma.Items.Components.Fabricator.AbilityFabricationItemAmount
function CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemAmount.__new(itemPrefab, itemAmount) end

---@class Barotrauma.Items.Components.Fabricator.AbilityFabricationItemIngredients: Barotrauma.Abilities.AbilityObject
---@field Items System.Collections.Generic.List<Barotrauma.Item>
---@overload fun(items: System.Collections.Generic.List<Barotrauma.Item>): Barotrauma.Items.Components.Fabricator.AbilityFabricationItemIngredients
CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemIngredients = {}

---@param items System.Collections.Generic.List<Barotrauma.Item>
---@return Barotrauma.Items.Components.Fabricator.AbilityFabricationItemIngredients
function CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemIngredients.__new(items) end

---@class Barotrauma.Items.Components.Steering.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field DockingButtonClicked System.Boolean
---@overload fun(dockingButtonClicked: System.Boolean): Barotrauma.Items.Components.Steering.EventData
CS.Barotrauma.Items.Components.Steering.EventData = {}

---@param dockingButtonClicked System.Boolean
---@return Barotrauma.Items.Components.Steering.EventData
function CS.Barotrauma.Items.Components.Steering.EventData.__new(dockingButtonClicked) end

---@class Barotrauma.Items.Components.Steering.ObstacleDebugInfo: System.ValueType
---@field Point1 Microsoft.Xna.Framework.Vector2
---@field Point2 Microsoft.Xna.Framework.Vector2
---@field Intersection Microsoft.Xna.Framework.Vector2 | nil
---@field Dot System.Single
---@field AvoidStrength Microsoft.Xna.Framework.Vector2
---@overload fun(edge: Voronoi2.GraphEdge, intersection: Microsoft.Xna.Framework.Vector2 | nil, dot: System.Single, avoidStrength: Microsoft.Xna.Framework.Vector2, translation: Microsoft.Xna.Framework.Vector2): Barotrauma.Items.Components.Steering.ObstacleDebugInfo
CS.Barotrauma.Items.Components.Steering.ObstacleDebugInfo = {}

---@param edge Voronoi2.GraphEdge
---@param intersection Microsoft.Xna.Framework.Vector2 | nil
---@param dot System.Single
---@param avoidStrength Microsoft.Xna.Framework.Vector2
---@param translation Microsoft.Xna.Framework.Vector2
---@return Barotrauma.Items.Components.Steering.ObstacleDebugInfo
function CS.Barotrauma.Items.Components.Steering.ObstacleDebugInfo.__new(edge, intersection, dot, avoidStrength, translation) end

---@enum Barotrauma.Items.Components.Planter.PlanterSyncEvent
CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent = {
    Uproot = 0,
    Plant = 1,
    Settings = 2,
    Empty = 3,
}

---@class Barotrauma.Items.Components.Planter.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field SyncEvent Barotrauma.Items.Components.Planter.PlanterSyncEvent
---@field PlantedSeed Barotrauma.Item
---@overload fun(SyncEvent: Barotrauma.Items.Components.Planter.PlanterSyncEvent, PlantedSeed?: Barotrauma.Item): Barotrauma.Items.Components.Planter.EventData
CS.Barotrauma.Items.Components.Planter.EventData = {}

---@param SyncEvent Barotrauma.Items.Components.Planter.PlanterSyncEvent
---@param PlantedSeed? Barotrauma.Item
---@return Barotrauma.Items.Components.Planter.EventData
function CS.Barotrauma.Items.Components.Planter.EventData.__new(SyncEvent, PlantedSeed) end

---@class Barotrauma.Items.Components.PowerDistributor.PowerGroup: System.Object
---@field Name System.String
---@field DisplayName Barotrauma.LocalizedString
---@field SupplyRatio System.Single
---@field DisplayRatio System.Single
---@field ModifiedLoad System.Single
---@field private distributor Barotrauma.Items.Components.PowerDistributor
---@field PowerOut Barotrauma.Items.Components.Connection
---@field RatioInput Barotrauma.Items.Components.Connection
---@field RatioOutput Barotrauma.Items.Components.Connection
---@field private name System.String
---@field private supplyRatio System.Single
---@field Load System.Single
---@overload fun(distributor: Barotrauma.Items.Components.PowerDistributor, power: Barotrauma.Items.Components.Connection, element?: System.Xml.Linq.XElement, ratioInput?: Barotrauma.Items.Components.Connection, ratioOutput?: Barotrauma.Items.Components.Connection): Barotrauma.Items.Components.PowerDistributor.PowerGroup
CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup = {}

---@param signal Barotrauma.Items.Components.Signal
function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.ReceiveRatioSignal(signal) end

function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.SendRatioSignal() end

---@param distributor Barotrauma.Items.Components.PowerDistributor
---@param power Barotrauma.Items.Components.Connection
---@param element? System.Xml.Linq.XElement
---@param ratioInput? Barotrauma.Items.Components.Connection
---@param ratioOutput? Barotrauma.Items.Components.Connection
---@return Barotrauma.Items.Components.PowerDistributor.PowerGroup
function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.__new(distributor, power, element, ratioInput, ratioOutput) end

---@enum Barotrauma.Items.Components.PowerDistributor.EventType
CS.Barotrauma.Items.Components.PowerDistributor.EventType = {
    NameChange = 0,
    RatioChange = 1,
}

---@class Barotrauma.Items.Components.PowerDistributor.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field PowerGroup Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@field EventType Barotrauma.Items.Components.PowerDistributor.EventType
---@overload fun(PowerGroup: Barotrauma.Items.Components.PowerDistributor.PowerGroup, EventType: Barotrauma.Items.Components.PowerDistributor.EventType): Barotrauma.Items.Components.PowerDistributor.EventData
CS.Barotrauma.Items.Components.PowerDistributor.EventData = {}

---@param PowerGroup Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@param EventType Barotrauma.Items.Components.PowerDistributor.EventType
---@return Barotrauma.Items.Components.PowerDistributor.EventData
function CS.Barotrauma.Items.Components.PowerDistributor.EventData.__new(PowerGroup, EventType) end

---@class Barotrauma.Items.Components.Projectile.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field Launch System.Boolean
---@field SpreadCounter System.Byte
---@overload fun(launch: System.Boolean, spreadCounter?: System.Byte): Barotrauma.Items.Components.Projectile.EventData
CS.Barotrauma.Items.Components.Projectile.EventData = {}

---@param launch System.Boolean
---@param spreadCounter? System.Byte
---@return Barotrauma.Items.Components.Projectile.EventData
function CS.Barotrauma.Items.Components.Projectile.EventData.__new(launch, spreadCounter) end

---@class Barotrauma.Items.Components.Projectile.HitscanResult: System.ValueType
---@field Fixture FarseerPhysics.Dynamics.Fixture
---@field Point Microsoft.Xna.Framework.Vector2
---@field Normal Microsoft.Xna.Framework.Vector2
---@field Fraction System.Single
---@field Submarine Barotrauma.Submarine
---@overload fun(fixture: FarseerPhysics.Dynamics.Fixture, point: Microsoft.Xna.Framework.Vector2, normal: Microsoft.Xna.Framework.Vector2, fraction: System.Single, sub: Barotrauma.Submarine): Barotrauma.Items.Components.Projectile.HitscanResult
CS.Barotrauma.Items.Components.Projectile.HitscanResult = {}

---@param fixture FarseerPhysics.Dynamics.Fixture
---@param point Microsoft.Xna.Framework.Vector2
---@param normal Microsoft.Xna.Framework.Vector2
---@param fraction System.Single
---@param sub Barotrauma.Submarine
---@return Barotrauma.Items.Components.Projectile.HitscanResult
function CS.Barotrauma.Items.Components.Projectile.HitscanResult.__new(fixture, point, normal, fraction, sub) end

---@class Barotrauma.Items.Components.Projectile.Impact: System.ValueType
---@field Fixture FarseerPhysics.Dynamics.Fixture
---@field Normal Microsoft.Xna.Framework.Vector2
---@field LinearVelocity Microsoft.Xna.Framework.Vector2
---@overload fun(fixture: FarseerPhysics.Dynamics.Fixture, normal: Microsoft.Xna.Framework.Vector2, velocity: Microsoft.Xna.Framework.Vector2): Barotrauma.Items.Components.Projectile.Impact
CS.Barotrauma.Items.Components.Projectile.Impact = {}

---@param fixture FarseerPhysics.Dynamics.Fixture
---@param normal Microsoft.Xna.Framework.Vector2
---@param velocity Microsoft.Xna.Framework.Vector2
---@return Barotrauma.Items.Components.Projectile.Impact
function CS.Barotrauma.Items.Components.Projectile.Impact.__new(fixture, normal, velocity) end

---@enum Barotrauma.Items.Components.Projectile.StickTargetType
CS.Barotrauma.Items.Components.Projectile.StickTargetType = {
    Structure = 0,
    Limb = 1,
    Character = 2,
    Item = 3,
    Submarine = 4,
    LevelWall = 5,
    Unknown = 6,
}

---@enum Barotrauma.Items.Components.Repairable.FixActions
CS.Barotrauma.Items.Components.Repairable.FixActions = {
    None = 0,
    Repair = 1,
    Sabotage = 2,
    Tinker = 3,
}

---@class Barotrauma.Items.Components.ButtonTerminal.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field SignalIndex System.Int32
---@overload fun(signalIndex: System.Int32): Barotrauma.Items.Components.ButtonTerminal.EventData
CS.Barotrauma.Items.Components.ButtonTerminal.EventData = {}

---@param signalIndex System.Int32
---@return Barotrauma.Items.Components.ButtonTerminal.EventData
function CS.Barotrauma.Items.Components.ButtonTerminal.EventData.__new(signalIndex) end

---@class Barotrauma.Items.Components.CircuitBox.CreatedWire: System.ValueType
---@field Start Barotrauma.CircuitBoxConnectorIdentifier
---@field End Barotrauma.CircuitBoxConnectorIdentifier
---@field Item Barotrauma.Option<Barotrauma.Item>
---@field ID System.UInt16
---@overload fun(Start: Barotrauma.CircuitBoxConnectorIdentifier, End: Barotrauma.CircuitBoxConnectorIdentifier, Item: Barotrauma.Option<Barotrauma.Item>, ID: System.UInt16): Barotrauma.Items.Components.CircuitBox.CreatedWire
CS.Barotrauma.Items.Components.CircuitBox.CreatedWire = {}

---@param Start Barotrauma.CircuitBoxConnectorIdentifier
---@param End Barotrauma.CircuitBoxConnectorIdentifier
---@param Item Barotrauma.Option<Barotrauma.Item>
---@param ID System.UInt16
---@return Barotrauma.Items.Components.CircuitBox.CreatedWire
function CS.Barotrauma.Items.Components.CircuitBox.CreatedWire.__new(Start, End, Item, ID) end

---@class Barotrauma.Items.Components.CustomInterface.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field BtnElement Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@field User Barotrauma.Character
---@overload fun(btnElement: Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement, user: Barotrauma.Character): Barotrauma.Items.Components.CustomInterface.EventData
CS.Barotrauma.Items.Components.CustomInterface.EventData = {}

---@param btnElement Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param user Barotrauma.Character
---@return Barotrauma.Items.Components.CustomInterface.EventData
function CS.Barotrauma.Items.Components.CustomInterface.EventData.__new(btnElement, user) end

---@class Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement: System.Object, Barotrauma.ISerializableEntity
---@field Label System.String
---@field Signal System.String
---@field PropertyName Barotrauma.Identifier
---@field TargetItemComponent Barotrauma.Identifier
---@field TargetOnlyParentProperty System.Boolean
---@field NumberInputMin System.String
---@field NumberInputMax System.String
---@field NumberInputStep System.String
---@field NumberInputDecimalPlaces System.Int32
---@field MaxTextLength System.Int32
---@field InputType Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption
---@field KeyBind Barotrauma.InputType | nil
---@field NumberType Barotrauma.NumberType | nil
---@field HasPropertyName System.Boolean
---@field ShouldSetProperty System.Boolean
---@field GetValueInterval System.Single
---@field Name System.String
---@field SerializableProperties System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.SerializableProperty>
---@field ContinuousSignal System.Boolean
---@field State System.Boolean
---@field ConnectionName System.String
---@field Connection Barotrauma.Items.Components.Connection
---@field GetValueTimer System.Single
---@field StatusEffects System.Collections.Generic.List<Barotrauma.StatusEffect>
---@field DefaultNumberInputMin System.String
---@field DefaultNumberInputMax System.String
---@field DefaultNumberInputStep System.String
---@field DefaultNumberInputDecimalPlaces System.Int32
---@overload fun(item: Barotrauma.Item, element: Barotrauma.ContentXElement, parent: Barotrauma.Items.Components.CustomInterface, inputType: Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption): Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement = {}

---@param item Barotrauma.Item
---@param element Barotrauma.ContentXElement
---@param parent Barotrauma.Items.Components.CustomInterface
---@param inputType Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption
---@return Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
function CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.__new(item, element, parent, inputType) end

---@class Barotrauma.Items.Components.Terminal.ServerEventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field MsgIndex System.Int32
---@field MsgToSend System.String
---@overload fun(msgIndex: System.Int32, msgToSend: System.String): Barotrauma.Items.Components.Terminal.ServerEventData
CS.Barotrauma.Items.Components.Terminal.ServerEventData = {}

---@param msgIndex System.Int32
---@param msgToSend System.String
---@return Barotrauma.Items.Components.Terminal.ServerEventData
function CS.Barotrauma.Items.Components.Terminal.ServerEventData.__new(msgIndex, msgToSend) end

---@class Barotrauma.Items.Components.Wire.ServerEventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field EventIndex System.Int32
---@overload fun(eventIndex: System.Int32): Barotrauma.Items.Components.Wire.ServerEventData
CS.Barotrauma.Items.Components.Wire.ServerEventData = {}

---@param eventIndex System.Int32
---@return Barotrauma.Items.Components.Wire.ServerEventData
function CS.Barotrauma.Items.Components.Wire.ServerEventData.__new(eventIndex) end

---@class Barotrauma.Items.Components.Wire.WireSection: System.Object
---@field Start Microsoft.Xna.Framework.Vector2
---@field End Microsoft.Xna.Framework.Vector2
---@field private start Microsoft.Xna.Framework.Vector2
---@field private end Microsoft.Xna.Framework.Vector2
---@field private angle System.Single
---@field Length System.Single
---@overload fun(start: Microsoft.Xna.Framework.Vector2, __end__: Microsoft.Xna.Framework.Vector2): Barotrauma.Items.Components.Wire.WireSection
CS.Barotrauma.Items.Components.Wire.WireSection = {}

---@param start Microsoft.Xna.Framework.Vector2
---@param __end__ Microsoft.Xna.Framework.Vector2
---@return Barotrauma.Items.Components.Wire.WireSection
function CS.Barotrauma.Items.Components.Wire.WireSection.__new(start, __end__) end

---@class Barotrauma.Items.Components.ElectricalDischarger.Node: System.ValueType
---@field WorldPosition Microsoft.Xna.Framework.Vector2
---@field ParentIndex System.Int32
---@field Length System.Single
---@field Angle System.Single
---@overload fun(worldPosition: Microsoft.Xna.Framework.Vector2, parentIndex: System.Int32, length?: System.Single, angle?: System.Single): Barotrauma.Items.Components.ElectricalDischarger.Node
CS.Barotrauma.Items.Components.ElectricalDischarger.Node = {}

---@param worldPosition Microsoft.Xna.Framework.Vector2
---@param parentIndex System.Int32
---@param length? System.Single
---@param angle? System.Single
---@return Barotrauma.Items.Components.ElectricalDischarger.Node
function CS.Barotrauma.Items.Components.ElectricalDischarger.Node.__new(worldPosition, parentIndex, length, angle) end

---@enum Barotrauma.Items.Components.EntitySpawnerComponent.AreaShape
CS.Barotrauma.Items.Components.EntitySpawnerComponent.AreaShape = {
    Rectangle = 0,
    Circle = 1,
}

---@enum Barotrauma.Items.Components.Propulsion.UseEnvironment
CS.Barotrauma.Items.Components.Propulsion.UseEnvironment = {
    Air = 0,
    Water = 1,
    Both = 2,
    None = 3,
}

---@enum Barotrauma.Items.Components.RangedWeapon.ChargingState
CS.Barotrauma.Items.Components.RangedWeapon.ChargingState = {
    Inactive = 0,
    WindingUp = 1,
    WindingDown = 2,
}

---@enum Barotrauma.Items.Components.RepairTool.UseEnvironment
CS.Barotrauma.Items.Components.RepairTool.UseEnvironment = {
    Air = 0,
    Water = 1,
    Both = 2,
    None = 3,
}

---@enum Barotrauma.Items.Components.Throwable.ThrowState
CS.Barotrauma.Items.Components.Throwable.ThrowState = {
    None = 0,
    Initiated = 1,
    Throwing = 2,
}

---@class Barotrauma.Items.Components.ItemContainer.ActiveContainedItem: System.ValueType
---@field Item Barotrauma.Item
---@field StatusEffect Barotrauma.StatusEffect
---@field ExcludeBroken System.Boolean
---@field ExcludeFullCondition System.Boolean
---@field BlameEquipperForDeath System.Boolean
---@overload fun(Item: Barotrauma.Item, StatusEffect: Barotrauma.StatusEffect, ExcludeBroken: System.Boolean, ExcludeFullCondition: System.Boolean, BlameEquipperForDeath: System.Boolean): Barotrauma.Items.Components.ItemContainer.ActiveContainedItem
CS.Barotrauma.Items.Components.ItemContainer.ActiveContainedItem = {}

---@param Item Barotrauma.Item
---@param StatusEffect Barotrauma.StatusEffect
---@param ExcludeBroken System.Boolean
---@param ExcludeFullCondition System.Boolean
---@param BlameEquipperForDeath System.Boolean
---@return Barotrauma.Items.Components.ItemContainer.ActiveContainedItem
function CS.Barotrauma.Items.Components.ItemContainer.ActiveContainedItem.__new(Item, StatusEffect, ExcludeBroken, ExcludeFullCondition, BlameEquipperForDeath) end

---@class Barotrauma.Items.Components.ItemContainer.ContainedItem: System.ValueType
---@field Item Barotrauma.Item
---@field Hide System.Boolean
---@field ItemPos Microsoft.Xna.Framework.Vector2 | nil
---@field Rotation System.Single
---@overload fun(Item: Barotrauma.Item, Hide: System.Boolean, ItemPos: Microsoft.Xna.Framework.Vector2 | nil, Rotation: System.Single): Barotrauma.Items.Components.ItemContainer.ContainedItem
CS.Barotrauma.Items.Components.ItemContainer.ContainedItem = {}

---@param Item Barotrauma.Item
---@param Hide System.Boolean
---@param ItemPos Microsoft.Xna.Framework.Vector2 | nil
---@param Rotation System.Single
---@return Barotrauma.Items.Components.ItemContainer.ContainedItem
function CS.Barotrauma.Items.Components.ItemContainer.ContainedItem.__new(Item, Hide, ItemPos, Rotation) end

---@class Barotrauma.Items.Components.ItemContainer.SlotRestrictions: System.Object
---@field MaxStackSize System.Int32
---@field ContainableItems System.Collections.Generic.List<Barotrauma.RelatedItem>
---@field AutoInject System.Boolean
---@overload fun(maxStackSize: System.Int32, containableItems: System.Collections.Generic.List<Barotrauma.RelatedItem>, autoInject: System.Boolean): Barotrauma.Items.Components.ItemContainer.SlotRestrictions
CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions = {}

---@nodiscard
---@overload fun(itemPrefab: Barotrauma.ItemPrefab): System.Boolean
---@overload fun(identifierOrTag: Barotrauma.Identifier): System.Boolean
---@param item Barotrauma.Item
---@return System.Boolean
function CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions.MatchesItem(item) end

---@param maxStackSize System.Int32
---@param containableItems System.Collections.Generic.List<Barotrauma.RelatedItem>
---@param autoInject System.Boolean
---@return Barotrauma.Items.Components.ItemContainer.SlotRestrictions
function CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions.__new(maxStackSize, containableItems, autoInject) end

---@class Barotrauma.Items.Components.MiniMap.HullData: System.Object
---@field HullOxygenAmount System.Single | nil
---@field HullWaterAmount System.Single | nil
---@field ReceivedOxygenAmount System.Single | nil
---@field ReceivedWaterAmount System.Single | nil
---@field LastOxygenDataTime System.Double
---@field LastWaterDataTime System.Double
---@field Cards System.Collections.Generic.HashSet<Barotrauma.Items.Components.IdCard>
---@field Distort System.Boolean
---@field DistortionTimer System.Single
---@field LinkedHulls System.Collections.Generic.List<Barotrauma.Hull>
---@overload fun(): Barotrauma.Items.Components.MiniMap.HullData
CS.Barotrauma.Items.Components.MiniMap.HullData = {}

---@return Barotrauma.Items.Components.MiniMap.HullData
function CS.Barotrauma.Items.Components.MiniMap.HullData.__new() end

---@enum Barotrauma.Items.Components.Sonar.Mode
CS.Barotrauma.Items.Components.Sonar.Mode = {
    Active = 0,
    Passive = 1,
}

---@class Barotrauma.Items.Components.Sonar.ConnectedTransducer: System.Object
---@field Transducer Barotrauma.Items.Components.SonarTransducer
---@field SignalStrength System.Single
---@field DisconnectTimer System.Single
---@overload fun(transducer: Barotrauma.Items.Components.SonarTransducer, signalStrength: System.Single, disconnectTimer: System.Single): Barotrauma.Items.Components.Sonar.ConnectedTransducer
CS.Barotrauma.Items.Components.Sonar.ConnectedTransducer = {}

---@param transducer Barotrauma.Items.Components.SonarTransducer
---@param signalStrength System.Single
---@param disconnectTimer System.Single
---@return Barotrauma.Items.Components.Sonar.ConnectedTransducer
function CS.Barotrauma.Items.Components.Sonar.ConnectedTransducer.__new(transducer, signalStrength, disconnectTimer) end

---@class Barotrauma.Items.Components.Sonar.ActivePing: System.Object
---@field State System.Single
---@field IsDirectional System.Boolean
---@field Direction Microsoft.Xna.Framework.Vector2
---@field PrevPingRadius System.Single
---@overload fun(): Barotrauma.Items.Components.Sonar.ActivePing
CS.Barotrauma.Items.Components.Sonar.ActivePing = {}

---@return Barotrauma.Items.Components.Sonar.ActivePing
function CS.Barotrauma.Items.Components.Sonar.ActivePing.__new() end

---@enum Barotrauma.Items.Components.Quality.StatType
CS.Barotrauma.Items.Components.Quality.StatType = {
    Condition = 0,
    ExplosionRadius = 1,
    ExplosionDamage = 2,
    RepairSpeed = 3,
    RepairToolStructureRepairMultiplier = 4,
    RepairToolStructureDamageMultiplier = 5,
    RepairToolDeattachTimeMultiplier = 6,
    FirepowerMultiplier = 7,
    StrikingPowerMultiplier = 8,
    StrikingSpeedMultiplier = 9,
    FiringRateMultiplier = 10,
}

---@class Barotrauma.Items.Components.DelayComponent.DelayedSignal: System.Object
---@field Signal Barotrauma.Items.Components.Signal
---@field SendTimer System.Int32
---@field SendDuration System.Int32
---@overload fun(signal: Barotrauma.Items.Components.Signal, sendTimer: System.Int32): Barotrauma.Items.Components.DelayComponent.DelayedSignal
CS.Barotrauma.Items.Components.DelayComponent.DelayedSignal = {}

---@param signal Barotrauma.Items.Components.Signal
---@param sendTimer System.Int32
---@return Barotrauma.Items.Components.DelayComponent.DelayedSignal
function CS.Barotrauma.Items.Components.DelayComponent.DelayedSignal.__new(signal, sendTimer) end

---@enum Barotrauma.Items.Components.FunctionComponent.FunctionType
CS.Barotrauma.Items.Components.FunctionComponent.FunctionType = {
    Round = 0,
    Ceil = 1,
    Floor = 2,
    Factorial = 3,
    AbsoluteValue = 4,
    SquareRoot = 5,
}

---@enum Barotrauma.Items.Components.MotionSensor.TargetType
CS.Barotrauma.Items.Components.MotionSensor.TargetType = {
    Human = 1,
    Monster = 2,
    Wall = 4,
    Pet = 8,
    Any = 15,
    Submarine = 16,
    Outpost = 32,
}

---@enum Barotrauma.Items.Components.OscillatorComponent.WaveType
CS.Barotrauma.Items.Components.OscillatorComponent.WaveType = {
    Pulse = 0,
    Sawtooth = 1,
    Sine = 2,
    Square = 3,
    Triangle = 4,
}

---@enum Barotrauma.Items.Components.TrigonometricFunctionComponent.FunctionType
CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.FunctionType = {
    Sin = 0,
    Cos = 1,
    Tan = 2,
    Asin = 3,
    Acos = 4,
    Atan = 5,
}

---@class Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator: System.ValueType
---@field Current Barotrauma.StatusEffect
---@field private index System.Int32
---@overload fun(list: System.Collections.Generic.List<Barotrauma.StatusEffect>, item: Barotrauma.Item): Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator
CS.Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator.MoveNext() end

---@param list System.Collections.Generic.List<Barotrauma.StatusEffect>
---@param item Barotrauma.Item
---@return Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator
function CS.Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator.__new(list, item) end

---@class Barotrauma.Items.Components.Turret.ChargeSprite: System.ValueType
---@field Sprite Barotrauma.Sprite
---@field ChargeOffset Microsoft.Xna.Framework.Vector2
---@field ChargeRotation System.Single
---@overload fun(Sprite: Barotrauma.Sprite, ChargeOffset: Microsoft.Xna.Framework.Vector2, ChargeRotation: System.Single): Barotrauma.Items.Components.Turret.ChargeSprite
CS.Barotrauma.Items.Components.Turret.ChargeSprite = {}

---@param Sprite Barotrauma.Sprite
---@param ChargeOffset Microsoft.Xna.Framework.Vector2
---@param ChargeRotation System.Single
---@return Barotrauma.Items.Components.Turret.ChargeSprite
function CS.Barotrauma.Items.Components.Turret.ChargeSprite.__new(Sprite, ChargeOffset, ChargeRotation) end

---@enum Barotrauma.Items.Components.Turret.ChargingState
CS.Barotrauma.Items.Components.Turret.ChargingState = {
    Inactive = 0,
    WindingUp = 1,
    WindingDown = 2,
}

---@enum Barotrauma.Items.Components.Turret.TeamType
CS.Barotrauma.Items.Components.Turret.TeamType = {
    OwnSub = 0,
    Team1 = 1,
    Team2 = 2,
    FriendlyNPC = 3,
    NoneTeam = 4,
}

---@class Barotrauma.Items.Components.Turret.EventData: System.ValueType, Barotrauma.Items.Components.ItemComponent.IEventData
---@field Projectile Barotrauma.Item
---@overload fun(projectile: Barotrauma.Item, turret: Barotrauma.Items.Components.Turret): Barotrauma.Items.Components.Turret.EventData
CS.Barotrauma.Items.Components.Turret.EventData = {}

---@param projectile Barotrauma.Item
---@param turret Barotrauma.Items.Components.Turret
---@return Barotrauma.Items.Components.Turret.EventData
function CS.Barotrauma.Items.Components.Turret.EventData.__new(projectile, turret) end

---@enum Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption
CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption = {
    Number = 0,
    Text = 1,
    Button = 2,
    TickBox = 3,
}
