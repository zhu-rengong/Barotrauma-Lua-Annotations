---@meta

--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Auto-generated from DedicatedServer
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.HumanCrouchParams: CS.Barotrauma.HumanGroundedParams
---@field ExtraHeadAngleWhenStationary number
---@field ExtraTorsoAngleWhenStationary number
---@field MoveDownAmountWhenStationary number
---@overload fun(): CS.Barotrauma.HumanCrouchParams
CS.Barotrauma.HumanCrouchParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.HumanCrouchParams
function CS.Barotrauma.HumanCrouchParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.HumanCrouchParams
function CS.Barotrauma.HumanCrouchParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.HumanCrouchParams.StoreSnapshot() end

---@class CS.Barotrauma.HumanGroundedParams: CS.Barotrauma.GroundedMovementParams
---@field ArmMoveStrength number
---@field FixedHeadAngle boolean
--- In degrees.
---@field FootAngle number
---@field FootAngleInRadians number
---@field FootLiftHorizontalFactor number
---@field FootMoveOffset CS.Microsoft.Xna.Framework.Vector2
---@field FootMoveStrength number
---@field GetUpForce number
---@field HandClampY number
---@field HandMoveAmount CS.Microsoft.Xna.Framework.Vector2
---@field HandMoveOffset CS.Microsoft.Xna.Framework.Vector2
---@field HandMoveStrength number
---@field HeadLeanAmount number
---@field LegBendTorque number
---@field StepSizeWhenStanding CS.Microsoft.Xna.Framework.Vector2
---@field TorsoLeanAmount number
CS.Barotrauma.HumanGroundedParams = {}

---@class CS.Barotrauma.HumanPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field AimAccuracy number
---@field AimSpeed number
---@field AllowDraggingIndefinitely boolean
---@field BaseSalary integer
---@field Behavior CS.Barotrauma.AIObjectiveIdle.BehaviorType
---@field CampaignInteractionType CS.Barotrauma.CampaignMode.InteractionType
---@field Commonness number
---@field Element CS.System.Xml.Linq.XElement
---@field ExperiencePoints integer
---@field Faction CS.Barotrauma.Identifier
---@field FindWeaponsRange number
---@field Group CS.Barotrauma.Identifier
---@field HealthMultiplier number
---@field HealthMultiplierInMultiplayer number
---@field Hearing number
---@field InfiniteItems fun(): CS.Barotrauma.ItemPrefab
---@field Job CS.Barotrauma.Identifier
---@field ModuleFlags string
---@field PreferredOutpostModuleTypes CS.Barotrauma.Identifier[]
---@field ReportRange number
---@field RequireSpawnPointTag boolean
---@field SalaryMultiplier number
---@field SkillMultiplier number
---@field SpawnPointTags string
---@field StoreIdentifier string
--- The StoreIdentifier pool of this merchant. Used for stacking merchants' store pools, and also for falling back their titles and names from left to right if those are not defined.
---@field StoreIdentifiers fun(): CS.Barotrauma.Identifier
---@field Tags string
---@field CustomCharacterInfos CS.System.ValueTuple<CS.Barotrauma.ContentXElement, number>[]
---@field ItemSets CS.System.ValueTuple<CS.Barotrauma.ContentXElement, number>[]
---@field NpcSetIdentifier CS.Barotrauma.Identifier
--- Items marked to be spawned infinitely (by NPCs).
---@field private infiniteItems table<CS.Barotrauma.Identifier, CS.Barotrauma.ItemPrefab>
---@field private moduleFlags fun(): CS.Barotrauma.Identifier
---@field private spawnPointTags fun(): CS.Barotrauma.Identifier
---@field private storeIdentifiers CS.Barotrauma.Identifier[]
---@field private tags fun(): CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.ContentFile, npcSetIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.HumanPrefab
CS.Barotrauma.HumanPrefab = {}

---@param randSync? CS.Barotrauma.Rand.RandSync
---@return CS.Barotrauma.CharacterInfo
function CS.Barotrauma.HumanPrefab.CreateCharacterInfo(randSync) end

function CS.Barotrauma.HumanPrefab.Dispose() end

---@param randSync? CS.Barotrauma.Rand.RandSync
---@param predicate fun(arg: CS.Barotrauma.JobPrefab): boolean
---@return CS.Barotrauma.JobPrefab
function CS.Barotrauma.HumanPrefab.GetJobPrefab(randSync, predicate) end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.HumanPrefab.GetModuleFlags() end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.HumanPrefab.GetSpawnPointTags() end

--- Returns the store identifier for this character's shop. For merchants with multiple store identifier pools, this is the semicolon-joined combination of all the identifiers. The first identifier determines the display name. Falls back to the character's own Identifier if no StoreIdentifier has been set.
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.HumanPrefab.GetStoreIdentifier() end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.HumanPrefab.GetTags() end

---@param character CS.Barotrauma.Character
---@param submarine CS.Barotrauma.Submarine
---@param spawnPoint CS.Barotrauma.WayPoint
---@param randSync? CS.Barotrauma.Rand.RandSync
---@param createNetworkEvents? boolean
---@return boolean
function CS.Barotrauma.HumanPrefab.GiveItems(character, submarine, spawnPoint, randSync, createNetworkEvents) end

---@param npc CS.Barotrauma.Character
---@param positionToStayIn CS.Barotrauma.ISpatialEntity
function CS.Barotrauma.HumanPrefab.InitializeCharacter(npc, positionToStayIn) end

---@param character CS.Barotrauma.Character
---@param itemElement CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param humanPrefab CS.Barotrauma.HumanPrefab
---@param spawnPoint CS.Barotrauma.WayPoint
---@param parentItem CS.Barotrauma.Item
---@param createNetworkEvents? boolean
function CS.Barotrauma.HumanPrefab.InitializeItem(character, itemElement, submarine, humanPrefab, spawnPoint, parentItem, createNetworkEvents) end

---@class CS.Barotrauma.HumanRagdollParams: CS.Barotrauma.RagdollParams
---@overload fun(): CS.Barotrauma.HumanRagdollParams
CS.Barotrauma.HumanRagdollParams = {}

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.HumanRagdollParams
function CS.Barotrauma.HumanRagdollParams.GetDefaultRagdollParams(character) end

---@class CS.Barotrauma.HumanRunParams: CS.Barotrauma.HumanGroundedParams
---@overload fun(): CS.Barotrauma.HumanRunParams
CS.Barotrauma.HumanRunParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.HumanRunParams
function CS.Barotrauma.HumanRunParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.HumanRunParams
function CS.Barotrauma.HumanRunParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.HumanRunParams.StoreSnapshot() end

---@class CS.Barotrauma.HumanSwimFastParams: CS.Barotrauma.HumanSwimParams
---@overload fun(): CS.Barotrauma.HumanSwimFastParams
CS.Barotrauma.HumanSwimFastParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.HumanSwimFastParams
function CS.Barotrauma.HumanSwimFastParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.HumanSwimFastParams
function CS.Barotrauma.HumanSwimFastParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.HumanSwimFastParams.StoreSnapshot() end

---@class CS.Barotrauma.HumanSwimParams: CS.Barotrauma.SwimParams
---@field ArmMoveStrength number
---@field FixedHeadAngle boolean
--- In degrees.
---@field FootAngle number
---@field FootAngleInRadians number
---@field HandCycleSpeed number
---@field HandMoveAmount CS.Microsoft.Xna.Framework.Vector2
---@field HandMoveOffset CS.Microsoft.Xna.Framework.Vector2
---@field HandMoveStrength number
---@field LegCycleLength number
---@field LegMoveAmount number
CS.Barotrauma.HumanSwimParams = {}

---@class CS.Barotrauma.HumanSwimSlowParams: CS.Barotrauma.HumanSwimParams
---@overload fun(): CS.Barotrauma.HumanSwimSlowParams
CS.Barotrauma.HumanSwimSlowParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.HumanSwimSlowParams
function CS.Barotrauma.HumanSwimSlowParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.HumanSwimSlowParams
function CS.Barotrauma.HumanSwimSlowParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.HumanSwimSlowParams.StoreSnapshot() end

---@class CS.Barotrauma.HumanWalkParams: CS.Barotrauma.HumanGroundedParams
---@overload fun(): CS.Barotrauma.HumanWalkParams
CS.Barotrauma.HumanWalkParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.HumanWalkParams
function CS.Barotrauma.HumanWalkParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.HumanWalkParams
function CS.Barotrauma.HumanWalkParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.HumanWalkParams.StoreSnapshot() end

---@class CS.Barotrauma.HumanoidAnimController: CS.Barotrauma.AnimController
---@field AimSourceSimPos CS.Microsoft.Xna.Framework.Vector2
---@field Crouching boolean
---@field CurrentGroundedParams CS.Barotrauma.HumanGroundedParams
---@field CurrentHumanAnimParams CS.Barotrauma.IHumanAnimation
---@field CurrentSwimParams CS.Barotrauma.HumanSwimParams
---@field FootMoveOffset CS.Microsoft.Xna.Framework.Vector2
---@field HandMoveOffset CS.Microsoft.Xna.Framework.Vector2
---@field HeadLeanAmount number
---@field HumanCrouchParams CS.Barotrauma.HumanCrouchParams
---@field HumanRagdollParams CS.Barotrauma.HumanRagdollParams
---@field HumanRunParams CS.Barotrauma.HumanRunParams
---@field HumanSwimFastParams CS.Barotrauma.HumanSwimFastParams
---@field HumanSwimSlowParams CS.Barotrauma.HumanSwimSlowParams
---@field HumanWalkParams CS.Barotrauma.HumanWalkParams
---@field LegBendTorque number
---@field RagdollParams CS.Barotrauma.RagdollParams
---@field RunParams CS.Barotrauma.GroundedMovementParams
---@field SwimFastParams CS.Barotrauma.SwimParams
---@field SwimSlowParams CS.Barotrauma.SwimParams
---@field TorsoLeanAmount number
---@field WalkParams CS.Barotrauma.GroundedMovementParams
---@field private _humanCrouchParams CS.Barotrauma.HumanCrouchParams
---@field private _humanRunParams CS.Barotrauma.HumanRunParams
---@field private _humanSwimFastParams CS.Barotrauma.HumanSwimFastParams
---@field private _humanSwimSlowParams CS.Barotrauma.HumanSwimSlowParams
---@field private _humanWalkParams CS.Barotrauma.HumanWalkParams
---@field private _ragdollParams CS.Barotrauma.HumanRagdollParams
---@field private cprAnimTimer number
---@field private cprPumpTimer number
---@field private fallingProneAnimTimer number
---@field private handCyclePos number
---@field private lastReviveTime number
---@field private legCyclePos number
---@field private lowerLegLength number
---@field private movementLerp number
---@field private swimming boolean
---@field private swimmingStateLockTimer number
---@field private upperLegLength number
---@field BreakFromGrabDistance number
---@field private FallingProneAnimDuration number
---@field private MaxSpeedOnStairs number
---@field private SlowlyWalkableSlopeAngleDegrees number
---@field private SlowlyWalkableSlopeNormalX number
---@field private SteepSlopePushMagnitude number
---@field private SteepestWalkableSlopeAngleDegrees number
---@field private SteepestWalkableSlopeNormalX number
---@overload fun(character: CS.Barotrauma.Character, seed: string, ragdollParams: CS.Barotrauma.HumanRagdollParams): CS.Barotrauma.HumanoidAnimController
CS.Barotrauma.HumanoidAnimController = {}

---@private
function CS.Barotrauma.HumanoidAnimController.CalculateLegLengths() end

function CS.Barotrauma.HumanoidAnimController.Crouch() end

---@param target CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.HumanoidAnimController.DragCharacter(target, deltaTime) end

function CS.Barotrauma.HumanoidAnimController.Flip() end

---@private
---@param foot CS.Barotrauma.Limb
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param legTorque number
---@param footTorque number
---@param footAngle number
function CS.Barotrauma.HumanoidAnimController.FootIK(foot, pos, legTorque, footTorque, footAngle) end

---@param type CS.Barotrauma.AnimationType
---@return number
function CS.Barotrauma.HumanoidAnimController.GetSpeed(type) end

---@param ragdollParams CS.Barotrauma.RagdollParams
function CS.Barotrauma.HumanoidAnimController.Recreate(ragdollParams) end

---@protected
---@param deltaTime number
function CS.Barotrauma.HumanoidAnimController.UpdateAnim(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.HumanoidAnimController.UpdateCPR(deltaTime) end

---@private
---@param strength number
---@param moveHands? boolean
---@param moveTorso? boolean
---@param moveLegs? boolean
function CS.Barotrauma.HumanoidAnimController.UpdateFallingProne(strength, moveHands, moveTorso, moveLegs) end

---@private
function CS.Barotrauma.HumanoidAnimController.UpdateStanding() end

---@private
function CS.Barotrauma.HumanoidAnimController.UpdateStandingSimple() end

---@private
function CS.Barotrauma.HumanoidAnimController.UpdateSwimming() end

---@class CS.Barotrauma.ICircuitBoxIdentifiable
--- Persistent ID of the component. ID internal to the circuit box, not to be confused with item IDs.
---@field ID integer
---@field NullComponentID integer
CS.Barotrauma.ICircuitBoxIdentifiable = {}

---@generic T
---@param generic0 userdata
---@param ids fun(): T
---@return integer
function CS.Barotrauma.ICircuitBoxIdentifiable.FindFreeID(generic0, ids) end

---@class CS.Barotrauma.IDamageable
---@field Health number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
CS.Barotrauma.IDamageable = {}

---@param attacker CS.Barotrauma.Character
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param attack CS.Barotrauma.Attack
---@param impulseDirection CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param playSound? boolean
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.IDamageable.AddDamage(attacker, worldPosition, attack, impulseDirection, deltaTime, playSound) end

---@class CS.Barotrauma.IDamageable.AttackEventData
---@field AttackSimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Attacker CS.Barotrauma.ISpatialEntity
---@field TargetEntity CS.Barotrauma.IDamageable
---@field TargetLimb CS.Barotrauma.Limb
---@overload fun(attacker: CS.Barotrauma.ISpatialEntity, targetEntity: CS.Barotrauma.IDamageable, targetLimb: CS.Barotrauma.Limb, attackSimPosition: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.IDamageable.AttackEventData
CS.Barotrauma.IDamageable.AttackEventData = {}

---@class CS.Barotrauma.IFishAnimation
---@field Flip boolean
---@field FlipCooldown number
---@field FlipDelay number
---@field FootAngles string
---@field FootAnglesInRadians table<integer, number>
---@field TailAngle number
---@field TailAngleInRadians number
---@field TailTorque number
CS.Barotrauma.IFishAnimation = {}

---@class CS.Barotrauma.IHumanAnimation
---@field ArmMoveStrength number
---@field FixedHeadAngle boolean
---@field FootAngle number
---@field FootAngleInRadians number
---@field HandMoveStrength number
CS.Barotrauma.IHumanAnimation = {}

---@class CS.Barotrauma.IIgnorable: CS.Barotrauma.ISpatialEntity
---@field OrderedToBeIgnored boolean
CS.Barotrauma.IIgnorable = {}

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.IIgnorable.IgnoreByAI(character) end

---@class CS.Barotrauma.IImplementsVariants<T>
---@field ParentPrefab T
---@field VariantOf CS.Barotrauma.Identifier
CS.Barotrauma.IImplementsVariants = {}

---@class CS.Barotrauma.IMemorizable<T>
---@field Memento CS.Barotrauma.Memento<T>
CS.Barotrauma.IMemorizable = {}

--- Interface that allows the creation of automatically serializable and deserializable structs.
---@class CS.Barotrauma.INetSerializableStruct
CS.Barotrauma.INetSerializableStruct = {}

---@param type CS.System.Type
---@param inc CS.Barotrauma.Networking.IReadMessage
---@return any
function CS.Barotrauma.INetSerializableStruct.ReadGeneric(type, inc) end

--- Serializes the struct into a network message public void ServerWrite(IWriteMessage msg) { INetSerializableStruct transaction = new NetStoreTransaction { Result = PurchaseResult.Completed, Timestamp = DateTimeOffset.Now.ToUnixTimeSeconds(), PurchasedItem = new NetPurchasedItem { Identifier = "Wrench", Amount = 3, Tags = new []{ "smallitem", "mechanical", "tool" } } }; transaction.Write(msg); }
---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.INetSerializableStruct.Write(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param bitField CS.Barotrauma.WriteOnlyBitField
function CS.Barotrauma.INetSerializableStruct.WriteInternal(msg, bitField) end

--- Deserializes a network message into a struct.
---@generic T
---@param generic0 userdata
---@param inc CS.Barotrauma.Networking.IReadMessage
---@return T
function CS.Barotrauma.INetSerializableStruct.Read(generic0, inc) end

---@generic T
---@param generic0 userdata
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param bitField CS.Barotrauma.ReadOnlyBitField
---@return T
function CS.Barotrauma.INetSerializableStruct.ReadInternal(generic0, inc, bitField) end

---@generic T
---@param generic0 userdata
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.AccountInfo
---@return boolean
---@return T
function CS.Barotrauma.INetSerializableStruct.TryRead(generic0, inc, sender) end

---@class CS.Barotrauma.IPerformanceData
---@field ElapsedTicks integer
---@field Identifier string
CS.Barotrauma.IPerformanceData = {}

---@class CS.Barotrauma.ISerializableEntity
---@field Name string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
CS.Barotrauma.ISerializableEntity = {}

---@class CS.Barotrauma.ISpatialEntity
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
CS.Barotrauma.ISpatialEntity = {}

---@param target CS.Barotrauma.ISpatialEntity
---@param seeingEntity CS.Barotrauma.ISpatialEntity
---@param seeThroughWindows? boolean
---@param checkFacing? boolean
---@return boolean
function CS.Barotrauma.ISpatialEntity.CheckVisibility(target, seeingEntity, seeThroughWindows, checkFacing) end

---@param target CS.Barotrauma.Character
---@param seeingEntity CS.Barotrauma.ISpatialEntity
---@param seeThroughWindows? boolean
---@param checkFacing? boolean
---@return boolean
function CS.Barotrauma.ISpatialEntity.IsCharacterVisible(target, seeingEntity, seeThroughWindows, checkFacing) end

---@param target CS.Barotrauma.ISpatialEntity
---@param seeingEntity CS.Barotrauma.ISpatialEntity
---@param seeThroughWindows? boolean
---@param checkFacing? boolean
---@return boolean
function CS.Barotrauma.ISpatialEntity.IsTargetVisible(target, seeingEntity, seeThroughWindows, checkFacing) end

---@class CS.Barotrauma.ISpeakable
---@field private RemoveBracketsRegex CS.System.Text.RegularExpressions.Regex
CS.Barotrauma.ISpeakable = {}

---@param messageToSay CS.Barotrauma.LocalizedString
---@param sayInRadio boolean
---@param options? CS.Barotrauma.ForceSayOptions
---@param ignoreSpeechImpediments? boolean
---@param delay? number
---@param ignoredClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.ISpeakable.ForceSay(messageToSay, sayInRadio, options, ignoreSpeechImpediments, delay, ignoredClient) end

---@param messageToSay CS.Barotrauma.LocalizedString
---@param options CS.Barotrauma.ForceSayOptions
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ISpeakable.ParseMessage(messageToSay, options) end

---@class CS.Barotrauma.ISteerable
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Steering CS.Microsoft.Xna.Framework.Vector2
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
CS.Barotrauma.ISteerable = {}

--- Handles reassigning ID so they don't overlap between submarines and outposts.
---@class CS.Barotrauma.IdRemap
---@field private destOffset integer
---@field private maxId integer
---@field private srcRanges CS.Barotrauma.Range<integer>[]
---@field DiscardId CS.Barotrauma.IdRemap
---@overload fun(parentElement: CS.System.Xml.Linq.XElement, offset: integer): CS.Barotrauma.IdRemap
CS.Barotrauma.IdRemap = {}

---@return nil
---@return integer
function CS.Barotrauma.IdRemap.AssignMaxId() end

---@return integer
function CS.Barotrauma.IdRemap.DetermineNewOffset() end

---@param element CS.System.Xml.Linq.XElement
---@return integer
---@overload fun(id: integer): integer
function CS.Barotrauma.IdRemap.GetOffsetId(element) end

---@private
---@param id integer
function CS.Barotrauma.IdRemap.InsertId(id) end

---@class CS.Barotrauma.Identifier
---@field HashCode integer
---@field IsEmpty boolean
---@field Value string
---@field private hashCode CS.System.Lazy<integer>
---@field private value string
---@field Empty CS.Barotrauma.Identifier
---@field private emptyHash integer
---@field [CS.System.Range] CS.Barotrauma.Identifier
---@field [integer] string
---@overload fun(str: string): CS.Barotrauma.Identifier
CS.Barotrauma.Identifier = {}

---@param suffix string
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Identifier.AppendIfMissing(suffix) end

---@param obj any
---@return integer
function CS.Barotrauma.Identifier.CompareTo(obj) end

---@param str string
---@return boolean
---@overload fun(id: CS.Barotrauma.Identifier): boolean, CS.Barotrauma.Identifier
function CS.Barotrauma.Identifier.Contains(str) end

---@param str string
---@return boolean
---@overload fun(id: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.Identifier.EndsWith(str) end

---@param obj any
---@return boolean
---@overload fun(other: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.Identifier.Equals(obj) end

---@return integer
function CS.Barotrauma.Identifier.GetHashCode() end

---@param id CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Identifier.IfEmpty(id) end

---@param c string
---@return integer
function CS.Barotrauma.Identifier.IndexOf(c) end

---@param subStr CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
---@overload fun(subStr: string): CS.Barotrauma.Identifier
function CS.Barotrauma.Identifier.Remove(subStr) end

---@param suffix string
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Identifier.RemoveFromEnd(suffix) end

---@param subStr CS.Barotrauma.Identifier
---@param newStr CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
---@overload fun(subStr: string, newStr: string): CS.Barotrauma.Identifier
function CS.Barotrauma.Identifier.Replace(subStr, newStr) end

---@param str string
---@return boolean
---@overload fun(id: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.Identifier.StartsWith(str) end

---@private
---@param a string
---@param b string
---@return boolean
function CS.Barotrauma.Identifier.StringEquality(a, b) end

---@return string
function CS.Barotrauma.Identifier.ToString() end

---@class CS.Barotrauma.IndoorsSteeringManager: CS.Barotrauma.SteeringManager
---@field CanBreakDoors boolean
---@field CurrentPath CS.Barotrauma.SteeringPath
---@field IsCurrentNodeLadder boolean
---@field IsNextLadderSameAsCurrent boolean
---@field IsNextNodeLadder boolean
---@field IsPathDirty boolean
---@field PathFinder CS.Barotrauma.PathFinder
--- Returns true if any node in the path is on stairs
---@field PathHasStairs boolean
---@field private buttonPressTimer number
---@field private canOpenDoors boolean
---@field private character CS.Barotrauma.Character
---@field private checkDoorsTimer number
---@field private currentPath CS.Barotrauma.SteeringPath
--- In sim units.
---@field private currentTargetPos CS.Microsoft.Xna.Framework.Vector2
---@field private findPathTimer number
---@field private lastDoor CS.System.ValueTuple<CS.Barotrauma.Items.Components.Door, boolean>
---@field private pathFinder CS.Barotrauma.PathFinder
---@field private wanderLeftBody CS.FarseerPhysics.Dynamics.Body
---@field private wanderRaycastTimer number
---@field private wanderRightBody CS.FarseerPhysics.Dynamics.Body
---@field private ButtonPressCooldown number
---@field private WanderRaycastDelay number
---@field smallRoomSize number
---@overload fun(host: CS.Barotrauma.ISteerable, canOpenDoors: boolean, canBreakDoors: boolean): CS.Barotrauma.IndoorsSteeringManager
CS.Barotrauma.IndoorsSteeringManager = {}

---@private
---@param target CS.Microsoft.Xna.Framework.Vector2
---@param weight number
---@param minGapSize? number
---@param startNodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
---@param endNodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
---@param nodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
---@param checkVisibility? boolean
---@param outsideNodePenalty? number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.IndoorsSteeringManager.CalculateSteeringSeek(target, weight, minGapSize, startNodeFilter, endNodeFilter, nodeFilter, checkVisibility, outsideNodePenalty) end

---@param door CS.Barotrauma.Items.Components.Door
---@param buttonFilter fun(arg: CS.Barotrauma.Items.Components.Controller): boolean
---@return boolean
function CS.Barotrauma.IndoorsSteeringManager.CanAccessDoor(door, buttonFilter) end

---@private
function CS.Barotrauma.IndoorsSteeringManager.CheckDoorsInPath() end

---@protected
---@param target CS.Microsoft.Xna.Framework.Vector2
---@param weight number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.IndoorsSteeringManager.DoSteeringSeek(target, weight) end

---@private
---@return number
function CS.Barotrauma.IndoorsSteeringManager.GetColliderLength() end

---@return CS.Barotrauma.Items.Components.Ladder
function CS.Barotrauma.IndoorsSteeringManager.GetCurrentLadder() end

--- Decides whether and when we should skip to the next node. Returns the difference to the current node (after skipping).
---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.IndoorsSteeringManager.GetDiffAndAdvance() end

---@private
---@return number
function CS.Barotrauma.IndoorsSteeringManager.GetDoorCheckTime() end

---@private
---@param wp CS.Barotrauma.WayPoint
---@return CS.Barotrauma.Items.Components.Ladder
function CS.Barotrauma.IndoorsSteeringManager.GetLadder(wp) end

---@return CS.Barotrauma.Items.Components.Ladder
function CS.Barotrauma.IndoorsSteeringManager.GetNextLadder() end

---@private
---@param node CS.Barotrauma.PathNode
---@param nextNode CS.Barotrauma.PathNode
---@return number | nil
function CS.Barotrauma.IndoorsSteeringManager.GetNodePenalty(node, nextNode) end

---@private
---@param node CS.Barotrauma.PathNode
---@return number | nil
function CS.Barotrauma.IndoorsSteeringManager.GetSingleNodePenalty(node) end

--- The transient state while going in or out through a gap is a bit weird and needs to be accounted for separately. The ragdoll keeps Character.Submarine with hysteresis while near a gap (see Ragdoll.FindHull), but Character.CurrentHull is exact.
---@param c CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.IndoorsSteeringManager.IsPassingThroughGap(c) end

--- Start node filter that keeps the path starting on the character's side of the hull boundary, so a node that's closer but behind the wall isn't chosen. While passing through a gap, either side is fine, otherwise the character might steer back mid-entry (and be stuck spinning on the threshold).
---@param node CS.Barotrauma.PathNode
---@return boolean
function CS.Barotrauma.IndoorsSteeringManager.IsStartNodeOnCharactersSide(node) end

function CS.Barotrauma.IndoorsSteeringManager.ResetPath() end

---@param targetPos CS.Microsoft.Xna.Framework.Vector2
---@param path CS.Barotrauma.SteeringPath
function CS.Barotrauma.IndoorsSteeringManager.SetPath(targetPos, path) end

---@private
---@param door CS.Barotrauma.Items.Components.Door
---@return boolean
function CS.Barotrauma.IndoorsSteeringManager.ShouldBreakDoor(door) end

---@param target CS.Microsoft.Xna.Framework.Vector2
---@param weight number
---@param minGapWidth? number
---@param startNodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
---@param endNodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
---@param nodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
---@param checkVisiblity? boolean
---@param outsideNodePenalty? number
function CS.Barotrauma.IndoorsSteeringManager.SteeringSeek(target, weight, minGapWidth, startNodeFilter, endNodeFilter, nodeFilter, checkVisiblity, outsideNodePenalty) end

---@param targetSimPos CS.Microsoft.Xna.Framework.Vector2
---@param weight? number
function CS.Barotrauma.IndoorsSteeringManager.SteeringSeekSimple(targetSimPos, weight) end

---@param speed number
function CS.Barotrauma.IndoorsSteeringManager.Update(speed) end

---@param deltaTime number
---@param wallAvoidDistance? number
---@param stayStillInTightSpace? boolean
function CS.Barotrauma.IndoorsSteeringManager.Wander(deltaTime, wallAvoidDistance, stayStillInTightSpace) end

---@enum CS.Barotrauma.InputType
CS.Barotrauma.InputType = {
    Select = 0,
    Use = 1,
    Aim = 2,
    Up = 3,
    Down = 4,
    Left = 5,
    Right = 6,
    Attack = 7,
    Run = 8,
    ToggleRun = 9,
    Crouch = 10,
    InfoTab = 11,
    Chat = 12,
    RadioChat = 13,
    CrewOrders = 14,
    Ragdoll = 15,
    Health = 16,
    Grab = 17,
    DropItem = 18,
    SelectNextCharacter = 19,
    SelectPreviousCharacter = 20,
    Voice = 21,
    RadioVoice = 22,
    LocalVoice = 23,
    Deselect = 24,
    Shoot = 25,
    Command = 26,
    ContextualCommand = 27,
    ToggleInventory = 28,
    TakeOneFromInventorySlot = 29,
    TakeHalfFromInventorySlot = 30,
    NextFireMode = 31,
    PreviousFireMode = 32,
    ActiveChat = 33,
    ToggleChatMode = 34,
    ChatBox = 35,
    ShowInteractionLabels = 36,
    ScrollUp = 37,
    ScrollDown = 38,
}

---@class CS.Barotrauma.InputTypeLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@field private useColorHighlight boolean
---@operator len: integer
---@overload fun(nStr: CS.Barotrauma.LocalizedString, useColorHighlight?: boolean): CS.Barotrauma.InputTypeLString
CS.Barotrauma.InputTypeLString = {}

---@protected
---@return boolean
function CS.Barotrauma.InputTypeLString.MustRetrieveValue() end

function CS.Barotrauma.InputTypeLString.RetrieveValue() end

---@enum CS.Barotrauma.InteractionLabelDisplayMode
CS.Barotrauma.InteractionLabelDisplayMode = {
    Everything = 0,
    InteractionAvailable = 1,
    LooseItems = 2,
}

---@enum CS.Barotrauma.InvSlotType
CS.Barotrauma.InvSlotType = {
    None = 0,
    Any = 1,
    RightHand = 2,
    LeftHand = 4,
    Head = 8,
    InnerClothes = 16,
    OuterClothes = 32,
    Headset = 64,
    Card = 128,
    Bag = 256,
    HealthInterface = 512,
    RightHandProsthetic = 1024,
    LeftHandProsthetic = 2048,
    RightLegProsthetic = 4096,
    LeftLegProsthetic = 8192,
}

---@class CS.Barotrauma.Inventory
--- All items contained in the inventory. Stacked items are returned as individual instances. DO NOT modify the contents of the inventory while enumerating this list.
---@field AllItems fun(): CS.Barotrauma.Item
--- All items contained in the inventory. Allows modifying the contents of the inventory while being enumerated.
---@field AllItemsMod fun(): CS.Barotrauma.Item
---@field Capacity integer
---@field EmptySlotCount integer
---@field ExtraStackSize integer
---@field IsDragAndDropGiveAllowed boolean
---@field AllowSwappingContainedItems boolean
---@field Locked boolean
---@field Owner CS.Barotrauma.Entity
---@field private allItemsBuffer fun(): CS.Barotrauma.Item[]
--- Capacity, or the number of slots in the inventory.
---@field protected capacity integer
---@field private extraStackSize integer
---@field private receivedItemIds table<CS.Barotrauma.Networking.Client, integer[][]>
---@field protected slots CS.Barotrauma.Inventory.ItemSlot[]
---@field protected syncItemsDelay number
---@field MaxItemsPerNetworkEvent integer
---@field MaxPossibleStackSize integer
---@overload fun(owner: CS.Barotrauma.Entity, capacity: integer, slotsPerRow?: integer): CS.Barotrauma.Inventory
CS.Barotrauma.Inventory = {}

--- Can the item be put in the inventory (i.e. is there a suitable free slot or a stack the item can be put in).
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Inventory.CanBePut(item) end

--- Can the item be put in the specified slot.
---@param item CS.Barotrauma.Item
---@param i integer
---@param ignoreCondition? boolean
---@param allowReplacingIntactLimb? boolean
---@return boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, i: integer, condition: (number | nil), quality: (integer | nil)): boolean
function CS.Barotrauma.Inventory.CanBePutInSlot(item, i, ignoreCondition, allowReplacingIntactLimb) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param condition number | nil
---@param quality integer | nil
---@return boolean
function CS.Barotrauma.Inventory.CanProbablyBePut(itemPrefab, condition, quality) end

--- Is the item contained in this inventory. Does not recursively check items inside items.
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Inventory.Contains(item) end

---@overload fun(slotRange: CS.System.Range)
function CS.Barotrauma.Inventory.CreateNetworkEvent() end

--- Deletes all items inside the inventory (and also recursively all items inside the items)
function CS.Barotrauma.Inventory.DeleteAllItems() end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Inventory.EnsureItemsInBothHands(character) end

---@param predicate fun(arg: CS.Barotrauma.Item): boolean
---@param recursive? boolean
---@param list CS.Barotrauma.Item[]
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.Inventory.FindAllItems(predicate, recursive, list) end

---@param item CS.Barotrauma.Item
---@param ignoreCondition? boolean
---@return integer
function CS.Barotrauma.Inventory.FindAllowedSlot(item, ignoreCondition) end

--- Find the index of the first slot the item is contained in.
---@param item CS.Barotrauma.Item
---@return integer
function CS.Barotrauma.Inventory.FindIndex(item) end

--- Find the indices of all the slots the item is contained in (two-hand items for example can be in multiple slots). Note that this method instantiates a new list.
---@param item CS.Barotrauma.Item
---@return integer[]
function CS.Barotrauma.Inventory.FindIndices(item) end

---@param predicate fun(arg: CS.Barotrauma.Item): boolean
---@param recursive boolean
---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.FindItem(predicate, recursive) end

---@param identifier CS.Barotrauma.Identifier
---@param recursive? boolean
---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.FindItemByIdentifier(identifier, recursive) end

---@param tag CS.Barotrauma.Identifier
---@param recursive? boolean
---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.FindItemByTag(tag, recursive) end

--- Return the first item in the inventory, or null if the inventory is empty.
---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.FirstOrDefault() end

--- Removes an item from a specific slot. Doesn't do any sanity checks, use with caution!
---@param item CS.Barotrauma.Item
---@param index integer
function CS.Barotrauma.Inventory.ForceRemoveFromSlot(item, index) end

--- Forces an item to a specific slot. Doesn't remove the item from existing slots/inventories or do any other sanity checks, use with caution!
---@param item CS.Barotrauma.Item
---@param index integer
function CS.Barotrauma.Inventory.ForceToSlot(item, index) end

---@param checkForDuplicates boolean
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Inventory.GetAllItems(checkForDuplicates) end

--- Get the item stored in the specified inventory slot. If the slot contains a stack of items, returns the first item in the stack.
---@param index integer
---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.GetItemAt(index) end

---@param item CS.Barotrauma.Item
---@param index integer
---@return integer
function CS.Barotrauma.Inventory.GetItemStackSlotIndex(item, index) end

--- Get all the item stored in the specified inventory slot. Can return more than one item if the slot contains a stack of items.
---@param index integer
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Inventory.GetItemsAt(index) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param condition number | nil
---@return integer
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, i: integer, condition: (number | nil), ignoreItemsInSlot?: boolean): integer
function CS.Barotrauma.Inventory.HowManyCanBePut(itemPrefab, condition) end

---@return boolean
function CS.Barotrauma.Inventory.IsEmpty() end

--- Is there room to put more items in the inventory. Doesn't take stacking into account by default.
---@param takeStacksIntoAccount? boolean
---@return boolean
function CS.Barotrauma.Inventory.IsFull(takeStacksIntoAccount) end

---@param item CS.Barotrauma.Item
---@param index integer
---@return boolean
function CS.Barotrauma.Inventory.IsInSlot(item, index) end

---@protected
---@param index integer
---@return boolean
function CS.Barotrauma.Inventory.IsIndexInRange(index) end

---@param index integer
---@return boolean
function CS.Barotrauma.Inventory.IsSlotEmpty(index) end

--- Returns true if the item owns any of the parent inventories.
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Inventory.ItemOwnsSelf(item) end

--- Return the last item in the inventory, or null if the inventory is empty.
---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.LastOrDefault() end

---@private
function CS.Barotrauma.Inventory.NotifyItemComponentsOfChange() end

---@protected
---@param item CS.Barotrauma.Item
---@param i integer
---@param user CS.Barotrauma.Character
---@param removeItem? boolean
---@param createNetworkEvent? boolean
---@param triggerOnInsertedEffects? boolean
function CS.Barotrauma.Inventory.PutItem(item, i, user, removeItem, createNetworkEvent, triggerOnInsertedEffects) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.Inventory.RemoveItem(item) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Inventory.ServerEventRead(msg, sender) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param receivedItemIds integer[][]
---@return nil
---@return boolean
function CS.Barotrauma.Inventory.SharedRead(msg, receivedItemIds) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param slotRange CS.System.Range
function CS.Barotrauma.Inventory.SharedWrite(msg, slotRange) end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param allowedSlots fun(): CS.Barotrauma.InvSlotType
---@param createNetworkEvent? boolean
---@param ignoreCondition? boolean
---@param triggerOnInsertedEffects? boolean
---@param ignoreStuckInHand? boolean
---@param allowReplacingIntactLimb? boolean
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, i: integer, allowSwapping: boolean, allowCombine: boolean, user: CS.Barotrauma.Character, createNetworkEvent?: boolean, ignoreCondition?: boolean, triggerOnInsertedEffects?: boolean, ignoreStuckInHand?: boolean, allowReplacingIntactLimb?: boolean): boolean
function CS.Barotrauma.Inventory.TryPutItem(item, user, allowedSlots, createNetworkEvent, ignoreCondition, triggerOnInsertedEffects, ignoreStuckInHand, allowReplacingIntactLimb) end

---@protected
---@param index integer
---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param createNetworkEvent boolean
---@param swapWholeStack boolean
---@param triggerOnInsertedEffects boolean
---@return boolean
function CS.Barotrauma.Inventory.TrySwapping(index, item, user, createNetworkEvent, swapWholeStack, triggerOnInsertedEffects) end

---@class CS.Barotrauma.Inventory.ItemSlot
---@field Items fun(): CS.Barotrauma.Item
---@field ShowEquipButton boolean
---@field HideIfEmpty boolean
---@field private inventory CS.Barotrauma.Inventory
---@field private items CS.Barotrauma.Item[]
---@overload fun(inventory: CS.Barotrauma.Inventory): CS.Barotrauma.Inventory.ItemSlot
CS.Barotrauma.Inventory.ItemSlot = {}

---@param item CS.Barotrauma.Item
function CS.Barotrauma.Inventory.ItemSlot.Add(item) end

---@return boolean
function CS.Barotrauma.Inventory.ItemSlot.Any() end

---@param item CS.Barotrauma.Item
---@param ignoreCondition? boolean
---@return boolean
function CS.Barotrauma.Inventory.ItemSlot.CanBePut(item, ignoreCondition) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param condition number | nil
---@param quality integer | nil
---@return boolean
function CS.Barotrauma.Inventory.ItemSlot.CanProbablyBePut(itemPrefab, condition, quality) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Inventory.ItemSlot.Contains(item) end

---@return boolean
function CS.Barotrauma.Inventory.ItemSlot.Empty() end

---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.ItemSlot.First() end

---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.ItemSlot.FirstOrDefault() end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param maxStackSize integer | nil
---@param condition number | nil
---@param ignoreItemsInSlot? boolean
---@return integer
function CS.Barotrauma.Inventory.ItemSlot.HowManyCanBePut(itemPrefab, maxStackSize, condition, ignoreItemsInSlot) end

---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.ItemSlot.LastOrDefault() end

function CS.Barotrauma.Inventory.ItemSlot.RemoveAllItems() end

---@return CS.Barotrauma.Item
---@overload fun(item: CS.Barotrauma.Item)
function CS.Barotrauma.Inventory.ItemSlot.RemoveItem() end

---@param predicate fun(arg: CS.Barotrauma.Item): boolean
function CS.Barotrauma.Inventory.ItemSlot.RemoveWhere(predicate) end

---@class CS.Barotrauma.Item: CS.Barotrauma.MapEntity
---@field AllPropertyObjects fun(): CS.Barotrauma.ISerializableEntity
---@field AllowDeconstruct boolean
---@field AllowStealing boolean
---@field AllowSwapping boolean
---@field AllowUseWhenBroken boolean
---@field AllowedSlots fun(): CS.Barotrauma.InvSlotType
--- Can be used by StatusEffects to set the type of the body (if the item has one)
---@field BodyType CS.FarseerPhysics.BodyType
---@field CampaignInteractionType CS.Barotrauma.CampaignMode.InteractionType
---@field CanBeUnheld boolean
--- Items that have the tag ChairItem. Which is an oddly specific thing, but useful as an optimization for NPC AI.
---@field ChairItems fun(): CS.Barotrauma.Item
--- Items that may potentially need to be cleaned up (pickable, not attached to a wall, and not inside a valid container)
---@field CleanableItems fun(): CS.Barotrauma.Item
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Components CS.Barotrauma.Items.Components.ItemComponent[]
---@field Condition number
--- Return true if the condition of this item increased within the last second.
---@field ConditionIncreasedRecently boolean
---@field private ConditionLastUpdated number
---@field ConditionPercentage number
--- Condition percentage disregarding MaxRepairConditionMultiplier (i.e. this can go above 100% if the item is repaired beyond the normal maximum)
---@field ConditionPercentageRelativeToDefaultMaxCondition number
---@field ConfigFilePath CS.Barotrauma.ContentPath
---@field Connections CS.Barotrauma.Items.Components.Connection[]
---@field ContainedItems fun(): CS.Barotrauma.Item
---@field ContainedItemsRecursive fun(): CS.Barotrauma.Item
---@field Container CS.Barotrauma.Item
---@field ContainerColor CS.Microsoft.Xna.Framework.Color
--- Can be used by status effects or conditionals to check what item this item is contained inside
---@field ContainerIdentifier CS.Barotrauma.Identifier
--- Items that have one or more ItemContainer components. Indexable for use with Submarine).
---@field ContainerItems fun(): CS.Barotrauma.Item
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field CurrentHull CS.Barotrauma.Hull
---@field DangerousItems fun(): CS.Barotrauma.Item
--- Items that have been marked for deconstruction
---@field DeconstructItems fun(): CS.Barotrauma.Item
--- Rect before any scaling in the editor. Prefab scale is applied.
---@field DefaultRect CS.Microsoft.Xna.Framework.Rectangle
---@field DelayPositionUpdatesUntil number
---@field Description string
---@field DescriptionTag string
--- Can be used to disallow an item from being sold.
---@field DisallowSelling boolean
---@field DisplaySideBySideWhenLinked boolean
--- Can be set by status effects to prevent bots from cleaning up the item
---@field DontCleanUp boolean
---@field DroppedStack fun(): CS.Barotrauma.Item
---@field EditableWhenEquipped boolean
---@field FireProof boolean
--- Has everything in the item been loaded/instantiated/initialized (basically, can be used to check if the whole constructor/Load method has run). Most commonly used to avoid creating network events when some value changes if the item is being initialized.
---@field FullyInitialized boolean
---@field HasBallastFloraInHull boolean
---@field HasBeenInstantiatedOnce boolean
---@field private HasInGameEditableProperties boolean
---@field Health number
---@field HealthMultiplier number
---@field HullOxygenPercentage number
--- Item shouldn't be in the player's inventory. If the guards find it, they will consider it as a theft.
---@field Illegitimate boolean
---@field ImpactDamage number
---@field ImpactDamageProbability number
---@field ImpactTolerance number
---@field InBeaconStation boolean
---@field InOutpost boolean
---@field InPlayerSubmarine boolean
---@field InWater boolean
--- Per-instance value - if not set, the value of the prefab is used.
---@field Indestructible boolean
---@field Infector CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@field InteractDistance number
---@field InteractPriority number
---@field InteractionRect CS.Microsoft.Xna.Framework.Rectangle
---@field InventoryIconColor CS.Microsoft.Xna.Framework.Color
---@field InvulnerableToDamage boolean
---@field IsClaimedByBallastFlora boolean
--- Can be used by status effects or conditionals to check whether the item is contained inside something
---@field IsContained boolean
--- Bots avoid rooms with dangerous items in them. Normally this value is IsDangerous, but this property can be used to override the prefab value.
---@field IsDangerous boolean
---@field IsFullCondition boolean
---@field IsLadder boolean
--- Checks both NonInteractable and NonPlayerTeamInteractable
---@field IsPlayerTeamInteractable boolean
--- Secondary items can be selected at the same time with a primary item (e.g. a ladder or a chair can be selected at the same time with some device).
---@field IsSecondaryItem boolean
--- Should the item's Use method be called with the "Use" or with the "Shoot" key?
---@field IsShootable boolean
---@field IsStuckInHandSlot boolean
---@field IsSwappable boolean
---@field private LastConditionChange number
--- Timing.TotalTimeUnpaused when some character was last eating the item
---@field LastEatenTime number
--- A list of connections the last signal sent by this item went through
---@field LastSentSignalRecipients CS.Barotrauma.Items.Components.Connection[]
---@field MaxCondition number
---@field MaxRepairConditionMultiplier number
--- Note that this is not a LocalizedString instance, just the current name of the item as a string. If you e.g. set this as the text in a textbox, it will not update automatically when the language is changed. If you want that to happen, use Name instead.
---@field Name string
---@field NonInteractable boolean
--- Use IsPlayerTeamInteractable to also check NonInteractable
---@field NonPlayerTeamInteractable boolean
---@field OffsetOnSelectedMultiplier number
--- Have the OnInserted effects of the item already triggered when it was placed inside it's current container? Used to prevent the effects from executing again when e.g. an existing character (who's inventory items' effects already triggered on some earlier round) spawns mid-round.
---@field OnInsertedEffectsApplied boolean
---@field OrderedToBeIgnored boolean
---@field OriginalLocationSeed string
---@field OverrideInventorySprite CS.Barotrauma.Sprite
---@field OwnInventory CS.Barotrauma.ItemInventory
---@field ParentInventory CS.Barotrauma.Inventory
---@field PendingItemSwap CS.Barotrauma.ItemPrefab
--- Can be used by status effects or conditionals to check if the physics body of the item is active
---@field PhysicsBodyActive boolean
--- All items that are planters, cached for performance
---@field PlanterItems fun(): CS.Barotrauma.Item
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PositionUpdateInterval number
--- Can be used to move the item from XML (e.g. to correct the positions of items whose sprite origin has been changed)
---@field PositionX number
--- Can be used to move the item from XML (e.g. to correct the positions of items whose sprite origin has been changed)
---@field PositionY number
---@field Prefab CS.Barotrauma.ItemPrefab
--- Which inventory has the item previously been in? If currently in an inventory, that inventory is returned.
---@field PreviousParentInventory CS.Barotrauma.Inventory
--- Used by swappable prosthetics to figured out if this was originally a prosthetic derived item and where in the prosthetic item container it belonged.
---@field ProstheticSwappableIndex integer
---@field PurchasedNewSwap boolean
---@field Quality integer
--- Items that have one more more Repairable component
---@field RepairableItems fun(): CS.Barotrauma.Item
---@field Repairables CS.Barotrauma.Items.Components.Repairable[]
--- If true, the user has to hold the "aim" key before secondary use is registered. True by default.
---@field RequireAimToSecondaryUse boolean
--- If true, the user has to hold the "aim" key before use is registered. False by default.
---@field RequireAimToUse boolean
---@field RootContainer CS.Barotrauma.Item
---@field Rotation number
---@field Scale number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
--- Can be used by status effects or conditionals to modify the sight range
---@field SightRange number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
--- Can be used to modify the AITarget's label using status effects
---@field SonarLabel string
--- Items whose SonarSize is larger than 0
---@field SonarVisibleItems fun(): CS.Barotrauma.Item
--- Can be used by status effects or conditionals to modify the sound range
---@field SoundRange number
---@field SpawnedInCurrentOutpost boolean
---@field SpawnedInNonPlayerOutpostOrSubmarine boolean
--- Can be used by status effects or conditionals to the speed of the item
---@field Speed number
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field StatManager CS.Barotrauma.ItemStatManager
---@field Tags string
--- Incremented every time the tags of the item change. Can be used to cache values derived from the tags.
---@field TagsVersion integer
--- Items whose IsAITurretTarget is true.
---@field TurretTargetItems fun(): CS.Barotrauma.Item
---@field UseInHealthInterface boolean
---@field WaterDragCoefficient number
---@field WaterProof boolean
---@field WorldPositionX number
---@field WorldPositionY number
--- Can be used to allow selling the item even if it spawned in the current outpost (normally you can't sell the outpost its "own items").
---@field AllowSellingIfSpawnedInCurrentOutpost boolean
---@field AttackOverride CS.Barotrauma.Attack
---@field AvailableSwaps fun(): CS.Barotrauma.ItemPrefab
--- Which character equipped this item? May not be the same character as the one who it's equipped on (you can e.g. equip diving masks on another character).
---@field Equipper CS.Barotrauma.Character
---@field HighlightColor CS.Microsoft.Xna.Framework.Color | nil
--- Inactive items are not updated. Note that actions such as dropping can reactivate the item, and that the item can go inactive by itself if it no longer needs updating;
---@field IsActive boolean
---@field IsInRemoveQueue boolean
---@field IsSalvageMissionItem boolean
---@field LastSubmarineImpactTime number
---@field OnDeselect fun(obj: CS.Barotrauma.Character)
--- Were the OnInserted effects already been applied when the item first spawned (loaded from a save)? Needed for communicating to the clients whether they should trigger when the item spawns.
---@field OnInsertedEffectsAppliedOnPreviousRound boolean
---@field OnInteract fun()
---@field OnItemReplaced fun(thisEntity: CS.Barotrauma.MapEntity, newEntity: CS.Barotrauma.MapEntity)
---@field OverrideDescription CS.Barotrauma.LocalizedString
---@field OverrideName CS.Barotrauma.LocalizedString
---@field OwnInventories CS.Barotrauma.ItemInventory[]
---@field StaticBodyConfig CS.System.Xml.Linq.XElement
--- Fixtures that have been added to the submarine's physics body for this item (e.g. a railgun's collider)
---@field StaticFixtures CS.FarseerPhysics.Dynamics.Fixture[]
--- Was the item stolen during the current round. Note that it's possible for the items to be found in the player's inventory even though they weren't actually stolen. For example, a guard can place handcuffs there. So use Illegitimate for checking if the item is illegitimately held.
---@field StolenDuringRound boolean
--- Should bots automatically unequip the item? Normally always true, but disabled on items that have been configured to be equipped by default in an item set or the character's job items. Note that the value is not saved: if the NPC becomes persistent (e.g. Artie Dolittle hired to the crew) they will no longer keep holding the item.
---@field UnequipAutomatically boolean
---@field Visible boolean
---@field private allPropertyObjects CS.Barotrauma.ISerializableEntity[]
---@field private allowStealing boolean
---@field private allowedSlots fun(): CS.Barotrauma.InvSlotType
---@field body CS.Barotrauma.PhysicsBody
---@field private campaignInteractionType CS.Barotrauma.CampaignMode.InteractionType
---@field private campaignInteractionTypePerClient table<CS.Barotrauma.Networking.Client, CS.Barotrauma.CampaignMode.InteractionType>
---@field private components CS.Barotrauma.Items.Components.ItemComponent[]
---@field private componentsByType table<CS.System.Type, CS.Barotrauma.Items.Components.ItemComponent[]>
---@field private condition number
--- Helper variable for handling max condition multipliers from campaign settings
---@field private conditionMultiplierCampaign number
---@field private connections table<string, CS.Barotrauma.Items.Components.Connection>
---@field private container CS.Barotrauma.Item
---@field private currentHull CS.Barotrauma.Hull
---@field private defaultRect CS.Microsoft.Xna.Framework.Rectangle
---@field private delayedSignals fun(): CS.System.ValueTuple<CS.Barotrauma.Items.Components.Signal, CS.Barotrauma.Items.Components.Connection>
---@field private description string
---@field private descriptionTag string
---@field private drawableComponents CS.Barotrauma.Items.Components.IDrawableComponent[]
--- Wires have some special logic for determining their visibility, that's why we cache them separately.
---@field private drawableWireComponent CS.Barotrauma.Items.Components.Wire
---@field private droppedStack CS.Barotrauma.Item[]
---@field private hasComponentsToDraw boolean
---@field private hasInGameEditableProperties boolean | nil
---@field private hasInWaterStatusEffects boolean
---@field private hasNotInWaterStatusEffects boolean
---@field private hasStatusEffectsOfType boolean[]
---@field private healthMultiplier number
---@field private impactQueue fun(): number
---@field private impactTolerance number
---@field private inWater boolean
---@field private inWaterProofContainer boolean
---@field private indestructible boolean | nil
---@field private isDangerous boolean | nil
---@field private isDroppedStackOwner boolean
---@field private isLogic boolean
---@field private isWire boolean
---@field private lastSentCondition number
---@field private logPropertyChangeCoroutine CS.Barotrauma.CoroutineHandle
---@field private maxRepairConditionMultiplier number
---@field private offsetOnSelectedMultiplier number
---@field private originalLocationSeed string
---@field private originalWaterDragCoefficient number
---@field private overrideWaterDragCoefficient number | nil
---@field private ownInventory CS.Barotrauma.ItemInventory
---@field private parentInventory CS.Barotrauma.Inventory
--- Properties whose loaded value differs from that of a newly created item, waiting to be sent to the clients. See Boolean).
---@field private pendingLoadedPropertyEvents CS.Barotrauma.SerializableProperty[]
---@field private prevCondition number
---@field private qualityComponent CS.Barotrauma.Items.Components.Quality
---@field private repairables CS.Barotrauma.Items.Components.Repairable[]
---@field private rootContainer CS.Barotrauma.Item
---@field private scale number
---@field private sendConditionUpdateTimer number
---@field private spawnedInNonPlayerOutpostOrSubmarine boolean
---@field protected spriteColor CS.Microsoft.Xna.Framework.Color
---@field private statManager CS.Barotrauma.ItemStatManager
---@field private statusEffectLists table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field private statusEffectOverrides table<CS.Barotrauma.Identifier, CS.Barotrauma.StatusEffect>
---@field private tags fun(): CS.Barotrauma.Identifier
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private transformDirty boolean
--- Components that are Active or need to be updated for some other reason (status effects, sounds)
---@field private updateableComponents CS.Barotrauma.Items.Components.ItemComponent[]
---@field private waterProof boolean
--- A list of every item that exists somewhere in the world. Note that there can be a huge number of items in the list, and you probably shouldn't be enumerating it to find some that match some specific criteria (unless that's done very, very sparsely or during initialization).
---@field ItemList CS.Barotrauma.Item[]
---@field SubmarineImpactCooldown number
---@field private _chairItems CS.Barotrauma.Item[]
---@field private _cleanableItems CS.Barotrauma.Item[]
---@field private _containerItems CS.Barotrauma.Item[]
---@field private _dangerousItems fun(): CS.Barotrauma.Item
---@field private _deconstructItems fun(): CS.Barotrauma.Item
---@field private _planterItems CS.Barotrauma.Item[]
---@field private _repairableItems CS.Barotrauma.Item[]
---@field private _sonarVisibleItems CS.Barotrauma.Item[]
---@field private _turretTargetItems CS.Barotrauma.Item[]
---@field connectionPairs CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>[]
---@field private itemsWithPendingConditionUpdates CS.Barotrauma.Item[]
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, position: CS.Microsoft.Xna.Framework.Vector2, submarine: CS.Barotrauma.Submarine, id?: integer, callOnItemLoaded?: boolean): CS.Barotrauma.Item
---@overload fun(newRect: CS.Microsoft.Xna.Framework.Rectangle, itemPrefab: CS.Barotrauma.ItemPrefab, submarine: CS.Barotrauma.Submarine, callOnItemLoaded?: boolean, id?: integer): CS.Barotrauma.Item
CS.Barotrauma.Item = {}

---@param component CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Item.AddComponent(component) end

---@param attacker CS.Barotrauma.Character
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param attack CS.Barotrauma.Attack
---@param impulseDirection CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param playSound? boolean
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Item.AddDamage(attacker, worldPosition, attack, impulseDirection, deltaTime, playSound) end

---@param tag string
---@overload fun(tag: CS.Barotrauma.Identifier)
function CS.Barotrauma.Item.AddTag(tag) end

--- Is dropping the item allowed when trying to swap it with the other item
---@param otherItem CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Item.AllowDroppingOnSwapWith(otherItem) end

---@param effect CS.Barotrauma.StatusEffect
---@param type CS.Barotrauma.ActionType
---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param limb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.Entity
---@param isNetworkEvent? boolean
---@param checkCondition? boolean
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Item.ApplyStatusEffect(effect, type, deltaTime, character, limb, useTarget, isNetworkEvent, checkCondition, worldPosition) end

---@param type CS.Barotrauma.ActionType
---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param limb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.Entity
---@param isNetworkEvent? boolean
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Item.ApplyStatusEffects(type, deltaTime, character, limb, useTarget, isNetworkEvent, worldPosition) end

--- Applies the ParameterOverrides matching the type of the submarine the item is in by setting the serialized properties of the target components. Only meant to be called when an item is swapped to this one (see Boolean) and Boolean)), so the overrides don't affect items that were placed in the sub normally. Done after the values of the previous item have been transferred, so the override takes priority. Not network synced, because it's deterministic and run on both the server and clients.
---@private
function CS.Barotrauma.Item.ApplySwappableParameterOverrides() end

---@param user CS.Barotrauma.Character
---@param character CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
function CS.Barotrauma.Item.ApplyTreatment(user, character, targetLimb) end

--- Applies buoyancy, drag and angular drag caused by water
---@private
function CS.Barotrauma.Item.ApplyWaterForces() end

---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@param targetClients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.Item.AssignCampaignInteractionType(interactionType, targetClients) end

---@private
---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@param targetClients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.Item.AssignCampaignInteractionTypeProjSpecific(interactionType, targetClients) end

---@param replacement CS.Barotrauma.ItemPrefab
---@param itemReplacementOnUninstall CS.Barotrauma.Identifier | nil
---@return boolean
function CS.Barotrauma.Item.CanBeSwappedTo(replacement, itemReplacementOnUninstall) end

---@param c CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Item.CanClientAccess(c) end

--- Recheck if the item needs to be included in the list of cleanable items
function CS.Barotrauma.Item.CheckCleanable() end

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.Item.Clone() end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Item.Combine(item, user) end

---@param conditional CS.Barotrauma.PropertyConditional
---@return boolean
---@overload fun(conditional: CS.Barotrauma.PropertyConditional, checkContainer: boolean): boolean
function CS.Barotrauma.Item.ConditionalMatches(conditional) end

---@param items fun(): CS.Barotrauma.Item
---@param allowClientExecute boolean
function CS.Barotrauma.Item.CreateDroppedStack(items, allowClientExecute) end

---@param loadingRound boolean
function CS.Barotrauma.Item.CreateStatusEvent(loadingRound) end

--- Will make the server not send any position updates for this item until the specified time has passed.
---@param time number
function CS.Barotrauma.Item.DelayPositionUpdates(time) end

---@private
---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Item.DelaySignal(signal, connection) end

---@param drawable CS.Barotrauma.Items.Components.IDrawableComponent
function CS.Barotrauma.Item.DisableDrawableComponent(drawable) end

---@param dropper CS.Barotrauma.Character
---@param createNetworkEvent? boolean
---@param setTransform? boolean
---@param ignoreStuckInHand? boolean
function CS.Barotrauma.Item.Drop(dropper, createNetworkEvent, setTransform, ignoreStuckInHand) end

---@param drawable CS.Barotrauma.Items.Components.IDrawableComponent
function CS.Barotrauma.Item.EnableDrawableComponent(drawable) end

---@param character CS.Barotrauma.Character
---@param disableEquipEffects? boolean
function CS.Barotrauma.Item.Equip(character, disableEquipEffects) end

--- Finds a first matching override attack if any found. First from a) contained items, then from b) any contained items in the linked items (if allowed).
---@param searchLinkedItems? boolean
---@return CS.Barotrauma.Attack
function CS.Barotrauma.Item.FindAttackOverride(searchLinkedItems) end

---@param tags CS.Barotrauma.Identifier[] | nil
---@return CS.Barotrauma.Items.Components.Controller
function CS.Barotrauma.Item.FindController(tags) end

---@return CS.Barotrauma.Hull
function CS.Barotrauma.Item.FindHull() end

---@private
---@param predicate fun(arg: CS.Barotrauma.Item): boolean
---@param searchLinkedItems? boolean
---@return CS.Barotrauma.Item
function CS.Barotrauma.Item.FindOverrideSourceItem(predicate, searchLinkedItems) end

---@param predicate fun(arg: CS.Barotrauma.Inventory): boolean
---@return CS.Barotrauma.Inventory
function CS.Barotrauma.Item.FindParentInventory(predicate) end

--- Marks the item as fully initialized and applies its OnSpawn effects. Must be called once for items created with callOnItemLoaded: false, after their components OnItemLoaded methods have been called.
---@package
function CS.Barotrauma.Item.FinishInitialization() end

---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.Item.FlipX(relativeToSub, force) end

---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.Item.FlipY(relativeToSub, force) end

--- Creates the property events stored by Load(..., deferPropertyEvents: true), or discards them if createNetworkEvent is false. Only call this after the spawn event has already been created for the clients.
---@param createNetworkEvent boolean
function CS.Barotrauma.Item.FlushPendingLoadedPropertyEvents(createNetworkEvent) end

---@param messageToSay CS.Barotrauma.LocalizedString
---@param sayInRadio boolean
---@param options? CS.Barotrauma.ForceSayOptions
---@param ignoreSpeechImpediments? boolean
---@param delay? number
---@param ignoredClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Item.ForceSay(messageToSay, sayInRadio, options, ignoreSpeechImpediments, delay, ignoredClient) end

---@param originalEffect CS.Barotrauma.StatusEffect
---@return CS.Barotrauma.StatusEffect
function CS.Barotrauma.Item.GetActiveStatusEffect(originalEffect) end

--- Use this only when you can't use the type of the component.
---@param name CS.Barotrauma.Identifier
---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Item.GetComponentByName(name) end

---@param component CS.Barotrauma.Items.Components.ItemComponent
---@return integer
function CS.Barotrauma.Item.GetComponentIndex(component) end

---@param swappingTo CS.Barotrauma.SwappableItem
---@return table<CS.Barotrauma.Item, CS.Barotrauma.ItemPrefab>
function CS.Barotrauma.Item.GetConnectedItemsToSwap(swappingTo) end

---@return number
function CS.Barotrauma.Item.GetContainedItemConditionPercentage() end

---@private
---@param ignoreConditions? boolean
---@return CS.System.ValueTuple<any, CS.Barotrauma.SerializableProperty>[]
function CS.Barotrauma.Item.GetInGameEditableProperties(ignoreConditions) end

--- Returns the OffsetOnSelectedMultiplier of the item's components. Multiplicative, i.e. the multipliers of the components are multiplied by each other.
---@return number
function CS.Barotrauma.Item.GetOffsetOnSelectedMultiplierFromComponents() end

---@param recipient CS.Barotrauma.Networking.Client
---@return number
function CS.Barotrauma.Item.GetPositionUpdateInterval(recipient) end

---@param statType CS.Barotrauma.Items.Components.Quality.StatType
---@return number
function CS.Barotrauma.Item.GetQualityModifier(statType) end

---@return CS.Barotrauma.Entity
function CS.Barotrauma.Item.GetRootInventoryOwner() end

--- Returns this item and all the other items in the stack (either in the same inventory slot, or the same dropped stack).
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Item.GetStackedItems() end

--- Returns status effects of a specific type, taking the potential overrides into account. Zero memory allocation.
---@param type CS.Barotrauma.ActionType
---@return fun(): CS.Barotrauma.StatusEffect
function CS.Barotrauma.Item.GetStatusEffectsOfType(type) end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.Item.GetTags() end

---@return CS.Barotrauma.Quad2D
function CS.Barotrauma.Item.GetTransformedQuad() end

--- Used by the AI to check whether they can (in principle) and are allowed (in practice) to interact with an object or not. Unlike CanInteractWith(), this method doesn't check the distance, the triggers, or anything like that.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Item.HasAccess(character) end

---@param identifierOrTag CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Item.HasIdentifierOrTag(identifierOrTag) end

---@param identifiersOrTags fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Item.HasIdentifierOrTags(identifiersOrTags) end

---@param type CS.Barotrauma.ActionType
---@return boolean
function CS.Barotrauma.Item.HasStatusEffectsOfType(type) end

---@param tag CS.Barotrauma.Identifier
---@return boolean
---@overload fun(allowedTags: (fun(): CS.Barotrauma.Identifier)): boolean
function CS.Barotrauma.Item.HasTag(tag) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Item.IgnoreByAI(character) end

---@param container CS.Barotrauma.Items.Components.ItemContainer
---@param requireConditionRestriction? boolean
---@return boolean
---@return boolean
---@return boolean
function CS.Barotrauma.Item.IsContainerPreferred(container, requireConditionRestriction) end

---@private
---@return boolean
function CS.Barotrauma.Item.IsInWater() end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2): boolean, CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Item.IsInsideTrigger(worldPosition) end

--- Returns interactibility based on whether the character is on a player team
---@param character CS.Barotrauma.Character
---@param allowHiddenItems? boolean
---@return boolean
function CS.Barotrauma.Item.IsInteractable(character, allowHiddenItems) end

---@param entity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.Item.IsOwnedBy(entity) end

--- Is the replacement prevented from being installed in the type of submarine this item is in, according to the replacement's BlockedSubmarineTypes?
---@param replacement CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.Item.IsSwapRestrictedBySubmarineType(replacement) end

--- Instantiate a new item and load its data from the XML element.
---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@param deferPropertyEvents? boolean
---@return CS.Barotrauma.Item
function CS.Barotrauma.Item.Load(element, submarine, idRemap, deferPropertyEvents) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Item.LoadStatusEffectOverride(element) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Item.Move(amount, ignoreContacts) end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Item.OnCollision(f1, f2, contact) end

function CS.Barotrauma.Item.OnMapLoaded() end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param inGameEditableOnly boolean
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Item.ReadPropertyChange(msg, inGameEditableOnly, sender) end

--- Recalculates the item's maximum condition, condition percentage and whether it's in full condition. You generally never need to call this manually - done automatically when any of the factors that affect the values change.
function CS.Barotrauma.Item.RecalculateConditionValues() end

---@param impactStrength number
---@param recursive? boolean
function CS.Barotrauma.Item.ReceiveImpact(impactStrength, recursive) end

--- Rebuilds the AllowedSlots cache from the item's Pickable components. Needs to be called if the allowed slots of one of the components change during the game (see SwappableProsthetic), because the slots are otherwise only collected when the item is created.
function CS.Barotrauma.Item.RefreshAllowedSlotsCache() end

---@private
function CS.Barotrauma.Item.RefreshInWaterProofContainer() end

---@private
function CS.Barotrauma.Item.RefreshRootContainer() end

function CS.Barotrauma.Item.Remove() end

---@param prefab CS.Barotrauma.ItemPrefab
function CS.Barotrauma.Item.RemoveByPrefab(prefab) end

---@param contained CS.Barotrauma.Item
function CS.Barotrauma.Item.RemoveContained(contained) end

---@private
---@param allowClientExecute boolean
function CS.Barotrauma.Item.RemoveFromDroppedStack(allowClientExecute) end

---@private
function CS.Barotrauma.Item.RemoveFromLists() end

---@param tag CS.Barotrauma.Identifier
function CS.Barotrauma.Item.RemoveTag(tag) end

---@private
---@param replacement CS.Barotrauma.ItemPrefab
---@param newId CS.Barotrauma.Option<integer>
---@param createEntityEvent boolean
---@param spawnContainedItems? boolean
function CS.Barotrauma.Item.Replace(replacement, newId, createEntityEvent, spawnContainedItems) end

--- Replaces this item with another one, intended to be called on the client from network data. Does not swap connected items since it is assumed that the server will send separate entity events for them.
---@private
---@param replacement CS.Barotrauma.ItemPrefab
---@param newId integer
function CS.Barotrauma.Item.ReplaceFromNetwork(replacement, newId) end

---@param tag string
---@param newTag string
---@overload fun(tag: CS.Barotrauma.Identifier, newTag: CS.Barotrauma.Identifier)
function CS.Barotrauma.Item.ReplaceTag(tag, newTag) end

--- Replaces this item with another one, creating a network event in multiplayer and swapping the connected items if the replacement is a valid swap.
---@param replacement CS.Barotrauma.ItemPrefab
---@overload fun(replacement: CS.Barotrauma.ItemPrefab, spawnContainedItems: boolean)
function CS.Barotrauma.Item.ReplaceWithLinkedItems(replacement) end

function CS.Barotrauma.Item.Reset() end

function CS.Barotrauma.Item.ResetStatusEffectOverrides() end

--- Removes the override value -> falls back to using the original value defined in the xml.
function CS.Barotrauma.Item.ResetWaterDragCoefficient() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Item.Save(parentElement) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Item.SecondaryUse(deltaTime, character) end

function CS.Barotrauma.Item.SendPendingNetworkUpdates() end

---@private
function CS.Barotrauma.Item.SendPendingNetworkUpdatesInternal() end

---@param signal string
---@param connectionName string
---@overload fun(signal: CS.Barotrauma.Items.Components.Signal, connectionName: string)
---@overload fun(signal: CS.Barotrauma.Items.Components.Signal, connection: CS.Barotrauma.Items.Components.Connection)
function CS.Barotrauma.Item.SendSignal(signal, connectionName) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Item.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Item.ServerEventWrite(msg, c, extraData) end

---@param tempBuffer CS.Barotrauma.Networking.ReadWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Item.ServerWritePosition(tempBuffer, c) end

function CS.Barotrauma.Item.SetActiveSprite() end

---@private
---@param value number
---@param isNetworkEvent boolean
---@param executeEffects? boolean
function CS.Barotrauma.Item.SetCondition(value, isNetworkEvent, executeEffects) end

function CS.Barotrauma.Item.SetContainedItemPositions() end

---@param disabled boolean
function CS.Barotrauma.Item.SetDisabled(disabled) end

---@private
function CS.Barotrauma.Item.SetDroppedStackItemStates() end

--- Sets the position and rotation of the item, and its physics body if it has one.
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param findNewHull? boolean
---@param setPrevTransform? boolean
---@param forceSubmarine CS.Barotrauma.Submarine
function CS.Barotrauma.Item.SetTransform(simPosition, rotation, findNewHull, setPrevTransform, forceSubmarine) end

--- Remove the item so that it doesn't appear to exist in the game world (stop sounds, remove bodies etc) but don't reset anything that's required for cloning the item
function CS.Barotrauma.Item.ShallowRemove() end

---@return string
function CS.Barotrauma.Item.ToString() end

---@param trigger CS.Microsoft.Xna.Framework.Rectangle
---@param world? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Item.TransformTrigger(trigger, world) end

---@param tags CS.Barotrauma.Identifier[] | nil
---@return boolean
---@return CS.Barotrauma.Items.Components.Controller
function CS.Barotrauma.Item.TryFindController(tags) end

---@private
---@param targetStatusEffect CS.Barotrauma.StatusEffect
---@return boolean
---@return CS.Barotrauma.StatusEffect
function CS.Barotrauma.Item.TryGetStatusEffectOverride(targetStatusEffect) end

--- Finds a status effect override. First from a) contained items, then from b) any contained items in the linked items (if allowed).
---@param targetStatusEffect CS.Barotrauma.StatusEffect
---@param searchLinkedItems? boolean
---@return boolean
---@return CS.Barotrauma.StatusEffect
function CS.Barotrauma.Item.TryGetStatusEffectOverrideFor(targetStatusEffect, searchLinkedItems) end

---@param user CS.Barotrauma.Character
---@param ignoreRequiredItems? boolean
---@param forceSelectKey? boolean
---@param forceUseKey? boolean
---@return boolean
function CS.Barotrauma.Item.TryInteract(user, ignoreRequiredItems, forceSelectKey, forceUseKey) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Item.Unequip(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Item.Update(deltaTime, cam) end

--- goes through every item and re-checks which hull they are in
function CS.Barotrauma.Item.UpdateHulls() end

---@private
---@param deltaTime number
function CS.Barotrauma.Item.UpdateNetPosition(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.Item.UpdatePendingConditionUpdates(deltaTime) end

function CS.Barotrauma.Item.UpdateTransform() end

---@param deltaTime number
---@param user CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.Entity
---@param userForOnUsedEvent CS.Barotrauma.Character
function CS.Barotrauma.Item.Use(deltaTime, user, targetLimb, useTarget, userForOnUsedEvent) end

---@param ic CS.Barotrauma.Items.Components.ItemComponent
---@param deltaTime number
---@param user CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.Entity
---@param userForOnUsedEvent CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Item.UseItemComponent(ic, deltaTime, user, targetLimb, useTarget, userForOnUsedEvent) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Item.ChangePropertyEventData
---@param inGameEditableOnly boolean
function CS.Barotrauma.Item.WritePropertyChange(msg, extraData, inGameEditableOnly) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param entityID integer
---@param originalInventoryID integer
---@param originalItemContainerIndex integer
---@param originalSlotIndex integer
function CS.Barotrauma.Item.WriteSpawnData(msg, entityID, originalInventoryID, originalItemContainerIndex, originalSlotIndex) end

---@generic T
---@param generic0 userdata
---@param ic T
---@overload fun(generic0: userdata, ic: T, extraData: CS.Barotrauma.Items.Components.ItemComponent.IEventData)
function CS.Barotrauma.Item.CreateServerEvent(generic0, ic) end

---@generic T
---@param generic0 userdata
---@return T
function CS.Barotrauma.Item.GetComponent(generic0) end

---@generic T
---@param generic0 userdata
---@return fun(): T
function CS.Barotrauma.Item.GetComponents(generic0) end

---@generic T
---@param generic0 userdata
---@param recursive? boolean
---@param allowTraversingBackwards? boolean
---@param connectionFilter fun(arg: CS.Barotrauma.Items.Components.Connection): boolean
---@return T[]
function CS.Barotrauma.Item.GetConnectedComponents(generic0, recursive, allowTraversingBackwards, connectionFilter) end

---@generic T
---@param generic0 userdata
---@param c CS.Barotrauma.Items.Components.Connection
---@param ignoreInactiveRelays? boolean
---@param allowTraversingBackwards? boolean
---@return T[]
---@overload fun(generic0: userdata, alreadySearched: (fun(): CS.Barotrauma.Items.Components.Connection), connectedComponents: T[], ignoreInactiveRelays?: boolean, allowTraversingBackwards?: boolean)
---@overload fun(generic0: userdata, c: CS.Barotrauma.Items.Components.Connection, alreadySearched: (fun(): CS.Barotrauma.Items.Components.Connection), connectedComponents: T[], ignoreInactiveRelays: boolean, allowTraversingBackwards?: boolean)
function CS.Barotrauma.Item.GetConnectedComponentsRecursive(generic0, c, ignoreInactiveRelays, allowTraversingBackwards) end

---@generic T
---@param generic0 userdata
---@param connectionFilter fun(arg: CS.Barotrauma.Items.Components.Connection): boolean
---@return T
function CS.Barotrauma.Item.GetDirectlyConnectedComponent(generic0, connectionFilter) end

---@generic T
---@param generic0 userdata
---@return CS.System.ValueTuple<any, CS.Barotrauma.SerializableProperty>[]
function CS.Barotrauma.Item.GetProperties(generic0) end

---@class CS.Barotrauma.Item.ApplyStatusEffectEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field ActionType CS.Barotrauma.ActionType
---@field TargetCharacter CS.Barotrauma.Character
---@field TargetItemComponent CS.Barotrauma.Items.Components.ItemComponent
---@field TargetLimb CS.Barotrauma.Limb
---@field UseTarget CS.Barotrauma.Entity
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(actionType: CS.Barotrauma.ActionType, targetItemComponent: CS.Barotrauma.Items.Components.ItemComponent, targetCharacter: CS.Barotrauma.Character, targetLimb: CS.Barotrauma.Limb, useTarget: CS.Barotrauma.Entity, worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil)): CS.Barotrauma.Item.ApplyStatusEffectEventData
CS.Barotrauma.Item.ApplyStatusEffectEventData = {}

---@class CS.Barotrauma.Item.AssignCampaignInteractionEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field TargetClients CS.Barotrauma.Networking.Client[]
---@overload fun(targetClients: (fun(): CS.Barotrauma.Networking.Client)): CS.Barotrauma.Item.AssignCampaignInteractionEventData
CS.Barotrauma.Item.AssignCampaignInteractionEventData = {}

---@class CS.Barotrauma.Item.ChangePropertyEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Entity CS.Barotrauma.ISerializableEntity
---@field SerializableProperty CS.Barotrauma.SerializableProperty
---@overload fun(serializableProperty: CS.Barotrauma.SerializableProperty, entity: CS.Barotrauma.ISerializableEntity): CS.Barotrauma.Item.ChangePropertyEventData
CS.Barotrauma.Item.ChangePropertyEventData = {}

---@class CS.Barotrauma.Item.ComponentStateEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Component CS.Barotrauma.Items.Components.ItemComponent
---@field ComponentData CS.Barotrauma.Items.Components.ItemComponent.IEventData
---@overload fun(component: CS.Barotrauma.Items.Components.ItemComponent, componentData: CS.Barotrauma.Items.Components.ItemComponent.IEventData): CS.Barotrauma.Item.ComponentStateEventData
CS.Barotrauma.Item.ComponentStateEventData = {}

---@class CS.Barotrauma.Item.DroppedStackEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Items CS.Barotrauma.Item[]
---@overload fun(items: (fun(): CS.Barotrauma.Item)): CS.Barotrauma.Item.DroppedStackEventData
CS.Barotrauma.Item.DroppedStackEventData = {}

---@enum CS.Barotrauma.Item.EventType
CS.Barotrauma.Item.EventType = {
    ComponentState = 0,
    MinValue = 0,
    InventoryState = 1,
    Treatment = 2,
    ChangeProperty = 3,
    Combine = 4,
    Status = 5,
    AssignCampaignInteraction = 6,
    ApplyStatusEffect = 7,
    Upgrade = 8,
    ItemStat = 9,
    DroppedStack = 10,
    SetHighlight = 11,
    SwapItem = 12,
    FlipItem = 13,
    SayMessage = 14,
    SetTags = 15,
    MaxValue = 15,
}

---@class CS.Barotrauma.Item.FlipItemEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field FlipX boolean
---@field FlipY boolean
---@overload fun(flipX: boolean, flipY: boolean): CS.Barotrauma.Item.FlipItemEventData
CS.Barotrauma.Item.FlipItemEventData = {}

---@class CS.Barotrauma.Item.IEventData: CS.Barotrauma.Networking.NetEntityEvent.IData
---@field EventType CS.Barotrauma.Item.EventType
CS.Barotrauma.Item.IEventData = {}

---@class CS.Barotrauma.Item.InventoryStateEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Component CS.Barotrauma.Items.Components.ItemContainer
---@field SlotRange CS.System.Range
---@overload fun(component: CS.Barotrauma.Items.Components.ItemContainer, slotRange: CS.System.Range): CS.Barotrauma.Item.InventoryStateEventData
CS.Barotrauma.Item.InventoryStateEventData = {}

---@class CS.Barotrauma.Item.ItemStatusEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field LoadingRound boolean
---@overload fun(loadingRound: boolean): CS.Barotrauma.Item.ItemStatusEventData
CS.Barotrauma.Item.ItemStatusEventData = {}

---@class CS.Barotrauma.Item.SayMessageEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field IgnoredClient CS.Barotrauma.Networking.Client
---@field Message string
---@field SayInRadio boolean
---@overload fun(message: string, radio: boolean, ignoredClient: CS.Barotrauma.Networking.Client): CS.Barotrauma.Item.SayMessageEventData
CS.Barotrauma.Item.SayMessageEventData = {}

---@class CS.Barotrauma.Item.SetHighlightEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Highlighted boolean
---@field TargetClients CS.Barotrauma.Networking.Client[]
---@overload fun(highlighted: boolean, color: CS.Microsoft.Xna.Framework.Color, targetClients: (fun(): CS.Barotrauma.Networking.Client)): CS.Barotrauma.Item.SetHighlightEventData
CS.Barotrauma.Item.SetHighlightEventData = {}

---@class CS.Barotrauma.Item.SetItemStatEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Stats table<CS.Barotrauma.TalentStatIdentifier, number>
---@overload fun(stats: table<CS.Barotrauma.TalentStatIdentifier, number>): CS.Barotrauma.Item.SetItemStatEventData
CS.Barotrauma.Item.SetItemStatEventData = {}

---@class CS.Barotrauma.Item.SetTagsEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Tags CS.Barotrauma.Identifier[]
---@overload fun(tags: CS.Barotrauma.Identifier[]): CS.Barotrauma.Item.SetTagsEventData
CS.Barotrauma.Item.SetTagsEventData = {}

---@class CS.Barotrauma.Item.SwapItemEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field NewId integer
---@field NewItem CS.Barotrauma.ItemPrefab
---@overload fun(newItem: CS.Barotrauma.ItemPrefab, newId: integer): CS.Barotrauma.Item.SwapItemEventData
CS.Barotrauma.Item.SwapItemEventData = {}

---@class CS.Barotrauma.Item.UpgradeEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Upgrade CS.Barotrauma.Upgrade
---@overload fun(upgrade: CS.Barotrauma.Upgrade): CS.Barotrauma.Item.UpgradeEventData
CS.Barotrauma.Item.UpgradeEventData = {}

---@class CS.Barotrauma.ItemAssemblyFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.ItemAssemblyPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.ItemAssemblyPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.ItemAssemblyFile
CS.Barotrauma.ItemAssemblyFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ItemAssemblyPrefab
function CS.Barotrauma.ItemAssemblyFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ItemAssemblyFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ItemAssemblyFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.ItemAssemblyPrefab: CS.Barotrauma.MapEntityPrefab
---@field Aliases fun(): string
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field Category CS.Barotrauma.MapEntityCategory
---@field Name CS.Barotrauma.LocalizedString
---@field OriginalName string
---@field Sprite CS.Barotrauma.Sprite
---@field Tags fun(): CS.Barotrauma.Identifier
---@field Bounds CS.Microsoft.Xna.Framework.Rectangle
---@field DisplayEntities CS.Barotrauma.ItemAssemblyPrefab.DisplayEntity[]
---@field private configElement CS.System.Xml.Linq.XElement
---@field Prefabs fun(): CS.Barotrauma.ItemAssemblyPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.ItemAssemblyFile): CS.Barotrauma.ItemAssemblyPrefab
CS.Barotrauma.ItemAssemblyPrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, sub: CS.Barotrauma.Submarine, selectInstance?: boolean): CS.Barotrauma.MapEntity[]
function CS.Barotrauma.ItemAssemblyPrefab.CreateInstance(rect) end

function CS.Barotrauma.ItemAssemblyPrefab.Delete() end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.ItemAssemblyPrefab.DetermineIdentifier(element) end

function CS.Barotrauma.ItemAssemblyPrefab.Dispose() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param sub CS.Barotrauma.Submarine
---@param configElement CS.System.Xml.Linq.XElement
---@param filePath string
---@param selectInstance? boolean
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.ItemAssemblyPrefab.PasteEntities(position, sub, configElement, filePath, selectInstance) end

---@class CS.Barotrauma.ItemAssemblyPrefab.DisplayEntity
---@field Identifier CS.Barotrauma.Identifier
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field RotationRad number
---@overload fun(Identifier: CS.Barotrauma.Identifier, Rect: CS.Microsoft.Xna.Framework.Rectangle, RotationRad: number): CS.Barotrauma.ItemAssemblyPrefab.DisplayEntity
CS.Barotrauma.ItemAssemblyPrefab.DisplayEntity = {}

---@class CS.Barotrauma.ItemExtensionPrefab: CS.Barotrauma.Prefab
---@field AdditionalComponents CS.Barotrauma.ContentXElement[]
--- The extension is applied to all items with any of these tags.
---@field Tags fun(): CS.Barotrauma.Identifier
--- Identifiers of the items this extension is applied to.
---@field TargetItems fun(): CS.Barotrauma.Identifier
---@field Prefabs fun(): CS.Barotrauma.ItemExtensionPrefab
---@overload fun(file: CS.Barotrauma.ContentFile, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.ItemExtensionPrefab
CS.Barotrauma.ItemExtensionPrefab = {}

function CS.Barotrauma.ItemExtensionPrefab.Dispose() end

---@param itemIdentifier CS.Barotrauma.Identifier
---@param orderedItemTags fun(): CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ItemExtensionPrefab.GetComponentElements(itemIdentifier, orderedItemTags) end

---@class CS.Barotrauma.ItemExtensions
CS.Barotrauma.ItemExtensions = {}

---@param item CS.Barotrauma.Item
---@param component string
---@return any
---@overload fun(item: CS.Barotrauma.Item, component: string, extraData: any[]): any
function CS.Barotrauma.ItemExtensions.CreateServerEventString(item, component) end

---@param item CS.Barotrauma.Item
---@param component string
---@return any
function CS.Barotrauma.ItemExtensions.GetComponentString(item, component) end

--- Content file that allows adding ItemComponents to existing items via XML.
---@class CS.Barotrauma.ItemExtensionsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.ItemExtensionPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.ItemExtensionPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.ItemExtensionsFile
CS.Barotrauma.ItemExtensionsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ItemExtensionPrefab
function CS.Barotrauma.ItemExtensionsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ItemExtensionsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ItemExtensionsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.ItemFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.ItemPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.ItemPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.ItemFile
CS.Barotrauma.ItemFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ItemPrefab
function CS.Barotrauma.ItemFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ItemFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ItemFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.ItemInventory: CS.Barotrauma.Inventory
---@field Container CS.Barotrauma.Items.Components.ItemContainer
---@field private container CS.Barotrauma.Items.Components.ItemContainer
---@overload fun(owner: CS.Barotrauma.Item, container: CS.Barotrauma.Items.Components.ItemContainer, capacity: integer, slotsPerRow?: integer): CS.Barotrauma.ItemInventory
CS.Barotrauma.ItemInventory = {}

---@param item CS.Barotrauma.Item
---@param i integer
---@param ignoreCondition? boolean
---@param allowReplacingIntactLimb? boolean
---@return boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, i: integer, condition: (number | nil), quality: (integer | nil)): boolean
function CS.Barotrauma.ItemInventory.CanBePutInSlot(item, i, ignoreCondition, allowReplacingIntactLimb) end

---@protected
---@param slotRange CS.System.Range
function CS.Barotrauma.ItemInventory.CreateNetworkEvent(slotRange) end

---@param item CS.Barotrauma.Item
---@param ignoreCondition? boolean
---@return integer
function CS.Barotrauma.ItemInventory.FindAllowedSlot(item, ignoreCondition) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param i integer
---@param condition number | nil
---@param ignoreItemsInSlot? boolean
---@return integer
function CS.Barotrauma.ItemInventory.HowManyCanBePut(itemPrefab, i, condition, ignoreItemsInSlot) end

---@param takeStacksIntoAccount? boolean
---@return boolean
function CS.Barotrauma.ItemInventory.IsFull(takeStacksIntoAccount) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.ItemInventory.RemoveItem(item) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param inventoryData CS.Barotrauma.Item.InventoryStateEventData
function CS.Barotrauma.ItemInventory.ServerEventWrite(msg, c, inventoryData) end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param allowedSlots fun(): CS.Barotrauma.InvSlotType
---@param createNetworkEvent? boolean
---@param ignoreCondition? boolean
---@param triggerOnInsertedEffects? boolean
---@param ignoreStuckInHand? boolean
---@param allowReplacingIntactLimb? boolean
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, i: integer, allowSwapping: boolean, allowCombine: boolean, user: CS.Barotrauma.Character, createNetworkEvent?: boolean, ignoreCondition?: boolean, triggerOnInsertedEffects?: boolean, ignoreStuckInHand?: boolean, allowReplacingIntactLimb?: boolean): boolean
function CS.Barotrauma.ItemInventory.TryPutItem(item, user, allowedSlots, createNetworkEvent, ignoreCondition, triggerOnInsertedEffects, ignoreStuckInHand, allowReplacingIntactLimb) end

---@class CS.Barotrauma.ItemPrefab: CS.Barotrauma.MapEntityPrefab
---@field AISlowTurretPriority number
---@field AITurretPriority number
---@field AITurretTargetingMaxDistance number
---@field AddedPickingSpeedMultiplier number
---@field AddedRepairSpeedMultiplier number
---@field Aliases fun(): string
--- Can the item be chosen as extra cargo in multiplayer. If not set, the item is available if it can be bought from outposts in the campaign.
---@field AllowAsExtraCargo boolean | nil
---@field AllowDeconstruct boolean
---@field AllowDeselectWhenIdling boolean
---@field AllowDroppingOnSwap boolean
---@field AllowDroppingOnSwapWith fun(): CS.Barotrauma.Identifier
---@field AllowRotatingInEditor boolean
---@field AllowSellingWhenBroken boolean
---@field AllowStealingAlways boolean
---@field AllowStealingContainedItems boolean
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field BotPriority number
---@field CanBeBought boolean
--- Any item with a Price element in the definition can be sold everywhere.
---@field CanBeSold boolean
---@field CanFlipX boolean
---@field CanFlipY boolean
---@field CanSpriteFlipX boolean
---@field CanSpriteFlipY boolean
---@field CannotRepairFail boolean
---@field CargoContainerIdentifier string
---@field Category CS.Barotrauma.MapEntityCategory
---@field ConfigElement CS.Barotrauma.ContentXElement
---@field DamagedByContainedItemExplosions boolean
---@field DamagedByExplosions boolean
---@field DamagedByMeleeWeapons boolean
---@field DamagedByMonsters boolean
---@field DamagedByProjectiles boolean
---@field DamagedByRepairTools boolean
---@field DeconstructItems CS.Barotrauma.DeconstructItem[]
---@field DeconstructTime number
---@field DeconstructTimeInOutposts number
---@field DefaultPrice CS.Barotrauma.PriceInfo
---@field DisableCommandMenuWhenSelected boolean
---@field DisableItemUsageWhenSelected boolean
---@field DontTransferBetweenSubs boolean
---@field EquipConfirmationText string
---@field ExplosionDamageMultiplier number
---@field FabricationRecipes table<integer, CS.Barotrauma.FabricationRecipe>
--- Should the camera focus on the item when selected.
---@field FocusOnSelected boolean
---@field GrabWhenSelected boolean
---@field Health number
---@field HideConditionBar boolean
---@field HideConditionInTooltip boolean
---@field Indestructible boolean
---@field InteractDistance number
---@field InteractPriority number
---@field InteractThroughWalls boolean
---@field IsAITurretTarget boolean
---@field IsDangerous boolean
--- Is this prefab overriding a prefab in another content package
---@field IsOverride boolean
---@field ItemDamageMultiplier number
--- How likely it is for the item to spawn in a level of a given type.
---@field private LevelCommonness table<CS.Barotrauma.Identifier, CS.Barotrauma.ItemPrefab.CommonnessInfo>
---@field LevelQuantity table<CS.Barotrauma.Identifier, CS.Barotrauma.ItemPrefab.FixedQuantityResourceInfo>
---@field MaxScale number
---@field MaxStackSize integer
---@field MaxStackSizeCharacterInventory integer
---@field MaxStackSizeHoldableOrWearableInventory integer
---@field MinScale number
---@field Name CS.Barotrauma.LocalizedString
--- The amount of camera offset when the item is selected, i.e. how far the camera can be moved from the item.
---@field OffsetOnSelected number
---@field OnDamagedThreshold number
---@field OriginalName string
---@field ParentPrefab CS.Barotrauma.ItemPrefab
---@field PreferredContainers CS.Barotrauma.PreferredContainer[]
---@field RandomDeconstructionOutput boolean
---@field RandomDeconstructionOutputAmount integer
---@field ReceiveSubmarineImpacts boolean
--- If true, this item can only be applied through the health interface to a limb flagged as IsAmputable. Only relevant when UseInHealthInterface is true.
---@field RequireAmputableLimb boolean
---@field RequireBodyInsideTrigger boolean
---@field RequireCampaignInteract boolean
---@field RequireCursorInsideTrigger boolean
---@field ShowContentsInTooltip boolean
---@field ShowHealthBar boolean
---@field ShowNameInHealthBar boolean
---@field SignalComponentColor CS.Microsoft.Xna.Framework.Color
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field SkillRequirementHints CS.Barotrauma.SkillRequirementHint[]
---@field SonarSize number
---@field Sprite CS.Barotrauma.Sprite
---@field private StorePrices table<CS.Barotrauma.Identifier, CS.Barotrauma.PriceInfo>
---@field SwappableItem CS.Barotrauma.SwappableItem
---@field Tags fun(): CS.Barotrauma.Identifier
--- Defines areas where the item can be interacted with. If RequireBodyInsideTrigger is set to true, the character has to be within the trigger to interact. If it's set to false, having the cursor within the trigger is enough.
---@field Triggers CS.Microsoft.Xna.Framework.Rectangle[]
---@field UnlockedRecipeInToolTip CS.Barotrauma.Identifier[]
---@field UseContainedInventoryIconColor boolean
---@field UseContainedSpriteColor boolean
---@field UseInHealthInterface boolean
--- Minimum number of functional hands the user needs in order to use this item through the health interface. Defaults to 1. Only relevant when UseInHealthInterface is true.
---@field UseInHealthInterfaceMinHandsRequired integer
---@field VariantOf CS.Barotrauma.Identifier
---@field private aliases fun(): string
---@field private allowedLinks fun(): CS.Barotrauma.Identifier
---@field private canSpriteFlipX boolean
---@field private canSpriteFlipY boolean
---@field private category CS.Barotrauma.MapEntityCategory
---@field private defaultPrice CS.Barotrauma.PriceInfo
---@field private health number
---@field private maxStackSize integer
---@field private maxStackSizeCharacterInventory integer
---@field private maxStackSizeHoldableOrWearableInventory integer
---@field private name CS.Barotrauma.LocalizedString
---@field private originalElement CS.Barotrauma.ContentXElement
---@field private sprite CS.Barotrauma.Sprite
---@field private tags fun(): CS.Barotrauma.Identifier
---@field private treatmentSuitability table<CS.Barotrauma.Identifier, number>
---@field DefaultInteractDistance number
---@field Prefabs fun(): CS.Barotrauma.ItemPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.ItemFile): CS.Barotrauma.ItemPrefab
CS.Barotrauma.ItemPrefab = {}

---@param location CS.Barotrauma.Location
---@return boolean
---@overload fun(store: CS.Barotrauma.Location.StoreInfo): boolean, CS.Barotrauma.PriceInfo
function CS.Barotrauma.ItemPrefab.CanBeBoughtFrom(location) end

---@private
---@param item CS.Barotrauma.Identifier
---@param pc CS.Barotrauma.PreferredContainer
---@param targetContainer CS.Barotrauma.Items.Components.ItemContainer
---@return boolean
function CS.Barotrauma.ItemPrefab.CanBeTransferred(item, pc, targetContainer) end

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.ItemPrefab.CreateInstance(rect) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.ItemPrefab.DetermineIdentifier(element) end

function CS.Barotrauma.ItemPrefab.Dispose() end

---@param name string
---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.ItemPrefab
function CS.Barotrauma.ItemPrefab.Find(name, identifier) end

---@param name string
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.ItemPrefab.GenerateLegacyIdentifier(name) end

--- Returns the average availability of the item in all stores that sell it.
---@param levelDifficulty number
---@return number
function CS.Barotrauma.ItemPrefab.GetAverageAvailability(levelDifficulty) end

---@param maxCost? integer
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.PriceInfo>
function CS.Barotrauma.ItemPrefab.GetBuyPricesUnder(maxCost) end

---@param level CS.Barotrauma.Level
---@return CS.Barotrauma.ItemPrefab.CommonnessInfo | nil
function CS.Barotrauma.ItemPrefab.GetCommonnessInfo(level) end

---@param inventory CS.Barotrauma.Inventory
---@return integer
function CS.Barotrauma.ItemPrefab.GetMaxStackSize(inventory) end

---@return integer | nil
function CS.Barotrauma.ItemPrefab.GetMinPrice() end

--- If the base prefab this one is a variant of is defined in a non-vanilla package, returns that non-vanilla package. Otherwise returns the package of this prefab. Can be useful for logging errors that may have been caused by a mod overriding the base item.
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.ItemPrefab.GetParentModPackageOrThisPackage() end

--- Returns item component elements added to this item by item extensions
---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ItemPrefab.GetPluginComponentElements() end

---@param store CS.Barotrauma.Location.StoreInfo
---@return CS.Barotrauma.PriceInfo
function CS.Barotrauma.ItemPrefab.GetPriceInfo(store) end

---@param minCost? integer
---@param sellingImportant? boolean
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.PriceInfo>
function CS.Barotrauma.ItemPrefab.GetSellPricesOver(minCost, sellingImportant) end

---@param subElement CS.Barotrauma.ContentXElement
---@param variantOf CS.Barotrauma.ItemPrefab
---@return string
function CS.Barotrauma.ItemPrefab.GetTexturePath(subElement, variantOf) end

---@param treatmentIdentifier CS.Barotrauma.Identifier
---@return number
function CS.Barotrauma.ItemPrefab.GetTreatmentSuitability(treatmentIdentifier) end

---@param parent CS.Barotrauma.ItemPrefab
function CS.Barotrauma.ItemPrefab.InheritFrom(parent) end

---@param preferences fun(): CS.Barotrauma.Identifier
---@param c CS.Barotrauma.Items.Components.ItemContainer
---@return boolean
---@overload fun(preferences: (fun(): CS.Barotrauma.Identifier), ids: (fun(): CS.Barotrauma.Identifier)): boolean
---@overload fun(item: CS.Barotrauma.Item, identifiersOrTags: CS.Barotrauma.Identifier[]): boolean, boolean, boolean
---@overload fun(item: CS.Barotrauma.Item, targetContainer: CS.Barotrauma.Items.Components.ItemContainer, requireConditionRequirement?: boolean, checkTransferConditions?: boolean): boolean, boolean, boolean
function CS.Barotrauma.ItemPrefab.IsContainerPreferred(preferences, c) end

---@private
---@param item CS.Barotrauma.Item
---@param pc CS.Barotrauma.PreferredContainer
---@return boolean
function CS.Barotrauma.ItemPrefab.IsItemConditionAcceptable(item, pc) end

---@private
---@param variantOf CS.Barotrauma.ItemPrefab
function CS.Barotrauma.ItemPrefab.ParseConfigElement(variantOf) end

---@return string
function CS.Barotrauma.ItemPrefab.ToString() end

--- Get the PriceInfo defined for the store identifier, if there is one (doesn't fall back to DefaultPrice).
---@param storeIdentifier CS.Barotrauma.Identifier
---@return boolean
---@return CS.Barotrauma.PriceInfo
function CS.Barotrauma.ItemPrefab.TryGetStorePriceInfo(storeIdentifier) end

---@class CS.Barotrauma.ItemPrefab.CommonnessInfo
---@field AbyssCommonness number
---@field CanAppear boolean
---@field CaveCommonness number
---@field Commonness number
---@field abyssCommonness number | nil
---@field caveCommonness number | nil
---@field commonness number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.ItemPrefab.CommonnessInfo
---@overload fun(commonness: number, abyssCommonness: (number | nil), caveCommonness: (number | nil)): CS.Barotrauma.ItemPrefab.CommonnessInfo
CS.Barotrauma.ItemPrefab.CommonnessInfo = {}

---@param tunnelType CS.Barotrauma.Level.TunnelType
---@return number
function CS.Barotrauma.ItemPrefab.CommonnessInfo.GetCommonness(tunnelType) end

---@param parentInfo CS.Barotrauma.ItemPrefab.CommonnessInfo | nil
---@return CS.Barotrauma.ItemPrefab.CommonnessInfo
---@overload fun(...: (CS.Barotrauma.ItemPrefab.CommonnessInfo | nil)): CS.Barotrauma.ItemPrefab.CommonnessInfo
function CS.Barotrauma.ItemPrefab.CommonnessInfo.WithInheritedCommonness(parentInfo) end

---@class CS.Barotrauma.ItemPrefab.FixedQuantityResourceInfo
---@field AllowAtEnd boolean
---@field AllowAtStart boolean
---@field ClusterQuantity integer
---@field ClusterSize integer
---@field IsIslandSpecific boolean
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.ItemPrefab.FixedQuantityResourceInfo
---@overload fun(clusterQuantity: integer, clusterSize: integer, isIslandSpecific: boolean, allowAtStart: boolean, allowAtEnd: boolean): CS.Barotrauma.ItemPrefab.FixedQuantityResourceInfo
CS.Barotrauma.ItemPrefab.FixedQuantityResourceInfo = {}

---@class CS.Barotrauma.ItemStatManager
---@field private item CS.Barotrauma.Item
---@field private talentStats table<CS.Barotrauma.TalentStatIdentifier, number>
---@overload fun(item: CS.Barotrauma.Item): CS.Barotrauma.ItemStatManager
CS.Barotrauma.ItemStatManager = {}

---@param stat CS.Barotrauma.ItemTalentStats
---@param stackable boolean
---@param save boolean
---@param value number
---@param talent CS.Barotrauma.CharacterTalent
function CS.Barotrauma.ItemStatManager.ApplyStat(stat, stackable, save, value, talent) end

--- Used for setting the value value from network packet; bypassing all validity checks.
---@param identifier CS.Barotrauma.TalentStatIdentifier
---@param value number
function CS.Barotrauma.ItemStatManager.ApplyStatDirect(identifier, value) end

--- Adjusts the value by adding the value of the talent stat instead of multiplying it
---@param stat CS.Barotrauma.ItemTalentStats
---@param originalValue number
---@return number
function CS.Barotrauma.ItemStatManager.GetAdjustedValueAdditive(stat, originalValue) end

--- Adjusts the value by multiplying it with the value of the talent stat
---@param stat CS.Barotrauma.ItemTalentStats
---@param originalValue number
---@return number
function CS.Barotrauma.ItemStatManager.GetAdjustedValueMultiplicative(stat, originalValue) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.ItemStatManager.Load(element) end

---@param parent CS.System.Xml.Linq.XElement
function CS.Barotrauma.ItemStatManager.Save(parent) end

---@enum CS.Barotrauma.ItemTalentStats
CS.Barotrauma.ItemTalentStats = {
    None = 0,
    DetoriationSpeed = 1,
    BatteryCapacity = 2,
    EngineSpeed = 3,
    EngineMaxSpeed = 4,
    PumpSpeed = 5,
    PumpMaxFlow = 5,
    ReactorMaxOutput = 6,
    ReactorFuelConsumption = 7,
    DeconstructorSpeed = 8,
    FabricationSpeed = 9,
    ExtraStackSize = 10,
}

---@class CS.Barotrauma.Job
---@field Description CS.Barotrauma.LocalizedString
---@field Name CS.Barotrauma.LocalizedString
---@field Prefab CS.Barotrauma.JobPrefab
---@field PrimarySkill CS.Barotrauma.Skill
---@field Variant integer
---@field private prefab CS.Barotrauma.JobPrefab
---@field private skills table<CS.Barotrauma.Identifier, CS.Barotrauma.Skill>
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Job
---@overload fun(jobPrefab: CS.Barotrauma.JobPrefab, isPvP: boolean): CS.Barotrauma.Job
---@overload fun(jobPrefab: CS.Barotrauma.JobPrefab, isPvP: boolean, randSync: CS.Barotrauma.Rand.RandSync, variant: integer, ...: CS.Barotrauma.Skill): CS.Barotrauma.Job
CS.Barotrauma.Job = {}

---@param skillIdentifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Skill
function CS.Barotrauma.Job.GetSkill(skillIdentifier) end

---@param skillIdentifier CS.Barotrauma.Identifier
---@return number
function CS.Barotrauma.Job.GetSkillLevel(skillIdentifier) end

---@param exceptOutpostSkills? boolean
---@return fun(): CS.Barotrauma.Skill
function CS.Barotrauma.Job.GetSkills(exceptOutpostSkills) end

---@param character CS.Barotrauma.Character
---@param isPvPMode boolean
---@param spawnPoint CS.Barotrauma.WayPoint
function CS.Barotrauma.Job.GiveJobItems(character, isPvPMode, spawnPoint) end

---@param predicate fun(arg: CS.Barotrauma.JobPrefab.JobItem): boolean
---@return boolean
function CS.Barotrauma.Job.HasJobItem(predicate) end

---@param skillIdentifier CS.Barotrauma.Identifier
---@param increase number
---@param increasePastMax boolean
function CS.Barotrauma.Job.IncreaseSkillLevel(skillIdentifier, increase, increasePastMax) end

---@private
---@param character CS.Barotrauma.Character
---@param isPvPMode boolean
---@param jobItem CS.Barotrauma.JobPrefab.JobItem
---@param allJobItems fun(): CS.Barotrauma.JobPrefab.JobItem
---@param spawnPoint CS.Barotrauma.WayPoint
---@param parentItem CS.Barotrauma.Item
function CS.Barotrauma.Job.InitializeJobItem(character, isPvPMode, jobItem, allJobItems, spawnPoint, parentItem) end

---@param newSkills table<CS.Barotrauma.Identifier, number>
function CS.Barotrauma.Job.OverrideSkills(newSkills) end

---@param isPvP boolean
---@param randSync CS.Barotrauma.Rand.RandSync
---@return CS.Barotrauma.Job
function CS.Barotrauma.Job.Random(isPvP, randSync) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Job.Save(parentElement) end

---@class CS.Barotrauma.JobPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field AllowAlways boolean
---@field CampaignSetupUIOrder integer
---@field Element CS.Barotrauma.ContentXElement
---@field HiddenJob boolean
---@field IdleBehavior CS.Barotrauma.AIObjectiveIdle.BehaviorType
---@field InitialCount integer
--- Tag -> priority.
---@field ItemRepairPriorities fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, number>
---@field MaxNumber integer
---@field MinKarma number
---@field MinNumber integer
---@field OnlyJobSpecificDialog boolean
---@field PriceMultiplier number
---@field PrimarySkill CS.Barotrauma.SkillPrefab
---@field UIColor CS.Microsoft.Xna.Framework.Color
---@field Variants integer
---@field VitalityModifier number
---@field AppropriateOrders CS.Barotrauma.Identifier[]
---@field AutonomousObjectives CS.Barotrauma.AutonomousObjective[]
---@field Description CS.Barotrauma.LocalizedString
---@field Icon CS.Barotrauma.Sprite
---@field IconSmall CS.Barotrauma.Sprite
--- The items the character can get when spawning. The key is the index of the job variant.
---@field JobItems table<integer, CS.Barotrauma.JobPrefab.JobItem[]>
---@field Name CS.Barotrauma.LocalizedString
---@field Skills CS.Barotrauma.SkillPrefab[]
---@field Prefabs fun(): CS.Barotrauma.JobPrefab
---@field private _itemRepairPriorities table<CS.Barotrauma.Identifier, number>
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.JobsFile): CS.Barotrauma.JobPrefab
CS.Barotrauma.JobPrefab = {}

function CS.Barotrauma.JobPrefab.Dispose() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.JobPrefab
function CS.Barotrauma.JobPrefab.Get(identifier) end

---@param jobVariant integer
---@param predicate fun(arg: CS.Barotrauma.JobPrefab.JobItem): boolean
---@return fun(): CS.Barotrauma.JobPrefab.JobItem
function CS.Barotrauma.JobPrefab.GetJobItems(jobVariant, predicate) end

---@param jobVariant integer
---@param predicate fun(arg: CS.Barotrauma.JobPrefab.JobItem): boolean
---@return boolean
function CS.Barotrauma.JobPrefab.HasJobItem(jobVariant, predicate) end

---@param sync CS.Barotrauma.Rand.RandSync
---@param predicate fun(arg: CS.Barotrauma.JobPrefab): boolean
---@return CS.Barotrauma.JobPrefab
function CS.Barotrauma.JobPrefab.Random(sync, predicate) end

---@class CS.Barotrauma.JobPrefab.JobItem
---@field Amount integer
---@field Equip boolean
---@field GameMode CS.Barotrauma.JobPrefab.JobItem.GameModeType
---@field Infinite boolean
---@field ItemIdentifier CS.Barotrauma.Identifier
---@field ItemIdentifierTeam2 CS.Barotrauma.Identifier
---@field Outfit boolean
---@field ParentItem CS.Barotrauma.JobPrefab.JobItem
---@field ShowPreview boolean
---@overload fun(element: CS.Barotrauma.ContentXElement, parentItem: CS.Barotrauma.JobPrefab.JobItem): CS.Barotrauma.JobPrefab.JobItem
CS.Barotrauma.JobPrefab.JobItem = {}

---@param team CS.Barotrauma.CharacterTeamType
---@param isPvPMode boolean
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.JobPrefab.JobItem.GetItemIdentifier(team, isPvPMode) end

---@enum CS.Barotrauma.JobPrefab.JobItem.GameModeType
CS.Barotrauma.JobPrefab.JobItem.GameModeType = {
    Any = 0,
    PvP = 1,
    PvE = 2,
}

---@class CS.Barotrauma.JobVariant
---@field Prefab CS.Barotrauma.JobPrefab
---@field Variant integer
---@overload fun(prefab: CS.Barotrauma.JobPrefab, variant: integer): CS.Barotrauma.JobVariant
CS.Barotrauma.JobVariant = {}

---@class CS.Barotrauma.JobsFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.JobsFile
CS.Barotrauma.JobsFile = {}

---@private
---@param mainElement CS.Barotrauma.ContentXElement
---@param isOverride boolean
function CS.Barotrauma.JobsFile.LoadElements(mainElement, isOverride) end

function CS.Barotrauma.JobsFile.LoadFile() end

function CS.Barotrauma.JobsFile.Sort() end

function CS.Barotrauma.JobsFile.UnloadFile() end

---@class CS.Barotrauma.JoinLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private separator string
---@field private subStrs fun(): CS.Barotrauma.LocalizedString
---@operator len: integer
---@overload fun(separator: string, subStrs: (fun(): CS.Barotrauma.LocalizedString)): CS.Barotrauma.JoinLString
CS.Barotrauma.JoinLString = {}

function CS.Barotrauma.JoinLString.RetrieveValue() end

---@class CS.Barotrauma.KarmaManager
---@field AllowedRetaliationTime number
---@field AllowedWireDisconnectionsPerMinute integer
---@field BallastFloraKarmaIncrease number
---@field DamageEnemyKarmaIncrease number
---@field DamageFriendlyKarmaDecrease number
---@field DangerousItemContainKarmaDecrease number
---@field DangerousItemStealBots boolean
---@field DangerousItemStealKarmaDecrease number
---@field ExtinguishFireKarmaIncrease number
---@field HealFriendlyKarmaIncrease number
---@field HerpesThreshold number
---@field IsDangerousItemContainKarmaDecreaseIncremental boolean
---@field ItemRepairKarmaIncrease number
---@field KarmaDecay number
---@field KarmaDecayThreshold number
---@field KarmaIncrease number
---@field KarmaIncreaseThreshold number
---@field KarmaNotificationInterval number
---@field KickBanThreshold number
---@field KicksBeforeBan integer
---@field MaxDangerousItemContainKarmaDecrease number
---@field MaxStructureDamageKarmaDecreasePerSecond number
---@field Name string
---@field ReactorMeltdownKarmaDecrease number
---@field ReactorOverheatKarmaDecrease number
---@field ResetKarmaBetweenRounds boolean
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SpamFilterKarmaDecrease number
---@field SteerSubKarmaIncrease number
---@field StructureDamageKarmaDecrease number
---@field StructureRepairKarmaIncrease number
---@field StunFriendlyKarmaDecrease number
---@field StunFriendlyKarmaDecreaseThreshold number
---@field WireDisconnectionKarmaDecrease number
---@field Presets table<string, CS.System.Xml.Linq.XElement>
---@field TestMode boolean
---@field private allowedWireDisconnectionsPerMinute integer
---@field private bannedClients CS.Barotrauma.Networking.Client[]
---@field private clientMemories table<CS.Barotrauma.Networking.Client, CS.Barotrauma.KarmaManager.ClientMemory>
---@field private herpesAffliction CS.Barotrauma.AfflictionPrefab
---@field private perSecondUpdate CS.System.DateTime
---@field ConfigFile string
---@overload fun(): CS.Barotrauma.KarmaManager
CS.Barotrauma.KarmaManager = {}

---@private
---@param target CS.Barotrauma.Character
---@param amount number
---@param debugKarmaChangeReason? string
function CS.Barotrauma.KarmaManager.AdjustKarma(target, amount, debugKarmaChangeReason) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.KarmaManager.ClientMemory
function CS.Barotrauma.KarmaManager.GetClientMemory(client) end

---@param character CS.Barotrauma.Character
---@param damage number
function CS.Barotrauma.KarmaManager.OnBallastFloraDamaged(character, damage) end

---@param target CS.Barotrauma.Character
---@param attacker CS.Barotrauma.Character
---@param damage number
---@param stun number
---@param appliedAfflictions fun(): CS.Barotrauma.Affliction
function CS.Barotrauma.KarmaManager.OnCharacterHealthChanged(target, attacker, damage, stun, appliedAfflictions) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.KarmaManager.OnClientDisconnected(client) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.KarmaManager.OnExtinguishingFire(character, deltaTime) end

---@param containedItem CS.Barotrauma.Item
---@param container CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
function CS.Barotrauma.KarmaManager.OnItemContained(containedItem, container, character) end

---@param character CS.Barotrauma.Character
---@param repairable CS.Barotrauma.Items.Components.Repairable
---@param repairAmount number
function CS.Barotrauma.KarmaManager.OnItemRepaired(character, repairable, repairAmount) end

---@param inventory CS.Barotrauma.CharacterInventory
---@param yoinker CS.Barotrauma.Networking.Client
---@param item CS.Barotrauma.Item
function CS.Barotrauma.KarmaManager.OnItemTakenFromPlayer(inventory, yoinker, item) end

---@param reactor CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
function CS.Barotrauma.KarmaManager.OnReactorMeltdown(reactor, character) end

---@param reactor CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.KarmaManager.OnReactorOverHeating(reactor, character, deltaTime) end

function CS.Barotrauma.KarmaManager.OnRoundEnded() end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.KarmaManager.OnSpamFilterTriggered(client) end

---@param structure CS.Barotrauma.Structure
---@param attacker CS.Barotrauma.Character
---@param damageAmount number
function CS.Barotrauma.KarmaManager.OnStructureHealthChanged(structure, attacker, damageAmount) end

---@param character CS.Barotrauma.Character
---@param wire CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.KarmaManager.OnWireDisconnected(character, wire) end

function CS.Barotrauma.KarmaManager.Save() end

function CS.Barotrauma.KarmaManager.SaveCustomPreset() end

---@param presetName string
function CS.Barotrauma.KarmaManager.SelectPreset(presetName) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param debugKarmaChangeReason? string
function CS.Barotrauma.KarmaManager.SendKarmaNotifications(client, debugKarmaChangeReason) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param deltaTime number
function CS.Barotrauma.KarmaManager.UpdateClient(client, deltaTime) end

---@param clients fun(): CS.Barotrauma.Networking.Client
---@param deltaTime number
function CS.Barotrauma.KarmaManager.UpdateClients(clients, deltaTime) end

---@class CS.Barotrauma.KarmaManager.ClientMemory
---@field DangerousItemsContained integer
---@field LastAttackTime table<CS.Barotrauma.Character, number>
---@field StructureDamagePerSecond number
---@field KarmaDecreasesInPastMinute CS.Barotrauma.KarmaManager.ClientMemory.TimeAmount[]
---@field PreviousKarmaNotificationTime number
---@field PreviousNotifiedKarma number
---@field StructureDamageAccumulator number
---@field StunKarmaDecreaseMultiplier number
---@field StunsInPastMinute CS.Barotrauma.KarmaManager.ClientMemory.TimeAmount[]
---@field WireDisconnectTime CS.Barotrauma.Pair<CS.Barotrauma.Items.Components.Wire, number>[]
---@field private structureDamagePerSecond number
---@overload fun(): CS.Barotrauma.KarmaManager.ClientMemory
CS.Barotrauma.KarmaManager.ClientMemory = {}

---@class CS.Barotrauma.KarmaManager.ClientMemory.TimeAmount
---@field Amount number
---@field Time number
---@overload fun(): CS.Barotrauma.KarmaManager.ClientMemory.TimeAmount
CS.Barotrauma.KarmaManager.ClientMemory.TimeAmount = {}

---@class CS.Barotrauma.Key
---@field GetHeldQueue boolean
---@field GetHitQueue boolean
---@field Held boolean
---@field Hit boolean
---@field private held boolean
---@field private heldQueue boolean
---@field private hit boolean
---@field private hitQueue boolean
---@field private inputType CS.Barotrauma.InputType
---@overload fun(inputType: CS.Barotrauma.InputType): CS.Barotrauma.Key
CS.Barotrauma.Key = {}

---@return boolean
function CS.Barotrauma.Key.DequeueHeld() end

---@return boolean
function CS.Barotrauma.Key.DequeueHit() end

function CS.Barotrauma.Key.Reset() end

function CS.Barotrauma.Key.ResetHeld() end

function CS.Barotrauma.Key.ResetHit() end

---@param hit boolean
---@param held boolean
function CS.Barotrauma.Key.SetState(hit, held) end

---@class CS.Barotrauma.LStringSplitter
---@field Loaded boolean
---@field Substrings fun(): CS.Barotrauma.LocalizedString
---@field UsingDefaultLanguageAsFallback boolean
---@field private cachedOriginal string
---@field private originalString CS.Barotrauma.LocalizedString
---@field private separators string[]
---@field private substrValues string[]
---@field private substrings fun(): CS.Barotrauma.LocalizedString
---@overload fun(input: CS.Barotrauma.LocalizedString, ...: string): CS.Barotrauma.LStringSplitter
CS.Barotrauma.LStringSplitter = {}

---@param index integer
---@return string
function CS.Barotrauma.LStringSplitter.GetValue(index) end

---@private
function CS.Barotrauma.LStringSplitter.UpdateSubstrings() end

---@class CS.Barotrauma.LStringSplitter.SubstringList
---@field Count integer
---@field UnderlyingList CS.Barotrauma.LocalizedString[]
---@field private splitter CS.Barotrauma.LStringSplitter
---@field private underlyingList CS.Barotrauma.LocalizedString[]
---@field [integer] CS.Barotrauma.LocalizedString
---@operator len: integer
---@overload fun(splitter: CS.Barotrauma.LStringSplitter): fun(): CS.Barotrauma.LocalizedString
CS.Barotrauma.LStringSplitter.SubstringList = {}

---@return CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.LocalizedString>
---@overload fun(): CS.System.Collections.IEnumerator
function CS.Barotrauma.LStringSplitter.SubstringList.GetEnumerator() end

---@class CS.Barotrauma.LanguageIdentifier
---@field ValueHash integer
---@field Value CS.Barotrauma.Identifier
---@field None CS.Barotrauma.LanguageIdentifier
---@overload fun(value: CS.Barotrauma.Identifier): CS.Barotrauma.LanguageIdentifier
CS.Barotrauma.LanguageIdentifier = {}

---@param obj any
---@return boolean
function CS.Barotrauma.LanguageIdentifier.Equals(obj) end

---@return integer
function CS.Barotrauma.LanguageIdentifier.GetHashCode() end

---@return string
function CS.Barotrauma.LanguageIdentifier.ToString() end

---@class CS.Barotrauma.LatchOntoAI
---@field AttachJoints CS.FarseerPhysics.Dynamics.Joints.Joint[]
---@field AttachPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field AttachToCharacters boolean
---@field AttachToSub boolean
---@field AttachToWalls boolean
---@field IsAttached boolean
---@field IsAttachedToSub boolean
---@field TargetCharacter CS.Barotrauma.Character
---@field TargetSubmarine CS.Barotrauma.Submarine
---@field TargetWall CS.Barotrauma.Structure
---@field private _attachPos CS.Microsoft.Xna.Framework.Vector2
--- The character won't latch onto anything when the cooldown is active (activates after the character deattaches for whatever reason).
---@field private attachCooldown number
---@field private attachLimb CS.Barotrauma.Limb
---@field private attachLimbRotation number
---@field private attachSurfaceNormal CS.Microsoft.Xna.Framework.Vector2
---@field private character CS.Barotrauma.Character
---@field private coolDown number
---@field private damageOnDetach number
---@field private deattachCheckTimer number
---@field private detachStun number
---@field private freezeWhenLatched boolean
---@field private jointDir number
---@field private latchedDuration number
---@field private localAttachPos CS.Microsoft.Xna.Framework.Vector2
---@field private maxAttachDuration number
---@field private maxDeattachSpeed number
---@field private minDeattachSpeed number
---@field private raycastTimer number
---@field private targetBody CS.FarseerPhysics.Dynamics.Body
---@field private weld boolean
---@field private RaycastInterval number
---@overload fun(element: CS.System.Xml.Linq.XElement, enemyAI: CS.Barotrauma.EnemyAIController): CS.Barotrauma.LatchOntoAI
CS.Barotrauma.LatchOntoAI = {}

---@param attachPos CS.Microsoft.Xna.Framework.Vector2
---@param forceAttachSurfaceNormal CS.Microsoft.Xna.Framework.Vector2 | nil
---@param forceColliderSimPosition CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.LatchOntoAI.AttachToBody(attachPos, forceAttachSurfaceNormal, forceColliderSimPosition) end

---@param reset boolean
---@param cooldown? number
function CS.Barotrauma.LatchOntoAI.DeattachFromBody(reset, cooldown) end

---@private
---@param character CS.Barotrauma.Character
---@param causeOfDeath CS.Barotrauma.CauseOfDeath
function CS.Barotrauma.LatchOntoAI.OnCharacterDeath(character, causeOfDeath) end

---@private
function CS.Barotrauma.LatchOntoAI.Reset() end

---@param target CS.Barotrauma.Character
---@overload fun(levelWall: CS.Voronoi2.VoronoiCell)
---@overload fun(wall: CS.Barotrauma.Structure, attachPos: CS.Microsoft.Xna.Framework.Vector2, attachSurfaceNormal: CS.Microsoft.Xna.Framework.Vector2)
function CS.Barotrauma.LatchOntoAI.SetAttachTarget(target) end

---@param enemyAI CS.Barotrauma.EnemyAIController
---@param deltaTime number
function CS.Barotrauma.LatchOntoAI.Update(enemyAI, deltaTime) end

---@class CS.Barotrauma.Level: CS.Barotrauma.Entity
---@field AbyssArea CS.Microsoft.Xna.Framework.Rectangle
--- The bottom of the abyss area (the y-coordinate at which the abyss ends, below which there's nothing but the ocean floor)
---@field AbyssEnd integer
---@field AbyssResources CS.Barotrauma.Level.ClusterLocation[]
--- The top of the abyss area (the y-coordinate at which the abyss starts)
---@field AbyssStart integer
---@field BackgroundColor CS.Microsoft.Xna.Framework.Color
---@field BackgroundTextureColor CS.Microsoft.Xna.Framework.Color
---@field BeaconStation CS.Barotrauma.Submarine
---@field BottomBarrier CS.FarseerPhysics.Dynamics.Body
---@field BottomPos integer
---@field Caves CS.Barotrauma.Level.Cave[]
--- The crush depth of a non-upgraded submarine in in-game coordinates. Note that this can be above the top of the level!
---@field CrushDepth number
---@field Difficulty number
---@field EndExitPosition CS.Microsoft.Xna.Framework.Vector2
---@field EndLocation CS.Barotrauma.Location
---@field EndOutpost CS.Barotrauma.Submarine
---@field EndPosition CS.Microsoft.Xna.Framework.Vector2
---@field EntitiesBeforeGenerate CS.Barotrauma.Entity[]
---@field EntityCountAfterGenerate integer
---@field EntityCountBeforeGenerate integer
---@field EqualityCheckValues fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Level.LevelGenStage, integer>
--- Special wall chunks that aren't part of the normal level geometry: includes things like the ocean floor, floating ice chunks and ice spires.
---@field ExtraWalls CS.Barotrauma.LevelWall[]
---@field Generating boolean
---@field GenerationParams CS.Barotrauma.LevelGenerationParams
---@field IsEndBiome boolean
--- Is there a loaded level set, and is it a friendly outpost (FriendlyNPC or Team1). Does not take reputation into account.
---@field IsLoadedFriendlyOutpost boolean
--- Is there a loaded level set and is it an outpost?
---@field IsLoadedOutpost boolean
--- Is there a loaded level set, and does it belong to Team1.
---@field IsLoadedTeam1Outpost boolean
---@field LevelObjectManager CS.Barotrauma.LevelObjectManager
---@field Loaded CS.Barotrauma.Level
---@field LocationSetByDebugCommands boolean
---@field Mirrored boolean
---@field PathPoints CS.Barotrauma.Level.PathPoint[]
---@field PositionsOfInterest CS.Barotrauma.Level.InterestingPosition[]
---@field private RandomHash integer
--- The crush depth of a non-upgraded submarine in "real world units" (meters from the surface of Europa). Note that this can be above the top of the level!
---@field RealWorldCrushDepth number
---@field Ruins CS.Barotrauma.RuinGeneration.Ruin[]
---@field SeaFloor CS.Barotrauma.LevelWall
---@field SeaFloorTopPos integer
---@field Seed string
---@field Size CS.Microsoft.Xna.Framework.Point
---@field StartExitPosition CS.Microsoft.Xna.Framework.Vector2
---@field StartLocation CS.Barotrauma.Location
---@field StartOutpost CS.Barotrauma.Submarine
---@field StartPosition CS.Microsoft.Xna.Framework.Vector2
---@field TopBarrier CS.FarseerPhysics.Dynamics.Body
---@field Tunnels CS.Barotrauma.Level.Tunnel[]
---@field Type CS.Barotrauma.LevelData.LevelType
--- Purely decorative wall chunks whose positions don't need to be synced (e.g. the chunks created when a desctructible wall breaks)
---@field UnsyncedExtraWalls CS.Barotrauma.LevelWall[]
---@field WallColor CS.Microsoft.Xna.Framework.Color
---@field Wrecks CS.Barotrauma.Submarine[]
---@field AbyssIslands CS.Barotrauma.Level.AbyssIsland[]
---@field LevelData CS.Barotrauma.LevelData
---@field private _randomHash integer
---@field private beaconSonar CS.Barotrauma.Items.Components.Sonar
---@field private beaconTransducers CS.Barotrauma.Items.Components.SonarTransducer[]
---@field private blockedRects table<CS.Barotrauma.Submarine, CS.Microsoft.Xna.Framework.Rectangle[]>
---@field private bodies CS.FarseerPhysics.Dynamics.Body[]
---@field private borders CS.Microsoft.Xna.Framework.Rectangle
---@field private bottomPositions CS.Microsoft.Xna.Framework.Point[]
---@field private cellGrid CS.Voronoi2.VoronoiCell[][]
---@field private cells CS.Voronoi2.VoronoiCell[]
---@field distanceField CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Point, number>[]
---@field private endExitPosition CS.Microsoft.Xna.Framework.Point
---@field private endPosition CS.Microsoft.Xna.Framework.Point
---@field private equalityCheckValues table<CS.Barotrauma.Level.LevelGenStage, integer>
---@field private isRandomHashSet boolean
---@field private networkUpdateTimer number
---@field private positionHistory table<string, CS.Microsoft.Xna.Framework.Vector2[]>
---@field private preSelectedEndOutpost CS.Barotrauma.SubmarineInfo
---@field private preSelectedStartOutpost CS.Barotrauma.SubmarineInfo
---@field private previousSeed string
---@field siteCoordsX number[]
---@field siteCoordsY number[]
---@field private startExitPosition CS.Microsoft.Xna.Framework.Point
---@field private startPosition CS.Microsoft.Xna.Framework.Point
---@field private tempCells CS.Voronoi2.VoronoiCell[]
---@field DefaultRealWorldCrushDepth number
---@field ExitDistance number
---@field ForcedDifficulty number | nil
---@field GridCellSize integer
---@field MaxEntityDepth integer
--- The level generator won't try to adjust the width of the main path above this limit.
---@field MaxSubmarineWidth integer
---@field private NetworkUpdateInterval number
--- How far outside the boundaries of the level the current stops submarines entirely
---@field OutsideBoundsCurrentHardLimit number
--- How far outside the boundaries of the level the water current that pushes subs towards the level starts
---@field OutsideBoundsCurrentMargin number
--- How far outside the boundaries of the level the strength of the current starts to increase exponentially
---@field OutsideBoundsCurrentMarginExponential number
---@field ShaftHeight number
---@field private loaded CS.Barotrauma.Level
---@field private nextPathPointId integer
---@overload fun(levelData: CS.Barotrauma.LevelData): CS.Barotrauma.Level
CS.Barotrauma.Level = {}

---@private
---@param ruinPositions CS.Microsoft.Xna.Framework.Point[]
function CS.Barotrauma.Level.CalculateTunnelDistanceField(ruinPositions) end

---@return boolean
function CS.Barotrauma.Level.CheckBeaconActive() end

---@private
function CS.Barotrauma.Level.ClearEqualityCheckValues() end

---@private
---@param outpostOrRuin CS.Barotrauma.Submarine
---@param outpostOrRuinWaypoints CS.Barotrauma.WayPoint[]
---@param outsideWaypointInterval number
---@param preferredDirections CS.Microsoft.Xna.Framework.Vector2[]
---@return CS.Barotrauma.WayPoint[]
function CS.Barotrauma.Level.ConnectEntranceWaypoints(outpostOrRuin, outpostOrRuinWaypoints, outsideWaypointInterval, preferredDirections) end

---@private
---@param tunnel CS.Barotrauma.Level.Tunnel
---@param parentTunnel CS.Barotrauma.Level.Tunnel
---@overload fun(wp1: CS.Barotrauma.WayPoint, wp2: CS.Barotrauma.WayPoint, interval: number): CS.Barotrauma.WayPoint[]
function CS.Barotrauma.Level.ConnectWaypoints(tunnel, parentTunnel) end

---@private
function CS.Barotrauma.Level.CreateBeaconStation() end

---@private
---@param holeProbability number
---@param limits CS.Microsoft.Xna.Framework.Rectangle
---@param submarineSize integer
---@return CS.Voronoi2.VoronoiCell[]
function CS.Barotrauma.Level.CreateHoles(holeProbability, limits, submarineSize) end

---@private
---@param edges fun(): CS.Voronoi2.GraphEdge
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param health number | nil
---@return CS.Barotrauma.DestructibleLevelWall
---@overload fun(vertices: CS.Microsoft.Xna.Framework.Vector2[], position: CS.Microsoft.Xna.Framework.Vector2, health: (number | nil)): CS.Barotrauma.DestructibleLevelWall
function CS.Barotrauma.Level.CreateIceChunk(edges, position, health) end

---@private
---@param usedSpireEdges CS.Voronoi2.GraphEdge[]
---@return CS.Barotrauma.DestructibleLevelWall
function CS.Barotrauma.Level.CreateIceSpire(usedSpireEdges) end

---@private
function CS.Barotrauma.Level.CreateOutposts() end

---@private
---@param pos CS.Microsoft.Xna.Framework.Point
---@return CS.Voronoi2.VoronoiCell[]
function CS.Barotrauma.Level.CreatePathToClosestTunnel(pos) end

---@private
function CS.Barotrauma.Level.CreateWrecks() end

---@param breakDeviceProbability number
function CS.Barotrauma.Level.DamageBeaconStationDevices(breakDeviceProbability) end

---@param damageWallProbability number
function CS.Barotrauma.Level.DamageBeaconStationWalls(damageWallProbability) end

---@param newEndLocation CS.Barotrauma.Location
function CS.Barotrauma.Level.DebugSetEndLocation(newEndLocation) end

---@param newStartLocation CS.Barotrauma.Location
function CS.Barotrauma.Level.DebugSetStartLocation(newStartLocation) end

---@param disconnectWireProbability number
function CS.Barotrauma.Level.DisconnectBeaconStationWires(disconnectWireProbability) end

---@private
---@param pathCells CS.Voronoi2.VoronoiCell[]
---@param minWidth number
function CS.Barotrauma.Level.EnlargePath(pathCells, minWidth) end

---@private
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param otherTunnel CS.Barotrauma.Level.Tunnel
---@return CS.Barotrauma.WayPoint
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, waypoints: (fun(): CS.Barotrauma.WayPoint), filter: (fun(arg: CS.Barotrauma.WayPoint): boolean), distanceMultiplier: (fun(arg: CS.Barotrauma.WayPoint): number)): CS.Barotrauma.WayPoint
function CS.Barotrauma.Level.FindClosestWayPoint(worldPosition, otherTunnel) end

---@private
---@param minDistance number
---@param asCloseAsPossible boolean
---@param limits CS.Microsoft.Xna.Framework.Rectangle | nil
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.Level.FindPosAwayFromMainPath(minDistance, asCloseAsPossible, limits) end

---@private
---@param mirror boolean
---@param startLocation CS.Barotrauma.Location
---@param endLocation CS.Barotrauma.Location
---@overload fun(levelData: CS.Barotrauma.LevelData, mirror: boolean, startLocation: CS.Barotrauma.Location, endLocation: CS.Barotrauma.Location): CS.Barotrauma.Level
function CS.Barotrauma.Level.Generate(mirror, startLocation, endLocation) end

---@private
function CS.Barotrauma.Level.GenerateAbyssArea() end

---@private
function CS.Barotrauma.Level.GenerateAbyssGeometry() end

---@private
function CS.Barotrauma.Level.GenerateAbyssPositions() end

---@private
---@param caveParams CS.Barotrauma.CaveGenerationParams
---@param parentTunnel CS.Barotrauma.Level.Tunnel
---@param cavePos CS.Microsoft.Xna.Framework.Point
---@param caveSize CS.Microsoft.Xna.Framework.Point
---@param isAbyssCave boolean
function CS.Barotrauma.Level.GenerateCave(caveParams, parentTunnel, cavePos, caveSize, isAbyssCave) end

---@private
---@param parentTunnel CS.Barotrauma.Level.Tunnel
function CS.Barotrauma.Level.GenerateCaves(parentTunnel) end

---@private
---@param stage CS.Barotrauma.Level.LevelGenStage
function CS.Barotrauma.Level.GenerateEqualityCheckValue(stage) end

---@private
function CS.Barotrauma.Level.GenerateItems() end

---@param prefab CS.Barotrauma.ItemPrefab
---@param requiredAmount integer
---@param positionType CS.Barotrauma.Level.PositionType
---@param targetCaves fun(): CS.Barotrauma.Level.Cave
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.Level.GenerateMissionResources(prefab, requiredAmount, positionType, targetCaves) end

---@private
---@param outpost CS.Barotrauma.Submarine
---@param desiredDistanceFromOutpost CS.Microsoft.Xna.Framework.Vector2
---@param dockedMainSubWorldBounds CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2> | nil
function CS.Barotrauma.Level.GenerateOutpostWayPoints(outpost, desiredDistanceFromOutpost, dockedMainSubWorldBounds) end

---@private
---@param startPosition CS.Microsoft.Xna.Framework.Point
---@param endPosition CS.Microsoft.Xna.Framework.Point
---@param pathBorders CS.Microsoft.Xna.Framework.Rectangle
---@param parentTunnel CS.Barotrauma.Level.Tunnel
---@param variance number
---@return CS.Microsoft.Xna.Framework.Point[]
function CS.Barotrauma.Level.GeneratePathNodes(startPosition, endPosition, pathBorders, parentTunnel, variance) end

---@private
---@param ruinPos CS.Microsoft.Xna.Framework.Point
---@param mirror boolean
---@param requireMissionReadyRuin boolean
function CS.Barotrauma.Level.GenerateRuin(ruinPos, mirror, requireMissionReadyRuin) end

---@private
---@param ruin CS.Barotrauma.RuinGeneration.Ruin
function CS.Barotrauma.Level.GenerateRuinWayPoints(ruin) end

---@private
function CS.Barotrauma.Level.GenerateSeaFloor() end

---@private
function CS.Barotrauma.Level.GenerateSeaFloorPositions() end

---@private
function CS.Barotrauma.Level.GenerateVoronoiSites() end

---@private
---@param tunnel CS.Barotrauma.Level.Tunnel
---@param parentTunnel CS.Barotrauma.Level.Tunnel
function CS.Barotrauma.Level.GenerateWaypoints(tunnel, parentTunnel) end

---@return CS.Voronoi2.VoronoiCell[]
function CS.Barotrauma.Level.GetAllCells() end

---@private
---@return CS.Barotrauma.Level.ClusterLocation[]
function CS.Barotrauma.Level.GetAllValidClusterLocations() end

---@param xPosition number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Level.GetBottomPosition(xPosition) end

---@param worldPos CS.Microsoft.Xna.Framework.Vector2
---@param searchDepth? integer
---@return CS.Voronoi2.VoronoiCell[]
function CS.Barotrauma.Level.GetCells(worldPos, searchDepth) end

---@param worldPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Voronoi2.VoronoiCell
function CS.Barotrauma.Level.GetClosestCell(worldPos) end

---@private
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param tunnel CS.Barotrauma.Level.Tunnel
---@return number
function CS.Barotrauma.Level.GetDistToTunnel(position, tunnel) end

---@param spawnPosType CS.Barotrauma.Level.PositionType
---@param randomSpread number
---@param minDistFromSubs number
---@param offsetFromWall? number
---@param filter fun(arg: CS.Barotrauma.Level.InterestingPosition): boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Level.GetRandomItemPos(spawnPosType, randomSpread, minDistFromSubs, offsetFromWall, filter) end

--- Calculate the "real" depth in meters from the surface of Europa (the value you see on the nav terminal)
---@param worldPositionY number
---@return number
function CS.Barotrauma.Level.GetRealWorldDepth(worldPositionY) end

---@private
---@param emptyCells CS.Voronoi2.VoronoiCell[]
---@param minDistance number
---@return CS.Voronoi2.VoronoiCell[]
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, minDistance: number): CS.Voronoi2.VoronoiCell[]
function CS.Barotrauma.Level.GetTooCloseCells(emptyCells, minDistance) end

---@private
---@return boolean
function CS.Barotrauma.Level.HasEndOutpost() end

---@private
---@return boolean
function CS.Barotrauma.Level.HasStartOutpost() end

--- Inclusive (matching the min an max values is accepted).
---@param minDifficulty number
---@param maxDifficulty number
---@return boolean
function CS.Barotrauma.Level.IsAllowedDifficulty(minDifficulty, maxDifficulty) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param minDist number
---@return boolean
---@overload fun(position: CS.Microsoft.Xna.Framework.Point, minDist: number): boolean
function CS.Barotrauma.Level.IsCloseToEnd(position, minDist) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param minDist number
---@return boolean
---@overload fun(position: CS.Microsoft.Xna.Framework.Point, minDist: number): boolean
function CS.Barotrauma.Level.IsCloseToStart(position, minDist) end

---@private
---@return boolean
function CS.Barotrauma.Level.IsModeStartOutpostCompatible() end

--- Is the position above the upper boundary of the level ("outside bounds", where nothing should be able to get to normally)? E.g. respawn shuttles are moved above the level when they despawn.
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Level.IsPositionAboveLevel(worldPosition) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Level.IsPositionInAbyss(worldPosition) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Level.IsPositionInsideWall(worldPosition) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Level.IsPositionWithinBounds(worldPosition) end

--- Obstruct tunnel waypoints that are blocked by some submarine/outpost.
---@private
function CS.Barotrauma.Level.ObstructBlockedTunnelWaypoints() end

---@private
---@param resourcePrefab CS.Barotrauma.ItemPrefab
---@param resourceCount integer
---@param location CS.Barotrauma.Level.ClusterLocation
---@param edgeLength number | nil
---@param maxResourceOverlap? number
---@return nil
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.Level.PlaceResources(resourcePrefab, resourceCount, location, edgeLength, maxResourceOverlap) end

--- Predict where the main sub (including whatever is docked to it) will be once it has docked to the outpost at the start of the round, approximating the placement in Boolean). That runs only after level generation, and hence: 1. The ports are the ones already chosen when positioning the outpost, which can differ from the actual final choice if there are several free vertical ports. 2. Docking port extensions aren't taken into account, but they're likely too small to matter.
---@private
---@param subPort CS.Barotrauma.Items.Components.DockingPort
---@param outpostPort CS.Barotrauma.Items.Components.DockingPort
---@return CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2> | nil
function CS.Barotrauma.Level.PredictDockedMainSubWorldBounds(subPort, outpostPort) end

function CS.Barotrauma.Level.PrepareBeaconStation() end

function CS.Barotrauma.Level.Remove() end

---@private
function CS.Barotrauma.Level.ResetRandomSeed() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Level.ServerEventWrite(msg, c, extraData) end

---@private
---@param stage CS.Barotrauma.Level.LevelGenStage
---@param value integer
function CS.Barotrauma.Level.SetEqualityCheckValue(stage, value) end

--- Set the crush depths of the connected subs to match the crush depth of the parent sub.
---@private
---@param parentSub CS.Barotrauma.Submarine
function CS.Barotrauma.Level.SetLinkedSubCrushDepth(parentSub) end

--- Should characters from the specified team spawn inside the outpost?
---@param team CS.Barotrauma.CharacterTeamType
---@param isInitialSpawn boolean
---@return boolean
function CS.Barotrauma.Level.ShouldSpawnCrewInsideOutpost(team, isInitialSpawn) end

function CS.Barotrauma.Level.SpawnCorpses() end

function CS.Barotrauma.Level.SpawnNPCs() end

---@private
---@param subName string
---@param contentFile CS.Barotrauma.ContentFile
---@param type CS.Barotrauma.SubmarineType
---@param thalamusSpawn? CS.Barotrauma.LevelData.ThalamusSpawn
---@param spawnInTheMiddle? boolean
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Level.SpawnSubOnPath(subName, contentFile, type, thalamusSpawn, spawnInTheMiddle) end

---@param useSyncedRand boolean
---@param positionType CS.Barotrauma.Level.PositionType
---@param minDistFromSubs number
---@param filter fun(arg: CS.Barotrauma.Level.InterestingPosition): boolean
---@param suppressWarning? boolean
---@return boolean
---@return CS.Barotrauma.Level.InterestingPosition
---@overload fun(useSyncedRand: boolean, positionType: CS.Barotrauma.Level.PositionType, minDistFromSubs: number, awayPoint: CS.Microsoft.Xna.Framework.Vector2, minDistFromPoint?: number, filter: (fun(arg: CS.Barotrauma.Level.InterestingPosition): boolean), suppressWarning?: boolean): boolean, CS.Barotrauma.Level.InterestingPosition
function CS.Barotrauma.Level.TryGetInterestingPosition(useSyncedRand, positionType, minDistFromSubs, filter, suppressWarning) end

---@param useSyncedRand boolean
---@param positionType CS.Barotrauma.Level.PositionType
---@param minDistFromSubs number
---@param awayPoint CS.Microsoft.Xna.Framework.Vector2
---@param minDistFromPoint number
---@param filter fun(arg: CS.Barotrauma.Level.InterestingPosition): boolean
---@return boolean
---@return CS.Barotrauma.Level.InterestingPosition
function CS.Barotrauma.Level.TryGetInterestingPositionAwayFromPoint(useSyncedRand, positionType, minDistFromSubs, awayPoint, minDistFromPoint, filter) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Level.Update(deltaTime, cam) end

---@class CS.Barotrauma.Level.AbyssIsland
---@field Area CS.Microsoft.Xna.Framework.Rectangle
---@field Cells CS.Voronoi2.VoronoiCell[]
---@overload fun(area: CS.Microsoft.Xna.Framework.Rectangle, cells: CS.Voronoi2.VoronoiCell[]): CS.Barotrauma.Level.AbyssIsland
CS.Barotrauma.Level.AbyssIsland = {}

---@class CS.Barotrauma.Level.Cave
---@field Area CS.Microsoft.Xna.Framework.Rectangle
---@field CaveGenerationParams CS.Barotrauma.CaveGenerationParams
---@field EndPos CS.Microsoft.Xna.Framework.Point
---@field IsAbyssCave boolean
---@field MissionsToDisplayOnSonar fun(): CS.Barotrauma.Mission
---@field StartPos CS.Microsoft.Xna.Framework.Point
---@field Tunnels CS.Barotrauma.Level.Tunnel[]
---@overload fun(caveGenerationParams: CS.Barotrauma.CaveGenerationParams, area: CS.Microsoft.Xna.Framework.Rectangle, startPos: CS.Microsoft.Xna.Framework.Point, endPos: CS.Microsoft.Xna.Framework.Point, isAbyssCave: boolean): CS.Barotrauma.Level.Cave
CS.Barotrauma.Level.Cave = {}

---@class CS.Barotrauma.Level.ClusterLocation
---@field Cell CS.Voronoi2.VoronoiCell
---@field Edge CS.Voronoi2.GraphEdge
---@field EdgeCenter CS.Microsoft.Xna.Framework.Vector2
---@field Resources CS.Barotrauma.Item[]
---@overload fun(cell: CS.Voronoi2.VoronoiCell, edge: CS.Voronoi2.GraphEdge, initializeResourceList?: boolean): CS.Barotrauma.Level.ClusterLocation
CS.Barotrauma.Level.ClusterLocation = {}

---@param anotherLocation CS.Barotrauma.Level.ClusterLocation
---@return boolean
---@overload fun(cell: CS.Voronoi2.VoronoiCell, edge: CS.Voronoi2.GraphEdge): boolean
function CS.Barotrauma.Level.ClusterLocation.Equals(anotherLocation) end

function CS.Barotrauma.Level.ClusterLocation.InitializeResources() end

---@enum CS.Barotrauma.Level.EventType
CS.Barotrauma.Level.EventType = {
    SingleDestructibleWall = 0,
    GlobalDestructibleWall = 1,
}

---@class CS.Barotrauma.Level.GlobalLevelWallEventData
---@field EventType CS.Barotrauma.Level.EventType
---@overload fun(): CS.Barotrauma.Level.GlobalLevelWallEventData
CS.Barotrauma.Level.GlobalLevelWallEventData = {}

---@class CS.Barotrauma.Level.IEventData: CS.Barotrauma.Networking.NetEntityEvent.IData
---@field EventType CS.Barotrauma.Level.EventType
CS.Barotrauma.Level.IEventData = {}

---@class CS.Barotrauma.Level.InterestingPosition
---@field Cave CS.Barotrauma.Level.Cave
---@field IsValid boolean
---@field Position CS.Microsoft.Xna.Framework.Point
---@field PositionType CS.Barotrauma.Level.PositionType
---@field Ruin CS.Barotrauma.RuinGeneration.Ruin
---@field Submarine CS.Barotrauma.Submarine
---@overload fun(position: CS.Microsoft.Xna.Framework.Point, positionType: CS.Barotrauma.Level.PositionType, submarine: CS.Barotrauma.Submarine, isValid?: boolean): CS.Barotrauma.Level.InterestingPosition
---@overload fun(position: CS.Microsoft.Xna.Framework.Point, positionType: CS.Barotrauma.Level.PositionType, ruin: CS.Barotrauma.RuinGeneration.Ruin, isValid?: boolean): CS.Barotrauma.Level.InterestingPosition
---@overload fun(position: CS.Microsoft.Xna.Framework.Point, positionType: CS.Barotrauma.Level.PositionType, cave: CS.Barotrauma.Level.Cave, isValid?: boolean): CS.Barotrauma.Level.InterestingPosition
CS.Barotrauma.Level.InterestingPosition = {}

---@return boolean
function CS.Barotrauma.Level.InterestingPosition.IsEnclosedArea() end

---@enum CS.Barotrauma.Level.LevelGenStage
CS.Barotrauma.Level.LevelGenStage = {
    LevelGenParams = 0,
    Size = 1,
    GenStart = 2,
    TunnelGen1 = 3,
    TunnelGen2 = 4,
    AbyssGen = 5,
    CaveGen = 6,
    VoronoiGen = 7,
    VoronoiGen2 = 8,
    VoronoiGen3 = 9,
    Ruins = 10,
    Outposts = 11,
    FloatingIce = 12,
    LevelBodies = 13,
    IceSpires = 14,
    TopAndBottom = 15,
    PlaceLevelObjects = 16,
    GenerateItems = 17,
    Finish = 18,
}

---@class CS.Barotrauma.Level.PathPoint
---@field ClusterLocations CS.Barotrauma.Level.ClusterLocation[]
---@field Id string
---@field NextClusterProbability number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field ResourceIds CS.Barotrauma.Identifier[]
---@field ResourceTags CS.Barotrauma.Identifier[]
---@field ShouldContainResources boolean
---@field TunnelType CS.Barotrauma.Level.TunnelType
---@overload fun(id: string, position: CS.Microsoft.Xna.Framework.Vector2, shouldContainResources: boolean, tunnelType: CS.Barotrauma.Level.TunnelType): CS.Barotrauma.Level.PathPoint
---@overload fun(id: string, position: CS.Microsoft.Xna.Framework.Vector2, shouldContainResources: boolean, tunnelType: CS.Barotrauma.Level.TunnelType, resourceTags: CS.Barotrauma.Identifier[], resourceIds: CS.Barotrauma.Identifier[], clusterLocations: CS.Barotrauma.Level.ClusterLocation[]): CS.Barotrauma.Level.PathPoint
CS.Barotrauma.Level.PathPoint = {}

---@param containsResources boolean
---@return CS.Barotrauma.Level.PathPoint
function CS.Barotrauma.Level.PathPoint.WithResources(containsResources) end

---@class CS.Barotrauma.Level.PlaceableWreck
---@field WreckFile CS.Barotrauma.WreckFile
---@field WreckInfo CS.Barotrauma.WreckInfo
---@overload fun(WreckFile: CS.Barotrauma.WreckFile, WreckInfo: CS.Barotrauma.WreckInfo): CS.Barotrauma.Level.PlaceableWreck
CS.Barotrauma.Level.PlaceableWreck = {}

---@param wreckFile CS.Barotrauma.WreckFile
---@return CS.Barotrauma.Option<CS.Barotrauma.Level.PlaceableWreck>
function CS.Barotrauma.Level.PlaceableWreck.TryCreate(wreckFile) end

---@enum CS.Barotrauma.Level.PlacementType
CS.Barotrauma.Level.PlacementType = {
    Top = 0,
    Bottom = 1,
}

---@enum CS.Barotrauma.Level.PositionType
CS.Barotrauma.Level.PositionType = {
    None = 0,
    MainPath = 1,
    SidePath = 2,
    Cave = 4,
    Ruin = 8,
    Wreck = 16,
    BeaconStation = 32,
    Abyss = 64,
    AbyssCave = 128,
    Outpost = 256,
}

---@class CS.Barotrauma.Level.SingleLevelWallEventData
---@field EventType CS.Barotrauma.Level.EventType
---@field Wall CS.Barotrauma.DestructibleLevelWall
---@overload fun(wall: CS.Barotrauma.DestructibleLevelWall): CS.Barotrauma.Level.SingleLevelWallEventData
CS.Barotrauma.Level.SingleLevelWallEventData = {}

---@class CS.Barotrauma.Level.Tunnel
---@field Cells CS.Voronoi2.VoronoiCell[]
---@field Nodes CS.Microsoft.Xna.Framework.Point[]
---@field WayPoints CS.Barotrauma.WayPoint[]
---@field MinWidth integer
---@field ParentTunnel CS.Barotrauma.Level.Tunnel
---@field Type CS.Barotrauma.Level.TunnelType
---@overload fun(type: CS.Barotrauma.Level.TunnelType, nodes: CS.Microsoft.Xna.Framework.Point[], minWidth: integer, parentTunnel: CS.Barotrauma.Level.Tunnel): CS.Barotrauma.Level.Tunnel
CS.Barotrauma.Level.Tunnel = {}

---@enum CS.Barotrauma.Level.TunnelType
CS.Barotrauma.Level.TunnelType = {
    MainPath = 0,
    SidePath = 1,
    Cave = 2,
}

---@class CS.Barotrauma.LevelData
--- The crush depth of a non-upgraded submarine in in-game coordinates. Note that this can be above the top of the level!
---@field CrushDepth number
---@field GenerationParams CS.Barotrauma.LevelGenerationParams
---@field OutpostGenerationParamsExist boolean
--- The crush depth of a non-upgraded submarine in "real world units" (meters from the surface of Europa). Note that this can be above the top of the level!
---@field RealWorldCrushDepth number
---@field AllowInvalidOutpost boolean
---@field Biome CS.Barotrauma.Biome
---@field Difficulty number
--- Events that have previously triggered in this level. Used for making events the player hasn't seen yet more likely to trigger when re-entering the level. Has a maximum size of MaxEventHistory.
---@field EventHistory CS.Barotrauma.Identifier[]
--- Counts of events that have been finished from each set. Used to prevent new missions from getting triggered when you save and reload the level or leave and re-enter the level. Cleared after one world step (~10 min, see Map.ProgressWorld) has passed.
---@field FinishedEvents table<CS.Barotrauma.EventSet, integer>
---@field ForceBeaconStation CS.Barotrauma.SubmarineInfo
---@field ForceEndOutpost CS.Barotrauma.SubmarineInfo
---@field ForceOutpostGenerationParams CS.Barotrauma.OutpostGenerationParams
---@field ForceRuinGenerationParams CS.Barotrauma.RuinGeneration.RuinGenerationParams
---@field ForceStartOutpost CS.Barotrauma.SubmarineInfo
---@field ForceWreck CS.Barotrauma.SubmarineInfo
---@field HasBeaconStation boolean
---@field HasHuntingGrounds boolean
--- The depth at which the level starts at, in in-game coordinates. E.g. if this was set to 100 000 (= 1000 m), the nav terminal would display the depth as 1000 meters at the top of the level.
---@field InitialDepth integer
---@field IsBeaconActive boolean
--- Determined during level generation based on the size of the submarine. Null if the level hasn't been generated.
---@field MinMainPathWidth integer | nil
--- Events that have already triggered in this level and can never trigger again. OncePerLevel.
---@field NonRepeatableEvents CS.Barotrauma.Identifier[]
---@field OriginallyHadHuntingGrounds boolean
---@field Seed string
---@field Size CS.Microsoft.Xna.Framework.Point
---@field Type CS.Barotrauma.LevelData.LevelType
--- For backwards compatibility (previously "exhausting" one event set exhausted all of them (now we use exhaustedEventSets instead).
---@field private allEventsExhausted boolean
--- 'Exhaustible' sets won't appear in the same level until after one world step (~10 min, see Map.ProgressWorld) has passed. Exhaustible.
---@field private exhaustedEventSets fun(): CS.Barotrauma.Identifier
---@field ConsoleForceBeaconStation CS.Barotrauma.SubmarineInfo
---@field ConsoleForceWreck CS.Barotrauma.SubmarineInfo
---@field ForceThalamus CS.Barotrauma.LevelData.ThalamusSpawn
---@overload fun(locationConnection: CS.Barotrauma.LocationConnection, map: CS.Barotrauma.Map): CS.Barotrauma.LevelData
---@overload fun(element: CS.System.Xml.Linq.XElement, forceDifficulty: (number | nil), clampDifficultyToBiome?: boolean): CS.Barotrauma.LevelData
---@overload fun(location: CS.Barotrauma.Location, map: CS.Barotrauma.Map, difficulty: number): CS.Barotrauma.LevelData
---@overload fun(seed: string, difficulty: number, sizeFactor: number, generationParams: CS.Barotrauma.LevelGenerationParams, biome: CS.Barotrauma.Biome): CS.Barotrauma.LevelData
CS.Barotrauma.LevelData = {}

---@param seed? string
---@param difficulty number | nil
---@param generationParams CS.Barotrauma.LevelGenerationParams
---@param biomeId CS.Barotrauma.Identifier
---@param requireOutpost? boolean
---@param pvpOnly? boolean
---@return CS.Barotrauma.LevelData
function CS.Barotrauma.LevelData.CreateRandom(seed, difficulty, generationParams, biomeId, requireOutpost, pvpOnly) end

--- Marks the event set as "exhausted". Exhausted sets won't appear in the same level until after one world step (~10 min, see Map.ProgressWorld) has passed. Exhaustible.
---@param eventSet CS.Barotrauma.EventSet
function CS.Barotrauma.LevelData.ExhaustEventSet(eventSet) end

---@param location CS.Barotrauma.Location
---@param levelData CS.Barotrauma.LevelData
---@return fun(): CS.Barotrauma.OutpostGenerationParams
function CS.Barotrauma.LevelData.GetSuitableOutpostGenerationParams(location, levelData) end

--- Inclusive (matching the min an max values is accepted).
---@param minDifficulty number
---@param maxDifficulty number
---@return boolean
function CS.Barotrauma.LevelData.IsAllowedDifficulty(minDifficulty, maxDifficulty) end

--- Has the event set been "exhausted"? Exhausted sets won't appear in the same level until after one world step (~10 min, see Map.ProgressWorld) has passed. Exhaustible.
---@param eventSet CS.Barotrauma.EventSet
---@return boolean
function CS.Barotrauma.LevelData.IsEventSetExhausted(eventSet) end

---@param seed string
function CS.Barotrauma.LevelData.ReassignGenerationParams(seed) end

--- Resets all "exhausted" event sets, allowing them to appear in the level again.
function CS.Barotrauma.LevelData.ResetExhaustedEventSets() end

--- Resets the events that have been finished in the level, allowing them (or other events from the same set) to appear again.
function CS.Barotrauma.LevelData.ResetFinishedEvents() end

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.LevelData.Save(parentElement) end

---@enum CS.Barotrauma.LevelData.LevelType
CS.Barotrauma.LevelData.LevelType = {
    LocationConnection = 1,
    Outpost = 2,
}

---@enum CS.Barotrauma.LevelData.ThalamusSpawn
CS.Barotrauma.LevelData.ThalamusSpawn = {
    Random = 0,
    Forced = 1,
    Disabled = 2,
}

---@class CS.Barotrauma.LevelGenerationParametersFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.LevelGenerationParametersFile
CS.Barotrauma.LevelGenerationParametersFile = {}

---@private
---@param element CS.Barotrauma.ContentXElement
---@param isOverride boolean
function CS.Barotrauma.LevelGenerationParametersFile.LoadBiomes(element, isOverride) end

function CS.Barotrauma.LevelGenerationParametersFile.LoadFile() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param isOverride boolean
function CS.Barotrauma.LevelGenerationParametersFile.LoadLevelGenerationParams(element, isOverride) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param overridePropagation boolean
function CS.Barotrauma.LevelGenerationParametersFile.LoadSubElements(element, overridePropagation) end

function CS.Barotrauma.LevelGenerationParametersFile.Sort() end

function CS.Barotrauma.LevelGenerationParametersFile.UnloadFile() end

---@class CS.Barotrauma.LevelGenerationParams: CS.Barotrauma.PrefabWithUintIdentifier
---@field AbyssIslandCaveProbability number
---@field AbyssIslandCount integer
---@field AbyssIslandSizeMax CS.Microsoft.Xna.Framework.Point
---@field AbyssIslandSizeMin CS.Microsoft.Xna.Framework.Point
---@field AbyssResourceClustersMax integer
---@field AbyssResourceClustersMin integer
---@field AmbientLightColor CS.Microsoft.Xna.Framework.Color
---@field BackgroundColor CS.Microsoft.Xna.Framework.Color
---@field BackgroundCreatureAmount integer
---@field BackgroundSprite CS.Barotrauma.Sprite
---@field BackgroundTextureColor CS.Microsoft.Xna.Framework.Color
---@field BackgroundTopSprite CS.Barotrauma.Sprite
---@field BottomHoleProbability number
---@field CaveCount integer
---@field CaveResourceIntervalRange CS.Microsoft.Xna.Framework.Point
---@field CaveResourceSpawnChance number
---@field CellIrregularity number
---@field CellRoundingAmount number
---@field CellSubdivisionLength integer
---@field Commonness number
---@field CreateHoleNextToEnd boolean
---@field CreateHoleToAbyss boolean
---@field Description CS.Barotrauma.LocalizedString
---@field DestructibleWallEdgeSprite CS.Barotrauma.Sprite
---@field DestructibleWallSprite CS.Barotrauma.Sprite
---@field DisplayName CS.Barotrauma.LocalizedString
---@field EndPosition CS.Microsoft.Xna.Framework.Vector2
---@field FlashColor CS.Microsoft.Xna.Framework.Color
---@field FlashInterval CS.Microsoft.Xna.Framework.Vector2
---@field FloatingIceChunkCount integer
---@field ForceBeaconStation string
---@field ForceOutpostPosition CS.Microsoft.Xna.Framework.Vector2
---@field Height integer
---@field HuskProbability number
---@field IceSpireCount integer
---@field InitialDepthMax integer
---@field InitialDepthMin integer
---@field IsPvPLevel boolean
---@field IslandCount integer
---@field ItemCount integer
---@field LevelObjectAmount integer
---@field MainPathNodeIntervalRange CS.Microsoft.Xna.Framework.Point
---@field MainPathVariance number
---@field MaxCorpseCount integer
---@field MaxLevelDifficulty number
---@field MaxRuinCount integer
---@field MaxWidth integer
---@field MaxWreckCount integer
---@field MinCorpseCount integer
---@field MinLevelDifficulty number
---@field MinRuinCount integer
---@field MinSideTunnelRadius CS.Microsoft.Xna.Framework.Point
---@field MinTunnelRadius integer
---@field MinWidth integer
---@field MinWreckCount integer
---@field MountainCountMax integer
---@field MountainCountMin integer
---@field MountainHeightMax integer
---@field MountainHeightMin integer
---@field Name string
---@field NoLevelGeometry boolean
---@field OldIdentifier CS.Barotrauma.Identifier
---@field PlayNoiseLoopInOutpostLevel boolean
---@field ResourceClusterSizeRange CS.Microsoft.Xna.Framework.Point
---@field ResourceIntervalRange CS.Microsoft.Xna.Framework.Point
---@field ResourceSpawnChance number
---@field RuinCount integer
---@field RuinSpawnProbability number
---@field SeaFloorDepth integer
---@field SeaFloorVariance integer
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SideTunnelCount CS.Microsoft.Xna.Framework.Point
---@field SideTunnelVariance number
---@field StartPosition CS.Microsoft.Xna.Framework.Vector2
---@field ThalamusProbability number
---@field TransitionFromPreviousBiome boolean
---@field Type CS.Barotrauma.LevelData.LevelType
---@field VoronoiSiteInterval CS.Microsoft.Xna.Framework.Point
---@field VoronoiSiteVariance CS.Microsoft.Xna.Framework.Point
---@field WallColor CS.Microsoft.Xna.Framework.Color
---@field WallEdgeExpandInwardsAmount number
---@field WallEdgeExpandOutwardsAmount number
---@field WallEdgeSprite CS.Barotrauma.Sprite
---@field WallEdgeTextureWidth number
---@field WallSprite CS.Barotrauma.Sprite
---@field WallSpriteDestroyed CS.Barotrauma.Sprite
---@field WallTextureExpandInwardsAmount number
---@field WallTextureSize number
---@field WaterAmbienceVolume number
---@field WaterParticleColor CS.Microsoft.Xna.Framework.Color
---@field WaterParticleScale number
---@field WaterParticleVelocity CS.Microsoft.Xna.Framework.Vector2
---@field WaterParticles CS.Barotrauma.Sprite
---@field WreckFloodingHullMaxWaterPercentage number
---@field WreckFloodingHullMinWaterPercentage number
---@field WreckHullFloodingChance number
---@field AllowedBiomeIdentifiers fun(): CS.Barotrauma.Identifier
---@field AnyBiomeAllowed boolean
---@field private bottomHoleProbability number
---@field private caveCount integer
---@field private cellIrregularity number
---@field private cellRoundingAmount number
---@field private cellSubdivisionLength integer
---@field private endPosition CS.Microsoft.Xna.Framework.Vector2
---@field private forceOutpostPosition CS.Microsoft.Xna.Framework.Vector2
---@field private height integer
---@field private initialDepthMax integer
---@field private initialDepthMin integer
---@field private mainPathNodeIntervalRange CS.Microsoft.Xna.Framework.Point
---@field private maxWidth integer
---@field private minWidth integer
---@field private mountainCountMax integer
---@field private mountainCountMin integer
---@field private mountainHeightMax integer
---@field private mountainHeightMin integer
---@field private seaFloorBaseDepth integer
---@field private seaFloorVariance integer
---@field private startPosition CS.Microsoft.Xna.Framework.Vector2
---@field private voronoiSiteInterval CS.Microsoft.Xna.Framework.Point
---@field private voronoiSiteVariance CS.Microsoft.Xna.Framework.Point
---@field private waterParticleScale number
---@field private waterParticleVelocity CS.Microsoft.Xna.Framework.Vector2
---@field LevelParams fun(): CS.Barotrauma.LevelGenerationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.LevelGenerationParametersFile): CS.Barotrauma.LevelGenerationParams
CS.Barotrauma.LevelGenerationParams = {}

function CS.Barotrauma.LevelGenerationParams.CheckValidity() end

function CS.Barotrauma.LevelGenerationParams.Dispose() end

---@return integer
function CS.Barotrauma.LevelGenerationParams.GetMaxRuinCount() end

---@param seed string
---@param type CS.Barotrauma.LevelData.LevelType
---@param difficulty number
---@param biomeId CS.Barotrauma.Identifier
---@param pvpOnly? boolean
---@param biomeTransition? boolean
---@return CS.Barotrauma.LevelGenerationParams
function CS.Barotrauma.LevelGenerationParams.GetRandom(seed, type, difficulty, biomeId, pvpOnly, biomeTransition) end

---@return boolean
function CS.Barotrauma.LevelGenerationParams.UseRandomRuinCount() end

---@class CS.Barotrauma.LevelObject
---@field private ["Barotrauma.ISpatialEntity.Position"] CS.Microsoft.Xna.Framework.Vector2
---@field Health number
---@field Name string
---@field NeedsNetworkSyncing boolean
---@field NeedsUpdate boolean
---@field PhysicsBody CS.Barotrauma.PhysicsBody
---@field Position CS.Microsoft.Xna.Framework.Vector3
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Sprite CS.Barotrauma.Sprite
---@field Submarine CS.Barotrauma.Submarine
---@field Triggers CS.Barotrauma.LevelTrigger[]
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field ActivePrefab CS.Barotrauma.LevelObjectPrefab
---@field NetworkUpdateTimer number
---@field ParentCave CS.Barotrauma.Level.Cave
---@field Prefab CS.Barotrauma.LevelObjectPrefab
---@field Rotation number
---@field Scale number
---@field private spriteIndex integer
---@field protected tookDamage boolean
---@overload fun(prefab: CS.Barotrauma.LevelObjectPrefab, position: CS.Microsoft.Xna.Framework.Vector3, scale: number, rotation?: number): CS.Barotrauma.LevelObject
CS.Barotrauma.LevelObject = {}

---@param damage number
---@param deltaTime number
---@param attacker CS.Barotrauma.Entity
---@param isNetworkEvent? boolean
---@overload fun(attacker: CS.Barotrauma.Character, worldPosition: CS.Microsoft.Xna.Framework.Vector2, attack: CS.Barotrauma.Attack, impulseDirection: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, playSound?: boolean): CS.Barotrauma.AttackResult
function CS.Barotrauma.LevelObject.AddDamage(damage, deltaTime, attacker, isNetworkEvent) end

---@param localPosition CS.Microsoft.Xna.Framework.Vector2
---@param swingState? number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LevelObject.LocalToWorld(localPosition, swingState) end

function CS.Barotrauma.LevelObject.Remove() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.LevelObject.ServerWrite(msg, c) end

---@return string
function CS.Barotrauma.LevelObject.ToString() end

---@class CS.Barotrauma.LevelObjectManager: CS.Barotrauma.Entity
---@field GlobalForceDecreaseTimer number
---@field private objectGrid CS.Barotrauma.LevelObject[][]
---@field private objects CS.Barotrauma.LevelObject[]
---@field private updateableObjects CS.Barotrauma.LevelObject[]
---@field private GridSize integer
---@field ParallaxStrength number
---@field private objectsInRange fun(): CS.Barotrauma.LevelObject
---@overload fun(): CS.Barotrauma.LevelObjectManager
CS.Barotrauma.LevelObjectManager = {}

---@private
---@param newObject CS.Barotrauma.LevelObject
---@param level CS.Barotrauma.Level
function CS.Barotrauma.LevelObjectManager.AddObject(newObject, level) end

---@return fun(): CS.Barotrauma.LevelObject
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, radius: number): fun(): CS.Barotrauma.LevelObject
function CS.Barotrauma.LevelObjectManager.GetAllObjects() end

---@private
---@param cells fun(): CS.Voronoi2.VoronoiCell
---@param spawnPosType CS.Barotrauma.LevelObjectPrefab.SpawnPosType
---@return CS.Barotrauma.LevelObjectManager.SpawnPosition[]
function CS.Barotrauma.LevelObjectManager.GetAvailableSpawnPositions(cells, spawnPosType) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.LevelObjectManager.GetGridIndices(worldPosition) end

---@private
---@param level CS.Barotrauma.Level
---@param availablePrefabs CS.Barotrauma.LevelObjectPrefab[]
---@return CS.Barotrauma.LevelObjectPrefab
---@overload fun(caveParams: CS.Barotrauma.CaveGenerationParams, availablePrefabs: CS.Barotrauma.LevelObjectPrefab[], requireCaveSpecificOverride: boolean): CS.Barotrauma.LevelObjectPrefab
function CS.Barotrauma.LevelObjectManager.GetRandomPrefab(level, availablePrefabs) end

---@private
---@param triggeredObject CS.Barotrauma.LevelObject
---@param trigger CS.Barotrauma.LevelTrigger
---@param triggerer CS.Barotrauma.Entity
function CS.Barotrauma.LevelObjectManager.OnObjectTriggered(triggeredObject, trigger, triggerer) end

---@param level CS.Barotrauma.Level
---@param cave CS.Barotrauma.Level.Cave
---@param nestPosition CS.Microsoft.Xna.Framework.Vector2
---@param nestRadius number
---@param objectAmount integer
function CS.Barotrauma.LevelObjectManager.PlaceNestObjects(level, cave, nestPosition, nestRadius, objectAmount) end

---@private
---@param prefab CS.Barotrauma.LevelObjectPrefab
---@param spawnPosition CS.Barotrauma.LevelObjectManager.SpawnPosition
---@param level CS.Barotrauma.Level
---@param parentCave CS.Barotrauma.Level.Cave
function CS.Barotrauma.LevelObjectManager.PlaceObject(prefab, spawnPosition, level, parentCave) end

---@param level CS.Barotrauma.Level
---@param amount integer
function CS.Barotrauma.LevelObjectManager.PlaceObjects(level, amount) end

function CS.Barotrauma.LevelObjectManager.Remove() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.LevelObjectManager.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelObjectManager.Update(deltaTime, cam) end

---@class CS.Barotrauma.LevelObjectManager.EventData
---@field LevelObject CS.Barotrauma.LevelObject
---@overload fun(levelObject: CS.Barotrauma.LevelObject): CS.Barotrauma.LevelObjectManager.EventData
CS.Barotrauma.LevelObjectManager.EventData = {}

---@class CS.Barotrauma.LevelObjectManager.SpawnPosition
---@field Alignment CS.Barotrauma.Alignment
---@field GraphEdge CS.Voronoi2.GraphEdge
---@field Length number
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@field SpawnPosTypes CS.Barotrauma.LevelObjectPrefab.SpawnPosType[]
---@field private noiseVal number
---@overload fun(graphEdge: CS.Voronoi2.GraphEdge, normal: CS.Microsoft.Xna.Framework.Vector2, spawnPosType: CS.Barotrauma.LevelObjectPrefab.SpawnPosType, alignment: CS.Barotrauma.Alignment): CS.Barotrauma.LevelObjectManager.SpawnPosition
---@overload fun(graphEdge: CS.Voronoi2.GraphEdge, normal: CS.Microsoft.Xna.Framework.Vector2, spawnPosTypes: (fun(): CS.Barotrauma.LevelObjectPrefab.SpawnPosType), alignment: CS.Barotrauma.Alignment): CS.Barotrauma.LevelObjectManager.SpawnPosition
CS.Barotrauma.LevelObjectManager.SpawnPosition = {}

---@param prefab CS.Barotrauma.LevelObjectPrefab
---@return number
function CS.Barotrauma.LevelObjectManager.SpawnPosition.GetSpawnProbability(prefab) end

---@class CS.Barotrauma.LevelObjectPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field AlignWithSurface boolean
--- Which sides of a wall the object can appear on.
---@field Alignment CS.Barotrauma.Alignment
---@field AllowAtEnd boolean
---@field AllowAtStart boolean
---@field ChildObjects CS.Barotrauma.LevelObjectPrefab.ChildObject[]
---@field ClusteringAmount number
---@field ClusteringGroup number
---@field Commonness number
---@field Config CS.System.Xml.Linq.XElement
---@field DeformableSprite CS.Barotrauma.DeformableSprite
---@field DepthRange CS.Microsoft.Xna.Framework.Vector2
---@field FadeOutDepth number
---@field Health number
---@field HideWhenBroken boolean
---@field MaxCount integer
---@field MaxSize number
---@field MinSize number
---@field MinSurfaceWidth number
---@field Name string
--- A list of prefabs whose properties override this one's properties when a trigger is active. E.g. if a trigger in the index 1 of the trigger list is active, the properties in index 1 in this list are used (unless it's null)
---@field OverrideProperties CS.Barotrauma.LevelObjectPrefab[]
---@field PhysicsBodyElement CS.System.Xml.Linq.XElement
---@field PhysicsBodyTriggerIndex integer
---@field RandomOffset CS.Microsoft.Xna.Framework.Vector2
---@field RandomRotation CS.Microsoft.Xna.Framework.Vector2
---@field RandomRotationRad CS.Microsoft.Xna.Framework.Vector2
---@field ScaleOscillation CS.Microsoft.Xna.Framework.Vector2
---@field ScaleOscillationFrequency number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SonarDisruption number
---@field SpawnPos CS.Barotrauma.LevelObjectPrefab.SpawnPosType
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field SpriteSpecificPhysicsBodyElements table<CS.Barotrauma.Sprite, CS.System.Xml.Linq.XElement>
---@field Sprites CS.Barotrauma.Sprite[]
---@field SwingAmount number
---@field SwingAmountRad number
---@field SwingFrequency number
---@field TakeLevelWallDamage boolean
---@field LevelTriggerElements CS.Barotrauma.ContentXElement[]
--- Overrides the commonness of the object in a specific level type. Key = name of the level type, value = commonness in that level type.
---@field OverrideCommonness table<CS.Barotrauma.Identifier, number>
---@field private randomRotation CS.Microsoft.Xna.Framework.Vector2
---@field private swingAmount number
---@field Prefabs fun(): CS.Barotrauma.LevelObjectPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.LevelObjectPrefabsFile, identifierOverride: CS.Barotrauma.Identifier): CS.Barotrauma.LevelObjectPrefab
CS.Barotrauma.LevelObjectPrefab = {}

function CS.Barotrauma.LevelObjectPrefab.Dispose() end

---@param levelData CS.Barotrauma.LevelData
---@return number
---@overload fun(generationParams: CS.Barotrauma.CaveGenerationParams, requireCaveSpecificOverride?: boolean): number
function CS.Barotrauma.LevelObjectPrefab.GetCommonness(levelData) end

---@private
---@param file CS.Barotrauma.LevelObjectPrefabsFile
---@param element CS.Barotrauma.ContentXElement
---@param parentTriggerIndex integer
function CS.Barotrauma.LevelObjectPrefab.LoadElements(file, element, parentTriggerIndex) end

---@param identifierOverride CS.Barotrauma.Identifier
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.LevelObjectPrefab.ParseIdentifier(identifierOverride, element) end

---@return string
function CS.Barotrauma.LevelObjectPrefab.ToString() end

---@class CS.Barotrauma.LevelObjectPrefab.ChildObject
---@field AllowedNames string[]
---@field MaxCount integer
---@field MinCount integer
---@overload fun(): CS.Barotrauma.LevelObjectPrefab.ChildObject
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.LevelObjectPrefab.ChildObject
CS.Barotrauma.LevelObjectPrefab.ChildObject = {}

---@enum CS.Barotrauma.LevelObjectPrefab.SpawnPosType
CS.Barotrauma.LevelObjectPrefab.SpawnPosType = {
    None = 0,
    MainPathWall = 1,
    SidePathWall = 2,
    CaveWall = 4,
    Wall = 7,
    NestWall = 8,
    RuinWall = 16,
    SeaFloor = 32,
    MainPath = 64,
    LevelStart = 128,
    LevelEnd = 256,
    OutpostWall = 512,
}

---@class CS.Barotrauma.LevelObjectPrefabsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.LevelObjectPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.LevelObjectPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.LevelObjectPrefabsFile
CS.Barotrauma.LevelObjectPrefabsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.LevelObjectPrefab
function CS.Barotrauma.LevelObjectPrefabsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LevelObjectPrefabsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LevelObjectPrefabsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.LevelTrigger
---@field ColliderRadius number
---@field Force CS.Microsoft.Xna.Framework.Vector2
--- does the force diminish by distance
---@field ForceFalloff boolean
---@field ForceFluctuationInterval number
---@field ForceFluctuationStrength number
---@field ForceMode CS.Barotrauma.LevelTrigger.TriggerForceMode
--- Stop applying forces to objects if they're moving faster than this
---@field ForceVelocityLimit number
---@field GlobalForceDecreaseInterval number
---@field InfectIdentifier CS.Barotrauma.Identifier
---@field InfectionChance number
---@field IsTriggered boolean
---@field NeedsNetworkSyncing boolean
---@field PhysicsBody CS.Barotrauma.PhysicsBody
---@field Rotation number
---@field StatusEffects fun(): CS.Barotrauma.StatusEffect
---@field TriggerOthersDistance number
---@field TriggererPosition table<CS.Barotrauma.Entity, CS.Microsoft.Xna.Framework.Vector2>
---@field Triggerers fun(): CS.Barotrauma.Entity
---@field UseNetworkSyncing boolean
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field OnTriggered fun(arg1: CS.Barotrauma.LevelTrigger, arg2: CS.Barotrauma.Entity)
---@field ParentTrigger CS.Barotrauma.LevelTrigger
---@field private allowedOtherTriggerTags fun(): string
--- Attacks applied to entities that are inside the trigger
---@field private attacks CS.Barotrauma.Attack[]
---@field private cameraShake number
---@field private conditionals CS.Barotrauma.PropertyConditional.LogicalComparison
---@field private currentForceFluctuation number
---@field private forceFluctuationTimer number
---@field private forceMode CS.Barotrauma.LevelTrigger.TriggerForceMode
---@field private randomTriggerInterval number
---@field private randomTriggerProbability number
---@field private randomTriggerTimer number
--- Effects applied to entities that are inside the trigger
---@field private statusEffects CS.Barotrauma.StatusEffect[]
--- How long the trigger stays in the triggered state after triggerers have left
---@field private stayTriggeredDelay number
---@field private tags fun(): string
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private triggerOnce boolean
---@field private triggerSpeciesOrGroup CS.Barotrauma.Identifier
---@field private triggeredBy CS.Barotrauma.LevelTrigger.TriggererType
---@field private triggeredOnce boolean
---@field private triggeredTimer number
---@field private triggerers fun(): CS.Barotrauma.Entity
---@field private unrotatedForce CS.Microsoft.Xna.Framework.Vector2
---@field private worldPosition CS.Microsoft.Xna.Framework.Vector2
---@field private triggerersToRemove CS.Barotrauma.Entity[]
---@overload fun(element: CS.Barotrauma.ContentXElement, position: CS.Microsoft.Xna.Framework.Vector2, rotation: number, scale?: number, parentDebugName?: string): CS.Barotrauma.LevelTrigger
CS.Barotrauma.LevelTrigger = {}

---@param attacks CS.Barotrauma.Attack[]
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@overload fun(attacks: CS.Barotrauma.Attack[], damageable: CS.Barotrauma.IDamageable, worldPosition: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number)
function CS.Barotrauma.LevelTrigger.ApplyAttacks(attacks, worldPosition, deltaTime) end

---@private
---@param body CS.Barotrauma.PhysicsBody
function CS.Barotrauma.LevelTrigger.ApplyForce(body) end

---@param statusEffects CS.Barotrauma.StatusEffect[]
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param triggerer CS.Barotrauma.Entity
---@param deltaTime number
---@param targets CS.Barotrauma.ISerializableEntity[]
---@param targetItem CS.Barotrauma.Item
function CS.Barotrauma.LevelTrigger.ApplyStatusEffects(statusEffects, worldPosition, triggerer, deltaTime, targets, targetItem) end

---@private
function CS.Barotrauma.LevelTrigger.CalculateDirectionalForce() end

--- Are there any active contacts between the physics body and the target entity
---@param triggerBody CS.Barotrauma.PhysicsBody
---@param targetEntity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.LevelTrigger.CheckContactsForEntity(triggerBody, targetEntity) end

--- Checks whether any fixture of the trigger body is in contact with any fixture belonging to the physics bodies of separatingEntity
---@param triggerBody CS.Barotrauma.PhysicsBody
---@param separatingFixture CS.FarseerPhysics.Dynamics.Fixture
---@param separatingEntity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.LevelTrigger.CheckContactsForOtherFixtures(triggerBody, separatingFixture, separatingEntity) end

---@param triggeredBy CS.Barotrauma.LevelTrigger.TriggererType
---@return CS.FarseerPhysics.Dynamics.Category
function CS.Barotrauma.LevelTrigger.GetCollisionCategories(triggeredBy) end

---@param triggererBody CS.Barotrauma.PhysicsBody
---@param triggerBody CS.Barotrauma.PhysicsBody
---@param colliderRadius number
---@return number
function CS.Barotrauma.LevelTrigger.GetDistanceFactor(triggererBody, triggerBody, colliderRadius) end

---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@return CS.Barotrauma.Entity
function CS.Barotrauma.LevelTrigger.GetEntity(fixture) end

---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(viewPosition: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LevelTrigger.GetWaterFlowVelocity() end

---@param entity CS.Barotrauma.Entity
---@param triggeredBy CS.Barotrauma.LevelTrigger.TriggererType
---@param triggerSpeciesOrGroup CS.Barotrauma.Identifier
---@param conditionals CS.Barotrauma.PropertyConditional.LogicalComparison
---@param mustBeOnSpecificSub CS.System.ValueTuple<boolean, CS.Barotrauma.Submarine>
---@param mustBeOutside? boolean
---@return boolean
function CS.Barotrauma.LevelTrigger.IsTriggeredByEntity(entity, triggeredBy, triggerSpeciesOrGroup, conditionals, mustBeOnSpecificSub, mustBeOutside) end

---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
---@param triggerOnce boolean
---@param attacks CS.Barotrauma.Attack[]
function CS.Barotrauma.LevelTrigger.LoadAttack(element, parentDebugName, triggerOnce, attacks) end

---@param statusEffects CS.Barotrauma.StatusEffect[]
---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
function CS.Barotrauma.LevelTrigger.LoadStatusEffect(statusEffects, element, parentDebugName) end

--- Another trigger was triggered, check if this one should react to it
---@param otherTrigger CS.Barotrauma.LevelTrigger
---@param triggerer CS.Barotrauma.Entity
function CS.Barotrauma.LevelTrigger.OtherTriggered(otherTrigger, triggerer) end

---@private
---@param fixtureA CS.FarseerPhysics.Dynamics.Fixture
---@param fixtureB CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.LevelTrigger.PhysicsBody_OnCollision(fixtureA, fixtureB, contact) end

---@private
---@param fixtureA CS.FarseerPhysics.Dynamics.Fixture
---@param fixtureB CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
function CS.Barotrauma.LevelTrigger.PhysicsBody_OnSeparation(fixtureA, fixtureB, contact) end

---@param physicsBody CS.Barotrauma.PhysicsBody
---@param triggerers fun(): CS.Barotrauma.Entity
function CS.Barotrauma.LevelTrigger.RemoveInActiveTriggerers(physicsBody, triggerers) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.LevelTrigger.ServerWrite(msg, c) end

---@param deltaTime number
function CS.Barotrauma.LevelTrigger.Update(deltaTime) end

---@enum CS.Barotrauma.LevelTrigger.TriggerForceMode
CS.Barotrauma.LevelTrigger.TriggerForceMode = {
    Force = 0,
    Acceleration = 1,
    Impulse = 2,
    LimitVelocity = 3,
}

---@enum CS.Barotrauma.LevelTrigger.TriggererType
CS.Barotrauma.LevelTrigger.TriggererType = {
    None = 0,
    Human = 1,
    Creature = 2,
    Character = 3,
    Submarine = 4,
    Item = 8,
    OtherTrigger = 16,
}

---@class CS.Barotrauma.LevelWall
---@field Body CS.FarseerPhysics.Dynamics.Body
---@field Cells CS.Voronoi2.VoronoiCell[]
---@field MoveAmount CS.Microsoft.Xna.Framework.Vector2
---@field MoveState number
---@field WallDamageOnTouch number
---@field MoveSpeed number
---@field private color CS.Microsoft.Xna.Framework.Color
---@field protected level CS.Barotrauma.Level
---@field private moveAmount CS.Microsoft.Xna.Framework.Vector2
---@field private moveLength number
---@field private moveState number
---@field private originalPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private triangles CS.Microsoft.Xna.Framework.Vector2[][]
---@field private wallDamageOnTouch number
---@overload fun(edgePositions: CS.Microsoft.Xna.Framework.Vector2[], extendAmount: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, level: CS.Barotrauma.Level): CS.Barotrauma.LevelWall
---@overload fun(vertices: CS.Microsoft.Xna.Framework.Vector2[], color: CS.Microsoft.Xna.Framework.Color, level: CS.Barotrauma.Level, giftWrap?: boolean, createBody?: boolean): CS.Barotrauma.LevelWall
CS.Barotrauma.LevelWall = {}

function CS.Barotrauma.LevelWall.Dispose() end

---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.LevelWall.IsPointInside(point) end

---@param deltaTime number
function CS.Barotrauma.LevelWall.Update(deltaTime) end

---@class CS.Barotrauma.Limb
---@field AIState CS.Barotrauma.AIState
---@field ActiveWearingItems fun(): CS.Barotrauma.WearableSprite
--- Can be used by status effects
---@field Alpha number
---@field AnimTargetPos CS.Microsoft.Xna.Framework.Vector2
---@field AttachedRope CS.Barotrauma.Items.Components.Rope
---@field AttackPriority number
---@field BlinkPhase number
---@field BlinkTimer number
---@field CanBeSeveredAlive boolean
--- Unfiltered joints connected to this limb, exposed as a concrete list so hot-path callers (see Boolean)) can iterate without the allocations of Boolean)'s IEnumerable/LINQ filtering.
---@field package ConnectedJointsRaw CS.Barotrauma.LimbJoint[]
---@field DamageModifiers CS.Barotrauma.DamageModifier[]
---@field Dir number
---@field Disabled boolean
---@field DoesFlip boolean
---@field DoesMirror boolean
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field Health number
---@field HealthIndex integer
---@field HealthPercentage number
---@field Hidden boolean
---@field Hide boolean
---@field IgnoreCollisions boolean
---@field InWater boolean
--- Can this limb be removed by a deliberate medical procedure? Independent from CanBeSeveredAlive, which is about crude violence such as explosions.
---@field IsAmputable boolean
--- Is the limb an arm or a part of an arm (upper or lower arm or hand)
---@field IsArm boolean
---@field IsDead boolean
---@field IsFlipped boolean
---@field IsHuman boolean
--- Is the limb a leg or a part of a leg (upper or lower leg or foot)
---@field IsLeg boolean
--- Is the limb the waist, a part of a leg or a tail?
---@field IsLowerBody boolean
--- Is this limb missing, and not replaced with a prosthetic?
---@field IsSevered boolean
---@field IsStuck boolean
--- An invisible "ghost body" used for doing lag compensation server side by allowing clients' shots to hit bodies at the positions where they "used to be" back when the client fired a weapon.
---@field LagCompensatedBody CS.Barotrauma.PhysicsBody
---@field LinearVelocity CS.Microsoft.Xna.Framework.Vector2
---@field Mass number
--- A queue of past positions of the limb.
---@field MemState fun(): CS.Barotrauma.PosInfo
---@field MouthPos CS.Microsoft.Xna.Framework.Vector2
---@field Name string
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PullJointEnabled boolean
---@field PullJointLocalAnchorA CS.Microsoft.Xna.Framework.Vector2
---@field PullJointMaxForce number
---@field PullJointWorldAnchorA CS.Microsoft.Xna.Framework.Vector2
---@field PullJointWorldAnchorB CS.Microsoft.Xna.Framework.Vector2
---@field RefJointIndex integer
---@field Removed boolean
---@field Rotation number
---@field Scale number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SeveredFadeOutTime number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field StatusEffects table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field SteerForce number
---@field StepOffset CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field private TotalBlinkDurationOut number
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field DebugRefPos CS.Microsoft.Xna.Framework.Vector2
---@field DebugTargetPos CS.Microsoft.Xna.Framework.Vector2
---@field FreezeBlinkState boolean
--- Is the limb hidden because it's been replaced by a prosthesis?
---@field HiddenByProsthesis boolean
---@field Hull CS.Barotrauma.Hull
--- Other wearables attached to the head. I.e. husk sprite, hair, beard, moustache, and face attachments.
---@field OtherWearables CS.Barotrauma.WearableSprite[]
---@field Params CS.Barotrauma.RagdollParams.LimbParams
--- Contains changes made to wearing items while the limb was severed. Value is if a new item was equipped, and if an already-worn item was unequipped.
---@field SeveredWearableChanges table<CS.Barotrauma.WearableSprite, boolean>
---@field WearingItems CS.Barotrauma.WearableSprite[]
---@field private _alpha number
---@field private _hidden boolean
---@field private afflictionsCopy CS.Barotrauma.Affliction[]
---@field private appliedDamageModifiers CS.Barotrauma.DamageModifier[]
---@field private attachJoint CS.FarseerPhysics.Dynamics.Joints.WeldJoint
---@field attack CS.Barotrauma.Attack
--- The physics body of the limb
---@field body CS.Barotrauma.PhysicsBody
---@field character CS.Barotrauma.Character
---@field private colliderJoint CS.FarseerPhysics.Dynamics.Joints.WeldJoint
--- Joints connected to this limb.
---@field private connectedJoints CS.Barotrauma.LimbJoint[]
---@field private contactBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private dir CS.Barotrauma.Direction
---@field private ignoreCollisions boolean
---@field private isSevered boolean
---@field private lastExecuteAttackEventTime number
---@field private mouthPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private originalIgnoreCollisions boolean
---@field private pullJoint CS.FarseerPhysics.Dynamics.Joints.FixedMouseJoint
--- Note that during the limb initialization, character.AnimController returns null, whereas this field is already assigned.
---@field ragdoll CS.Barotrauma.Ragdoll
---@field private reEnableTimer number
---@field private severedFadeOutTimer number
---@field private statusEffects table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private tempModifiers CS.Barotrauma.DamageModifier[]
---@field private temporarilyDisabled boolean
---@field type CS.Barotrauma.LimbType
--- How often the server can send messages about attacks being executed. Note that the timer is per-limb: if one limb executes an attack immediately after another, an network event can still be created. Mainly relevant for attacks with no cooldown, e.g. fractal guardian's steam cannons which run continuously over time (we can't send events every frame)
---@field private MinExecuteAttackEventInterval number
---@overload fun(ragdoll: CS.Barotrauma.Ragdoll, character: CS.Barotrauma.Character, limbParams: CS.Barotrauma.RagdollParams.LimbParams): CS.Barotrauma.Limb
CS.Barotrauma.Limb = {}

---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param damage number
---@param bleedingDamage number
---@param burnDamage number
---@param playSound boolean
---@return CS.Barotrauma.AttackResult
---@overload fun(simPosition: CS.Microsoft.Xna.Framework.Vector2, afflictions: (fun(): CS.Barotrauma.Affliction), playSound: boolean, damageMultiplier?: number, penetration?: number, attacker: CS.Barotrauma.Character): CS.Barotrauma.AttackResult
function CS.Barotrauma.Limb.AddDamage(simPosition, damage, bleedingDamage, burnDamage, playSound) end

---@param actionType CS.Barotrauma.ActionType
---@param deltaTime number
function CS.Barotrauma.Limb.ApplyStatusEffects(actionType, deltaTime) end

function CS.Barotrauma.Limb.Blink() end

---@param damageTarget CS.Barotrauma.IDamageable
---@param targetLimb CS.Barotrauma.Limb
---@return nil
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Limb.ExecuteAttack(damageTarget, targetLimb) end

function CS.Barotrauma.Limb.Flip() end

---@protected
---@param armorSector CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.Limb.GetArmorSectorSize(armorSector) end

---@param ignoreSeverance? boolean
---@return fun(): CS.Barotrauma.LimbJoint
function CS.Barotrauma.Limb.GetConnectedJoints(ignoreSeverance) end

---@return fun(): CS.Barotrauma.Limb
function CS.Barotrauma.Limb.GetConnectedLimbs() end

---@param duration? number
---@param ignoreCollisions? boolean
function CS.Barotrauma.Limb.HideAndDisable(duration, ignoreCollisions) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Limb.InitProjSpecific(element) end

function CS.Barotrauma.Limb.LoadParams() end

function CS.Barotrauma.Limb.MirrorPullJoint() end

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param force number
---@param pullFromCenter? boolean
function CS.Barotrauma.Limb.MoveToPos(pos, force, pullFromCenter) end

function CS.Barotrauma.Limb.ReEnable() end

function CS.Barotrauma.Limb.RefreshConnectedJoints() end

function CS.Barotrauma.Limb.Release() end

function CS.Barotrauma.Limb.Remove() end

---@private
function CS.Barotrauma.Limb.RemoveProjSpecific() end

---@param armorSector CS.Microsoft.Xna.Framework.Vector2
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Limb.SectorHit(armorSector, simPosition) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Limb.SetLagCompensatedBodyPositions(client) end

function CS.Barotrauma.Limb.SkipSeveredFadeOutTimer() end

--- Attach the limb to a target with WeldJoints. Uses sim units.
---@private
---@param target CS.FarseerPhysics.Dynamics.Body
---@param from CS.Microsoft.Xna.Framework.Vector2
---@param to CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Limb.StickTo(target, from, to) end

---@return string
function CS.Barotrauma.Limb.ToString() end

---@param deltaTime number
function CS.Barotrauma.Limb.Update(deltaTime) end

--- Returns true if the attack successfully hit something. If the distance is not given, it will be calculated.
---@param deltaTime number
---@param attackSimPos CS.Microsoft.Xna.Framework.Vector2
---@param damageTarget CS.Barotrauma.IDamageable
---@param distance? number
---@param targetLimb CS.Barotrauma.Limb
---@return boolean
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Limb.UpdateAttack(deltaTime, attackSimPos, damageTarget, distance, targetLimb) end

---@param deltaTime number
---@param referenceRotation number
function CS.Barotrauma.Limb.UpdateBlink(deltaTime, referenceRotation) end

---@private
---@param deltaTime number
function CS.Barotrauma.Limb.UpdateProjSpecific(deltaTime) end

---@class CS.Barotrauma.LimbJoint
---@field BodyA CS.FarseerPhysics.Dynamics.Body
---@field BodyB CS.FarseerPhysics.Dynamics.Body
--- Is this limb generally of a type that can be severed? Will always return true for such limbs, even if the particular limb might already be severed, or other conditions prevent severing.
---@field CanBeSevered boolean
---@field Enabled boolean
---@field IsSevered boolean
---@field Joint CS.FarseerPhysics.Dynamics.Joints.Joint
---@field JointAngle number
---@field LimitEnabled boolean
---@field LocalAnchorA CS.Microsoft.Xna.Framework.Vector2
---@field LocalAnchorB CS.Microsoft.Xna.Framework.Vector2
---@field LowerLimit number
---@field Scale number
---@field UpperLimit number
---@field WorldAnchorA CS.Microsoft.Xna.Framework.Vector2
---@field WorldAnchorB CS.Microsoft.Xna.Framework.Vector2
--- Equivalent to Dir, used to keep track of whether the joint has been flipped or not.
---@field Dir number
---@field LimbA CS.Barotrauma.Limb
---@field LimbB CS.Barotrauma.Limb
---@field Params CS.Barotrauma.RagdollParams.JointParams
---@field private isSevered boolean
---@field ragdoll CS.Barotrauma.Ragdoll
---@field revoluteJoint CS.FarseerPhysics.Dynamics.Joints.RevoluteJoint
---@field weldJoint CS.FarseerPhysics.Dynamics.Joints.WeldJoint
---@overload fun(limbA: CS.Barotrauma.Limb, limbB: CS.Barotrauma.Limb, jointParams: CS.Barotrauma.RagdollParams.JointParams, ragdoll: CS.Barotrauma.Ragdoll): CS.Barotrauma.LimbJoint
---@overload fun(limbA: CS.Barotrauma.Limb, limbB: CS.Barotrauma.Limb, anchor1: CS.Microsoft.Xna.Framework.Vector2, anchor2: CS.Microsoft.Xna.Framework.Vector2, weld?: boolean): CS.Barotrauma.LimbJoint
CS.Barotrauma.LimbJoint = {}

function CS.Barotrauma.LimbJoint.Flip() end

function CS.Barotrauma.LimbJoint.LoadParams() end

---@enum CS.Barotrauma.LimbType
CS.Barotrauma.LimbType = {
    None = 0,
    LeftHand = 1,
    RightHand = 2,
    LeftArm = 3,
    RightArm = 4,
    LeftForearm = 5,
    RightForearm = 6,
    LeftLeg = 7,
    RightLeg = 8,
    LeftFoot = 9,
    RightFoot = 10,
    Head = 11,
    Torso = 12,
    Tail = 13,
    Legs = 14,
    RightThigh = 15,
    LeftThigh = 16,
    Waist = 17,
    Jaw = 18,
}

---@class CS.Barotrauma.LinkedSubmarine: CS.Barotrauma.MapEntity
---@field CargoCapacity integer
---@field Linkable boolean
---@field LoadSub boolean
---@field OriginalLinkedToID integer
---@field Sub CS.Barotrauma.Submarine
---@field private filePath string
---@field private loadSub boolean
---@field private originalLinkedPort CS.Barotrauma.Items.Components.DockingPort
---@field private originalLinkedToID integer
---@field private originalMyPortID integer
---@field private positionRelativeToMainSub CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private purchasedLostShuttles boolean
---@field private saveElement CS.System.Xml.Linq.XElement
---@field private sub CS.Barotrauma.Submarine
---@field private wallVertices CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(submarine: CS.Barotrauma.Submarine, id?: integer): CS.Barotrauma.LinkedSubmarine
CS.Barotrauma.LinkedSubmarine = {}

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.LinkedSubmarine.Clone() end

---@param mainSub CS.Barotrauma.Submarine
---@param linkedSub CS.Barotrauma.Submarine
---@return CS.Barotrauma.LinkedSubmarine
---@overload fun(mainSub: CS.Barotrauma.Submarine, filePath: string, position: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.LinkedSubmarine
---@overload fun(mainSub: CS.Barotrauma.Submarine, element: CS.System.Xml.Linq.XElement, position: CS.Microsoft.Xna.Framework.Vector2, id?: integer): CS.Barotrauma.LinkedSubmarine
function CS.Barotrauma.LinkedSubmarine.CreateDummy(mainSub, linkedSub) end

---@private
---@param rootElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.LinkedSubmarine.GenerateWallVertices(rootElement) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.LinkedSubmarine.IsMouseOn(position) end

function CS.Barotrauma.LinkedSubmarine.LinkDummyToMainSubmarine() end

---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.LinkedSubmarine
function CS.Barotrauma.LinkedSubmarine.Load(element, submarine, idRemap) end

function CS.Barotrauma.LinkedSubmarine.OnMapLoaded() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.LinkedSubmarine.Save(parentElement) end

function CS.Barotrauma.LinkedSubmarine.SetPositionRelativeToMainSub() end

---@class CS.Barotrauma.LinkedSubmarinePrefab: CS.Barotrauma.MapEntityPrefab
---@field Aliases fun(): string
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field Category CS.Barotrauma.MapEntityCategory
---@field Name CS.Barotrauma.LocalizedString
---@field OriginalName string
---@field Sprite CS.Barotrauma.Sprite
---@field Tags fun(): CS.Barotrauma.Identifier
---@field subInfo CS.Barotrauma.SubmarineInfo
---@field private allowedLinks fun(): CS.Barotrauma.Identifier
---@overload fun(subInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.LinkedSubmarinePrefab
CS.Barotrauma.LinkedSubmarinePrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.LinkedSubmarinePrefab.CreateInstance(rect) end

function CS.Barotrauma.LinkedSubmarinePrefab.Dispose() end

---@param target CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.LinkedSubmarinePrefab.IsLinkedAllowed(target) end

---@class CS.Barotrauma.ListDictionary<TKey, TValue>
---@field Count integer
---@field Keys fun(): TKey
---@field Values fun(): TValue
---@field private keyToIndex table<TKey, integer>
---@field private list fun(): TValue
---@field [TKey] TValue
---@operator len: integer
---@overload fun(list: (fun(): TValue), len: integer, keyFunc: (fun(arg: integer): TKey)): fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>
CS.Barotrauma.ListDictionary = {}

---@class CS.Barotrauma.LocalizedString
---@field Language CS.Barotrauma.LanguageIdentifier
---@field Length integer
---@field Loaded boolean
--- Did the text fail to load in the selected language, but we ended up using the text in the default language (English) instead?
---@field UsingDefaultLanguageAsFallback boolean
---@field Value string
---@field protected cachedValue string
---@field private languageVersion integer
---@field EmptyString CS.Barotrauma.RawLString
---@operator add(CS.Barotrauma.LocalizedString): CS.Barotrauma.LocalizedString
---@operator add(any): CS.Barotrauma.LocalizedString
---@operator len: integer
CS.Barotrauma.LocalizedString = {}

---@protected
---@param strs fun(): CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.LocalizedString.CombinedUsingDefaultLanguageAsFallback(strs) end

---@param obj any
---@return integer
function CS.Barotrauma.LocalizedString.CompareTo(obj) end

---@param subStr string
---@param comparison? CS.System.StringComparison
---@return boolean
---@overload fun(chr: string, comparison?: CS.System.StringComparison): boolean
function CS.Barotrauma.LocalizedString.Contains(subStr, comparison) end

---@param obj any
---@return boolean
---@overload fun(other: CS.Barotrauma.LocalizedString, comparison?: CS.System.StringComparison): boolean
---@overload fun(other: string, comparison?: CS.System.StringComparison): boolean
function CS.Barotrauma.LocalizedString.Equals(obj) end

--- Use this text instead if the original text cannot be found.
---@param fallback CS.Barotrauma.LocalizedString
---@param useDefaultLanguageIfFound? boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.Fallback(fallback, useDefaultLanguageIfFound) end

---@return integer
function CS.Barotrauma.LocalizedString.GetHashCode() end

---@param separator string
---@param ... CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
---@overload fun(separator: string, subStrs: (fun(): CS.Barotrauma.LocalizedString)): CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.Join(separator, ...) end

---@param separator string
---@param ... CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.JoinIfNotNullOrEmpty(separator, ...) end

---@protected
---@return boolean
---@overload fun(str: CS.Barotrauma.LocalizedString): boolean
function CS.Barotrauma.LocalizedString.MustRetrieveValue() end

---@param find CS.Barotrauma.Identifier
---@param replace CS.Barotrauma.LocalizedString
---@param stringComparison? CS.System.StringComparison
---@return CS.Barotrauma.LocalizedString
---@overload fun(find: string, replace: CS.Barotrauma.LocalizedString, stringComparison?: CS.System.StringComparison): CS.Barotrauma.LocalizedString
---@overload fun(find: CS.Barotrauma.LocalizedString, replace: CS.Barotrauma.LocalizedString, stringComparison?: CS.System.StringComparison): CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.Replace(find, replace, stringComparison) end

function CS.Barotrauma.LocalizedString.RetrieveValue() end

---@param ... string
---@return fun(): CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.Split(...) end

---@param other CS.Barotrauma.LocalizedString
---@param comparison? CS.System.StringComparison
---@return boolean
---@overload fun(other: string, comparison?: CS.System.StringComparison): boolean
function CS.Barotrauma.LocalizedString.StartsWith(other, comparison) end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.ToLower() end

---@return string
function CS.Barotrauma.LocalizedString.ToString() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.ToUpper() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.TrimEnd() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.TrimStart() end

---@protected
function CS.Barotrauma.LocalizedString.UpdateLanguage() end

---@enum CS.Barotrauma.LocalizedString.LoadedSuccessfully
CS.Barotrauma.LocalizedString.LoadedSuccessfully = {
    Unknown = 0,
    No = 1,
    Yes = 2,
}

---@class CS.Barotrauma.Location
--- Missions that are available and visible in menus (ShowInMenus)
---@field AvailableAndVisibleMissions fun(): CS.Barotrauma.Mission
---@field AvailableMissions fun(): CS.Barotrauma.Mission
--- The base population in the outpost (disregarding killed ones). Normally always the same as InitialPopulation, but can be modified externally (by e.g. mods) to affect the population of the outpost.
---@field BasePopulation integer
---@field Biome CS.Barotrauma.Biome
---@field private DailySpecialPriceModifier number
---@field DailySpecialsCount integer
--- "Discovered" means the location is visible on the map (not hidden by the fog of war). Not the same thing as Visited
---@field Discovered boolean
---@field DisplayName CS.Barotrauma.LocalizedString
---@field Faction CS.Barotrauma.Faction
--- The number of NPCs initially spawning in the outpost (disregarding killed ones). Not known until the outpost has been generated at least once, until that the value is -1.
---@field InitialPopulation integer
--- Is the population below the threshold at which killed NPCs will no longer be replaced and the outpost starts a countdown to becoming abandoned?
---@field IsBelowInsufficientPopulationThreshold boolean
--- Is the faction that controls this location hostile to the player?
---@field IsFactionHostile boolean
---@field KilledCharacters fun(): CS.Barotrauma.Location.KilledCharacter
---@field LevelData CS.Barotrauma.LevelData
---@field LocationIndex integer
--- Is some mission blocking this location from changing its type, or have location type changes been forcibly disabled on the location?
---@field LocationTypeChangesBlocked boolean
---@field MapIndex integer
---@field MapPosition CS.Microsoft.Xna.Framework.Vector2
---@field MechanicalPriceMultiplier number
---@field NameFormatIndex integer
---@field NameIdentifier CS.Barotrauma.Identifier
--- The faction that originally owned the location. In a standard case, set after generating the map.
---@field OriginalFaction CS.Barotrauma.Faction
---@field OriginalType CS.Barotrauma.LocationType
---@field PendingLocationTypeChange CS.System.ValueTuple<CS.Barotrauma.LocationTypeChange, integer, CS.Barotrauma.MissionPrefab> | nil
--- Current population of the outpost, taking killed characters into account. -1 if unknown (if the location has not been visited yet and InitialPopulation not determined).
---@field Population integer
--- Population in the outpost relative to the initial population. A value between 0 and 1.
---@field PopulationPercentage number
---@field PortraitId integer
--- The faction that previously owned the location.
---@field PreviousFaction CS.Barotrauma.Faction
---@field PriceMultiplier number
---@field Reputation CS.Barotrauma.Reputation
---@field private RequestGoodBuyPriceModifier number
---@field private RequestGoodSellPriceModifier number
---@field RequestedGoodsCount integer
---@field SecondaryFaction CS.Barotrauma.Faction
---@field SelectedMissions fun(): CS.Barotrauma.Mission
---@field private StoreBuyPriceModifier number
---@field StoreIdentifiers fun(): CS.Barotrauma.Identifier
---@field StoreInitialBalance integer
---@field StoreMaxReputationModifier number
---@field private StoreMinReputationModifier number
---@field private StorePriceModifierRange integer
---@field private StoreSellPriceModifier number
---@field Stores table<CS.Barotrauma.Identifier, CS.Barotrauma.Location.StoreInfo>
---@field TakenItems fun(): CS.Barotrauma.Location.TakenItem
---@field TurnsInRadiation integer
---@field Type CS.Barotrauma.LocationType
--- Has the location been visited by the player?
---@field Visited boolean
---@field Connections CS.Barotrauma.LocationConnection[]
---@field DisallowLocationTypeChanges boolean
---@field HireManager CS.Barotrauma.HireManager
---@field IsGateBetweenBiomes boolean
---@field LastTypeChangeMessage string
--- When set, this delegate is used to load the outpost instead of generating it procedurally.
---@field LoadOutpost fun(generationParams: CS.Barotrauma.OutpostGenerationParams, locationType: CS.Barotrauma.LocationType, location: CS.Barotrauma.Location, onlyEntrance?: boolean, allowInvalidOutpost?: boolean): CS.Barotrauma.Submarine
---@field LocationTypeChangeCooldown integer
--- Not used by the vanilla game. Can be used by code mods to change the color of the location icon on the campaign map.
---@field OverrideIconColor CS.Microsoft.Xna.Framework.Color | nil
---@field ProximityTimer table<CS.Barotrauma.LocationTypeChange.Modifier, integer>
---@field TimeSinceLastTypeChange integer
--- How many times the location has been visited?
---@field TimesVisited integer
--- How many "world steps" (CampaignMode) have passed since this location was last visited?
---@field WorldStepsSinceVisited integer
---@field private addInitialMissionsForType CS.Barotrauma.LocationType
---@field private availableMissions CS.Barotrauma.Mission[]
---@field private killedCharacters fun(): CS.Barotrauma.Location.KilledCharacter
---@field private killedCharactersResetThisRound boolean
--- How much the stores have left of the items they only sell a limited lifetime total of (see LifetimeAvailable). Kept outside the stores to persist the lifetime stock over the stores reloading and regenerating. Key => store identifier, value => amount left per item.
---@field private lifetimeStockLeft table<CS.Barotrauma.Identifier, table<CS.Barotrauma.Identifier, integer>>
---@field private loadedMissions CS.Barotrauma.Location.LoadedMission[]
---@field private mechanicalpriceMultiplier number
---@field private nameFormatIndex integer
---@field private nameIdentifier CS.Barotrauma.Identifier
---@field private priceMultiplier number
--- For backwards compatibility: a non-localizable name from the old text files.
---@field private rawName string
--- Should the stores be recreated when the round ends? Set to true if the location type changed during a round.
---@field private recreateStoresAfterRound boolean
---@field private selectedMissions CS.Barotrauma.Mission[]
--- Stores added after a mid-round location type change are already built for the new type, so the deferred recreation at the end of the round shouldn't reroll their stock, specials or prices.
---@field private storesAddedAfterTypeChange fun(): CS.Barotrauma.Location.StoreInfo
---@field private takenItems CS.Barotrauma.Location.TakenItem[]
--- How many "world steps" (CampaignMode) must pass for the stores to be reset in the location? Mainly an optimization
---@field ClearStoresDelay integer
---@field private HealMaxDiscountPercentage number
---@field MaxNameLength integer
---@field private MechanicalMaxDiscountPercentage number
--- How many map progress steps it takes before the daily specials and requested goods should be updated.
---@field SpecialsUpdateInterval integer
---@overload fun(campaign: CS.Barotrauma.CampaignMode, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Location
---@overload fun(mapPosition: CS.Microsoft.Xna.Framework.Vector2, zone: (integer | nil), biomeId: (CS.Barotrauma.Identifier | nil), rand: CS.System.Random, requireOutpost?: boolean, forceLocationType: CS.Barotrauma.LocationType, existingLocations: (fun(): CS.Barotrauma.Location)): CS.Barotrauma.Location
CS.Barotrauma.Location = {}

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.Location.AddMission(mission) end

---@param identifier CS.Barotrauma.Identifier
function CS.Barotrauma.Location.AddNewStore(identifier) end

---@param store CS.Barotrauma.Location.StoreInfo
function CS.Barotrauma.Location.AddOrReplaceStore(store) end

---@param items table<CS.Barotrauma.Identifier, CS.Barotrauma.SoldItem[]>
function CS.Barotrauma.Location.AddStock(items) end

---@param type CS.Barotrauma.LocationType
---@param rand CS.System.Random
---@param existingLocations fun(): CS.Barotrauma.Location
function CS.Barotrauma.Location.AssignRandomName(type, rand, existingLocations) end

---@private
---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@return boolean
function CS.Barotrauma.Location.CanHaveCampaignInteraction(interactionType) end

---@return boolean
function CS.Barotrauma.Location.CanHaveSubsForSale() end

---@param campaign CS.Barotrauma.CampaignMode
---@param newType CS.Barotrauma.LocationType
---@param createStores? boolean
---@param unlockInitialMissions? boolean
---@param createNetworkEvent? boolean
function CS.Barotrauma.Location.ChangeType(campaign, newType, createStores, unlockInitialMissions, createNetworkEvent) end

--- Removes all unlocked missions from the location
function CS.Barotrauma.Location.ClearMissions() end

--- Removes all information about stores from the location (can be used to avoid storing unnecessary store info about locations that haven't been visited in a long time). The stores are automatically recreated when the player enters the location.
function CS.Barotrauma.Location.ClearStores() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param zone integer | nil
---@param biomeId CS.Barotrauma.Identifier | nil
---@param rand CS.System.Random
---@param requireOutpost boolean
---@param forceLocationType CS.Barotrauma.LocationType
---@param existingLocations fun(): CS.Barotrauma.Location
---@return CS.Barotrauma.Location
function CS.Barotrauma.Location.CreateRandom(position, zone, biomeId, rand, requireOutpost, forceLocationType, existingLocations) end

--- Create stores and stocks for the location. If the location already has stores, the method will not do anything unless the "force" argument is true. />
---@param force? boolean
function CS.Barotrauma.Location.CreateStores(force) end

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.Location.DeselectMission(mission) end

---@param hireableCharacters fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.Location.ForceHireableCharacters(hireableCharacters) end

--- Forces the name to a localized string fetched using the identifier.
---@param nameId CS.Barotrauma.Identifier
function CS.Barotrauma.Location.ForceName(nameId) end

--- "Forcibly" unlocks a mission, ignoring any restrictions that would normally prevent it from being unlocked (e.g. duplicate missions, other missions in the level, etc.)
---@param missionPrefab CS.Barotrauma.MissionPrefab
---@return CS.Barotrauma.Mission
---@overload fun(missionPrefab: CS.Barotrauma.MissionPrefab, connection: CS.Barotrauma.LocationConnection): CS.Barotrauma.Mission
function CS.Barotrauma.Location.ForceUnlockMission(missionPrefab) end

---@param cost integer
---@return integer
function CS.Barotrauma.Location.GetAdjustedHealCost(cost) end

---@param cost integer
---@return integer
function CS.Barotrauma.Location.GetAdjustedMechanicalCost(cost) end

---@param mission CS.Barotrauma.Mission
---@return integer
function CS.Barotrauma.Location.GetAvailableMissionIndex(mission) end

---@param destination CS.Barotrauma.Location
---@return CS.Barotrauma.LocationConnection
function CS.Barotrauma.Location.GetConnection(destination) end

---@return integer
function CS.Barotrauma.Location.GetExtraSpecialSalesCount() end

---@return fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.Location.GetHireableCharacters() end

--- How much of the item the store can still sell before running out of it for good.
---@private
---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemIdentifier CS.Barotrauma.Identifier
---@param priceInfo CS.Barotrauma.PriceInfo
---@return integer
function CS.Barotrauma.Location.GetLifetimeStockLeft(storeIdentifier, itemIdentifier, priceInfo) end

---@return CS.Barotrauma.LocationType
---@overload fun(): CS.Barotrauma.LocationType, CS.Barotrauma.Identifier
function CS.Barotrauma.Location.GetLocationTypeToDisplay() end

--- Returns missions originating from this location that take place in the specified connection.
---@param connection CS.Barotrauma.LocationConnection
---@return fun(): CS.Barotrauma.Mission
function CS.Barotrauma.Location.GetMissionsInConnection(connection) end

---@param locationTypeIdentifier CS.Barotrauma.Identifier
---@param nameFormatIndex integer
---@param nameId CS.Barotrauma.Identifier
---@return CS.Barotrauma.LocalizedString
---@overload fun(type: CS.Barotrauma.LocationType, nameFormatIndex: integer, nameId: CS.Barotrauma.Identifier): CS.Barotrauma.LocalizedString
function CS.Barotrauma.Location.GetName(locationTypeIdentifier, nameFormatIndex, nameId) end

---@return integer[]
function CS.Barotrauma.Location.GetSelectedMissionIndices() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Location.StoreInfo
function CS.Barotrauma.Location.GetStore(identifier) end

--- Is there already a mission of the same type available, preventing another one from being unlocked? Always false if the prefab allows multiple missions of the same type in the same level.
---@private
---@param missionPrefab CS.Barotrauma.MissionPrefab
---@param missionLocations CS.Barotrauma.Location[]
---@return boolean
function CS.Barotrauma.Location.HasDuplicateMission(missionPrefab, missionLocations) end

---@return boolean
function CS.Barotrauma.Location.HasHireableCharacters() end

---@return boolean
function CS.Barotrauma.Location.HasOutpost() end

---@param submarineClass? CS.Barotrauma.SubmarineClass
---@return integer
function CS.Barotrauma.Location.HighestSubmarineTierAvailable(submarineClass) end

---@private
---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemIdentifier CS.Barotrauma.Identifier
---@param amount integer
---@param priceInfo CS.Barotrauma.PriceInfo
---@return integer
function CS.Barotrauma.Location.IncreaseLifetimeStockLeft(storeIdentifier, itemIdentifier, amount, priceInfo) end

---@param map CS.Barotrauma.Map
function CS.Barotrauma.Location.InstantiateLoadedMissions(map) end

---@private
---@param prefab CS.Barotrauma.MissionPrefab
---@return CS.Barotrauma.Mission
---@overload fun(prefab: CS.Barotrauma.MissionPrefab): CS.Barotrauma.Mission, CS.Barotrauma.LocationConnection
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, connection: CS.Barotrauma.LocationConnection): CS.Barotrauma.Mission
function CS.Barotrauma.Location.InstantiateMission(prefab) end

---@return boolean
function CS.Barotrauma.Location.IsCriticallyRadiated() end

---@return boolean
function CS.Barotrauma.Location.IsRadiated() end

---@param info CS.Barotrauma.SubmarineInfo
---@return boolean
function CS.Barotrauma.Location.IsSubmarineAvailable(info) end

--- Load the values of properties that can change mid-campaign and need to be updated when a client receives a new campaign save from the server
---@param element CS.System.Xml.Linq.XElement
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Location.LoadChangingProperties(element, campaign) end

---@param locationElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.LoadLocationTypeChange(locationElement) end

---@param locationElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.LoadMissions(locationElement) end

---@private
---@param savedStoreElement CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Location.StoreInfo
function CS.Barotrauma.Location.LoadStore(savedStoreElement) end

---@param locationElement CS.System.Xml.Linq.XElement
---@param createMissingStores? boolean
function CS.Barotrauma.Location.LoadStores(locationElement, createMissingStores) end

---@private
function CS.Barotrauma.Location.NotifyStoresChanged() end

--- Recreates the stores if the location type changed during the round, called when the round has ended.
function CS.Barotrauma.Location.RecreateStoresIfTypeChangedDuringRound() end

---@private
---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemIdentifier CS.Barotrauma.Identifier
---@param amount integer
---@param priceInfo CS.Barotrauma.PriceInfo
function CS.Barotrauma.Location.ReduceLifetimeStockLeft(storeIdentifier, itemIdentifier, amount, priceInfo) end

---@param characters fun(): CS.Barotrauma.Character
function CS.Barotrauma.Location.RegisterKilledCharacters(characters) end

---@param items fun(): CS.Barotrauma.Item
function CS.Barotrauma.Location.RegisterTakenItems(items) end

function CS.Barotrauma.Location.Remove() end

---@param character CS.Barotrauma.CharacterInfo
function CS.Barotrauma.Location.RemoveHireableCharacter(character) end

function CS.Barotrauma.Location.RemoveProjSpecific() end

---@param items table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
function CS.Barotrauma.Location.RemoveStock(items) end

function CS.Barotrauma.Location.RemoveTakenItems() end

---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Location.Reset(campaign) end

--- Discards the current hireable characters so they get regenerated on next access
function CS.Barotrauma.Location.ResetHireableCharacters() end

--- Clears the list of killed characters, making the population go back to BasePopulation.
function CS.Barotrauma.Location.ResetKilledCharacters() end

--- Sanitizes the name: limiting the length to MaxNameLength and removing disallowed symbols.
---@param newName string
---@return string
function CS.Barotrauma.Location.SanitizeName(newName) end

---@param map CS.Barotrauma.Map
---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.Save(map, parentElement) end

---@param locationElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.SaveStores(locationElement) end

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.Location.SelectMission(mission) end

---@param missions fun(): CS.Barotrauma.Mission
function CS.Barotrauma.Location.SetAvailableMissions(missions) end

---@private
---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemIdentifier CS.Barotrauma.Identifier
---@param amountLeft integer
function CS.Barotrauma.Location.SetLifetimeStockLeft(storeIdentifier, itemIdentifier, amountLeft) end

---@param missionIndices fun(): integer
function CS.Barotrauma.Location.SetSelectedMissionIndices(missionIndices) end

---@return string
function CS.Barotrauma.Location.ToString() end

---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Location.TryAssignFactionBasedOnLocationType(campaign) end

--- Forces the name to an unlocalized string.
---@param rawName string
---@return boolean
function CS.Barotrauma.Location.TryForceRawName(rawName) end

--- Attempts to remove existing missions in the level if the new mission requires it or if there are missions of the same type that aren't allowed to take place in the same level.
---@private
---@param mission CS.Barotrauma.Mission
---@return nil
---@return boolean
function CS.Barotrauma.Location.TryRemovingExistingMissionsIfNeeded(mission) end

--- Collect faction candidates from plugins and perform weighted selection. A plugin will always override both primary and secondary faction, even if the latter might be empty, to avoid weird lore-incompatible mixes.
---@private
---@param campaign CS.Barotrauma.CampaignMode
---@return CS.Barotrauma.OutpostFactionCandidate | nil
function CS.Barotrauma.Location.TrySelectFactionIncludingPlugins(campaign) end

---@param randSync? CS.Barotrauma.Rand.RandSync
function CS.Barotrauma.Location.UnlockInitialMissions(randSync) end

---@param missionPrefab CS.Barotrauma.MissionPrefab
---@return CS.Barotrauma.Mission
---@overload fun(missionPrefab: CS.Barotrauma.MissionPrefab, connection: CS.Barotrauma.LocationConnection): CS.Barotrauma.Mission
function CS.Barotrauma.Location.UnlockMission(missionPrefab) end

---@param identifier CS.Barotrauma.Identifier
---@param forceConnection CS.Barotrauma.LocationConnection
---@param invokingContentPackage CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.Mission
function CS.Barotrauma.Location.UnlockMissionByIdentifier(identifier, forceConnection, invokingContentPackage) end

---@param tag CS.Barotrauma.Identifier
---@param random CS.System.Random
---@param forceConnection CS.Barotrauma.LocationConnection
---@param invokingContentPackage CS.Barotrauma.ContentPackage
---@param overrideLevelDifficulty number | nil
---@return CS.Barotrauma.Mission
function CS.Barotrauma.Location.UnlockMissionByTag(tag, random, forceConnection, invokingContentPackage, overrideLevelDifficulty) end

---@param killedCharactersToUnregister fun(): CS.Barotrauma.Location.KilledCharacter
function CS.Barotrauma.Location.UnregisterKilledCharacters(killedCharactersToUnregister) end

function CS.Barotrauma.Location.UpdateSpecials() end

---@private
function CS.Barotrauma.Location.UpdateStoreIdentifiers() end

---@param createStoresIfNotCreated? boolean
function CS.Barotrauma.Location.UpdateStores(createStoresIfNotCreated) end

---@class CS.Barotrauma.Location.KilledCharacter
---@field Identifier integer
---@field WorldStepsSinceKilled integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Location.KilledCharacter
---@overload fun(identifier: integer, worldStepsSinceKilled?: integer): CS.Barotrauma.Location.KilledCharacter
CS.Barotrauma.Location.KilledCharacter = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Location.KilledCharacter.Equals(obj) end

---@return integer
function CS.Barotrauma.Location.KilledCharacter.GetHashCode() end

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.KilledCharacter.Save(parentElement) end
