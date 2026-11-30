---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@deprecated
---@class CS.Barotrauma.ACsMod
---@field IsDisposed boolean
---@field LoadedMods CS.Barotrauma.ACsMod[]
---@field private MOD_STORE string
---@field private mods CS.Barotrauma.ACsMod[]
CS.Barotrauma.ACsMod = {}

function CS.Barotrauma.ACsMod.Dispose() end

function CS.Barotrauma.ACsMod.Initialize() end

function CS.Barotrauma.ACsMod.OnLoadCompleted() end

function CS.Barotrauma.ACsMod.PreInitPatching() end

function CS.Barotrauma.ACsMod.Stop() end

---@deprecated
---@generic T
---@param generic0 userdata
---@return string
function CS.Barotrauma.ACsMod.GetStoreFolder(generic0) end

---@enum CS.Barotrauma.AIBehaviorAfterAttack
CS.Barotrauma.AIBehaviorAfterAttack = {
    FallBack = 0,
    FallBackUntilCanAttack = 1,
    PursueIfCanAttack = 2,
    Pursue = 3,
    Eat = 4,
    FollowThrough = 5,
    FollowThroughWithoutObstacleAvoidance = 6,
    FollowThroughUntilCanAttack = 7,
    IdleUntilCanAttack = 8,
    Reverse = 9,
    ReverseUntilCanAttack = 10,
    Wait = 11,
    WaitUntilCanAttack = 12,
}

---@class CS.Barotrauma.AICharacter: CS.Barotrauma.Character
---@field AIController CS.Barotrauma.AIController
---@field private aiController CS.Barotrauma.AIController
---@overload fun(prefab: CS.Barotrauma.CharacterPrefab, position: CS.Microsoft.Xna.Framework.Vector2, seed: string, characterInfo: CS.Barotrauma.CharacterInfo, id?: integer, isNetworkPlayer?: boolean, ragdoll: CS.Barotrauma.RagdollParams, spawnInitialItems?: boolean): CS.Barotrauma.AICharacter
CS.Barotrauma.AICharacter = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.AICharacter.DrawFront(spriteBatch, cam) end

---@param aiController CS.Barotrauma.AIController
function CS.Barotrauma.AICharacter.SetAI(aiController) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.AICharacter.Update(deltaTime, cam) end

---@class CS.Barotrauma.AIChatMessage
--- An arbitrary identifier that can be used to determine what kind of a message this is and prevent characters from saying the same kind of line too often.
---@field Identifier CS.Barotrauma.Identifier
---@field Message string
---@field MessageType CS.Barotrauma.Networking.ChatMessageType | nil
---@field SendDelay number
---@field SendTime number
---@overload fun(message: string, type: (CS.Barotrauma.Networking.ChatMessageType | nil), identifier: CS.Barotrauma.Identifier, delay?: number): CS.Barotrauma.AIChatMessage
CS.Barotrauma.AIChatMessage = {}

---@class CS.Barotrauma.AIController
---@field CanEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field CanFlip boolean
---@field EscapeTarget CS.Barotrauma.Gap
---@field IsCurrentPathFinished boolean
---@field IsCurrentPathNullOrUnreachable boolean
---@field IsCurrentPathUnreachable boolean
---@field IsMentallyUnstable boolean
---@field IsSteeringThroughGap boolean
---@field IsTryingToSteerThroughGap boolean
---@field SelectedAiTarget CS.Barotrauma.AITarget
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Steering CS.Microsoft.Xna.Framework.Vector2
---@field SteeringManager CS.Barotrauma.SteeringManager
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
--- Returns hulls that are visible to the character, including the current hull. Note that this is not an accurate visibility check, it only checks for open gaps between the adjacent and linked hulls.
---@field VisibleHulls fun(): CS.Barotrauma.Hull
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
--- In sim units.
---@field AvoidLookAheadDistance number
---@field Character CS.Barotrauma.Character
--- In sim units.
---@field ColliderLength number
--- In sim units.
---@field ColliderWidth number
---@field Enabled boolean
--- In display units.
---@field MinGapSize number
---@field protected _lastAiTarget CS.Barotrauma.AITarget
---@field protected _previousAiTarget CS.Barotrauma.AITarget
---@field protected _selectedAiTarget CS.Barotrauma.AITarget
---@field protected allGapsSearched boolean
---@field private escapeTargetSeekInterval number
---@field private escapeTimer number
---@field private hullVisibilityTimer number
---@field protected steeringManager CS.Barotrauma.SteeringManager
---@field private unequippedItems fun(): CS.Barotrauma.Item
---@field protected unreachableGaps fun(): CS.Barotrauma.Gap
---@field private visibleHulls fun(): CS.Barotrauma.Hull
---@field private hullVisibilityInterval number
CS.Barotrauma.AIController = {}

---@param wall CS.Barotrauma.Structure
---@param sectionIndex integer
---@param requiredHoleCount integer
---@return boolean
function CS.Barotrauma.AIController.CanPassThroughHole(wall, sectionIndex, requiredHoleCount) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.AIController.DebugDraw(spriteBatch) end

---@param deltaTime number
---@return boolean
function CS.Barotrauma.AIController.Escape(deltaTime) end

---@param target CS.Barotrauma.ISpatialEntity
function CS.Barotrauma.AIController.FaceTarget(target) end

---@param itemIdentifiers fun(): CS.Barotrauma.Identifier
---@return boolean
---@overload fun(itemIdentifier: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.AIController.HasInfiniteItemSpawns(itemIdentifiers) end

---@param requireNonDirty? boolean
---@param requireUnfinished? boolean
---@param nodePredicate fun(arg: CS.Barotrauma.WayPoint): boolean
---@return boolean
function CS.Barotrauma.AIController.HasValidPath(requireNonDirty, requireUnfinished, nodePredicate) end

---@protected
---@param wall CS.Barotrauma.Structure
---@return boolean
function CS.Barotrauma.AIController.IsWallDisabled(wall) end

---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.AIController.OnAttacked(attacker, attackResult) end

---@param healer CS.Barotrauma.Character
---@param healAmount number
function CS.Barotrauma.AIController.OnHealed(healer, healAmount) end

---@protected
---@param from CS.Barotrauma.AIState
---@param to CS.Barotrauma.AIState
function CS.Barotrauma.AIController.OnStateChanged(from, to) end

---@protected
---@param previousTarget CS.Barotrauma.AITarget
---@param newTarget CS.Barotrauma.AITarget
function CS.Barotrauma.AIController.OnTargetChanged(previousTarget, newTarget) end

function CS.Barotrauma.AIController.ReequipUnequipped() end

function CS.Barotrauma.AIController.Reset() end

---@protected
function CS.Barotrauma.AIController.ResetAITarget() end

function CS.Barotrauma.AIController.ResetEscape() end

---@param target CS.Barotrauma.AITarget
function CS.Barotrauma.AIController.SelectTarget(target) end

---@param wall CS.Barotrauma.Structure
---@param section CS.Barotrauma.WallSection
---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@return boolean
---@overload fun(gap: CS.Barotrauma.Gap, targetWorldPos: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, maxDistance?: number, attemptColliderReorientationWithTightGaps?: boolean): boolean
function CS.Barotrauma.AIController.SteerThroughGap(wall, section, targetWorldPos, deltaTime) end

---@param item CS.Barotrauma.Item
---@param targetInventory CS.Barotrauma.CharacterInventory
---@param equip boolean
---@param wear? boolean
---@param dropOtherIfCannotMove? boolean
---@param allowSwapping? boolean
---@param storeUnequipped? boolean
---@param targetTags fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.AIController.TakeItem(item, targetInventory, equip, wear, dropOtherIfCannotMove, allowSwapping, storeUnequipped, targetTags) end

---@param parentItem CS.Barotrauma.Item
---@param predicate fun(arg: CS.Barotrauma.Item): boolean
---@param avoidDroppingOutsideFriendlySubs? boolean
---@param allowDestroying? boolean
---@param unequipMax integer | nil
---@overload fun(character: CS.Barotrauma.Character, parentItem: CS.Barotrauma.Item, predicate: (fun(arg: CS.Barotrauma.Item): boolean), avoidDroppingOutsideFriendlySubs?: boolean, allowDestroying?: boolean, unequipMax: (integer | nil))
function CS.Barotrauma.AIController.UnequipContainedItems(parentItem, predicate, avoidDroppingOutsideFriendlySubs, allowDestroying, unequipMax) end

---@param parentItem CS.Barotrauma.Item
---@param avoidDroppingOutsideFriendlySubs? boolean
---@param allowDestroying? boolean
---@overload fun(character: CS.Barotrauma.Character, parentItem: CS.Barotrauma.Item, avoidDroppingOutsideFriendlySubs?: boolean, allowDestroying?: boolean)
function CS.Barotrauma.AIController.UnequipEmptyItems(parentItem, avoidDroppingOutsideFriendlySubs, allowDestroying) end

---@param deltaTime number
function CS.Barotrauma.AIController.Update(deltaTime) end

---@protected
---@param deltaTime number
---@param canAttackDoors boolean
---@return boolean
function CS.Barotrauma.AIController.UpdateEscape(deltaTime, canAttackDoors) end

--- Tries to get the character that this AI controlled character is currently attacking.
---@generic T
---@param generic0 userdata
---@return boolean
---@return T
function CS.Barotrauma.AIController.TryGetAttackTarget(generic0) end

---@class CS.Barotrauma.AIObjective
---@field Abandon boolean
---@field AbandonWhenCannotCompleteSubObjectives boolean
--- There's a separate property for diving suit and mask: KeepDivingGearOn.
---@field AllowAutomaticItemUnequipping boolean
---@field protected AllowInAnySub boolean
--- When true, the objective is allowed in the player subs (when in the same team) and on friendly outposts (regardless of the alignment). Note: ignored when AllowInAnySub is true.
---@field protected AllowInFriendlySubs boolean
--- Can a character have multiple instances of the same type of objective?
---@field AllowMultipleInstances boolean
---@field protected AllowOutsideSubmarine boolean
--- Should subobjectives be sorted according to their priority?
---@field AllowSubObjectiveSorting boolean
---@field BasePriority number
---@field CanBeCompleted boolean
--- Run the main objective with all subobjectives concurrently? If false, the main objective will continue only when all the subobjectives have been removed (done).
---@field protected ConcurrentObjectives boolean
---@field protected CumulatedDevotion number
---@field CurrentSubObjective CS.Barotrauma.AIObjective
---@field DebugTag string
---@field Devotion number
---@field ForceHighestPriority boolean
---@field ForceRun boolean
---@field ForceWalk boolean
--- Forces the character to walk when executing this objective, even if the priority is above RunPriority. Unlike ForceWalkTemporarily, this value is not automatically reset.
---@field ForceWalkPermanently boolean
--- For temporarily forcing walking. Will reset after each priority calculation, so it will need to be kept alive by something. The intention of this boolean to allow walking even when the priority is higher than AIObjectiveManager.RunPriority.
---@field ForceWalkTemporarily boolean
---@field protected HumanAIController CS.Barotrauma.HumanAIController
---@field Identifier CS.Barotrauma.Identifier
--- Should the order be ignored in outposts? Does not apply to outpost NPCs, they can always do objectives in outposts.
---@field IgnoreAtOutpost boolean
--- Should the order be ignored in outposts belonging to the character's own team (e.g. should the player crew be allowed to do the objective in a player outpost)
---@field IgnoreAtOwnOutpost boolean
---@field IgnoreUnsafeHulls boolean
--- Is the bot currently allowed to do this objective in the submarine they're in? If you're interested in whether a bot should e.g. target a thing in a specific submarine, rather than whether they should be attempting to do it at all, Submarine).
---@field IsAllowed boolean
---@field IsCompleted boolean
---@field KeepDivingGearOn boolean
---@field KeepDivingGearOnAlsoWhenInactive boolean
---@field protected MaxDevotion number
---@field ObjectiveIconColor CS.Microsoft.Xna.Framework.Color
---@field protected PathSteering CS.Barotrauma.IndoorsSteeringManager
---@field PrioritizeIfSubObjectivesActive boolean
--- Final priority value after all calculations. Do not modify this from outside the AIObjectives unless you're absolutely sure about what you're doing, as this value will be recalculated in GetPriority.
---@field Priority number
---@field PriorityModifier number
--- Does the character need to have both of their hands available (not severed or handcuffed) to do the objective? Ignored if the character has no hands to begin with (e.g. if its some kind of a maintenance bot or a creature with a very dexterous mouth).
---@field protected RequireBothHandsAvailable boolean
--- Does the character need to have both at least one hand available (not severed or handcuffed) to do the objective? Ignored if the character has no hands to begin with (e.g. if its some kind of a maintenance bot or a creature with a very dexterous mouth).
---@field protected RequireOneHandAvailable boolean
---@field protected SteeringManager CS.Barotrauma.SteeringManager
---@field SubObjectives fun(): CS.Barotrauma.AIObjective
--- Should the objective abandon when it's not allowed in the current context or should it just stay inactive with 0 priority? Abandoned automatic objectives are removed and recreated automatically (when new orders are assigned or after a cooldown period). Abandoned orders are removed, but the most recent order can be reissued by clicking the small order icon with the arrow in the crew manager panel.
---@field AbandonIfDisallowed boolean
--- Aborts the objective when this condition is true.
---@field AbortCondition fun(arg: CS.Barotrauma.AIObjective): boolean
--- Is ShipCommandManager allowed to replace this objective? I.e. are outpost or AI sub crews allowed to give this character some other objective, or should the character keep doing this objective even if the "global ship AI" thinks it would be important for the character to e.g. fix leaks now?
---@field AllowReplacementByShipCommandManager boolean
---@field Option CS.Barotrauma.Identifier
--- Which event action (if any) created this objective
---@field SourceEventAction CS.Barotrauma.EventAction
--- Which objective (if any) created this objective. When this is a subobjective, the parent objective is used by default.
---@field SourceObjective CS.Barotrauma.AIObjective
---@field private _abandon boolean
---@field private _cumulatedDevotion number
---@field private _forceHighestPriority boolean
---@field private all CS.Barotrauma.AIObjective[]
---@field character CS.Barotrauma.Character
---@field private hasBeenChecked boolean
---@field private isCompleted boolean
---@field objectiveManager CS.Barotrauma.AIObjectiveManager
---@field private resetPriorityTime number
---@field private resetPriorityTimer number
---@field protected subObjectives CS.Barotrauma.AIObjective[]
--- A single shot event. Automatically cleared after launching. Use OnAbandoned method for implementing (internal) persistent behavior.
---@field Abandoned CS.EventFacade<fun()>
--- A single shot event. Automatically cleared after launching. Use OnCompleted method for implementing (internal) persistent behavior.
---@field Completed CS.EventFacade<fun()>
--- A single shot event. Automatically cleared after launching. Use OnDeselected method for implementing (internal) persistent behavior.
---@field Deselected CS.EventFacade<fun()>
--- A single shot event. Automatically cleared after launching. Use OnSelected method for implementing (internal) persistent behavior.
---@field Selected CS.EventFacade<fun()>
CS.Barotrauma.AIObjective = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjective.Act(deltaTime) end

---@param objective CS.Barotrauma.AIObjective
---@param addFirst? boolean
---@param allowMultipleInstances? boolean
function CS.Barotrauma.AIObjective.AddSubObjective(objective, addFirst, allowMultipleInstances) end

--- Call this only when the priority needs to be recalculated. Use the cached Priority property when you don't need to recalculate.
---@return number
function CS.Barotrauma.AIObjective.CalculatePriority() end

---@protected
---@param item CS.Barotrauma.Item
---@param allowWearing boolean
---@return boolean
function CS.Barotrauma.AIObjective.CanEquip(item, allowWearing) end

---@protected
---@param character CS.Barotrauma.Character
---@param item CS.Barotrauma.Item
---@param allowWearing boolean
---@return boolean
function CS.Barotrauma.AIObjective.CanPutInInventory(character, item, allowWearing) end

--- Check whether the objective should be aborted (and abandon if it should), and return whether the objective is completed or not.
---@private
---@return boolean
function CS.Barotrauma.AIObjective.Check() end

--- Should return whether the objective is completed or not.
---@protected
---@return boolean
function CS.Barotrauma.AIObjective.CheckObjectiveState() end

---@private
---@return boolean
function CS.Barotrauma.AIObjective.CheckState() end

---@private
function CS.Barotrauma.AIObjective.CheckSubObjectives() end

---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjective.GetActiveObjective() end

--- Get a normalized value representing how close the target position is. The value is a rough estimation, where vertical movement is assumed to be more costly than horizontal.
---@protected
---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param factorAtMaxDistance number
---@param verticalDistanceMultiplier? number
---@param maxDistance? number
---@param factorAtMinDistance? number
---@return number
---@overload fun(selfPos: CS.Microsoft.Xna.Framework.Vector2, targetWorldPos: CS.Microsoft.Xna.Framework.Vector2, factorAtMaxDistance: number, verticalDistanceMultiplier?: number, maxDistance?: number, factorAtMinDistance?: number): number
function CS.Barotrauma.AIObjective.GetDistanceFactor(targetWorldPos, factorAtMaxDistance, verticalDistanceMultiplier, maxDistance, factorAtMinDistance) end

---@protected
---@return number
function CS.Barotrauma.AIObjective.GetPriority() end

---@return CS.Barotrauma.Sprite
---@overload fun(identifier: CS.Barotrauma.Identifier, option: CS.Barotrauma.Identifier, targetEntity: CS.Barotrauma.Entity): CS.Barotrauma.Sprite
function CS.Barotrauma.AIObjective.GetSprite() end

---@param includingSelf? boolean
---@return fun(): CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjective.GetSubObjectivesRecursive(includingSelf) end

---@protected
function CS.Barotrauma.AIObjective.HandleDisallowed() end

--- Is this objective valid in the specific submarine (e.g. should a bot fix leaks or repair things in a specific submarine)?
---@protected
---@param sub CS.Barotrauma.Submarine
---@return boolean
---@overload fun(sub: CS.Barotrauma.Submarine, character: CS.Barotrauma.Character, allowInAnySub: boolean, allowInFriendlySubs: boolean): boolean
function CS.Barotrauma.AIObjective.IsAllowedInSubmarine(sub) end

--- Returns true only when at a friendly outpost and when the order is set to be ignored there. Note that even if this returns false, the objective can be disallowed, because AllowInFriendlySubs is false.
---@return boolean
function CS.Barotrauma.AIObjective.IsIgnoredAtOutpost() end

---@protected
function CS.Barotrauma.AIObjective.OnAbandon() end

---@protected
function CS.Barotrauma.AIObjective.OnCompleted() end

function CS.Barotrauma.AIObjective.OnDeselected() end

function CS.Barotrauma.AIObjective.OnSelected() end

function CS.Barotrauma.AIObjective.Reset() end

function CS.Barotrauma.AIObjective.SortSubObjectives() end

--- Makes the character act according to the objective, or according to any subobjectives that need to be completed before this one
---@param deltaTime number
function CS.Barotrauma.AIObjective.TryComplete(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.AIObjective.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjective.UpdateDevotion(deltaTime) end

---@generic T
---@param generic0 userdata
---@param otherObjective T
---@return boolean
function CS.Barotrauma.AIObjective.IsDuplicate(generic0, otherObjective) end

---@generic T
---@param generic0 userdata
---@param objective T
---@return nil
---@return T
function CS.Barotrauma.AIObjective.RemoveSubObjective(generic0, objective) end

---@protected
---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param dictionary table<T1, T2>
---@param collection fun(): T1
function CS.Barotrauma.AIObjective.SyncRemovedObjectives(generic0, generic1, dictionary, collection) end

---@protected
---@generic T
---@param generic0 userdata
---@param objective T
---@param constructor fun(): T
---@param onCompleted fun()
---@param onAbandon fun()
---@return boolean
---@return T
function CS.Barotrauma.AIObjective.TryAddSubObjective(generic0, objective, constructor, onCompleted, onAbandon) end

---@class CS.Barotrauma.AIObjectiveChargeBatteries: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Items.Components.PowerContainer>
---@field AllowAutomaticItemUnequipping boolean
---@field Identifier CS.Barotrauma.Identifier
---@field protected RequireOneHandAvailable boolean
---@field protected RequireReports boolean
---@field private batteryList fun(): CS.Barotrauma.Items.Components.PowerContainer
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, option: CS.Barotrauma.Identifier, priorityModifier: number): CS.Barotrauma.AIObjectiveChargeBatteries
CS.Barotrauma.AIObjectiveChargeBatteries = {}

---@protected
---@return fun(): CS.Barotrauma.Items.Components.PowerContainer
function CS.Barotrauma.AIObjectiveChargeBatteries.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveChargeBatteries.GetTargetPriority() end

---@private
---@param battery CS.Barotrauma.Items.Components.PowerContainer
---@return boolean
function CS.Barotrauma.AIObjectiveChargeBatteries.IsReady(battery) end

---@protected
---@param battery CS.Barotrauma.Items.Components.PowerContainer
---@return boolean
function CS.Barotrauma.AIObjectiveChargeBatteries.IsValidTarget(battery) end

---@protected
---@param battery CS.Barotrauma.Items.Components.PowerContainer
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveChargeBatteries.ObjectiveConstructor(battery) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Items.Components.PowerContainer
function CS.Barotrauma.AIObjectiveChargeBatteries.OnObjectiveCompleted(objective, target) end

---@class CS.Barotrauma.AIObjectiveCheckStolenItems: CS.Barotrauma.AIObjective
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field Identifier CS.Barotrauma.Identifier
---@field protected RequireBothHandsAvailable boolean
---@field FindStolenItemsProbability number
---@field Target CS.Barotrauma.Character
---@field private currentState CS.Barotrauma.AIObjectiveCheckStolenItems.State
---@field private currentWarnDelay number
---@field private goToObjective CS.Barotrauma.AIObjectiveGoTo
---@field private inspectTimer number
---@field private stolenItems CS.Barotrauma.Item[]
---@field private warnTimer number
---@field private CriminalWarnDelay number
---@field private InspectTime number
---@field private NormalWarnDelay number
---@overload fun(character: CS.Barotrauma.Character, target: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveCheckStolenItems
CS.Barotrauma.AIObjectiveCheckStolenItems = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCheckStolenItems.Act(deltaTime) end

---@private
---@param abortWhenItemsDropped boolean
---@param allowHoldFire boolean
function CS.Barotrauma.AIObjectiveCheckStolenItems.Arrest(abortWhenItemsDropped, allowHoldFire) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveCheckStolenItems.CheckObjectiveState() end

function CS.Barotrauma.AIObjectiveCheckStolenItems.ForceComplete() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveCheckStolenItems.GetPriority() end

---@private
function CS.Barotrauma.AIObjectiveCheckStolenItems.InitTimers() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCheckStolenItems.Inspect(deltaTime) end

--- Checks for illegitimate item, ignoring handcuffs equipped on the owner.
---@param owner CS.Barotrauma.Character
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AIObjectiveCheckStolenItems.IsItemIllegitimate(owner, item) end

function CS.Barotrauma.AIObjectiveCheckStolenItems.OnDeselected() end

function CS.Barotrauma.AIObjectiveCheckStolenItems.Reset() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCheckStolenItems.Warn(deltaTime) end

---@enum CS.Barotrauma.AIObjectiveCheckStolenItems.State
CS.Barotrauma.AIObjectiveCheckStolenItems.State = {
    GotoTarget = 0,
    Inspect = 1,
    Warn = 2,
    Done = 3,
}

---@class CS.Barotrauma.AIObjectiveCleanupItem: CS.Barotrauma.AIObjective
---@field AllowAutomaticItemUnequipping boolean
---@field AllowMultipleInstances boolean
--- Allows moveItemObjective to be interrupted if this objective gets abandoned (e.g. due to the item no longer being eligible for cleanup)
---@field protected ConcurrentObjectives boolean
---@field Identifier CS.Barotrauma.Identifier
---@field IsPriority boolean
---@field KeepDivingGearOn boolean
---@field protected RequireBothHandsAvailable boolean
--- Optional preferred container where the bot will try to put the item if possible.
---@field PreferredContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private ignoredContainers CS.Barotrauma.Item[]
---@field item CS.Barotrauma.Item
---@field private itemIndex integer
---@field private moveItemObjective CS.Barotrauma.AIObjectiveMoveItem
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveCleanupItem
CS.Barotrauma.AIObjectiveCleanupItem = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCleanupItem.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveCleanupItem.CheckObjectiveState() end

function CS.Barotrauma.AIObjectiveCleanupItem.DropTarget() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveCleanupItem.GetPriority() end

function CS.Barotrauma.AIObjectiveCleanupItem.Reset() end

---@generic T
---@param generic0 userdata
---@param otherObjective T
---@return boolean
function CS.Barotrauma.AIObjectiveCleanupItem.IsDuplicate(generic0, otherObjective) end

---@class CS.Barotrauma.AIObjectiveCleanupItems: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Item>
---@field AllowAutomaticItemUnequipping boolean
---@field protected ForceOrderPriority boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field protected MaxTargets integer
---@field protected RequireReports boolean
---@field prioritizedItems CS.Barotrauma.Item[]
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, prioritizedItem: CS.Barotrauma.Item, priorityModifier?: number): CS.Barotrauma.AIObjectiveCleanupItems
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, prioritizedItems: (fun(): CS.Barotrauma.Item), priorityModifier?: number): CS.Barotrauma.AIObjectiveCleanupItems
CS.Barotrauma.AIObjectiveCleanupItems = {}

---@protected
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveCleanupItems.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveCleanupItems.GetTargetPriority() end

---@param item CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.AIObjectiveCleanupItems.IsItemInsideValidSubmarine(item, character) end

---@param container CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.AIObjectiveCleanupItems.IsValidContainer(container, character) end

---@protected
---@param target CS.Barotrauma.Item
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character, checkInventory: boolean, allowUnloading?: boolean, requireValidContainer?: boolean, ignoreItemsMarkedForDeconstruction?: boolean): boolean
function CS.Barotrauma.AIObjectiveCleanupItems.IsValidTarget(target) end

---@protected
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveCleanupItems.ObjectiveConstructor(item) end

function CS.Barotrauma.AIObjectiveCleanupItems.OnDeselected() end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveCleanupItems.OnObjectiveCompleted(objective, target) end

---@class CS.Barotrauma.AIObjectiveCombat: CS.Barotrauma.AIObjective
---@field private AimAccuracy number
---@field private AimSpeed number
---@field private AllowCoolDown boolean
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field ArrestHoldFireTime number
---@field private BlockedDistance number
---@field protected ConcurrentObjectives boolean
---@field DebugTag string
---@field Enemy CS.Barotrauma.Character
---@field Identifier CS.Barotrauma.Identifier
---@field IgnoreUnsafeHulls boolean
---@field private IsEnemyDisabled boolean
---@field private IsOffensiveOrArrest boolean
---@field KeepDivingGearOn boolean
---@field Mode CS.Barotrauma.AIObjectiveCombat.CombatMode
---@field private ShouldUnequipWeapon boolean
---@field private TargetEliminated boolean
---@field Weapon CS.Barotrauma.Item
---@field private WeaponComponent CS.Barotrauma.Items.Components.ItemComponent
---@field AllowHoldFire boolean
---@field BlockedPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field SpeakWarnings boolean
---@field private _blockedDistance number
---@field private _weapon CS.Barotrauma.Item
---@field private _weaponComponent CS.Barotrauma.Items.Components.ItemComponent
---@field private aimTimer number
---@field private allowCooldown boolean
---@field private allowCrouching boolean
---@field private arrestingRegistered boolean
---@field private canSeeTarget boolean
---@field private checkWeaponsTimer number
---@field private coolDownTimer number
---@field private crouchingTimer number
---@field private distanceTimer number
---@field private findHullTimer number
---@field private findSafety CS.Barotrauma.AIObjectiveFindSafety
---@field private firstWarningTriggered boolean
---@field private followTargetObjective CS.Barotrauma.AIObjectiveGoTo
--- A good ranged weapon the character has (may not be currently equipped)
---@field private goodRangedWeapon CS.Barotrauma.Items.Components.ItemComponent
---@field private hasAimed boolean
--- Duration for holding the aim key after using a weapon (if the weapon wants the aim key to be held)
---@field private holdAimDelay number
--- Don't start using a weapon if this condition is true
---@field holdFireCondition fun(): boolean
---@field private holdFireTimer number
---@field private ignoreWeaponTimer number
---@field private ignoredWeapons fun(): CS.Barotrauma.Items.Components.ItemComponent
---@field private initialMode CS.Barotrauma.AIObjectiveCombat.CombatMode
---@field private isAimBlocked boolean
---@field private isLethalWeapon boolean
---@field private isMoving boolean
---@field private lastWarningTriggered boolean
---@field private pathBackTimer number
---@field private reloadTimer number
---@field private retreatObjective CS.Barotrauma.AIObjectiveGoTo
---@field private retreatTarget CS.Barotrauma.Hull
---@field private seekAmmunitionObjective CS.Barotrauma.AIObjectiveContainItem
---@field private seekWeaponObjective CS.Barotrauma.AIObjectiveGetItem
---@field private spreadTimer number
---@field private sqrDistance number
---@field private standUpTimer number
---@field private visibilityCheckTimer number
---@field private weapons fun(): CS.Barotrauma.Items.Components.ItemComponent
---@field private ArrestTargetDistance number
---@field private CheckWeaponsInterval number
---@field private CloseDistance number
---@field private DefaultCoolDown number
---@field private DistanceCheckInterval number
---@field private FloorHeightApproximate number
---@field private GoodWeaponPriority number
---@field private IgnoredWeaponsClearTime number
---@field private MaxDistance number
---@field private MeleeDistance number
---@field private PathBackCheckTime number
---@field private StandUpCooldown number
---@field private TooCloseToShoot number
---@field private VisibilityCheckInterval number
---@field private findHullInterval number
---@overload fun(character: CS.Barotrauma.Character, enemy: CS.Barotrauma.Character, mode: CS.Barotrauma.AIObjectiveCombat.CombatMode, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number, coolDown?: number): CS.Barotrauma.AIObjectiveCombat
CS.Barotrauma.AIObjectiveCombat = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCombat.Act(deltaTime) end

---@private
---@param weapon CS.Barotrauma.Items.Components.ItemComponent
---@param attack CS.Barotrauma.Attack
---@return number
function CS.Barotrauma.AIObjectiveCombat.ApproximateStunDamage(weapon, attack) end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCombat.Attack(deltaTime) end

---@private
---@param weapon CS.Barotrauma.Items.Components.ItemComponent
---@return boolean
function CS.Barotrauma.AIObjectiveCombat.CanMeleeStunnerStun(weapon) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveCombat.CheckObjectiveState() end

---@private
function CS.Barotrauma.AIObjectiveCombat.ClearInputs() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCombat.Engage(deltaTime) end

---@private
---@return boolean
function CS.Barotrauma.AIObjectiveCombat.Equip() end

---@private
---@return CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.AIObjectiveCombat.FindWeapon() end

---@private
---@return fun(): CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.AIObjectiveCombat.FindWeaponsFromInventory() end

---@private
---@param textIdentifier CS.Barotrauma.Identifier
---@param delay number
---@param minDurationBetweenSimilar number
function CS.Barotrauma.AIObjectiveCombat.FriendlyGuardSpeak(textIdentifier, delay, minDurationBetweenSimilar) end

---@private
---@param weapon CS.Barotrauma.Items.Components.ItemComponent
---@return CS.Barotrauma.Attack
function CS.Barotrauma.AIObjectiveCombat.GetAttackDefinition(weapon) end

---@param weapon CS.Barotrauma.Items.Components.ItemComponent
---@return number
function CS.Barotrauma.AIObjectiveCombat.GetLethalDamage(weapon) end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveCombat.GetPriority() end

---@private
---@param weaponComponent CS.Barotrauma.Items.Components.ItemComponent
---@return number
function CS.Barotrauma.AIObjectiveCombat.GetReloadTime(weaponComponent) end

---@private
---@param weaponList fun(): CS.Barotrauma.Items.Components.ItemComponent
---@return CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.AIObjectiveCombat.GetWeapon(weaponList) end

---@private
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.AIObjectiveCombat.GetWeaponComponent(item) end

--- Normal range of combat priority is 0-100, but the value is not clamped.
---@private
---@param weapon CS.Barotrauma.Items.Components.ItemComponent
---@param prioritizeMelee boolean
---@param canSeekAmmo boolean
---@return number
---@return number
function CS.Barotrauma.AIObjectiveCombat.GetWeaponPriority(weapon, prioritizeMelee, canSeekAmmo) end

---@private
---@param item CS.Barotrauma.Item
---@param weaponList fun(): CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.AIObjectiveCombat.GetWeapons(item, weaponList) end

--- This is just an approximation that attempts to take different rooms and floors into account. It can be equal to a simple distance check, but when the target is nearby, we only use the horizontal axis. It's used for checking whether the enemy is close in certain situations, not for checking the distance to the enemy in general.
---@private
---@param margin number
---@return boolean
function CS.Barotrauma.AIObjectiveCombat.IsEnemyClose(margin) end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCombat.Move(deltaTime) end

---@protected
function CS.Barotrauma.AIObjectiveCombat.OnAbandon() end

---@private
function CS.Barotrauma.AIObjectiveCombat.OnArrestTargetReached() end

---@protected
function CS.Barotrauma.AIObjectiveCombat.OnCompleted() end

function CS.Barotrauma.AIObjectiveCombat.OnDeselected() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCombat.OperateWeapon(deltaTime) end

---@private
---@param textIdentifier CS.Barotrauma.Identifier
---@param delay number
---@param minDurationBetweenSimilar number
function CS.Barotrauma.AIObjectiveCombat.PlayerCrewSpeak(textIdentifier, delay, minDurationBetweenSimilar) end

--- Reloads the ammunition found in the inventory. If seekAmmo is true, tries to get find the ammo elsewhere.
---@private
---@param seekAmmo boolean
---@return boolean
function CS.Barotrauma.AIObjectiveCombat.Reload(seekAmmo) end

---@private
function CS.Barotrauma.AIObjectiveCombat.RemoveFollowTarget() end

function CS.Barotrauma.AIObjectiveCombat.Reset() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCombat.Retreat(deltaTime) end

---@private
---@param ammunitionIdentifiers fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.AIObjectiveCombat.SeekAmmunition(ammunitionIdentifiers) end

---@private
---@param newTimer number
function CS.Barotrauma.AIObjectiveCombat.SetAimTimer(newTimer) end

---@private
---@param weaponComponent CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.AIObjectiveCombat.SetReloadTime(weaponComponent) end

---@private
---@param textIdentifier CS.Barotrauma.Identifier
---@param delay number
---@param minDurationBetweenSimilar number
function CS.Barotrauma.AIObjectiveCombat.Speak(textIdentifier, delay, minDurationBetweenSimilar) end

--- Speak that we don't have weapons. But only outside of friendly subs (not that relevant there, reduces spam).
---@private
function CS.Barotrauma.AIObjectiveCombat.SpeakNoWeapons() end

---@private
---@return boolean
function CS.Barotrauma.AIObjectiveCombat.TryArm() end

---@private
function CS.Barotrauma.AIObjectiveCombat.UnequipWeapon() end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveCombat.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveCombat.UseWeapon(deltaTime) end

---@enum CS.Barotrauma.AIObjectiveCombat.CombatMode
CS.Barotrauma.AIObjectiveCombat.CombatMode = {
    Defensive = 0,
    Offensive = 1,
    Arrest = 2,
    Retreat = 3,
    None = 4,
}

---@class CS.Barotrauma.AIObjectiveContainItem: CS.Barotrauma.AIObjective
---@field AllowDangerousPressure boolean
---@field AllowStealing boolean
---@field AllowToFindDivingGear boolean
---@field ConditionLevel number
---@field Equip boolean
---@field Identifier CS.Barotrauma.Identifier
---@field ItemCount integer
---@field ItemToContain CS.Barotrauma.Item
---@field MoveWholeStack boolean
---@field RemoveEmpty boolean
---@field RemoveExisting boolean
---@field RemoveExistingPredicate fun(arg: CS.Barotrauma.Item): boolean
--- Only remove existing items when the contain target can't be put in the inventory
---@field RemoveExistingWhenNecessary boolean
---@field RemoveMax integer | nil
---@field protected RequireOneHandAvailable boolean
--- Should the items removed from the container be put in a suitable container instead of leaving them on the floor?
---@field StoreRemovedItems boolean
---@field GetItemFetchPriority fun(arg: CS.Barotrauma.Item): number
---@field TargetSlot integer | nil
---@field private _itemCount integer
---@field checkInventory boolean
---@field private containedItems fun(): CS.Barotrauma.Item
---@field container CS.Barotrauma.Items.Components.ItemContainer
---@field private getItemObjective CS.Barotrauma.AIObjectiveGetItem
---@field private goToObjective CS.Barotrauma.AIObjectiveGoTo
---@field ignoredContainerIdentifiers fun(): CS.Barotrauma.Identifier
---@field private item CS.Barotrauma.Item
---@field itemIdentifiers fun(): CS.Barotrauma.Identifier
---@field private spawnItemIfNotFound boolean
---@field ItemToContainFound CS.EventFacade<fun(obj: CS.Barotrauma.Item)>
---@overload fun(character: CS.Barotrauma.Character, item: CS.Barotrauma.Item, container: CS.Barotrauma.Items.Components.ItemContainer, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveContainItem
---@overload fun(character: CS.Barotrauma.Character, itemIdentifier: CS.Barotrauma.Identifier, container: CS.Barotrauma.Items.Components.ItemContainer, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number, spawnItemIfNotFound?: boolean): CS.Barotrauma.AIObjectiveContainItem
---@overload fun(character: CS.Barotrauma.Character, itemIdentifiers: (fun(): CS.Barotrauma.Identifier), container: CS.Barotrauma.Items.Components.ItemContainer, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number, spawnItemIfNotFound?: boolean): CS.Barotrauma.AIObjectiveContainItem
CS.Barotrauma.AIObjectiveContainItem = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveContainItem.Act(deltaTime) end

---@private
---@param item CS.Barotrauma.Item
---@param checkGetItemFetchPriority? boolean
---@return boolean
function CS.Barotrauma.AIObjectiveContainItem.CheckItem(item, checkGetItemFetchPriority) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveContainItem.CheckObjectiveState() end

---@private
---@return boolean
function CS.Barotrauma.AIObjectiveContainItem.CountItems() end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AIObjectiveContainItem.IsInTargetSlot(item) end

function CS.Barotrauma.AIObjectiveContainItem.Reset() end

---@class CS.Barotrauma.AIObjectiveDeconstructItem: CS.Barotrauma.AIObjective
---@field protected AllowInFriendlySubs boolean
---@field Identifier CS.Barotrauma.Identifier
---@field protected RequireOneHandAvailable boolean
---@field Item CS.Barotrauma.Item
---@field private deconstructor CS.Barotrauma.Items.Components.Deconstructor
---@field private gotoObjective CS.Barotrauma.AIObjectiveGoTo
---@field private moveItemObjective CS.Barotrauma.AIObjectiveMoveItem
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveDeconstructItem
CS.Barotrauma.AIObjectiveDeconstructItem = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveDeconstructItem.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveDeconstructItem.CheckObjectiveState() end

function CS.Barotrauma.AIObjectiveDeconstructItem.DropTarget() end

---@private
---@return CS.Barotrauma.Items.Components.Deconstructor
function CS.Barotrauma.AIObjectiveDeconstructItem.FindDeconstructor() end

function CS.Barotrauma.AIObjectiveDeconstructItem.Reset() end

---@private
function CS.Barotrauma.AIObjectiveDeconstructItem.StartDeconstruction() end

---@private
function CS.Barotrauma.AIObjectiveDeconstructItem.StartDeconstructor() end

---@class CS.Barotrauma.AIObjectiveDeconstructItems: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Item>
---@field protected AllowInFriendlySubs boolean
---@field Identifier CS.Barotrauma.Identifier
---@field protected IgnoreListClearInterval number
---@field protected MaxTargets integer
---@field protected RequireBothHandsAvailable boolean
---@field private checkedDeconstructorExists boolean
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveDeconstructItems
CS.Barotrauma.AIObjectiveDeconstructItems = {}

---@protected
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveDeconstructItems.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveDeconstructItems.GetTargetPriority() end

---@protected
---@param target CS.Barotrauma.Item
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character, checkInventory: boolean): boolean
function CS.Barotrauma.AIObjectiveDeconstructItems.IsValidTarget(target) end

---@protected
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveDeconstructItems.ObjectiveConstructor(item) end

function CS.Barotrauma.AIObjectiveDeconstructItems.OnDeselected() end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveDeconstructItems.OnObjectiveCompleted(objective, target) end

function CS.Barotrauma.AIObjectiveDeconstructItems.OnSelected() end

function CS.Barotrauma.AIObjectiveDeconstructItems.Reset() end

---@class CS.Barotrauma.AIObjectiveEscapeHandcuffs: CS.Barotrauma.AIObjective
---@field AllowAutomaticItemUnequipping boolean
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field CanBeCompleted boolean
---@field Identifier CS.Barotrauma.Identifier
---@field private escapeProgress integer
---@field private escapeTimer number
---@field private isBeingWatched boolean
---@field private shouldSwitchTeams boolean
---@field private updateTimer number
---@field private EscapeIntervalTimer number
---@field private EscapeTeamChangeIdentifier string
---@field private UpdateIntervalTimer number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, shouldSwitchTeams?: boolean, beginInstantly?: boolean, priorityModifier?: number): CS.Barotrauma.AIObjectiveEscapeHandcuffs
CS.Barotrauma.AIObjectiveEscapeHandcuffs = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveEscapeHandcuffs.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveEscapeHandcuffs.CheckObjectiveState() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveEscapeHandcuffs.GetPriority() end

function CS.Barotrauma.AIObjectiveEscapeHandcuffs.Reset() end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveEscapeHandcuffs.Update(deltaTime) end

--- Makes the character pathfind to a random waypoint outside the submarine, then return.
---@class CS.Barotrauma.AIObjectiveExploreOutside: CS.Barotrauma.AIObjective
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field private goToObjective CS.Barotrauma.AIObjectiveGoTo
--- The submarine (usually outpost) the character was in when exploration started.
---@field private homeSub CS.Barotrauma.Submarine
---@field private lastUnsafeToGoOutsideCheck number
---@field private returnObjective CS.Barotrauma.AIObjectiveReturn
---@field private state CS.Barotrauma.AIObjectiveExploreOutside.ExplorationState
---@field private targetAttempts integer
--- The timestamp when to turn around for a safe(r) dive. Set when the bot first gets outside during this exploration.
---@field private turnaroundTime number | nil
---@field private unsafeToGoOutside boolean
---@field private CheckSafeToGoOutsideInterval number
---@field private MaxTargetAttempts integer
---@field private MaxTargetDistance number
--- How long the bot may stay outside before turning back, whether it reached the target or not (the target is just for show anyway). This should be considered in conjunction with the workstation XML defining the minimum amount of oxygen the divers must have before diving.
---@field private MaxTimeOutsideBeforeTurnaround number
---@field private MinTargetDistance number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier: number, option: CS.Barotrauma.Identifier): CS.Barotrauma.AIObjectiveExploreOutside
CS.Barotrauma.AIObjectiveExploreOutside = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveExploreOutside.Act(deltaTime) end

---@private
function CS.Barotrauma.AIObjectiveExploreOutside.ActGoingOut() end

---@private
function CS.Barotrauma.AIObjectiveExploreOutside.ActReturningToAirlock() end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveExploreOutside.CheckObjectiveState() end

---@private
function CS.Barotrauma.AIObjectiveExploreOutside.CheckUnsafeToGoOutside() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveExploreOutside.GetPriority() end

function CS.Barotrauma.AIObjectiveExploreOutside.Reset() end

---@private
function CS.Barotrauma.AIObjectiveExploreOutside.StartExploration() end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveExploreOutside.Update(deltaTime) end

---@enum CS.Barotrauma.AIObjectiveExploreOutside.ExplorationState
CS.Barotrauma.AIObjectiveExploreOutside.ExplorationState = {
    Starting = 0,
    GoingOut = 1,
    ReturningToAirlock = 2,
}

---@class CS.Barotrauma.AIObjectiveExtinguishFire: CS.Barotrauma.AIObjective
---@field protected AllowInAnySub boolean
---@field protected ConcurrentObjectives boolean
---@field ForceRun boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field protected RequireBothHandsAvailable boolean
---@field private getExtinguisherObjective CS.Barotrauma.AIObjectiveGetItem
---@field private gotoObjective CS.Barotrauma.AIObjectiveGoTo
---@field private sinTime number
---@field private targetHull CS.Barotrauma.Hull
---@overload fun(character: CS.Barotrauma.Character, targetHull: CS.Barotrauma.Hull, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveExtinguishFire
CS.Barotrauma.AIObjectiveExtinguishFire = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveExtinguishFire.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveExtinguishFire.CheckObjectiveState() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveExtinguishFire.GetPriority() end

---@protected
function CS.Barotrauma.AIObjectiveExtinguishFire.OnAbandon() end

---@protected
function CS.Barotrauma.AIObjectiveExtinguishFire.OnCompleted() end

function CS.Barotrauma.AIObjectiveExtinguishFire.Reset() end

---@class CS.Barotrauma.AIObjectiveExtinguishFires: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Hull>
---@field protected AllowInAnySub boolean
---@field ForceRun boolean
---@field Identifier CS.Barotrauma.Identifier
---@field protected IgnoreListClearInterval number
---@field protected RequireBothHandsAvailable boolean
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveExtinguishFires
CS.Barotrauma.AIObjectiveExtinguishFires = {}

--- 0-1 based on the horizontal size of all of the fires in the hull.
---@param hull CS.Barotrauma.Hull
---@return number
function CS.Barotrauma.AIObjectiveExtinguishFires.GetFireSeverity(hull) end

---@protected
---@return fun(): CS.Barotrauma.Hull
function CS.Barotrauma.AIObjectiveExtinguishFires.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveExtinguishFires.GetTargetPriority() end

---@protected
---@param hull CS.Barotrauma.Hull
---@return boolean
---@overload fun(hull: CS.Barotrauma.Hull, character: CS.Barotrauma.Character): boolean
function CS.Barotrauma.AIObjectiveExtinguishFires.IsValidTarget(hull) end

---@protected
---@param target CS.Barotrauma.Hull
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveExtinguishFires.ObjectiveConstructor(target) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Hull
function CS.Barotrauma.AIObjectiveExtinguishFires.OnObjectiveCompleted(objective, target) end

---@class CS.Barotrauma.AIObjectiveFightIntruders: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Character>
---@field protected AllowInAnySub boolean
---@field Identifier CS.Barotrauma.Identifier
---@field protected IgnoreListClearInterval number
---@field IgnoreUnsafeHulls boolean
---@field TargetCharactersInOtherSubs boolean
---@field protected TargetUpdateTimeMultiplier number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveFightIntruders
CS.Barotrauma.AIObjectiveFightIntruders = {}

---@protected
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.AIObjectiveFightIntruders.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveFightIntruders.GetTargetPriority() end

---@protected
---@param target CS.Barotrauma.Character
---@return boolean
---@overload fun(target: CS.Barotrauma.Character, character: CS.Barotrauma.Character, targetCharactersInOtherSubs: boolean): boolean
function CS.Barotrauma.AIObjectiveFightIntruders.IsValidTarget(target) end

---@protected
---@param target CS.Barotrauma.Character
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveFightIntruders.ObjectiveConstructor(target) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Character
function CS.Barotrauma.AIObjectiveFightIntruders.OnObjectiveCompleted(objective, target) end

---@class CS.Barotrauma.AIObjectiveFindDivingGear: CS.Barotrauma.AIObjective
---@field DebugTag string
---@field ForceRun boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field protected RequireOneHandAvailable boolean
---@field private gearTag CS.Barotrauma.Identifier
---@field private getDivingGear CS.Barotrauma.AIObjectiveGetItem
---@field private getOxygen CS.Barotrauma.AIObjectiveContainItem
---@field private oxygenSourceSlotIndex integer | nil
---@field private targetItem CS.Barotrauma.Item
---@field private MinOxygen number
---@overload fun(character: CS.Barotrauma.Character, needsDivingSuit: boolean, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveFindDivingGear
CS.Barotrauma.AIObjectiveFindDivingGear = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveFindDivingGear.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveFindDivingGear.CheckObjectiveState() end

---@param character CS.Barotrauma.Character
---@return number
function CS.Barotrauma.AIObjectiveFindDivingGear.GetMinOxygen(character) end

---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AIObjectiveFindDivingGear.IsSuitableContainedOxygenSource(item) end

---@param item CS.Barotrauma.Item
---@param tag CS.Barotrauma.Identifier
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.AIObjectiveFindDivingGear.IsSuitablePressureProtection(item, tag, character) end

function CS.Barotrauma.AIObjectiveFindDivingGear.Reset() end

---@private
---@param item CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveFindDivingGear.TrySetTargetItem(item) end

---@class CS.Barotrauma.AIObjectiveFindSafety: CS.Barotrauma.AIObjective
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field CanBeCompleted boolean
---@field protected ConcurrentObjectives boolean
---@field ForceRun boolean
---@field Identifier CS.Barotrauma.Identifier
---@field IgnoreUnsafeHulls boolean
---@field KeepDivingGearOn boolean
---@field private bestHullIsAirlock boolean
---@field private bestHullValue number
---@field private cannotFindDivingGear boolean
---@field private cannotFindSafeHull boolean
---@field private currentHullSafety number
---@field private currentSafeHull CS.Barotrauma.Hull
---@field private divingGearObjective CS.Barotrauma.AIObjectiveFindDivingGear
---@field private findDivingGearAttempts integer
---@field private goToObjective CS.Barotrauma.AIObjectiveGoTo
---@field private hullSafeties table<CS.Barotrauma.Hull, number>
---@field private hullSearchIndex integer
---@field private hulls CS.Barotrauma.Hull[]
---@field private immuneToFire boolean
---@field private potentialBestHull CS.Barotrauma.Hull
---@field private previousSafeHull CS.Barotrauma.Hull
---@field private resetPriority boolean
---@field private retryCounter integer
---@field private retryResetTime number
---@field private retryTimer number
---@field private searchHullTimer number
--- When returning for safety, another friendly sub's airlock is used over the home one if it's this many times closer. Fine when it's clearly the safer choice, but entering eg. the player's sub shouldn't be done lightly.
---@field private OtherFriendlySubAirlockDistanceMultiplier number
---@field private PriorityDecrease number
---@field private PriorityIncrease number
---@field private SearchHullInterval number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveFindSafety
CS.Barotrauma.AIObjectiveFindSafety = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveFindSafety.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveFindSafety.CheckObjectiveState() end

---@param ignoredHulls fun(): CS.Barotrauma.Hull
---@param allowChangingSubmarine? boolean
---@return CS.Barotrauma.AIObjectiveFindSafety.HullSearchStatus
---@return CS.Barotrauma.Hull
function CS.Barotrauma.AIObjectiveFindSafety.FindBestHull(ignoredHulls, allowChangingSubmarine) end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveFindSafety.GetPriority() end

---@private
---@param targetHull CS.Barotrauma.Hull
---@param minOxygen? number
---@return boolean
function CS.Barotrauma.AIObjectiveFindSafety.NeedMoreDivingGear(targetHull, minOxygen) end

function CS.Barotrauma.AIObjectiveFindSafety.Reset() end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveFindSafety.Update(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveFindSafety.UpdateSimpleEscape(deltaTime) end

---@enum CS.Barotrauma.AIObjectiveFindSafety.HullSearchStatus
CS.Barotrauma.AIObjectiveFindSafety.HullSearchStatus = {
    Running = 0,
    Finished = 1,
}

---@class CS.Barotrauma.AIObjectiveFindThieves: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Character>
---@field Identifier CS.Barotrauma.Identifier
---@field protected IgnoreListClearInterval number
---@field IgnoreUnsafeHulls boolean
--- Chance of inspecting a valid target. The NPC won't try to inspect that target again for NormalInspectionInterval regardless if the target is inspected or not.
---@field InspectProbability number
---@field protected RequireBothHandsAvailable boolean
---@field protected RequireReports boolean
---@field protected TargetUpdateTimeMultiplier number
---@field private checkVisibleStolenItemsTimer number
--- How close the NPC must be to the target to the inspect them? You can use high values to make the NPC systematically go through targets no matter where they are, and low values to check targets they happen to come across.
---@field private inspectDistance number
---@field private overrideInspectProbability number | nil
---@field private CheckVisibleStolenItemsInterval number
--- Used when the target is tagged as a criminal (= suspective).
---@field private CriminalInspectDistance number
---@field private CriminalInspectProbability number
---@field private CriminalInspectionInterval number
---@field private DefaultInspectDistance number
--- How long the round must have ran before NPCs can start doing inspections (prevents "unfair" inspections you have no chance to react to if you happen to spawn right next to a security NPC with stolen items on you)
---@field private DelayOnRoundStart number
--- Used when something is stolen and when the guards decide to inspect everyone.
---@field private ExtendedInspectDistance number
---@field private NormalInspectionInterval number
--- When did some character last inspect whether some other character has stolen items on them?
---@field private lastInspectionTimes table<CS.Barotrauma.Character, number>
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveFindThieves
CS.Barotrauma.AIObjectiveFindThieves = {}

---@private
---@param target CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.AIObjectiveFindThieves.CheckTarget(target) end

function CS.Barotrauma.AIObjectiveFindThieves.CleanUpStaticReferences() end

---@protected
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.AIObjectiveFindThieves.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveFindThieves.GetTargetPriority() end

function CS.Barotrauma.AIObjectiveFindThieves.InspectEveryone() end

---@protected
---@param target CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.AIObjectiveFindThieves.IsValidTarget(target) end

--- Marks the targets as being inspected for stolen items (e.g. while arresting the character), meaning characters with this objective won't attempt to trigger an inspection in a while.
---@param target CS.Barotrauma.Character
function CS.Barotrauma.AIObjectiveFindThieves.MarkTargetAsInspected(target) end

---@protected
---@param target CS.Barotrauma.Character
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveFindThieves.ObjectiveConstructor(target) end

function CS.Barotrauma.AIObjectiveFindThieves.OnDeselected() end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Character
function CS.Barotrauma.AIObjectiveFindThieves.OnObjectiveCompleted(objective, target) end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveFindThieves.Update(deltaTime) end

---@class CS.Barotrauma.AIObjectiveFixLeak: CS.Barotrauma.AIObjective
---@field protected AllowInAnySub boolean
---@field protected AllowInFriendlySubs boolean
---@field ForceRun boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field Leak CS.Barotrauma.Gap
---@field protected RequireBothHandsAvailable boolean
---@field private getWeldingTool CS.Barotrauma.AIObjectiveGetItem
---@field private gotoObjective CS.Barotrauma.AIObjectiveGoTo
---@field isPriority boolean
---@field private operateObjective CS.Barotrauma.AIObjectiveOperateItem
---@field private refuelObjective CS.Barotrauma.AIObjectiveContainItem
---@overload fun(leak: CS.Barotrauma.Gap, character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number, isPriority?: boolean): CS.Barotrauma.AIObjectiveFixLeak
CS.Barotrauma.AIObjectiveFixLeak = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveFixLeak.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveFixLeak.CheckObjectiveState() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveFixLeak.GetPriority() end

function CS.Barotrauma.AIObjectiveFixLeak.Reset() end

---@class CS.Barotrauma.AIObjectiveFixLeaks: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Gap>
---@field protected AllowInFriendlySubs boolean
---@field ForceRun boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field private PrioritizedHull CS.Barotrauma.Hull
---@field protected RequireBothHandsAvailable boolean
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number, prioritizedHull: CS.Barotrauma.Hull): CS.Barotrauma.AIObjectiveFixLeaks
CS.Barotrauma.AIObjectiveFixLeaks = {}

---@param leak CS.Barotrauma.Gap
---@return number
function CS.Barotrauma.AIObjectiveFixLeaks.GetLeakSeverity(leak) end

---@protected
---@return fun(): CS.Barotrauma.Gap
function CS.Barotrauma.AIObjectiveFixLeaks.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveFixLeaks.GetTargetPriority() end

---@protected
---@param gap CS.Barotrauma.Gap
---@return boolean
---@overload fun(gap: CS.Barotrauma.Gap, character: CS.Barotrauma.Character, allowInAnySub?: boolean, allowInFriendlySubs?: boolean): boolean
function CS.Barotrauma.AIObjectiveFixLeaks.IsValidTarget(gap) end

---@protected
---@param gap CS.Barotrauma.Gap
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveFixLeaks.ObjectiveConstructor(gap) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Gap
function CS.Barotrauma.AIObjectiveFixLeaks.OnObjectiveCompleted(objective, target) end

--- Makes the bot take care of all plants on the sub/outpost, prioritizing the ones that need the most urgent care.
---@class CS.Barotrauma.AIObjectiveGardening: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Item>
---@field AllowMultipleInstances boolean
---@field Identifier CS.Barotrauma.Identifier
--- Periodically reset ignore list (to which planters may get added if the bot can't find a watering can or fertilizer)
---@field protected IgnoreListClearInterval number
---@field protected RequireBothHandsAvailable boolean
---@field protected RequireReports boolean
--- How low the plants' relative fertilizer amount needs to drop for bots to start fertilizing them
---@field FertilizePlantsThreshold number
--- How high the plants' relative fertilizer amount needs to be for the bot to stop fertilizing
---@field FertilizePlantsThresholdHigh number
---@field PlantSeedPriority number
--- How low the plants' relative water amount needs to drop for bots to start watering them
---@field WaterPlantsThreshold number
--- How high the plants' relative water amount needs to be for bots to stop watering them (using the same threshold for starting and stopping would mean the bot just goes and drops a tiny bit of water on the plant, and then a few seconds later it drops below the threshold again and needs more water)
---@field WaterPlantsThresholdHigh number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveGardening
CS.Barotrauma.AIObjectiveGardening = {}

--- Get the planter's fertilizer level relative to the minimum and maximum thresholds of what's growing in it.
---@param planter CS.Barotrauma.Items.Components.Planter
---@param growable CS.Barotrauma.Items.Components.Growable
---@return number
function CS.Barotrauma.AIObjectiveGardening.FertilizerLevel(planter, growable) end

---@param textIdentifier string
---@param growable CS.Barotrauma.Items.Components.Growable
---@return string
function CS.Barotrauma.AIObjectiveGardening.GetDialogWithPlantName(textIdentifier, growable) end

---@protected
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveGardening.GetList() end

---@protected
---@return number
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character): number
function CS.Barotrauma.AIObjectiveGardening.GetTargetPriority() end

---@protected
---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character): boolean
function CS.Barotrauma.AIObjectiveGardening.IsValidTarget(item) end

---@protected
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveGardening.ObjectiveConstructor(item) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveGardening.OnObjectiveCompleted(objective, target) end

---@param item CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@param humanAIController CS.Barotrauma.HumanAIController
---@return boolean
function CS.Barotrauma.AIObjectiveGardening.ViableForGardening(item, character, humanAIController) end

--- Get the planter's water level relative to the minimum and maximum thresholds of what's growing in it.
---@param planter CS.Barotrauma.Items.Components.Planter
---@param growable CS.Barotrauma.Items.Components.Growable
---@return number
function CS.Barotrauma.AIObjectiveGardening.WaterLevel(planter, growable) end

---@generic T
---@param generic0 userdata
---@param otherObjective T
---@return boolean
function CS.Barotrauma.AIObjectiveGardening.IsDuplicate(generic0, otherObjective) end

--- Makes the bot take care of the plants in a specific planter (watering, fertilizing, removing decayed plants).
---@class CS.Barotrauma.AIObjectiveGardeningSpecificPlant: CS.Barotrauma.AIObjective
---@field protected AllowInFriendlySubs boolean
---@field AllowMultipleInstances boolean
---@field DebugTag string
---@field Identifier CS.Barotrauma.Identifier
--- When true, the operate objective is never completed, unless it's abandoned.
---@field Repeat boolean
---@field private targetPlanter CS.Barotrauma.Items.Components.Planter
---@field private updateDelay number
---@field private UpdateInterval number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, targetPlanter: CS.Barotrauma.Items.Components.Planter, priorityModifier?: number): CS.Barotrauma.AIObjectiveGardeningSpecificPlant
CS.Barotrauma.AIObjectiveGardeningSpecificPlant = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveGardeningSpecificPlant.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveGardeningSpecificPlant.CheckObjectiveState() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveGardeningSpecificPlant.GetPriority() end

---@param item CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.AIObjectiveGardeningSpecificPlant.IsValidTarget(item, character) end

---@generic T
---@param generic0 userdata
---@param otherObjective T
---@return boolean
function CS.Barotrauma.AIObjectiveGardeningSpecificPlant.IsDuplicate(generic0, otherObjective) end

---@class CS.Barotrauma.AIObjectiveGetItem: CS.Barotrauma.AIObjective
---@field AllowDangerousPressure boolean
---@field AllowMultipleInstances boolean
--- Is the character allowed to take the item from somewhere else than their own sub (e.g. an outpost)
---@field AllowStealing boolean
---@field AllowToFindDivingGear boolean
--- Are variants of the specified item allowed
---@field AllowVariants boolean
---@field CannotFindDialogueCondition fun(): boolean
---@field CannotFindDialogueIdentifierOverride CS.Barotrauma.Identifier
---@field DebugTag string
---@field Equip boolean
---@field EquipSlotType CS.Barotrauma.InvSlotType | nil
--- Should the objective go through all items it can find, trying to choose the best one (i.e. the one that's easiest to reach and best for combat when EvaluateCombatPriority is true), or settle for the first suitable item it can find?
---@field EvaluateAllItems boolean
---@field EvaluateCombatPriority boolean
---@field Identifier CS.Barotrauma.Identifier
---@field ItemCount integer
---@field MustBeSpecificItem boolean
---@field RequireNonEmpty boolean
---@field protected RequireOneHandAvailable boolean
---@field SpeakIfFails boolean
---@field private StopWatch CS.System.Diagnostics.Stopwatch
--- Should the items the character has to unequip to equip the target item be equipped back later (ReequipUnequipped)? Should be disabled if the target item is meant to permanently replace them (e.g. a uniform).
---@field StoreUnequipped boolean
---@field TakeWholeStack boolean
---@field TargetCondition number
---@field TargetItem CS.Barotrauma.Item
---@field Wear boolean
--- ItemContainer the bot is trying to put the TargetItem into. Only set when the objective is a subobjective of a AIObjectiveContainItem.
---@field ContainTarget CS.Barotrauma.Items.Components.ItemContainer
---@field GetItemPriority fun(arg: CS.Barotrauma.Item): number
---@field IdentifiersOrTags fun(): CS.Barotrauma.Identifier
--- Is the goal of this objective to get diving gear (i.e. has it been created by AIObjectiveFindDivingGear)? If so, the objective won't attempt to create another objective if the path requires diving gear (wouldn't make sense to start looking for diving gear so the bot can get to a room they're trying to get diving gear from!)
---@field IsFindDivingGearSubObjective boolean
---@field ItemFilter fun(arg: CS.Barotrauma.Item): boolean
--- How often the both can say the line about failing to find the item(s)
---@field MinSpeakInterval number
---@field private _itemCount integer
--- How long it takes for the objective to be abandoned if no suitable item is found. Intended to be an optimization: if the bots are constantly trying to find some item (like a diving suit), it can easily lead to performance issues when e.g. AIObjectiveFindDivingGear constantly starts up new GetItem objectives.
---@field private abandonDelayIfItemNotFound number
---@field private checkInventory boolean
---@field private currItemPriority number
---@field private currentSearchIndex integer
---@field private goToObjective CS.Barotrauma.AIObjectiveGoTo
---@field ignoredContainerIdentifiers fun(): CS.Barotrauma.Identifier
---@field ignoredIdentifiersOrTags fun(): CS.Barotrauma.Identifier
---@field ignoredItems fun(): CS.Barotrauma.Item
---@field private isDoneSeeking boolean
---@field private itemCandidates CS.System.ValueTuple<CS.Barotrauma.Item, number>[]
---@field private itemList CS.Barotrauma.Item[]
--- Set if the objective failed because the character is missing the limbs (hands) required to equip the item
---@field private itemMissingLimbsToEquip CS.Barotrauma.Item
---@field private moveToTarget CS.Barotrauma.ISpatialEntity
---@field private originalTarget CS.Barotrauma.Item
---@field private spawnItemIfNotFound boolean
---@field private sw CS.System.Diagnostics.Stopwatch
---@field private targetItem CS.Barotrauma.Item
--- Tags of items that bots are allowed to take from outposts, when needed. For example when there's not enough oxygen in the room, or if they need to extinguish a fire. The guards won't react if these items are taken by the bots.
---@field AllowedItemsToTake CS.Barotrauma.Identifier[]
---@field DefaultReach number
---@field MaxReach number
---@overload fun(character: CS.Barotrauma.Character, targetItem: CS.Barotrauma.Item, objectiveManager: CS.Barotrauma.AIObjectiveManager, equip?: boolean, priorityModifier?: number): CS.Barotrauma.AIObjectiveGetItem
---@overload fun(character: CS.Barotrauma.Character, identifierOrTag: CS.Barotrauma.Identifier, objectiveManager: CS.Barotrauma.AIObjectiveManager, equip?: boolean, checkInventory?: boolean, priorityModifier?: number, spawnItemIfNotFound?: boolean): CS.Barotrauma.AIObjectiveGetItem
---@overload fun(character: CS.Barotrauma.Character, identifiersOrTags: (fun(): CS.Barotrauma.Identifier), objectiveManager: CS.Barotrauma.AIObjectiveManager, equip?: boolean, checkInventory?: boolean, priorityModifier?: number, spawnItemIfNotFound?: boolean): CS.Barotrauma.AIObjectiveGetItem
CS.Barotrauma.AIObjectiveGetItem = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveGetItem.Act(deltaTime) end

---@private
---@return boolean
function CS.Barotrauma.AIObjectiveGetItem.CheckInventory() end

---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AIObjectiveGetItem.CheckItem(item) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveGetItem.CheckObjectiveState() end

---@private
---@return boolean
function CS.Barotrauma.AIObjectiveGetItem.CountItems() end

---@param targetEntity CS.Barotrauma.ISpatialEntity
---@return fun(arg: CS.Barotrauma.PathNode): boolean
function CS.Barotrauma.AIObjectiveGetItem.CreateEndNodeFilter(targetEntity) end

--- Returns the "best" item to spawn when using spawnItemIfNotFound and there's multiple suitable items. Best in this context is the one that there's the most of available in stores on average.
---@private
---@return CS.Barotrauma.ItemPrefab
function CS.Barotrauma.AIObjectiveGetItem.FindItemToSpawn() end

---@private
function CS.Barotrauma.AIObjectiveGetItem.FindTargetItem() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveGetItem.HandlePotentialItems(deltaTime) end

--- Can the item only be equipped in hand slots the character can't use due to missing (severed) hands? Mirrors the severed hand checks in CharacterInventory.TryPutItem.
---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AIObjectiveGetItem.IsMissingLimbsToEquip(item) end

---@protected
function CS.Barotrauma.AIObjectiveGetItem.OnAbandon() end

---@param identifiersOrTags fun(): CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.AIObjectiveGetItem.ParseGearTags(identifiersOrTags) end

---@param identifiersOrTags fun(): CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.AIObjectiveGetItem.ParseIgnoredTags(identifiersOrTags) end

function CS.Barotrauma.AIObjectiveGetItem.Reset() end

--- Does not reset the ignored items list
---@private
function CS.Barotrauma.AIObjectiveGetItem.ResetInternal() end

---@private
function CS.Barotrauma.AIObjectiveGetItem.SpeakCannotFind() end

---@class CS.Barotrauma.AIObjectiveGetItems: CS.Barotrauma.AIObjective
---@field AllowMultipleInstances boolean
---@field AllowStealing boolean
---@field AllowVariants boolean
---@field CheckInventory boolean
---@field DebugTag string
---@field Equip boolean
--- Should the objective go through all items it can find, trying to choose the best one (i.e. the one that's easiest to reach and best for combat when EvaluateCombatPriority is true), or settle for the first suitable item it can find?
---@field EvaluateAllItems boolean
---@field EvaluateCombatPriority boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field RequireAllItems boolean
---@field RequireDivingSuitAdequate boolean
---@field RequireNonEmpty boolean
---@field protected RequireOneHandAvailable boolean
---@field TakeWholeStack boolean
---@field Wear boolean
--- T1 = item to check, T2 = tag we're trying to find a suitable item for
---@field ItemFilter fun(arg1: CS.Barotrauma.Item, arg2: CS.Barotrauma.Identifier): boolean
---@field achievedItems fun(): CS.Barotrauma.Item
---@field private gearTags CS.Barotrauma.Identifier[]
---@field private ignoredTags fun(): CS.Barotrauma.Identifier
---@field private subObjectivesCreated boolean
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, identifiersOrTags: (fun(): CS.Barotrauma.Identifier), priorityModifier?: number): CS.Barotrauma.AIObjectiveGetItems
CS.Barotrauma.AIObjectiveGetItems = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveGetItems.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveGetItems.CheckObjectiveState() end

function CS.Barotrauma.AIObjectiveGetItems.Reset() end

---@class CS.Barotrauma.AIObjectiveGoTo: CS.Barotrauma.AIObjective
---@field AllowGoingOutside boolean
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field AlwaysUseEuclideanDistance boolean
--- Display units
---@field CloseEnough number
---@field CloseEnoughMultiplier number
---@field DebugLogWhenFails boolean
---@field DebugTag string
---@field private DebugTargetName string
---@field DialogueIdentifier CS.Barotrauma.Identifier
--- Additional filter for the nodes the path is allowed to go through, applied on top of the existing node filter.
---@field ExtraNodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
--- If set, the character faces this entity instead of the target of the objective when it stops (see FaceTargetOnCompleted).
---@field FaceOverrideTarget CS.Barotrauma.Entity
---@field FaceTargetOnCompleted boolean
---@field Identifier CS.Barotrauma.Identifier
---@field IgnoreIfTargetDead boolean
---@field IsCloseEnough boolean
---@field private IsInsideTargetHullWithFinishedPath boolean
---@field KeepDivingGearOn boolean
---@field SpeakCannotReachCondition fun(): boolean
---@field SpeakIfFails boolean
---@field Target CS.Barotrauma.ISpatialEntity
---@field TargetGap CS.Barotrauma.Gap
---@field TargetName CS.Barotrauma.LocalizedString
--- If true, the distance to the destination is calculated from the character's AimSourcePos (= shoulder) instead of the collider's position
---@field UseDistanceRelativeToAimSourcePos boolean
---@field UsePathingOutside boolean
---@field private ExoSuitOutOfFuel CS.Barotrauma.Identifier
---@field private ExoSuitRefuel CS.Barotrauma.Identifier
---@field ExtraDistanceOutsideSub number
---@field ExtraDistanceWhileSwimming number
--- Is the goal of this objective to get diving gear (i.e. has it been created by AIObjectiveFindDivingGear)? If so, the objective won't attempt to create another objective if the path requires diving gear (wouldn't make sense to start looking for diving gear so the bot can get to a room they're trying to get diving gear from!)
---@field IsFindDivingGearSubObjective boolean
---@field IsFollowOrder boolean
---@field IsWaitOrder boolean
---@field Mimic boolean
---@field OverridePriority number | nil
---@field PriorityGetter fun(): number
---@field private _closeEnough number
---@field private _closeEnoughMultiplier number
---@field private avoidLookAheadDistance number
---@field private cantFindDivingGear boolean
---@field private checkExoSuitTimer number
---@field private checkScooterTimer number
---@field endNodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
---@field private findDivingGear CS.Barotrauma.AIObjectiveFindDivingGear
---@field private getDivingGearIfNeeded boolean
---@field private minDistance number
---@field private pathWaitingTime number
---@field private ["repeat"] boolean
--- Doesn't allow the objective to complete if this condition is false
---@field requiredCondition fun(): boolean
---@field private seekGapsInterval number
---@field private seekGapsTimer number
---@field private useScooter boolean
---@field private waitUntilPathUnreachable number
---@field private CheckExoSuitTime number
---@field private CheckScooterTime number
--- NPC line for when the NPC fails to find a path to a fire they're trying to extinguish. Note that this line includes the tag [name], which needs to be replaced with the name of the room the NPC is trying to get to.
---@field DialogCannotReachFire CS.Barotrauma.Identifier
--- NPC line for when the NPC fails to find a path to a leak they're trying to fix. Note that this line includes the tag [name], which needs to be replaced with the name of the room the NPC is trying to get to.
---@field DialogCannotReachLeak CS.Barotrauma.Identifier
--- NPC line for when the NPC fails to find a path to some nonspecific point outside (e.g. when doing the AIObjectiveExploreOutside objective.
---@field DialogCannotReachOutside CS.Barotrauma.Identifier
--- NPC line for when the NPC fails to find a path to a patient they're trying to treat. Note that this line includes the tag [name], which needs to be replaced with the name of the target.
---@field DialogCannotReachPatient CS.Barotrauma.Identifier
--- Generic NPC line for when the NPC fails to find a path to some place/target.
---@field DialogCannotReachPlace CS.Barotrauma.Identifier
--- NPC line for when the NPC fails to find a path to a target. Note that this line includes the tag [name], which needs to be replaced with the name of the target.
---@field DialogCannotReachTarget CS.Barotrauma.Identifier
---@overload fun(target: CS.Barotrauma.ISpatialEntity, character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, repeat?: boolean, getDivingGearIfNeeded?: boolean, priorityModifier?: number, minimumCloseEnoughDistance?: number): CS.Barotrauma.AIObjectiveGoTo
CS.Barotrauma.AIObjectiveGoTo = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveGoTo.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveGoTo.CheckObjectiveState() end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveGoTo.ForceAct(deltaTime) end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveGoTo.GetPriority() end

---@return CS.Barotrauma.Hull
---@overload fun(target: CS.Barotrauma.ISpatialEntity): CS.Barotrauma.Hull
function CS.Barotrauma.AIObjectiveGoTo.GetTargetHull() end

---@protected
function CS.Barotrauma.AIObjectiveGoTo.OnAbandon() end

---@protected
function CS.Barotrauma.AIObjectiveGoTo.OnCompleted() end

function CS.Barotrauma.AIObjectiveGoTo.Reset() end

---@private
---@param maxDistance number
function CS.Barotrauma.AIObjectiveGoTo.SeekGaps(maxDistance) end

---@param run boolean
---@return boolean
function CS.Barotrauma.AIObjectiveGoTo.ShouldRun(run) end

---@private
function CS.Barotrauma.AIObjectiveGoTo.SpeakCannotReach() end

---@private
function CS.Barotrauma.AIObjectiveGoTo.StopMovement() end

---@class CS.Barotrauma.AIObjectiveIdle: CS.Barotrauma.AIObjective
---@field AllowAutomaticItemUnequipping boolean
---@field protected AllowInAnySub boolean
---@field Behavior CS.Barotrauma.AIObjectiveIdle.BehaviorType
---@field CanBeCompleted boolean
---@field Identifier CS.Barotrauma.Identifier
---@field TargetHull CS.Barotrauma.Hull
---@field PreferredOutpostModuleTypes fun(): CS.Barotrauma.Identifier
---@field private autonomousObjectiveRetryTimer number
---@field private behavior CS.Barotrauma.AIObjectiveIdle.BehaviorType
---@field private chairCheckTimer number
---@field private checkItemsInterval number
---@field private checkItemsTimer number
---@field private currentTarget CS.Barotrauma.Hull
---@field private hullWeights number[]
---@field private ignoredItems CS.Barotrauma.Item[]
---@field private itemsToClean CS.Barotrauma.Item[]
---@field private newTargetIntervalMax number
---@field private newTargetIntervalMin number
---@field private newTargetTimer number
---@field private searchingNewHull boolean
---@field private standStillMax number
---@field private standStillMin number
---@field private standStillTimer number
---@field private targetHulls CS.Barotrauma.Hull[]
---@field private timerMargin number
---@field private tooCloseCharacter CS.Barotrauma.Character
---@field private walkDuration number
---@field private walkDurationMax number
---@field private walkDurationMin number
---@field private chairCheckInterval number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveIdle
CS.Barotrauma.AIObjectiveIdle = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveIdle.Act(deltaTime) end

---@param max? number
function CS.Barotrauma.AIObjectiveIdle.CalculatePriority(max) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveIdle.CheckObjectiveState() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveIdle.CleanupItems(deltaTime) end

---@param target CS.Barotrauma.ISpatialEntity
---@param waitTime number
function CS.Barotrauma.AIObjectiveIdle.FaceTargetAndWait(target, waitTime) end

---@private
function CS.Barotrauma.AIObjectiveIdle.FindTargetHulls() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveIdle.GetPriority() end

---@param hull CS.Barotrauma.Hull
---@return boolean
function CS.Barotrauma.AIObjectiveIdle.IsForbidden(hull) end

---@private
---@return boolean
function CS.Barotrauma.AIObjectiveIdle.IsSteeringFinished() end

--- Is it the character allowed to idle in the specific submarine?
---@private
---@param sub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.AIObjectiveIdle.IsSuitableSubmarine(sub) end

function CS.Barotrauma.AIObjectiveIdle.OnDeselected() end

function CS.Barotrauma.AIObjectiveIdle.Reset() end

---@private
function CS.Barotrauma.AIObjectiveIdle.SetTargetTimerHigh() end

---@private
function CS.Barotrauma.AIObjectiveIdle.SetTargetTimerLow() end

---@private
function CS.Barotrauma.AIObjectiveIdle.SetTargetTimerNormal() end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveIdle.Update(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveIdle.Wander(deltaTime) end

---@enum CS.Barotrauma.AIObjectiveIdle.BehaviorType
CS.Barotrauma.AIObjectiveIdle.BehaviorType = {
    Patrol = 0,
    Passive = 1,
    StayInHull = 2,
    Active = 3,
    Undefined = 4,
}

---@class CS.Barotrauma.AIObjectiveInspectNoises: CS.Barotrauma.AIObjective
---@field Identifier CS.Barotrauma.Identifier
---@field private inspectNoiseExpirationTimer number
---@field private inspectNoiseObjective CS.Barotrauma.AIObjectiveGoTo
---@field private inspectNoiseTimer number
--- If the character is not currently inspecting the noise (= if some other objective is taking priority) it forgets about it after this delay runs out. Otherwise they might unnecessarily go and inspect some noise that was emitted a long time ago once done with the higher-prio objective.
---@field private InspectNoiseExpirationDelay number
---@field private InspectNoiseInterval number
--- Initial priority of the objective to check noises made by enemies
---@field private InspectNoisePriority number
--- How much the priority of the objective to check noises made by enemies increases per noise
---@field private InspectNoisePriorityIncrease number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveInspectNoises
CS.Barotrauma.AIObjectiveInspectNoises = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveInspectNoises.Act(deltaTime) end

--- Check if there's any loud provocative items used by enemies nearby (= if someone fired a gun somewhere), and go inspect them
---@private
function CS.Barotrauma.AIObjectiveInspectNoises.CheckEnemyNoises() end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveInspectNoises.CheckObjectiveState() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveInspectNoises.GetPriority() end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveInspectNoises.Update(deltaTime) end

---@class CS.Barotrauma.AIObjectiveLoadItem: CS.Barotrauma.AIObjective
---@field private AllValidContainableItemIdentifiers table<CS.Barotrauma.ItemPrefab, fun(): CS.Barotrauma.Identifier>
---@field private Container CS.Barotrauma.Item
---@field Identifier CS.Barotrauma.Identifier
---@field private ItemContainer CS.Barotrauma.Items.Components.ItemContainer
---@field protected RequireOneHandAvailable boolean
---@field private TargetContainerTags CS.Barotrauma.Identifier[]
---@field private TargetItemCondition CS.Barotrauma.AIObjectiveLoadItems.ItemCondition
---@field private ValidContainableItemIdentifiers fun(): CS.Barotrauma.Identifier
---@field private abandonGetItemDialogueIdentifier CS.Barotrauma.Identifier
---@field private ignoredItems fun(): CS.Barotrauma.Item
---@field private itemIndex integer
---@field private moveItemObjective CS.Barotrauma.AIObjectiveMoveItem
---@field private targetItem CS.Barotrauma.Item
---@overload fun(container: CS.Barotrauma.Item, targetTags: CS.Barotrauma.Identifier[], targetCondition: CS.Barotrauma.AIObjectiveLoadItems.ItemCondition, option: CS.Barotrauma.Identifier, character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier: number): CS.Barotrauma.AIObjectiveLoadItem
CS.Barotrauma.AIObjectiveLoadItem = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveLoadItem.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveLoadItem.CheckObjectiveState() end

--- Top-level containables plus the ones defined inside SubContainers.
---@private
---@param container CS.Barotrauma.Items.Components.ItemContainer
---@return fun(): CS.Barotrauma.RelatedItem
function CS.Barotrauma.AIObjectiveLoadItem.GetAllContainableItems(container) end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveLoadItem.GetPriority() end

---@private
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.AIObjectiveLoadItem.GetValidContainableItemIdentifiers() end

---@private
function CS.Barotrauma.AIObjectiveLoadItem.IgnoreTargetItem() end

---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AIObjectiveLoadItem.IsValidContainable(item) end

function CS.Barotrauma.AIObjectiveLoadItem.Reset() end

---@enum CS.Barotrauma.AIObjectiveLoadItem.CheckStatus
CS.Barotrauma.AIObjectiveLoadItem.CheckStatus = {
    Unfinished = 0,
    Finished = 1,
}

---@class CS.Barotrauma.AIObjectiveLoadItems: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Item>
---@field Identifier CS.Barotrauma.Identifier
---@field protected IgnoreListClearInterval number
---@field protected RequireBothHandsAvailable boolean
---@field protected RequireReports boolean
---@field protected ResetWhenClearingIgnoreList boolean
---@field private TargetCondition CS.Barotrauma.AIObjectiveLoadItems.ItemCondition
---@field private TargetContainerTags CS.Barotrauma.Identifier[]
---@field private TargetContainers CS.Barotrauma.Item[]
---@field private nextUpdateTargetsTime number
---@field private UpdateTargetsInterval number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, option: CS.Barotrauma.Identifier, containerTags: CS.Barotrauma.Identifier[], targetContainer: CS.Barotrauma.Item, priorityModifier?: number): CS.Barotrauma.AIObjectiveLoadItems
CS.Barotrauma.AIObjectiveLoadItems = {}

---@private
function CS.Barotrauma.AIObjectiveLoadItems.FindTargetContainers() end

---@protected
function CS.Barotrauma.AIObjectiveLoadItems.FindTargets() end

---@protected
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveLoadItems.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveLoadItems.GetTargetPriority() end

---@protected
---@param target CS.Barotrauma.Item
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character, targetContainerTags: (CS.Barotrauma.Identifier[] | nil), targetCondition: (CS.Barotrauma.AIObjectiveLoadItems.ItemCondition | nil)): boolean
function CS.Barotrauma.AIObjectiveLoadItems.IsValidTarget(target) end

---@param item CS.Barotrauma.Item
---@param targetCondition CS.Barotrauma.AIObjectiveLoadItems.ItemCondition
---@return boolean
function CS.Barotrauma.AIObjectiveLoadItems.ItemMatchesTargetCondition(item, targetCondition) end

---@protected
---@param target CS.Barotrauma.Item
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveLoadItems.ObjectiveConstructor(target) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveLoadItems.OnObjectiveCompleted(objective, target) end

---@enum CS.Barotrauma.AIObjectiveLoadItems.ItemCondition
CS.Barotrauma.AIObjectiveLoadItems.ItemCondition = {
    Empty = 0,
    Full = 1,
}

---@class CS.Barotrauma.AIObjectiveLoop<T>: CS.Barotrauma.AIObjective
---@field AllowSubObjectiveSorting boolean
---@field CanBeCompleted boolean
---@field protected ForceOrderPriority boolean
--- By default, doesn't clear the list automatically
---@field protected IgnoreListClearInterval number
--- Makes the priority inversely proportional to the value returned by GetTargetPriority. In other words, gives this objective a high priority when priority of the targets is low.
---@field InverseTargetPriority boolean
---@field protected MaxTargets integer
---@field Objectives table<T, CS.Barotrauma.AIObjective>
--- Contains targets that anyone in the same crew has reported about. Used for automatic the target has to be reported before it can be can be targeted, so characters don't magically know where e.g. enemies are. Ignored on orders: a bot explicitly ordered to repair leaks or fight intruders can find targets that haven't been reported.
---@field ReportedTargets fun(): T
--- Do the targets need to be reported (e.g. a report about a leak or a damaged device) for them to be considered targets?
---@field protected RequireReports boolean
---@field protected ResetWhenClearingIgnoreList boolean
---@field protected TargetUpdateTimeMultiplier number
---@field Targets fun(): T
---@field protected ignoreList fun(): T
---@field private ignoreListClearTimer number
---@field private syncTime number
--- How often are the subobjectives synced based on the available targets?
---@field private syncTimer number
---@field protected targetUpdateTimer number
CS.Barotrauma.AIObjectiveLoop = {}

---@class CS.Barotrauma.AIObjectiveManager
--- Includes orders.
---@field CurrentObjective CS.Barotrauma.AIObjective
--- The AIObjective in CurrentOrders with the highest Priority
---@field CurrentOrder CS.Barotrauma.AIObjective
---@field CurrentOrders CS.Barotrauma.Order[]
---@field DelayedObjectives table<CS.Barotrauma.AIObjective, CS.Barotrauma.CoroutineHandle>
---@field FailedAutonomousObjectives boolean
---@field ForcedOrder CS.Barotrauma.AIObjective
---@field HumanAIController CS.Barotrauma.HumanAIController
--- Excluding the current order.
---@field Objectives CS.Barotrauma.AIObjective[]
--- When set above zero, the character will stand still doing nothing until the timer runs out. Does not affect orders, find safety or combat.
---@field WaitTimer number
---@field FailedToFindDivingGearForDepth boolean
---@field private _waitTimer number
---@field private character CS.Barotrauma.Character
---@field private currentOrder CS.Barotrauma.AIObjective
---@field private lastOrderCompletionErrorMessageTime number
--- Priority of objectives such as finding safety, rescuing someone in a critical state or defending against an attacker (= objectives that are critical for saving the character's or someone else's life)
---@field EmergencyObjectivePriority number
--- Maximum priority of an order given to the character (forced order, or the leftmost order in the crew list)
---@field HighestOrderPriority number
--- Minimum priority of an order given to the character (rightmost order in the crew list)
---@field LowestOrderPriority number
--- Highest possible priority for any objective. Used in certain cases where the character needs to react immediately to survive, such as finding a suit when under pressure or getting out of a burning room.
---@field MaxObjectivePriority number
--- How often do we log an error message about an order that cannot be completed. Logging every frame causes too much spam.
---@field private OrderCompletionErrorMessageInterval number
--- Objectives with a priority equal to or higher than this make the character run.
---@field RunPriority number
---@field baseDevotion number
---@overload fun(character: CS.Barotrauma.Character): CS.Barotrauma.AIObjectiveManager
CS.Barotrauma.AIObjectiveManager = {}

function CS.Barotrauma.AIObjectiveManager.ClearForcedOrder() end

---@private
function CS.Barotrauma.AIObjectiveManager.ClearIgnored() end

function CS.Barotrauma.AIObjectiveManager.CreateAutonomousObjectives() end

--- Creates an AI objective based on the order. Note that the method can return null in the case of e.g. Dismissal orders or orders that erroneously target something non-interactable.
---@param order CS.Barotrauma.Order
---@param priorityModifier? number
---@param isSubObjective? boolean
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveManager.CreateObjective(order, priorityModifier, isSubObjective) end

--- Sets the order as dismissed, and enables the option to reissue the order on the crew list. Note that this is not the same thing as just removing the order entirely!
---@private
---@param order CS.Barotrauma.Order
function CS.Barotrauma.AIObjectiveManager.DismissSelf(order) end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveManager.DoCurrentObjective(deltaTime) end

--- Returns the current objective or its currently active subobjective (first in chain), regadless of the type. Note: Not recursive, and thus doesn't work for deeper hierarchy! For seeking objectives of specific type and in a deep hierarchy, use GetLastActiveObjective``1 or with looping objectives GetFirstActiveObjective``1
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveManager.GetActiveObjective() end

---@private
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveManager.GetCurrentObjective() end

---@return CS.Barotrauma.Order
function CS.Barotrauma.AIObjectiveManager.GetCurrentOrderInfo() end

--- Returns the highest priority of the current objective and its subobjectives.
---@return number
function CS.Barotrauma.AIObjectiveManager.GetCurrentPriority() end

--- Return the first order whose objective is of the given type. Can return null.
---@param objective CS.Barotrauma.AIObjective
---@return CS.Barotrauma.Order
function CS.Barotrauma.AIObjectiveManager.GetOrder(objective) end

---@param objective CS.Barotrauma.AIObjective
---@return number
function CS.Barotrauma.AIObjectiveManager.GetOrderPriority(objective) end

---@return boolean
function CS.Barotrauma.AIObjectiveManager.HasOrders() end

---@private
---@return boolean
function CS.Barotrauma.AIObjectiveManager.IsAllowedToWait() end

---@param objective CS.Barotrauma.AIObjective
---@return boolean
function CS.Barotrauma.AIObjectiveManager.IsOrder(objective) end

---@param objective CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveManager.SetForcedOrder(objective) end

---@param order CS.Barotrauma.Order
---@param speak boolean
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveManager.SetOrder(order, speak) end

function CS.Barotrauma.AIObjectiveManager.SortObjectives() end

---@param deltaTime number
function CS.Barotrauma.AIObjectiveManager.UpdateObjectives(deltaTime) end

---@generic T
---@param generic0 userdata
---@param objective T
---@overload fun(generic0: userdata, objective: T, delay: number, callback: (fun()))
function CS.Barotrauma.AIObjectiveManager.AddObjective(generic0, objective) end

--- Returns all active objectives of the specific type.
---@generic T
---@param generic0 userdata
---@return fun(): T
function CS.Barotrauma.AIObjectiveManager.GetActiveObjectives(generic0) end

--- Returns the first active objective of the specified objective type. Should generally be used to get the active objective (or subobjective) of objectives that sort their subobjectives by priority, such as those that inherit AIObjectiveLoop.
---@generic T
---@param generic0 userdata
---@return T
function CS.Barotrauma.AIObjectiveManager.GetFirstActiveObjective(generic0) end

--- Returns the last active objective of the specified objective type. Should generally be used to get the active objective (or subobjective) of objectives that don't sort their subobjectives by priority (see AllowSubObjectiveSorting.
---@generic T
---@param generic0 userdata
---@return T
function CS.Barotrauma.AIObjectiveManager.GetLastActiveObjective(generic0) end

---@generic T
---@param generic0 userdata
---@return T
function CS.Barotrauma.AIObjectiveManager.GetObjective(generic0) end

--- Is the current objective or any of its subobjectives of the given type? Useful for checking whether the bot has a certain type of objective active in the hierarchy.
---@generic T
---@param generic0 userdata
---@return boolean
function CS.Barotrauma.AIObjectiveManager.HasActiveObjective(generic0) end

--- Checks if any objectives or orders are of the specified type. Regardless of whether the objective is active or inactive.
---@generic T
---@param generic0 userdata
---@return boolean
function CS.Barotrauma.AIObjectiveManager.HasObjectiveOrOrder(generic0) end

---@generic T
---@param generic0 userdata
---@param predicate fun(arg: T): boolean
---@return boolean
function CS.Barotrauma.AIObjectiveManager.HasOrder(generic0, predicate) end

--- Checks the current objective (which can be an order too). Deprecated, use pattern matching instead.
---@generic T
---@param generic0 userdata
---@return boolean
function CS.Barotrauma.AIObjectiveManager.IsCurrentObjective(generic0) end

--- Only checks the current order. Deprecated, use pattern matching instead.
---@generic T
---@param generic0 userdata
---@return boolean
function CS.Barotrauma.AIObjectiveManager.IsCurrentOrder(generic0) end

---@enum CS.Barotrauma.AIObjectiveManager.ObjectiveType
CS.Barotrauma.AIObjectiveManager.ObjectiveType = {
    None = 0,
    MinValue = 0,
    Order = 1,
    Objective = 2,
    MaxValue = 2,
}

---@class CS.Barotrauma.AIObjectiveMoveItem: CS.Barotrauma.AIObjective
---@field AbandonGetItemDialogueCondition fun(): boolean
---@field AbandonGetItemDialogueIdentifier CS.Barotrauma.Identifier
--- By default, finding diving gear is not allowed here, because it can cause unexpected behavior in most use cases. E.g. bots equipping diving suits to clean up some items in flooded rooms. Sometimes, at least when used in orders, we might want to allow this. See AIObjectiveLoadItem.
---@field AllowToFindDivingGear boolean
---@field ContainObjective CS.Barotrauma.AIObjectiveContainItem
--- If true drops the item when containing the item fails. In both cases abandons the objective. Note that has no effect if the target container was not defined (always drops) -> completes when the item is dropped.
---@field DropIfFails boolean
---@field Equip boolean
---@field GetItemObjective CS.Barotrauma.AIObjectiveGetItem
---@field Identifier CS.Barotrauma.Identifier
---@field RemoveExistingMax integer | nil
---@field RemoveExistingPredicate fun(arg: CS.Barotrauma.Item): boolean
--- Should existing item(s) be removed from the targetContainer if the targetItem won't fit otherwise?
---@field RemoveExistingWhenNecessary boolean
---@field protected RequireOneHandAvailable boolean
--- Should the items removed from the targetContainer be put in a suitable container instead of leaving them on the floor?
---@field StoreRemovedItems boolean
---@field TakeWholeStack boolean
---@field TargetContainer CS.Barotrauma.Items.Components.ItemContainer
---@field TargetItem CS.Barotrauma.Item
---@field GetItemPriority fun(arg: CS.Barotrauma.Item): number
---@field private containObjective CS.Barotrauma.AIObjectiveContainItem
---@field private getItemObjective CS.Barotrauma.AIObjectiveGetItem
---@field private itemIdentifiers CS.Barotrauma.Identifier[]
---@field private sourceContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private targetContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private targetItem CS.Barotrauma.Item
---@overload fun(character: CS.Barotrauma.Character, targetItem: CS.Barotrauma.Item, objectiveManager: CS.Barotrauma.AIObjectiveManager, sourceContainer: CS.Barotrauma.Items.Components.ItemContainer, targetContainer: CS.Barotrauma.Items.Components.ItemContainer, priorityModifier?: number): CS.Barotrauma.AIObjectiveMoveItem
---@overload fun(character: CS.Barotrauma.Character, itemIdentifier: CS.Barotrauma.Identifier, objectiveManager: CS.Barotrauma.AIObjectiveManager, sourceContainer: CS.Barotrauma.Items.Components.ItemContainer, targetContainer: CS.Barotrauma.Items.Components.ItemContainer, priorityModifier?: number): CS.Barotrauma.AIObjectiveMoveItem
---@overload fun(character: CS.Barotrauma.Character, itemIdentifiers: CS.Barotrauma.Identifier[], objectiveManager: CS.Barotrauma.AIObjectiveManager, sourceContainer: CS.Barotrauma.Items.Components.ItemContainer, targetContainer: CS.Barotrauma.Items.Components.ItemContainer, priorityModifier?: number): CS.Barotrauma.AIObjectiveMoveItem
CS.Barotrauma.AIObjectiveMoveItem = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveMoveItem.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveMoveItem.CheckObjectiveState() end

---@protected
function CS.Barotrauma.AIObjectiveMoveItem.OnAbandon() end

function CS.Barotrauma.AIObjectiveMoveItem.Reset() end

---@class CS.Barotrauma.AIObjectiveOperateItem: CS.Barotrauma.AIObjective
---@field AllowAutomaticItemUnequipping boolean
---@field protected AllowInAnySub boolean
---@field AllowMultipleInstances boolean
---@field protected AllowOutsideSubmarine boolean
---@field CanBeCompleted boolean
---@field CanSpawnMoreAmmo boolean
---@field Component CS.Barotrauma.Items.Components.ItemComponent
---@field DebugTag string
---@field Identifier CS.Barotrauma.Identifier
---@field OperateTarget CS.Barotrauma.Entity
---@field Override boolean
---@field PrioritizeIfSubObjectivesActive boolean
--- When true, the operate objective is never completed, unless it's abandoned.
---@field Repeat boolean
---@field protected RequireOneHandAvailable boolean
--- Outpost NPCs can spawn more ammo when needed (with an optional cooldown)
---@field SpawnAmmoIfNotFound boolean
---@field DisableAmmoSpawnsUntil number
--- If undefined, a default filter will be used.
---@field EndNodeFilter fun(arg: CS.Barotrauma.PathNode): boolean
---@field OverridePriority number | nil
---@field completionCondition fun(): boolean
---@field private component CS.Barotrauma.Items.Components.ItemComponent
---@field private controller CS.Barotrauma.Items.Components.ItemComponent
---@field private getItemObjective CS.Barotrauma.AIObjectiveGetItem
---@field private goToObjective CS.Barotrauma.AIObjectiveGoTo
---@field private isDoneOperating boolean
---@field private operateTarget CS.Barotrauma.Entity
---@field private requireEquip boolean
---@field private useController boolean
---@overload fun(item: CS.Barotrauma.Items.Components.ItemComponent, character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, option: CS.Barotrauma.Identifier, requireEquip: boolean, operateTarget: CS.Barotrauma.Entity, useController?: boolean, controller: CS.Barotrauma.Items.Components.ItemComponent, priorityModifier?: number): CS.Barotrauma.AIObjectiveOperateItem
CS.Barotrauma.AIObjectiveOperateItem = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveOperateItem.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveOperateItem.CheckObjectiveState() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveOperateItem.GetPriority() end

---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.AIObjectiveOperateItem.GetTarget() end

---@private
---@param target CS.Barotrauma.Items.Components.ItemComponent
---@return boolean
function CS.Barotrauma.AIObjectiveOperateItem.IsItemOperatedByAnother(target) end

function CS.Barotrauma.AIObjectiveOperateItem.Reset() end

---@generic T
---@param generic0 userdata
---@param otherObjective T
---@return boolean
function CS.Barotrauma.AIObjectiveOperateItem.IsDuplicate(generic0, otherObjective) end

---@class CS.Barotrauma.AIObjectivePrepare: CS.Barotrauma.AIObjective
---@field CheckInventory boolean
---@field DebugTag string
---@field Equip boolean
--- When enabled, the bot will try to evaluate the suitability of all the items it has access to and fetch the best one. Can be used in conjunction with EvaluateCombatPriority to make the bot get the best weapon they have access to. The bot will also consider items in their inventory, and not try to fetch a weapon if they can't find anything better than their current one.
---@field EvaluateAllItems boolean
---@field EvaluateCombatPriority boolean
--- Should the objective try to find items matching all of the specified tags, or one item that matches them?
---@field FindAllItems boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepActiveWhenReady boolean
---@field KeepDivingGearOn boolean
---@field KeepDivingGearOnAlsoWhenInactive boolean
---@field PrioritizeIfSubObjectivesActive boolean
---@field RequireNonEmpty boolean
---@field protected RequireOneHandAvailable boolean
---@field SpeakIfFails boolean
---@field Wear boolean
---@field private getAllItemsObjective CS.Barotrauma.AIObjectiveGetItems
---@field private getMultipleItemsObjective CS.Barotrauma.AIObjectiveGetItems
---@field private getSingleItemObjective CS.Barotrauma.AIObjectiveGetItem
---@field private optionalItems CS.Barotrauma.Identifier[]
---@field private requiredItems CS.Barotrauma.Identifier[]
---@field private subObjectivesCreated boolean
---@field private targetItem CS.Barotrauma.Item
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, targetItem: CS.Barotrauma.Item, priorityModifier?: number): CS.Barotrauma.AIObjectivePrepare
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, optionalItems: (fun(): CS.Barotrauma.Identifier), requiredItems: (fun(): CS.Barotrauma.Identifier), priorityModifier?: number): CS.Barotrauma.AIObjectivePrepare
CS.Barotrauma.AIObjectivePrepare = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectivePrepare.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectivePrepare.CheckObjectiveState() end

---@protected
---@return number
function CS.Barotrauma.AIObjectivePrepare.GetPriority() end

---@private
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectivePrepare.GetSubObjective() end

function CS.Barotrauma.AIObjectivePrepare.Reset() end

---@class CS.Barotrauma.AIObjectivePumpWater: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Items.Components.Pump>
---@field AllowAutomaticItemUnequipping boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field protected RequireOneHandAvailable boolean
---@field protected RequireReports boolean
---@field private pumpList CS.Barotrauma.Items.Components.Pump[]
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, option: CS.Barotrauma.Identifier, priorityModifier?: number): CS.Barotrauma.AIObjectivePumpWater
CS.Barotrauma.AIObjectivePumpWater = {}

---@protected
function CS.Barotrauma.AIObjectivePumpWater.FindTargets() end

---@protected
---@return fun(): CS.Barotrauma.Items.Components.Pump
function CS.Barotrauma.AIObjectivePumpWater.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectivePumpWater.GetTargetPriority() end

---@private
---@param pump CS.Barotrauma.Items.Components.Pump
---@return boolean
function CS.Barotrauma.AIObjectivePumpWater.IsReady(pump) end

---@protected
---@param pump CS.Barotrauma.Items.Components.Pump
---@return boolean
function CS.Barotrauma.AIObjectivePumpWater.IsValidTarget(pump) end

---@protected
---@param pump CS.Barotrauma.Items.Components.Pump
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectivePumpWater.ObjectiveConstructor(pump) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Items.Components.Pump
function CS.Barotrauma.AIObjectivePumpWater.OnObjectiveCompleted(objective, target) end

---@class CS.Barotrauma.AIObjectiveRepairItem: CS.Barotrauma.AIObjective
---@field protected AllowInFriendlySubs boolean
---@field DebugTag string
---@field Identifier CS.Barotrauma.Identifier
---@field Item CS.Barotrauma.Item
---@field KeepDivingGearOn boolean
---@field protected RequireOneHandAvailable boolean
---@field private conditionCheckTimer number
---@field private goToObjective CS.Barotrauma.AIObjectiveGoTo
---@field private isPriority boolean
---@field private previousCondition number
---@field private refuelObjective CS.Barotrauma.AIObjectiveContainItem
---@field private repairTool CS.Barotrauma.Items.Components.RepairTool
---@field private waitTimer number
---@field private WaitTimeBeforeRepair number
---@field private conditionCheckDelay number
---@overload fun(character: CS.Barotrauma.Character, item: CS.Barotrauma.Item, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number, isPriority?: boolean): CS.Barotrauma.AIObjectiveRepairItem
CS.Barotrauma.AIObjectiveRepairItem = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveRepairItem.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveRepairItem.CheckObjectiveState() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveRepairItem.CheckPreviousCondition(deltaTime) end

---@private
function CS.Barotrauma.AIObjectiveRepairItem.FindRepairTool() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveRepairItem.GetPriority() end

---@private
---@return boolean
---@overload fun(character: CS.Barotrauma.Character, item: CS.Barotrauma.Item): boolean
function CS.Barotrauma.AIObjectiveRepairItem.IsRepairing() end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveRepairItem.OperateRepairTool(deltaTime) end

function CS.Barotrauma.AIObjectiveRepairItem.Reset() end

---@class CS.Barotrauma.AIObjectiveRepairItems: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Item>
---@field protected AllowInFriendlySubs boolean
---@field AllowMultipleInstances boolean
---@field Identifier CS.Barotrauma.Identifier
---@field PrioritizedItem CS.Barotrauma.Item
---@field protected RequireOneHandAvailable boolean
--- If set, only fix items where required skill matches this.
---@field RelevantSkill CS.Barotrauma.Identifier
---@field RequiredSuccessFactor number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number, prioritizedItem: CS.Barotrauma.Item): CS.Barotrauma.AIObjectiveRepairItems
CS.Barotrauma.AIObjectiveRepairItems = {}

---@protected
function CS.Barotrauma.AIObjectiveRepairItems.CreateObjectives() end

---@protected
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveRepairItems.GetList() end

---@protected
---@return number
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character, requiredSuccessFactor?: number): number
function CS.Barotrauma.AIObjectiveRepairItems.GetTargetPriority() end

---@param character CS.Barotrauma.Character
---@param target CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AIObjectiveRepairItems.IsItemRepairedByAnother(character, target) end

---@protected
---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character, allowInAnySub?: boolean, allowInFriendlySubs?: boolean): boolean
function CS.Barotrauma.AIObjectiveRepairItems.IsValidTarget(item) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AIObjectiveRepairItems.NearlyFullCondition(item) end

---@protected
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveRepairItems.ObjectiveConstructor(item) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveRepairItems.OnObjectiveCompleted(objective, target) end

---@param item CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@param humanAIController CS.Barotrauma.HumanAIController
---@param allowInAnySub? boolean
---@param allowInFriendlySubs? boolean
---@return boolean
function CS.Barotrauma.AIObjectiveRepairItems.ViableForRepair(item, character, humanAIController, allowInAnySub, allowInFriendlySubs) end

---@generic T
---@param generic0 userdata
---@param otherObjective T
---@return boolean
function CS.Barotrauma.AIObjectiveRepairItems.IsDuplicate(generic0, otherObjective) end

---@class CS.Barotrauma.AIObjectiveRescue: CS.Barotrauma.AIObjective
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field ForceRun boolean
---@field Identifier CS.Barotrauma.Identifier
---@field KeepDivingGearOn boolean
---@field protected RequireBothHandsAvailable boolean
---@field Target CS.Barotrauma.Character
---@field private currentTreatmentSuitabilities table<CS.Barotrauma.Identifier, number>
---@field private findHullInterval number
---@field private findHullTimer number
---@field private getItemObjective CS.Barotrauma.AIObjectiveGetItem
---@field private goToObjective CS.Barotrauma.AIObjectiveGoTo
---@field private ignoreOxygen boolean
---@field private itemNameList CS.Barotrauma.LocalizedString[]
---@field private performedCpr boolean
---@field private replaceOxygenObjective CS.Barotrauma.AIObjectiveContainItem
---@field private safeHull CS.Barotrauma.Hull
---@field private suitableItemIdentifiers CS.Barotrauma.Identifier[]
---@field private treatmentTimer number
---@field private CloseEnoughToTreat number
---@field private TreatmentDelay number
---@overload fun(character: CS.Barotrauma.Character, targetCharacter: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveRescue
CS.Barotrauma.AIObjectiveRescue = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveRescue.Act(deltaTime) end

---@private
---@param affliction CS.Barotrauma.Affliction
---@param item CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveRescue.ApplyTreatment(affliction, item) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveRescue.CheckObjectiveState() end

---@param inventory CS.Barotrauma.Inventory
---@param itemIdentifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Item
---@overload fun(inventory: CS.Barotrauma.Inventory, predicate: (fun(arg: CS.Barotrauma.Item): boolean)): CS.Barotrauma.Item
function CS.Barotrauma.AIObjectiveRescue.FindMedicalItem(inventory, itemIdentifier) end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveRescue.GetPriority() end

---@param character CS.Barotrauma.Character
---@param excludeBuffs? boolean
---@return fun(): CS.Barotrauma.Affliction
function CS.Barotrauma.AIObjectiveRescue.GetSortedAfflictions(character, excludeBuffs) end

---@private
---@param deltaTime number
function CS.Barotrauma.AIObjectiveRescue.GiveTreatment(deltaTime) end

---@protected
function CS.Barotrauma.AIObjectiveRescue.OnAbandon() end

---@protected
function CS.Barotrauma.AIObjectiveRescue.OnCompleted() end

function CS.Barotrauma.AIObjectiveRescue.OnDeselected() end

function CS.Barotrauma.AIObjectiveRescue.Reset() end

---@private
function CS.Barotrauma.AIObjectiveRescue.SpeakCannotTreat() end

---@class CS.Barotrauma.AIObjectiveRescueAll: CS.Barotrauma.AIObjectiveLoop<CS.Barotrauma.Character>
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field ForceRun boolean
---@field Identifier CS.Barotrauma.Identifier
---@field InverseTargetPriority boolean
--- Normally only medic's and bots with an explicit order attempt to treat injured characters, this can be used to make the bot treat them regardless.
---@field OnlyTreatAutomaticallyIfMedicOrOrdered boolean
---@field private charactersWithMinorInjuries fun(): CS.Barotrauma.Character
---@field private vitalityThreshold number
---@field private vitalityThresholdForOrders number
---@overload fun(character: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number): CS.Barotrauma.AIObjectiveRescueAll
CS.Barotrauma.AIObjectiveRescueAll = {}

---@protected
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.AIObjectiveRescueAll.GetList() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveRescueAll.GetTargetPriority() end

---@param character CS.Barotrauma.Character
---@param ignoreTreatmentThreshold boolean
---@return fun(): CS.Barotrauma.Affliction
function CS.Barotrauma.AIObjectiveRescueAll.GetTreatableAfflictions(character, ignoreTreatmentThreshold) end

---@param character CS.Barotrauma.Character
---@return number
function CS.Barotrauma.AIObjectiveRescueAll.GetVitalityFactor(character) end

---@param manager CS.Barotrauma.AIObjectiveManager
---@param character CS.Barotrauma.Character
---@param target CS.Barotrauma.Character
---@return number
function CS.Barotrauma.AIObjectiveRescueAll.GetVitalityThreshold(manager, character, target) end

---@protected
---@param target CS.Barotrauma.Character
---@return boolean
---@overload fun(target: CS.Barotrauma.Character, character: CS.Barotrauma.Character, onlyTreatAutomaticallyIfMedicOrOrdered?: boolean): boolean, boolean
function CS.Barotrauma.AIObjectiveRescueAll.IsValidTarget(target) end

---@private
---@param target CS.Barotrauma.Character
---@param humanAI CS.Barotrauma.HumanAIController
---@param onlyTreatAutomaticallyIfMedicOrOrdered? boolean
---@return boolean
function CS.Barotrauma.AIObjectiveRescueAll.IsValidTargetForAI(target, humanAI, onlyTreatAutomaticallyIfMedicOrOrdered) end

---@protected
---@param target CS.Barotrauma.Character
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.AIObjectiveRescueAll.ObjectiveConstructor(target) end

---@protected
---@param objective CS.Barotrauma.AIObjective
---@param target CS.Barotrauma.Character
function CS.Barotrauma.AIObjectiveRescueAll.OnObjectiveCompleted(objective, target) end

---@class CS.Barotrauma.AIObjectiveReturn: CS.Barotrauma.AIObjective
---@field protected AllowInAnySub boolean
---@field protected AllowOutsideSubmarine boolean
---@field Identifier CS.Barotrauma.Identifier
---@field Target CS.Barotrauma.Submarine
---@field private failedMoveOutsideAttempts integer
---@field private isSteeringThroughGap boolean
--- Tracks where the last abandon objective happened. If we abandon again in roughly the same position, we're likely stuck in a loop and should try unstucking.
---@field private lastAbandonPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private moveInsideObjective CS.Barotrauma.AIObjectiveGoTo
---@field private moveOutsideObjective CS.Barotrauma.AIObjectiveGoTo
--- The actual target chosen on creation. Target follows the airlock the character heads to, which may be on another sub.
---@field private originalTarget CS.Barotrauma.Submarine
--- If set, other friendly subs' airlocks compete with those of the original target by distance, counted at this multiple of their actual distance. Otherwise they're only used when the target has no airlock.
---@field private otherFriendlySubAirlockDistanceMultiplier number | nil
---@field private unstuckSwimDirection CS.Microsoft.Xna.Framework.Vector2
--- When pathfinding fails outside, swim in a random direction for this duration before retrying. This helps to "unstuck" when stuck swimming against obstacles, and provides a slightly different basis for trying again, rather than repeating the same attempt until suffocation.
---@field private unstuckSwimTimer number
---@field private usingEscapeBehavior boolean
--- When returning from outside, the path is only allowed to go through the target airlock's sub (in addition to the level itself), so the character doesn't take a detour through some other docked sub's airlock. If the path keeps failing this many times, we allow other subs too, in case the target airlock is unreachable from outside.
---@field private MaxFailedAttemptsBeforeAllowingOtherSubs integer
---@field private StuckDistanceThreshold number
---@field private UnstuckSwimDuration number
---@overload fun(character: CS.Barotrauma.Character, orderGiver: CS.Barotrauma.Character, objectiveManager: CS.Barotrauma.AIObjectiveManager, priorityModifier?: number, preferredTarget: CS.Barotrauma.Submarine, otherFriendlySubAirlockDistanceMultiplier: (number | nil)): CS.Barotrauma.AIObjectiveReturn
CS.Barotrauma.AIObjectiveReturn = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.AIObjectiveReturn.Act(deltaTime) end

---@protected
---@return boolean
function CS.Barotrauma.AIObjectiveReturn.CheckObjectiveState() end

--- Find the nearest airlock hull the character can enter. Searches the target submarine first, then any other friendly submarines (incl. outposts).
---@private
---@return CS.Barotrauma.Hull
function CS.Barotrauma.AIObjectiveReturn.FindAirlockHull() end

---@protected
---@return number
function CS.Barotrauma.AIObjectiveReturn.GetPriority() end

---@protected
function CS.Barotrauma.AIObjectiveReturn.OnAbandon() end

function CS.Barotrauma.AIObjectiveReturn.Reset() end

---@enum CS.Barotrauma.AIState
CS.Barotrauma.AIState = {
    Idle = 0,
    Attack = 1,
    Escape = 2,
    Eat = 3,
    Flee = 4,
    Avoid = 5,
    Aggressive = 6,
    PassiveAggressive = 7,
    Protect = 8,
    Observe = 9,
    Freeze = 10,
    Follow = 11,
    GoTo = 12,
    FleeTo = 13,
    Patrol = 14,
    PlayDead = 15,
    HideTo = 16,
    Hiding = 17,
}

---@class CS.Barotrauma.AISubmarineInfo: CS.Barotrauma.ExtraSubmarineInfo
---@field Commonness number
---@field PreferredDifficulty number
---@field Reward number
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.AISubmarineInfo
---@overload fun(original: CS.Barotrauma.AISubmarineInfo): CS.Barotrauma.AISubmarineInfo
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.AISubmarineInfo
CS.Barotrauma.AISubmarineInfo = {}

---@class CS.Barotrauma.AITarget
---@field Entity CS.Barotrauma.Entity
--- How long does it take for the ai target to fade out if not kept alive.
---@field FadeOutTime number
--- Should be reset to false each frame and kept indetectable by e.g. a status effect.
---@field InDetectable boolean
--- Does the AI target do something that requires Update() to be called (e.g. static targets don't need to be updated)
---@field NeedsUpdate boolean
---@field SectorDegrees number
---@field SectorDir CS.Microsoft.Xna.Framework.Vector2
---@field SightRange number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SonarDisruption number
---@field SoundRange number
--- A multiplier for the sound range for the purposes of displaying the target on sonar. E.g. a value of 10 would mean the sonar can detect the target from x10 further than monsters.
---@field SoundRangeOnSonarMultiplier number
---@field Static boolean
---@field StaticSight boolean
---@field StaticSound boolean
---@field Type CS.Barotrauma.AITarget.TargetType
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field InDetectableSetTime number
---@field MaxSightRange number
---@field MaxSoundRange number
---@field MinSightRange number
---@field MinSoundRange number
---@field SonarIconIdentifier CS.Barotrauma.Identifier
---@field SonarLabel CS.Barotrauma.LocalizedString
---@field private entity CS.Barotrauma.Entity
---@field private inDetectable boolean
---@field private sectorDir CS.Microsoft.Xna.Framework.Vector2
---@field private sectorRad number
---@field private sightRange number
---@field private soundRange number
---@field List CS.Barotrauma.AITarget[]
---@field ShowAITargets boolean
---@overload fun(e: CS.Barotrauma.Entity): CS.Barotrauma.AITarget
---@overload fun(e: CS.Barotrauma.Entity, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.AITarget
CS.Barotrauma.AITarget = {}

---@param deltaTime number
---@param speed? number
function CS.Barotrauma.AITarget.DecreaseSightRange(deltaTime, speed) end

---@param deltaTime number
---@param speed? number
function CS.Barotrauma.AITarget.DecreaseSoundRange(deltaTime, speed) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.AITarget.Draw(spriteBatch) end

---@return boolean
function CS.Barotrauma.AITarget.HasSector() end

---@param deltaTime number
---@param speed? number
function CS.Barotrauma.AITarget.IncreaseSightRange(deltaTime, speed) end

---@param deltaTime number
---@param speed? number
function CS.Barotrauma.AITarget.IncreaseSoundRange(deltaTime, speed) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.AITarget.IsWithinSector(worldPosition) end

function CS.Barotrauma.AITarget.Remove() end

function CS.Barotrauma.AITarget.Reset() end

--- Is some condition met (e.g. entity null, indetectable, outside level) that prevents anyone from detecting the target?
---@return boolean
function CS.Barotrauma.AITarget.ShouldBeIgnored() end

---@param deltaTime number
function CS.Barotrauma.AITarget.Update(deltaTime) end

---@enum CS.Barotrauma.AITarget.TargetType
CS.Barotrauma.AITarget.TargetType = {
    Any = 0,
    HumanOnly = 1,
    EnemyOnly = 2,
}

---@class CS.Barotrauma.AITargetMemory
---@field Location CS.Microsoft.Xna.Framework.Vector2
---@field Priority number
---@field Target CS.Barotrauma.AITarget
---@field private priority number
---@overload fun(target: CS.Barotrauma.AITarget, priority: number): CS.Barotrauma.AITargetMemory
CS.Barotrauma.AITargetMemory = {}

---@class CS.Barotrauma.AbandonedOutpostMission: CS.Barotrauma.Mission
---@field AllowRespawning boolean
---@field AllowUndocking boolean
--- Stop blocking as soon as the objectives are completed (instead of at the end of the round when the mission is marked as completed), so the location can be e.g. claimed during the same round.
---@field BlocksLocationTypeChanges boolean
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
--- Have the objectives of the mission been completed (targets eliminated, hostages rescued), without any of the hostages getting killed? The mission can still fail after this if a hostage dies later during the round.
---@field ObjectivesCompleted boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field State integer
---@field private Targets fun(): CS.Barotrauma.Entity
---@field private allowOrderingRescuees boolean
---@field private endTimer number
---@field private hostagesKilledMessage CS.Barotrauma.LocalizedString
---@field private itemConfig CS.System.Xml.Linq.XElement
---@field private itemTag CS.Barotrauma.Identifier
---@field private items CS.Barotrauma.Item[]
---@field private previousKillTargetsRemaining integer
---@field protected requireKill fun(): CS.Barotrauma.Character
---@field protected requireRescue fun(): CS.Barotrauma.Character
---@field private submarineType CS.Barotrauma.SubmarineType
---@field protected wasDocked boolean
---@field private EndDelay number
---@field protected HostagesKilledState integer
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.AbandonedOutpostMission
CS.Barotrauma.AbandonedOutpostMission = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.AbandonedOutpostMission.ClientReadInitial(msg) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.AbandonedOutpostMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.AbandonedOutpostMission.EndMissionSpecific(completed) end

---@protected
---@param character CS.Barotrauma.Character
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.AbandonedOutpostMission.InitCharacter(character, element) end

---@private
---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.AbandonedOutpostMission.InitItems(submarine) end

---@protected
---@param humanPrefab CS.Barotrauma.HumanPrefab
---@param element CS.System.Xml.Linq.XElement
---@param submarine CS.Barotrauma.Submarine
---@return CS.Barotrauma.Character
function CS.Barotrauma.AbandonedOutpostMission.LoadHuman(humanPrefab, element, submarine) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.AbandonedOutpostMission.StartMissionSpecific(level) end

---@private
function CS.Barotrauma.AbandonedOutpostMission.TrackKillTargetCount() end

---@protected
---@param deltaTime number
function CS.Barotrauma.AbandonedOutpostMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.AbilityAfflictionCharacter: CS.Barotrauma.Abilities.AbilityObject
---@field Affliction CS.Barotrauma.Affliction
---@field Character CS.Barotrauma.Character
---@overload fun(affliction: CS.Barotrauma.Affliction, character: CS.Barotrauma.Character): CS.Barotrauma.AbilityAfflictionCharacter
CS.Barotrauma.AbilityAfflictionCharacter = {}

---@class CS.Barotrauma.AbilityAttackerSubmarine: CS.Barotrauma.Abilities.AbilityObject
---@field Character CS.Barotrauma.Character
---@field Submarine CS.Barotrauma.Submarine
---@overload fun(character: CS.Barotrauma.Character, submarine: CS.Barotrauma.Submarine): CS.Barotrauma.AbilityAttackerSubmarine
CS.Barotrauma.AbilityAttackerSubmarine = {}

---@class CS.Barotrauma.AbilityCharacterKill: CS.Barotrauma.Abilities.AbilityObject
---@field Character CS.Barotrauma.Character
---@field Killer CS.Barotrauma.Character
---@overload fun(character: CS.Barotrauma.Character, killer: CS.Barotrauma.Character): CS.Barotrauma.AbilityCharacterKill
CS.Barotrauma.AbilityCharacterKill = {}

---@class CS.Barotrauma.AbilityCharacterKiller: CS.Barotrauma.Abilities.AbilityObject
---@field Character CS.Barotrauma.Character
---@overload fun(character: CS.Barotrauma.Character): CS.Barotrauma.AbilityCharacterKiller
CS.Barotrauma.AbilityCharacterKiller = {}

---@class CS.Barotrauma.AbilityCharacterLoot: CS.Barotrauma.Abilities.AbilityObject
---@field Character CS.Barotrauma.Character
---@overload fun(character: CS.Barotrauma.Character): CS.Barotrauma.AbilityCharacterLoot
CS.Barotrauma.AbilityCharacterLoot = {}

---@enum CS.Barotrauma.AbilityEffectType
CS.Barotrauma.AbilityEffectType = {
    Undefined = 0,
    None = 1,
    OnAttack = 2,
    OnAttackResult = 3,
    OnAttacked = 4,
    OnAttackedResult = 5,
    OnGainSkillPoint = 6,
    OnAllyGainSkillPoint = 7,
    OnRepairComplete = 8,
    OnItemFabricationSkillGain = 9,
    OnItemFabricatedAmount = 10,
    OnItemFabricatedIngredients = 11,
    OnAllyItemFabricatedAmount = 12,
    OnOpenItemContainer = 13,
    OnUseRangedWeapon = 14,
    OnReduceAffliction = 15,
    OnAddDamageAffliction = 16,
    OnRagdoll = 17,
    OnRoundEnd = 18,
    OnLootCharacter = 19,
    OnAnyMissionCompleted = 20,
    OnAllMissionsCompleted = 21,
    OnGiveOrder = 22,
    OnCrewKillCharacter = 23,
    OnKillCharacter = 24,
    OnDieToCharacter = 25,
    OnAllyGainMissionExperience = 26,
    OnGainMissionExperience = 27,
    OnGainMissionMoney = 28,
    OnCrewGainMissionReputation = 29,
    OnLocationDiscovered = 30,
    OnItemDeconstructed = 31,
    OnItemDeconstructedByAlly = 32,
    OnItemDeconstructedMaterial = 33,
    OnItemDeconstructedInventory = 34,
    OnStopTinkering = 35,
    OnItemPicked = 36,
    OnItemSelected = 37,
    OnGeneticMaterialCombinedOrRefined = 38,
    OnCrewGeneticMaterialCombinedOrRefined = 39,
    AfterSubmarineAttacked = 40,
    OnApplyTreatment = 41,
    OnStatusEffectIdentifier = 42,
    OnRepairedOutsideLeak = 43,
    OnLocationVisited = 44,
}

--- AbilityFlags are a set of toggleable flags that can be applied to characters.
---@enum CS.Barotrauma.AbilityFlags
CS.Barotrauma.AbilityFlags = {
    None = 0,
    MustWalk = 1,
    ImmuneToPressure = 2,
    IgnoredByEnemyAI = 4,
    MoveNormallyWhileDragging = 8,
    CanTinker = 16,
    CanTinkerFabricatorsAndDeconstructors = 32,
    TinkeringPowersDevices = 64,
    GainSkillPastMaximum = 128,
    RetainExperienceForNewCharacter = 256,
    AllowSecondOrderedTarget = 512,
    AlwaysStayConscious = 1024,
    CanNotDieToAfflictions = 2048,
}

---@class CS.Barotrauma.AbilityOrderedCharacter: CS.Barotrauma.Abilities.AbilityObject
---@field Character CS.Barotrauma.Character
---@overload fun(character: CS.Barotrauma.Character): CS.Barotrauma.AbilityOrderedCharacter
CS.Barotrauma.AbilityOrderedCharacter = {}

--- ActionTypes define when a StatusEffect is executed.
---@enum CS.Barotrauma.ActionType
CS.Barotrauma.ActionType = {
    Always = 0,
    OnPicked = 1,
    OnUse = 2,
    OnSecondaryUse = 3,
    OnWearing = 4,
    OnContaining = 5,
    OnContained = 6,
    OnNotContained = 7,
    OnActive = 8,
    OnFailure = 9,
    OnBroken = 10,
    OnDeath = 10,
    OnFire = 11,
    InWater = 12,
    NotInWater = 13,
    OnImpact = 14,
    OnEating = 15,
    OnDamaged = 16,
    OnSevered = 17,
    OnProduceSpawned = 18,
    OnOpen = 19,
    OnClose = 20,
    OnSpawn = 21,
    OnSuccess = 22,
    OnAbility = 23,
    OnInserted = 24,
    OnRemoved = 25,
    OnDeconstructing = 26,
    OnDeconstructed = 27,
    Undefined = 28,
    OnEquippedAsProsthetic = 29,
    OnTreatment = 30,
    OnLatched = 31,
}

---@class CS.Barotrauma.ActiveTeamChange
---@field AggressiveBehavior boolean
---@field DesiredTeamId CS.Barotrauma.CharacterTeamType
---@field TeamChangePriority CS.Barotrauma.ActiveTeamChange.TeamChangePriorities
---@overload fun(desiredTeamId: CS.Barotrauma.CharacterTeamType, teamChangePriority: CS.Barotrauma.ActiveTeamChange.TeamChangePriorities, aggressiveBehavior?: boolean): CS.Barotrauma.ActiveTeamChange
CS.Barotrauma.ActiveTeamChange = {}

---@enum CS.Barotrauma.ActiveTeamChange.TeamChangePriorities
CS.Barotrauma.ActiveTeamChange.TeamChangePriorities = {
    Base = 0,
    Willful = 1,
    Absolute = 2,
}

--- A command that removes and unremoves map entities ItemPrefab StructurePrefab SubEditorScreen
---@class CS.Barotrauma.AddOrDeleteCommand: CS.Barotrauma.Command
---@field private CircuitBoxData CS.System.Xml.Linq.XElement[]
---@field private CloneList CS.Barotrauma.MapEntity[]
---@field private ContainedItemsCommand CS.Barotrauma.AddOrDeleteCommand[]
---@field private PreviousInventories table<CS.Barotrauma.InventorySlotItem, CS.Barotrauma.Inventory>
---@field Receivers CS.Barotrauma.MapEntity[]
---@field private WasDeleted boolean
---@overload fun(receivers: CS.Barotrauma.MapEntity[], wasDeleted: boolean, handleInventoryBehavior?: boolean): CS.Barotrauma.AddOrDeleteCommand
CS.Barotrauma.AddOrDeleteCommand = {}

---@private
---@param items CS.Barotrauma.Item[]
function CS.Barotrauma.AddOrDeleteCommand.ApplyCircuitBoxDataIfAny(items) end

function CS.Barotrauma.AddOrDeleteCommand.Cleanup() end

---@private
---@param redo boolean
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.AddOrDeleteCommand.DeleteUndelete(redo) end

function CS.Barotrauma.AddOrDeleteCommand.Execute() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.AddOrDeleteCommand.GetDescription() end

---@param master CS.Barotrauma.AddOrDeleteCommand
function CS.Barotrauma.AddOrDeleteCommand.MergeInto(master) end

---@private
---@param redo boolean
function CS.Barotrauma.AddOrDeleteCommand.Process(redo) end

function CS.Barotrauma.AddOrDeleteCommand.UnExecute() end

---@class CS.Barotrauma.AddedPunctuationLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStrs CS.Barotrauma.LocalizedString[]
---@field private punctuationSymbol string
---@operator len: integer
---@overload fun(symbol: string, ...: CS.Barotrauma.LocalizedString): CS.Barotrauma.AddedPunctuationLString
CS.Barotrauma.AddedPunctuationLString = {}

function CS.Barotrauma.AddedPunctuationLString.RetrieveValue() end

---@class CS.Barotrauma.Affliction
---@field AffectedByAttackMultipliers boolean
---@field DivideByLimbCount boolean
---@field GrainEffectStrength number
---@field Identifier CS.Barotrauma.Identifier
---@field MultiplyByMaxVitality boolean
---@field Name string
---@field NonClampedStrength number
---@field PendingGrainEffectStrength number
--- Armor penetration for status effects. Normally defined per attack, but that doesn't work on status effects.
---@field Penetration number
---@field Probability number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Strength number
---@field AppliedAsFailedTreatmentTime number
---@field AppliedAsSuccessfulTreatmentTime number
---@field DamagePerSecond number
---@field DamagePerSecondTimer number
---@field Duration number
--- Has the strength of the affliction reached FlatKarmaChangeThreshold (and the karma change been applied to the source)? Reset when the strength drops below the threshold.
---@field KarmaThresholdReached boolean
---@field PeriodicEffectTimers table<CS.Barotrauma.AfflictionPrefab.PeriodicEffect, number>
---@field Prefab CS.Barotrauma.AfflictionPrefab
---@field PreviousVitalityDecrease number
--- Which character gave this affliction
---@field Source CS.Barotrauma.Character
---@field StrengthDiminishMultiplier CS.System.ValueTuple<number, CS.Barotrauma.Affliction>
---@field private _nonClampedStrength number
---@field protected _strength number
---@field private activeEffect CS.Barotrauma.AfflictionPrefab.Effect
---@field protected activeEffectDirty boolean
---@field private fluctuationTimer number
---@field private prevActiveEffectStrength number
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private strengthTexts CS.Barotrauma.LocalizedString[]
---@overload fun(prefab: CS.Barotrauma.AfflictionPrefab, strength: number): CS.Barotrauma.Affliction
CS.Barotrauma.Affliction = {}

---@param type CS.Barotrauma.ActionType
---@param statusEffect CS.Barotrauma.StatusEffect
---@param deltaTime number
---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
function CS.Barotrauma.Affliction.ApplyStatusEffect(type, statusEffect, deltaTime, characterHealth, targetLimb) end

---@param type CS.Barotrauma.ActionType
---@param deltaTime number
---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
function CS.Barotrauma.Affliction.ApplyStatusEffects(type, deltaTime, characterHealth, targetLimb) end

---@param currentVitalityDecrease number
function CS.Barotrauma.Affliction.CalculateDamagePerSecond(currentVitalityDecrease) end

--- Copy properties here instead of using SerializableProperties (with reflection).
---@param source CS.Barotrauma.Affliction
function CS.Barotrauma.Affliction.CopyProperties(source) end

---@param multiplier number
---@param affliction CS.Barotrauma.Affliction
---@return CS.Barotrauma.Affliction
function CS.Barotrauma.Affliction.CreateMultiplied(multiplier, affliction) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Affliction.Deserialize(element) end

---@return CS.Barotrauma.AfflictionPrefab.Effect
function CS.Barotrauma.Affliction.GetActiveEffect() end

---@return number
function CS.Barotrauma.Affliction.GetAfflictionOverlayMultiplier() end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Affliction.GetBodyTint() end

---@return number
function CS.Barotrauma.Affliction.GetChromaticAberrationStrength() end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Affliction.GetFaceTint() end

---@return number
function CS.Barotrauma.Affliction.GetRadialDistortStrength() end

--- How much resistance to the specified affliction does this affliction currently give?
---@param afflictionId CS.Barotrauma.Identifier
---@param limbType CS.Barotrauma.LimbType
---@return number
function CS.Barotrauma.Affliction.GetResistance(afflictionId, limbType) end

---@return number
function CS.Barotrauma.Affliction.GetScreenBlurStrength() end

---@return number
function CS.Barotrauma.Affliction.GetScreenDistortStrength() end

---@private
---@param currentEffect CS.Barotrauma.AfflictionPrefab.Effect
---@return number
function CS.Barotrauma.Affliction.GetScreenEffectFluctuation(currentEffect) end

---@return number
function CS.Barotrauma.Affliction.GetScreenGrainStrength() end

---@return number
function CS.Barotrauma.Affliction.GetSkillMultiplier() end

---@return number
function CS.Barotrauma.Affliction.GetSpeedMultiplier() end

---@param statType CS.Barotrauma.StatTypes
---@return number
function CS.Barotrauma.Affliction.GetStatValue(statType) end

---@return CS.Barotrauma.LocalizedString
---@overload fun(strength: number, maxStrength: number): CS.Barotrauma.LocalizedString
function CS.Barotrauma.Affliction.GetStrengthText() end

---@private
---@return CS.Barotrauma.AfflictionPrefab.Effect
function CS.Barotrauma.Affliction.GetViableEffect() end

---@param characterHealth CS.Barotrauma.CharacterHealth
---@return number
---@overload fun(characterHealth: CS.Barotrauma.CharacterHealth, strength: number): number
function CS.Barotrauma.Affliction.GetVitalityDecrease(characterHealth) end

---@param flagType CS.Barotrauma.AbilityFlags
---@return boolean
function CS.Barotrauma.Affliction.HasFlag(flagType) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Affliction.Serialize(element) end

--- Use this method to skip clamping and additional logic of the setters. Ideally we would keep this private, but doing so would require too much refactoring.
---@param strength number
function CS.Barotrauma.Affliction.SetStrength(strength) end

---@param afflictedCharacter CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Affliction.ShouldShowIcon(afflictedCharacter) end

---@return string
function CS.Barotrauma.Affliction.ToString() end

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.Affliction.Update(characterHealth, targetLimb, deltaTime) end

--- Gives an affliction to a specific character.
---@class CS.Barotrauma.AfflictionAction: CS.Barotrauma.EventAction
---@field Affliction CS.Barotrauma.Identifier
---@field LimbType CS.Barotrauma.LimbType
---@field MultiplyByMaxVitality boolean
---@field Strength number
---@field TargetTag CS.Barotrauma.Identifier
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.AfflictionAction
CS.Barotrauma.AfflictionAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.AfflictionAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.AfflictionAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.AfflictionAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.AfflictionAction.Update(deltaTime) end

--- A special affliction type that increases the character's Bloodloss affliction with a rate relative to the strength of the bleeding.
---@class CS.Barotrauma.AfflictionBleeding: CS.Barotrauma.Affliction
---@overload fun(prefab: CS.Barotrauma.AfflictionPrefab, strength: number): CS.Barotrauma.AfflictionBleeding
CS.Barotrauma.AfflictionBleeding = {}

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.AfflictionBleeding.Update(characterHealth, targetLimb, deltaTime) end

--- A special affliction type that gradually makes the character turn into another type of character. See AfflictionPrefabHusk for more details.
---@class CS.Barotrauma.AfflictionHusk: CS.Barotrauma.Affliction
---@field private ActiveThreshold number
---@field private DormantThreshold number
---@field State CS.Barotrauma.AfflictionHusk.InfectionState
---@field Strength number
---@field private TransformThresholdOnDeath number
---@field private TransitionThreshold number
---@field HuskPrefab CS.Barotrauma.AfflictionPrefabHusk
---@field private character CS.Barotrauma.Character
---@field private damageCooldownTimer number
---@field private highestStrength number
---@field private huskAppendage CS.Barotrauma.Limb[]
---@field private prevDisplayedMessage CS.Barotrauma.AfflictionHusk.InfectionState | nil
---@field private state CS.Barotrauma.AfflictionHusk.InfectionState
---@field private stun boolean
---@field private subscribedToDeathEvent boolean
---@field private DamageCooldown number
---@overload fun(prefab: CS.Barotrauma.AfflictionPrefab, strength: number): CS.Barotrauma.AfflictionHusk
CS.Barotrauma.AfflictionHusk = {}

function CS.Barotrauma.AfflictionHusk.ActivateHusk() end

---@private
---@param deltaTime number
function CS.Barotrauma.AfflictionHusk.ApplyDamage(deltaTime) end

---@param character CS.Barotrauma.Character
---@param matchingAffliction CS.Barotrauma.AfflictionPrefabHusk
---@param huskedSpeciesName CS.Barotrauma.Identifier
---@param appendageDefinition CS.Barotrauma.ContentXElement
---@param ragdoll CS.Barotrauma.Ragdoll
---@return CS.Barotrauma.Limb[]
function CS.Barotrauma.AfflictionHusk.AttachHuskAppendage(character, matchingAffliction, huskedSpeciesName, appendageDefinition, ragdoll) end

---@private
---@param character CS.Barotrauma.Character
---@param causeOfDeath CS.Barotrauma.CauseOfDeath
function CS.Barotrauma.AfflictionHusk.CharacterDead(character, causeOfDeath) end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.AfflictionHusk.CreateAIHusk() end

---@private
function CS.Barotrauma.AfflictionHusk.DeactivateHusk() end

---@param character CS.Barotrauma.CharacterParams
---@param prefab CS.Barotrauma.AfflictionPrefabHusk
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.AfflictionHusk.GetHuskedSpeciesName(character, prefab) end

---@param character CS.Barotrauma.CharacterParams
---@param prefab CS.Barotrauma.AfflictionPrefabHusk
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.AfflictionHusk.GetNonHuskedSpeciesName(character, prefab) end

function CS.Barotrauma.AfflictionHusk.UnsubscribeFromDeathEvent() end

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.AfflictionHusk.Update(characterHealth, targetLimb, deltaTime) end

---@private
function CS.Barotrauma.AfflictionHusk.UpdateMessages() end

---@enum CS.Barotrauma.AfflictionHusk.InfectionState
CS.Barotrauma.AfflictionHusk.InfectionState = {
    Initial = 0,
    Dormant = 1,
    Transition = 2,
    Active = 3,
    Final = 4,
}

--- AfflictionPrefab is a prefab that defines a type of affliction that can be applied to a character. There are multiple sub-types of afflictions such as AfflictionPrefabHusk, AfflictionPsychosis and AfflictionBleeding that can be used for additional functionality. When defining a new affliction, the type will be determined by the element name.
---@class CS.Barotrauma.AfflictionPrefab: CS.Barotrauma.PrefabWithUintIdentifier
--- The speed of the affliction overlay animation. Only applicable with AfflictionOverlayAnimated, and the overlay has to be a spritesheet so there's something to animate.
---@field AfflictionOverlayAnimSpeed number
---@field BiteWounds CS.Barotrauma.AfflictionPrefab
---@field Bleeding CS.Barotrauma.AfflictionPrefab
---@field Bloodloss CS.Barotrauma.AfflictionPrefab
---@field Burn CS.Barotrauma.AfflictionPrefab
---@field Effects fun(): CS.Barotrauma.AfflictionPrefab.Effect
--- Can this affliction be treated with some item?
---@field HasTreatments boolean
---@field HuskInfection CS.Barotrauma.AfflictionPrefab
---@field ImpactDamage CS.Barotrauma.AfflictionPrefab
---@field InternalDamage CS.Barotrauma.AfflictionPrefab
---@field JovianRadiation CS.Barotrauma.AfflictionPrefab
---@field List fun(): CS.Barotrauma.AfflictionPrefab
---@field OrganDamage CS.Barotrauma.AfflictionPrefab
---@field OxygenLow CS.Barotrauma.AfflictionPrefab
---@field PeriodicEffects CS.Barotrauma.AfflictionPrefab.PeriodicEffect[]
---@field Pressure CS.Barotrauma.AfflictionPrefab
---@field RadiationSickness CS.Barotrauma.AfflictionPrefab
---@field Stun CS.Barotrauma.AfflictionPrefab
--- A list of species this affliction is allowed to affect.
---@field TargetSpecies CS.Barotrauma.Identifier[]
---@field TreatmentSuitabilities table<CS.Barotrauma.Identifier, number>
---@field AchievementOnReceived CS.Barotrauma.Identifier
--- Steam achievement given when the affliction is removed from the controlled character.
---@field AchievementOnRemoved CS.Barotrauma.Identifier
--- How high the strength has to be for the affliction to take effect
---@field ActivationThreshold number
--- If set to true, this affliction can affect characters that are marked as machines, such as the Fractal Guardian.
---@field AffectMachines boolean
--- Should the affliction be affected by damage multipliers on an attack (e.g. when the attacker has talents that boost damage). By default, afflictions defined as buffs aren't affected.
---@field AffectedByAttackMultipliers boolean
--- A sprite that covers the affected player's entire screen when this affliction is active. Its opacity is controlled by the active effect's MinAfflictionOverlayAlphaMultiplier and MaxAfflictionOverlayAlphaMultiplier
---@field AfflictionOverlay CS.Barotrauma.Sprite
--- If set to true and the affliction has an AfflictionOverlay element, the overlay's opacity will be strictly proportional to its strength. Otherwise, the overlay's opacity will be determined based on its activation threshold and effects.
---@field AfflictionOverlayAlphaIsLinear boolean
--- Arbitrary string that is used to identify the type of the affliction.
---@field AfflictionType CS.Barotrauma.Identifier
--- The minimum cost of healing this affliction at the medical clinic.
---@field BaseHealCost integer
--- Opacity of the burn effect (darker tint) on limbs affected by this affliction. 1 = full strength.
---@field BurnOverlayAlpha number
---@field CauseOfDeathDescription CS.Barotrauma.LocalizedString
--- Opacity of the bloody damage overlay on limbs affected by this affliction. 1 = full strength.
---@field DamageOverlayAlpha number
--- Should damage particles be emitted when a character receives this affliction? Only relevant if the affliction is of the type "bleeding" or "damage".
---@field DamageParticles boolean
---@field Descriptions CS.Barotrauma.AfflictionPrefab.Description[]
--- The duration of the affliction, in seconds. If set to 0, the affliction does not expire.
---@field Duration number
--- How much karma changes when the strength of the affliction reaches FlatKarmaChangeThreshold. Negative = penalty, positive = reward. Not per strength, but a flat amount (same sign convention as KarmaChangeOnApplied, i.e. -10 is roughly equivalent to 10 damage).
---@field FlatKarmaChange number
--- When the strength of the affliction reaches this value, the character who caused the affliction (Source) gets a one-time karma change defined by FlatKarmaChange. If the change is negative (= a penalty), AI characters also react to it as if they were attacked by the source. 0 = applied when any amount of the affliction is applied. Applied again if the strength drops below the threshold (or the affliction is removed) and then reaches it again. Intended for afflictions that grow by themselves after being applied (e.g. husk infection), or that only become dangerous when stacked high enough (e.g. overdoses).
---@field FlatKarmaChangeThreshold number
--- The strength of the radiation grain effect to apply when the strength of this affliction increases.
---@field GrainBurst number
--- How much each unit of this affliction's strength will add to the cost of healing at the medical clinic.
---@field HealCostMultiplier number
--- If set to true, this affliction can be healed at the medical clinic.
---@field HealableInMedicalClinic boolean
--- If set to true, this affliction's icon will be hidden from the HUD after 5 seconds.
---@field HideIconAfterDelay boolean
--- An icon that’s used in the UI to represent this affliction.
---@field Icon CS.Barotrauma.Sprite
--- A gradient that defines which color to render this affliction's icon with, based on the affliction's current strength.
---@field IconColors CS.Microsoft.Xna.Framework.Color[]
--- Bots will not try to treat the affliction if the character has any of these afflictions
---@field IgnoreTreatmentIfAfflictedBy fun(): CS.Barotrauma.Identifier
--- If the affliction doesn't affect individual limbs, this attribute determines where the game will render the affliction's indicator when viewed in the in-game health UI. For example, the psychosis indicator is rendered on the head, and low oxygen is rendered on the torso.
---@field IndicatorLimb CS.Barotrauma.LimbType
--- If set to true, the game will recognize this affliction as a buff. This means, among other things, that bots won't attempt to treat it, and the health UI will render the affected limb in green rather than red.
---@field IsBuff boolean
--- How much karma changes when a player applies this affliction to someone (per strength of the affliction)
---@field KarmaChangeOnApplied number
--- If set to true, the affliction affects individual limbs. Otherwise, it affects the whole character.
---@field LimbSpecific boolean
--- The maximum strength this affliction can have.
---@field MaxStrength number
--- A modifier that affects how much medical skill is increased when you apply this affliction on a target. If the affliction causes damage or is of the 'poison' or 'paralysis' type, the skill is increased only when the target is hostile, and the modifier is multiplied by the amount of vitality the enemy lost. If the affliction is of the 'buff' type, the skill is increased only when the target is friendly, and the modifier is multiplied by the strength of the affliction the target gained.
---@field MedicalSkillGain number
---@field Name CS.Barotrauma.LocalizedString
--- If set to true, this affliction will not persist between rounds.
---@field ResetBetweenRounds boolean
---@field SelfCauseOfDeathDescription CS.Barotrauma.LocalizedString
--- If set to false, the health UI will not show the strength of the affliction as a bar under its indicator.
---@field ShowBarInHealthMenu boolean
--- Should the affliction's description be included in the tooltips on the affliction icons above the health bar?
---@field ShowDescriptionInTooltip boolean
--- How high the strength has to be for the affliction icon to be shown in the UI
---@field ShowIconThreshold number
--- How high the strength has to be for the affliction icon to be shown to others with a health scanner or via the health interface
---@field ShowIconToOthersThreshold number
--- How high the strength has to be for the affliction icon to be shown with a health scanner
---@field ShowInHealthScannerThreshold number
--- Can be set to the identifier of another affliction to make this affliction reuse the same name and description.
---@field TranslationIdentifier CS.Barotrauma.Identifier
--- How strong the affliction needs to be for treatment suggestions to be shown in the health interface. Defaults to TreatmentThreshold.
---@field TreatmentSuggestionThreshold number
--- How strong the affliction needs to be before bots attempt to treat it. Also effects when the affliction is shown in the suitable treatments list.
---@field TreatmentThreshold number
--- Does the affliction need to have caused some amount of vitality loss for bots to consider treating it? Normally bots use vitality loss as a way to determine what kind of injuries need treatment, but some afflictions (e.g. poisons, infections) might require treatment regardless of the vitality loss. If disabled, the bots will use the strength of the affliction to evaluate the severity instead of the vitality loss. Defaults to true for all afflictions that aren't of the type Paralysis, Poison or HuskInfection.
---@field VitalityLossRequiredForTreatment boolean
--- A modifier that affects how much weapons skill is increased when you apply the affliction on a target. Multiplied by the amount of vitality the enemy lost. The skill is increased only when the target is hostile.
---@field WeaponsSkillGain number
---@field private configElement CS.Barotrauma.ContentXElement
---@field private constructor CS.System.Reflection.ConstructorInfo
---@field private defaultDescription CS.Barotrauma.LocalizedString
--- Effects to apply at various strength levels. Only one effect can be applied at any given moment, so their ranges should be defined with no overlap.
---@field private effects CS.Barotrauma.AfflictionPrefab.Effect[]
--- PeriodicEffect applies StatusEffects to the character periodically.
---@field private periodicEffects CS.Barotrauma.AfflictionPrefab.PeriodicEffect[]
---@field AlienInfectionType CS.Barotrauma.Identifier
---@field BleedingType CS.Barotrauma.Identifier
---@field BurnType CS.Barotrauma.Identifier
---@field DamageType CS.Barotrauma.Identifier
---@field DisguisedAsHuskType CS.Barotrauma.Identifier
---@field EMPType CS.Barotrauma.Identifier
---@field InvertControlsType CS.Barotrauma.Identifier
---@field ParalysisType CS.Barotrauma.Identifier
---@field PoisonType CS.Barotrauma.Identifier
---@field Prefabs fun(): CS.Barotrauma.AfflictionPrefab
---@field SpaceHerpesType CS.Barotrauma.Identifier
---@field StunType CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.AfflictionsFile, type: CS.System.Type): CS.Barotrauma.AfflictionPrefab
CS.Barotrauma.AfflictionPrefab = {}

--- Removes all the effects of the prefab (including the sounds and other assets defined in them). Note that you need to call LoadAllEffectsAndTreatmentSuitabilities before trying to use the affliction again!
function CS.Barotrauma.AfflictionPrefab.ClearAllEffects() end

---@private
function CS.Barotrauma.AfflictionPrefab.ClearEffects() end

function CS.Barotrauma.AfflictionPrefab.Dispose() end

---@param currentStrength number
---@return CS.Barotrauma.AfflictionPrefab.Effect
function CS.Barotrauma.AfflictionPrefab.GetActiveEffect(currentStrength) end

---@param strength number
---@param targetType CS.Barotrauma.AfflictionPrefab.Description.TargetType
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.AfflictionPrefab.GetDescription(strength, targetType) end

---@param item CS.Barotrauma.Item
---@return number
function CS.Barotrauma.AfflictionPrefab.GetTreatmentSuitability(item) end

---@param strength number
---@param source CS.Barotrauma.Character
---@return CS.Barotrauma.Affliction
function CS.Barotrauma.AfflictionPrefab.Instantiate(strength, source) end

--- Should be called before each round: loads all StatusEffects and refreshes treatment suitabilities.
function CS.Barotrauma.AfflictionPrefab.LoadAllEffectsAndTreatmentSuitabilities() end

---@private
function CS.Barotrauma.AfflictionPrefab.LoadEffects() end

---@private
function CS.Barotrauma.AfflictionPrefab.RefreshTreatmentSuitabilities() end

function CS.Barotrauma.AfflictionPrefab.ReloadSoundsIfNeeded() end

---@return string
function CS.Barotrauma.AfflictionPrefab.ToString() end

---@class CS.Barotrauma.AfflictionPrefab.Description
---@field MaxStrength number
---@field MinStrength number
---@field Target CS.Barotrauma.AfflictionPrefab.Description.TargetType
---@field Text CS.Barotrauma.LocalizedString
---@field TextTag CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement, affliction: CS.Barotrauma.AfflictionPrefab): CS.Barotrauma.AfflictionPrefab.Description
CS.Barotrauma.AfflictionPrefab.Description = {}

---@enum CS.Barotrauma.AfflictionPrefab.Description.TargetType
CS.Barotrauma.AfflictionPrefab.Description.TargetType = {
    Any = 0,
    Self = 1,
    OtherCharacter = 2,
}

---@class CS.Barotrauma.AfflictionPrefab.Effect
---@field ConvulseAmount number
---@field DialogFlag CS.Barotrauma.Identifier
---@field GrainColor CS.Microsoft.Xna.Framework.Color
---@field MaxAfflictionOverlayAlphaMultiplier number
---@field MaxBodyTint CS.Microsoft.Xna.Framework.Color
---@field MaxBuffMultiplier number
---@field MaxChromaticAberration number
---@field MaxFaceTint CS.Microsoft.Xna.Framework.Color
---@field MaxGrainStrength number
---@field MaxRadialDistort number
---@field MaxResistance number
---@field MaxScreenBlur number
---@field MaxScreenDistort number
---@field MaxSkillMultiplier number
---@field MaxSpeedMultiplier number
---@field MaxStrength number
---@field MaxVitalityDecrease number
---@field MinAfflictionOverlayAlphaMultiplier number
---@field MinBodyTint CS.Microsoft.Xna.Framework.Color
---@field MinBuffMultiplier number
---@field MinChromaticAberration number
---@field MinFaceTint CS.Microsoft.Xna.Framework.Color
---@field MinGrainStrength number
---@field MinRadialDistort number
---@field MinResistance number
---@field MinScreenBlur number
---@field MinScreenDistort number
---@field MinSkillMultiplier number
---@field MinSpeedMultiplier number
---@field MinStrength number
---@field MinVitalityDecrease number
---@field MultiplyByMaxVitality boolean
---@field ScreenEffectFluctuationFrequency number
---@field StrengthChange number
---@field Tag CS.Barotrauma.Identifier
---@field ThermalOverlayColor CS.Microsoft.Xna.Framework.Color
---@field ThermalOverlayRange number
---@field AfflictionAbilityFlags CS.Barotrauma.AbilityFlags
---@field AfflictionStatValues table<CS.Barotrauma.StatTypes, CS.Barotrauma.AfflictionPrefab.Effect.AppliedStatValue>
---@field BlockTransformation CS.Barotrauma.Identifier[]
---@field ResistanceFor CS.Barotrauma.Identifier[]
---@field ResistanceLimbs CS.Barotrauma.LimbType[]
---@field StatusEffects CS.Barotrauma.StatusEffect[]
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.AfflictionPrefab.Effect
CS.Barotrauma.AfflictionPrefab.Effect = {}

---@param affliction CS.Barotrauma.Affliction
---@return number
---@overload fun(strength: number): number
function CS.Barotrauma.AfflictionPrefab.Effect.GetStrengthFactor(affliction) end

---@class CS.Barotrauma.AfflictionPrefab.Effect.AppliedStatValue
---@field MaxValue number
---@field MinValue number
---@field StatType CS.Barotrauma.StatTypes
---@field private Value number
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.AfflictionPrefab.Effect.AppliedStatValue
CS.Barotrauma.AfflictionPrefab.Effect.AppliedStatValue = {}

---@class CS.Barotrauma.AfflictionPrefab.PeriodicEffect
---@field MaxInterval number
---@field MaxStrength number
---@field MinInterval number
---@field MinStrength number
---@field StatusEffects CS.Barotrauma.StatusEffect[]
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.AfflictionPrefab.PeriodicEffect
CS.Barotrauma.AfflictionPrefab.PeriodicEffect = {}

--- AfflictionPrefabHusk is a special type of affliction that has added functionality for husk infection.
---@class CS.Barotrauma.AfflictionPrefabHusk: CS.Barotrauma.AfflictionPrefab
--- The minimum strength at which husk infection will be in the active stage. It must be greater than or equal to DormantThreshold and less than or equal to TransitionThreshold.
---@field ActiveThreshold number
---@field AttachLimbId integer
---@field AttachLimbName string
---@field AttachLimbType CS.Barotrauma.LimbType
--- If set to true, affected characters will have their speech impeded once the affliction reaches the dormant stage.
---@field CauseSpeechImpediment boolean
--- If set to true, affected players will retain control of their character after transforming into a husk.
---@field ControlHusk boolean
--- The minimum strength at which husk infection will be in the dormant stage. It must be less than or equal to ActiveThreshold.
---@field DormantThreshold number
--- The species of husk to convert the affected character to once husk infection reaches its final stage.
---@field HuskedSpeciesName CS.Barotrauma.Identifier
--- If set to false, affected characters will no longer require air once the affliction reaches the active stage.
---@field NeedsAir boolean
--- If set to true, the affected player will see on-screen messages describing husk infection symptoms and affected bots will speak about their current husk infection stage.
---@field SendMessages boolean
--- If set to true, all buffs are transferred to the converted character after husk transformation is complete.
---@field TransferBuffs boolean
--- The minimum strength the affliction must have for the affected character to transform into a husk upon death.
---@field TransformThresholdOnDeath number
--- The minimum strength at which husk infection will be in its final stage. It must be greater than or equal to ActiveThreshold.
---@field TransitionThreshold number
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.AfflictionsFile, type: CS.System.Type): CS.Barotrauma.AfflictionPrefabHusk
CS.Barotrauma.AfflictionPrefabHusk = {}

--- A special affliction type that makes the character see and hear things that aren't there.
---@class CS.Barotrauma.AfflictionPsychosis: CS.Barotrauma.Affliction
---@field CurrentFloodType CS.Barotrauma.AfflictionPsychosis.FloodType
---@field private createFireSourceTimer number
---@field private createFloodTimer number
---@field private currentFloodDuration number
---@field private currentFloodState number
---@field private currentFloodType CS.Barotrauma.AfflictionPsychosis.FloodType
---@field private fakeBrokenInterval number
---@field private fakeBrokenTimer number
---@field private fakeFireSources CS.Barotrauma.DummyFireSource[]
---@field private invisibleCharacterInterval number
---@field private invisibleCharacterTimer number
---@field private soundTimer number
---@field private MaxFakeFireSourceInterval number
---@field private MaxFakeFireSources integer
---@field private MaxFloodInterval number
---@field private MaxSoundInterval number
---@field private MinFakeFireSourceInterval number
---@field private MinFloodInterval number
---@field private MinSoundInterval number
---@overload fun(prefab: CS.Barotrauma.AfflictionPrefab, strength: number): CS.Barotrauma.AfflictionPsychosis
CS.Barotrauma.AfflictionPsychosis = {}

---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.AfflictionPsychosis.ShouldFakeBrokenItem(item) end

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.AfflictionPsychosis.Update(characterHealth, targetLimb, deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.AfflictionPsychosis.UpdateFakeBroken(deltaTime) end

---@private
---@param character CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.AfflictionPsychosis.UpdateFires(character, deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.AfflictionPsychosis.UpdateFloods(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.AfflictionPsychosis.UpdateInvisibleCharacters(deltaTime) end

---@private
---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.AfflictionPsychosis.UpdateProjSpecific(characterHealth, targetLimb, deltaTime) end

---@private
---@param character CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.AfflictionPsychosis.UpdateSounds(character, deltaTime) end

---@enum CS.Barotrauma.AfflictionPsychosis.FloodType
CS.Barotrauma.AfflictionPsychosis.FloodType = {
    None = 0,
    Minor = 1,
    Major = 2,
    HideFlooding = 3,
}

--- A special affliction type that periodically inverts the character's controls and stuns the character. The frequency and duration of the effects increases the higher the strength of the affliction is.
---@class CS.Barotrauma.AfflictionSpaceHerpes: CS.Barotrauma.Affliction
---@field private invertControlsCooldown number
---@field private invertControlsTimer number
---@field private invertControlsToggleTimer number
---@field private stunCoolDown number
---@overload fun(prefab: CS.Barotrauma.AfflictionPrefab, strength: number): CS.Barotrauma.AfflictionSpaceHerpes
CS.Barotrauma.AfflictionSpaceHerpes = {}

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.AfflictionSpaceHerpes.Update(characterHealth, targetLimb, deltaTime) end

---@class CS.Barotrauma.AfflictionsFile: CS.Barotrauma.ContentFile
---@field private afflictionTypes fun(): CS.System.Type
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.AfflictionsFile
CS.Barotrauma.AfflictionsFile = {}

---@private
---@param element CS.Barotrauma.ContentXElement
---@param type CS.System.Type
---@return CS.Barotrauma.AfflictionPrefab
function CS.Barotrauma.AfflictionsFile.CreatePrefab(element, type) end

function CS.Barotrauma.AfflictionsFile.LoadFile() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param overriding boolean
function CS.Barotrauma.AfflictionsFile.ParseElement(element, overriding) end

function CS.Barotrauma.AfflictionsFile.Sort() end

function CS.Barotrauma.AfflictionsFile.UnloadFile() end

---@enum CS.Barotrauma.Alignment
CS.Barotrauma.Alignment = {
    CenterX = 1,
    Left = 2,
    Right = 4,
    CenterY = 8,
    Center = 9,
    CenterLeft = 10,
    CenterRight = 12,
    Top = 16,
    TopCenter = 17,
    TopLeft = 18,
    TopRight = 20,
    Bottom = 32,
    BottomCenter = 33,
    BottomLeft = 34,
    BottomRight = 36,
    Any = 63,
}

---@enum CS.Barotrauma.Anchor
CS.Barotrauma.Anchor = {
    TopLeft = 0,
    TopCenter = 1,
    TopRight = 2,
    CenterLeft = 3,
    Center = 4,
    CenterRight = 5,
    BottomLeft = 6,
    BottomCenter = 7,
    BottomRight = 8,
}

---@class CS.Barotrauma.AnimController: CS.Barotrauma.Ragdoll
---@field AimSourcePos CS.Microsoft.Xna.Framework.Vector2
---@field AimSourceSimPos CS.Microsoft.Xna.Framework.Vector2
---@field AimSourceWorldPos CS.Microsoft.Xna.Framework.Vector2
---@field protected Aiming boolean
--- Note: creates a new list every time, because the params might have changed. If there is a need to access the property frequently, change the implementation to an array, where the slot is updated when the param is updated(?) Currently it's not simple to implement, since the properties are not implemented here, but in the derived classes. Would require to change the params virtual and to call the base property getter/setter or something.
---@field AllAnimParams CS.Barotrauma.AnimationParams[]
---@field AnimationTestPose boolean
---@field ArmLength number
---@field CanWalk boolean
---@field CurrentAnimationParams CS.Barotrauma.AnimationParams
---@field CurrentGroundedParams CS.Barotrauma.GroundedMovementParams
---@field CurrentSwimParams CS.Barotrauma.SwimParams
---@field FlipLockTime number
---@field ForceSelectAnimationType CS.Barotrauma.AnimationType
---@field HeadAngle number | nil
---@field HeadPosition number | nil
---@field IsAboveFloor boolean
---@field IsAiming boolean
---@field IsAimingMelee boolean
---@field IsClimbing boolean
---@field IsMovingBackwards boolean
--- Is the character currently running or swimming fast? Note: Presupposes that the slow speed is lower than the high speed. Otherwise will give invalid results.
---@field IsMovingFast boolean
--- Is the character currently running or swimming fast? Unlike IsMovingFast, this excludes speed multipliers: i.e. a player who's not holding shift would not be considered "moving fast" even if they have some buff that makes them move fast regardless of whether they're holding shift or not.
---@field IsMovingFastWithoutSpeedMultiplier boolean
---@field IsUsingItem boolean
---@field LeftHandIKPos CS.Microsoft.Xna.Framework.Vector2
---@field Name string
---@field RightHandIKPos CS.Microsoft.Xna.Framework.Vector2
---@field RunParams CS.Barotrauma.GroundedMovementParams
--- Most of the properties in this class are read-only, but can be useful for conditionals
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field StepSize CS.Microsoft.Xna.Framework.Vector2 | nil
---@field SwimFastParams CS.Barotrauma.SwimParams
---@field SwimSlowParams CS.Barotrauma.SwimParams
---@field TorsoAngle number | nil
---@field TorsoPosition number | nil
---@field WalkParams CS.Barotrauma.GroundedMovementParams
---@field WalkPos number
---@field Anim CS.Barotrauma.AnimController.Animation
---@field protected aiming boolean
---@field protected aimingMelee boolean
---@field protected deathAnimDuration number
---@field protected deathAnimTimer number
---@field private defaultAnimations table<CS.Barotrauma.AnimationType, CS.Barotrauma.AnimationParams>
---@field protected expiredAnimations fun(): CS.Barotrauma.AnimationType
---@field protected forearmLength number
---@field protected leftShoulder CS.Barotrauma.LimbJoint
---@field private prevFootPos number
---@field private previousDirection CS.Barotrauma.Direction
--- Latest hold params per item (a character can hold 2 items at once). Only the latest params of each item are kept, so they can't pile up if HoldItem gets called when UpdateAnimationsAfterPhysicsStep doesn't (e.g. when the character is disabled).
---@field private queuedHoldParams table<CS.Barotrauma.Item, CS.Barotrauma.AnimController.HoldParams>
---@field protected rightShoulder CS.Barotrauma.LimbJoint
---@field protected tempAnimations table<CS.Barotrauma.AnimationType, CS.Barotrauma.AnimController.AnimSwap>
---@field private transformedHandlePos CS.Microsoft.Xna.Framework.Vector2[]
---@field protected upperArmLength number
---@field protected useItemTimer number
---@field protected wasAiming boolean
---@field protected wasAimingMelee boolean
CS.Barotrauma.AnimController = {}

---@param leftHandPos CS.Microsoft.Xna.Framework.Vector2
---@param rightHandPos CS.Microsoft.Xna.Framework.Vector2
---@param leftFootPos CS.Microsoft.Xna.Framework.Vector2
---@param rightFootPos CS.Microsoft.Xna.Framework.Vector2
---@param footMoveForce? number
function CS.Barotrauma.AnimController.ApplyPose(leftHandPos, rightHandPos, leftFootPos, rightFootPos, footMoveForce) end

function CS.Barotrauma.AnimController.ApplyTestPose() end

---@protected
function CS.Barotrauma.AnimController.CalculateArmLengths() end

---@protected
function CS.Barotrauma.AnimController.CheckRopeState() end

---@private
---@param deltaTime number
---@param item CS.Barotrauma.Item
---@param handlePos CS.Microsoft.Xna.Framework.Vector2[]
---@param itemPos CS.Microsoft.Xna.Framework.Vector2
---@param aim boolean
---@param holdAngle number
---@param itemAngleRelativeToHoldAngle? number
---@param aimMelee? boolean
---@param targetPos CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.AnimController.DoHoldItem(deltaTime, item, handlePos, itemPos, aim, holdAngle, itemAngleRelativeToHoldAngle, aimMelee, targetPos) end

---@param target CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.AnimController.DragCharacter(target, deltaTime) end

---@private
---@param rightHand CS.Barotrauma.Limb
---@param leftHand CS.Barotrauma.Limb
---@param heldItem CS.Barotrauma.Item
---@return number
function CS.Barotrauma.AnimController.GetAimWobble(rightHand, leftHand, heldItem) end

--- Time used to drive the aim wobble noise. The wobble affects where shots go, so for player-controlled characters in MP it needs to match between the client and the server. Timing.TotalTime differs between the processes, so we use the ID of the input frame being processed instead (the same input has the same ID on both sides).
---@private
---@return number
function CS.Barotrauma.AnimController.GetAimWobbleTime() end

---@param type CS.Barotrauma.AnimationType
---@return CS.Barotrauma.AnimationParams
function CS.Barotrauma.AnimController.GetAnimationParamsFromType(type) end

---@param useMaxSpeed boolean
---@return number
function CS.Barotrauma.AnimController.GetCurrentSpeed(useMaxSpeed) end

---@return number
function CS.Barotrauma.AnimController.GetHeightFromFloor() end

---@protected
---@param matchingType CS.Barotrauma.LimbType
---@param ignoredTypes fun(): CS.Barotrauma.LimbType
---@return CS.Barotrauma.LimbJoint
function CS.Barotrauma.AnimController.GetJoint(matchingType, ignoredTypes) end

---@protected
---@param limbTypeA CS.Barotrauma.LimbType
---@param limbTypeB CS.Barotrauma.LimbType
---@return CS.Barotrauma.LimbJoint
function CS.Barotrauma.AnimController.GetJointBetweenLimbs(limbTypeA, limbTypeB) end

---@param type CS.Barotrauma.AnimationType
---@return number
function CS.Barotrauma.AnimController.GetSpeed(type) end

---@protected
---@param p CS.Barotrauma.AnimationParams
---@param v number | nil
---@return number | nil
---@overload fun(p: CS.Barotrauma.AnimationParams, v: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.AnimController.GetValidOrNull(p, v) end

---@param rightHandPos CS.Microsoft.Xna.Framework.Vector2
---@param leftHandPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.AnimController.Grab(rightHandPos, leftHandPos) end

---@param hand CS.Barotrauma.Limb
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param armTorque? number
---@param handTorque? number
---@param maxAngularVelocity? number
function CS.Barotrauma.AnimController.HandIK(hand, pos, armTorque, handTorque, maxAngularVelocity) end

---@param deltaTime number
---@param item CS.Barotrauma.Item
---@param handlePos CS.Microsoft.Xna.Framework.Vector2[]
---@param itemPos CS.Microsoft.Xna.Framework.Vector2
---@param aim boolean
---@param holdAngle number
---@param itemAngleRelativeToHoldAngle? number
---@param aimMelee? boolean
---@param targetPos CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.AnimController.HoldItem(deltaTime, item, handlePos, itemPos, aim, holdAngle, itemAngleRelativeToHoldAngle, aimMelee, targetPos) end

---@param time? number
function CS.Barotrauma.AnimController.LockFlipping(time) end

---@param ragdollParams CS.Barotrauma.RagdollParams
function CS.Barotrauma.AnimController.Recreate(ragdollParams) end

---@param ragdollParams CS.Barotrauma.RagdollParams
function CS.Barotrauma.AnimController.RecreateAndRespawn(ragdollParams) end

---@protected
---@param head CS.Barotrauma.Limb
function CS.Barotrauma.AnimController.RotateHead(head) end

---@private
---@param animation CS.Barotrauma.AnimController.Animation
function CS.Barotrauma.AnimController.StartAnimation(animation) end

function CS.Barotrauma.AnimController.StartClimbing() end

function CS.Barotrauma.AnimController.StartUsingItem() end

---@private
---@param animation CS.Barotrauma.AnimController.Animation
function CS.Barotrauma.AnimController.StopAnimation(animation) end

function CS.Barotrauma.AnimController.StopClimbing() end

function CS.Barotrauma.AnimController.StopUsingItem() end

---@param animationType CS.Barotrauma.AnimationType
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors boolean
---@return boolean
---@return CS.Barotrauma.AnimationParams
function CS.Barotrauma.AnimController.TryLoadAnimation(animationType, file, throwErrors) end

---@param animLoadInfo CS.Barotrauma.StatusEffect.AnimLoadInfo
---@param throwErrors boolean
---@return boolean
function CS.Barotrauma.AnimController.TryLoadTemporaryAnimation(animLoadInfo, throwErrors) end

--- Simply swaps existing animation parameters as current parameters.
---@protected
---@param newParams CS.Barotrauma.AnimationParams
---@return boolean
function CS.Barotrauma.AnimController.TrySwapAnimParams(newParams) end

---@protected
---@param deltaTime number
function CS.Barotrauma.AnimController.UpdateAnim(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.AnimController.UpdateAnimations(deltaTime) end

function CS.Barotrauma.AnimController.UpdateAnimationsAfterPhysicsStep() end

---@protected
---@param deltaTime number
function CS.Barotrauma.AnimController.UpdateBlink(deltaTime) end

---@protected
function CS.Barotrauma.AnimController.UpdateClimbing() end

---@protected
---@param deltaTime number
function CS.Barotrauma.AnimController.UpdateConstantTorque(deltaTime) end

---@private
function CS.Barotrauma.AnimController.UpdateTemporaryAnimations() end

--- Makes the character do an animation that represents using/repairing some item (putting their hand on it and optionally doing some movement with the hand).
---@param allowMovement boolean
---@param handWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param handMoveAmount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.AnimController.UpdateUseItem(allowMovement, handWorldPos, handMoveAmount) end

--- Is the character moving fast enough for the fast movement animations (RunParams and SwimFastParams) to be used?
---@private
---@param takeSpeedMultiplierIntoAccount boolean
---@return boolean
function CS.Barotrauma.AnimController.UseFastMovementAnimations(takeSpeedMultiplierIntoAccount) end

---@class CS.Barotrauma.AnimController.AnimSwap
---@field AnimationType CS.Barotrauma.AnimationType
---@field IsActive boolean
---@field Priority number
---@field TemporaryAnimation CS.Barotrauma.AnimationParams
---@overload fun(temporaryAnimation: CS.Barotrauma.AnimationParams, priority: number): CS.Barotrauma.AnimController.AnimSwap
CS.Barotrauma.AnimController.AnimSwap = {}

---@enum CS.Barotrauma.AnimController.Animation
CS.Barotrauma.AnimController.Animation = {
    None = 0,
    Climbing = 1,
    UsingItem = 2,
    Struggle = 3,
    CPR = 4,
    UsingItemWhileClimbing = 5,
}

---@class CS.Barotrauma.AnimController.HoldParams
---@field Aim boolean
---@field AimMelee boolean
---@field DeltaTime number
---@field HandlePos CS.Microsoft.Xna.Framework.Vector2[]
---@field HoldAngle number
---@field Item CS.Barotrauma.Item
---@field ItemAngleRelativeToHoldAngle number
---@field ItemPos CS.Microsoft.Xna.Framework.Vector2
---@field TargetPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(DeltaTime: number, Item: CS.Barotrauma.Item, HandlePos: CS.Microsoft.Xna.Framework.Vector2[], ItemPos: CS.Microsoft.Xna.Framework.Vector2, Aim: boolean, HoldAngle: number, ItemAngleRelativeToHoldAngle: number, AimMelee: boolean, TargetPos: (CS.Microsoft.Xna.Framework.Vector2 | nil)): CS.Barotrauma.AnimController.HoldParams
CS.Barotrauma.AnimController.HoldParams = {}

---@class CS.Barotrauma.AnimationParams: CS.Barotrauma.EditableParams
---@field AnimationType CS.Barotrauma.AnimationType
---@field ArmIKStrength number
---@field CycleSpeed number
---@field FootTorque number
---@field HandIKStrength number
--- In degrees.
---@field HeadAngle number
---@field HeadAngleInRadians number
---@field HeadTorque number
---@field IsGroundedAnimation boolean
---@field IsSwimAnimation boolean
---@field Memento CS.Barotrauma.Memento<CS.Barotrauma.AnimationParams>
---@field MovementSpeed number
---@field SpeciesName CS.Barotrauma.Identifier
--- In degrees.
---@field TorsoAngle number
---@field TorsoAngleInRadians number
---@field TorsoTorque number
--- The cached animations of all the characters that have been loaded.
---@field private allAnimations table<CS.Barotrauma.Identifier, table<string, CS.Barotrauma.AnimationParams>>
---@field private errorMessages string[]
CS.Barotrauma.AnimationParams = {}

function CS.Barotrauma.AnimationParams.ClearCache() end

function CS.Barotrauma.AnimationParams.ClearHistory() end

---@param fullPath string
---@param speciesName CS.Barotrauma.Identifier
---@param animationType CS.Barotrauma.AnimationType
---@param animationParamsType CS.System.Type
---@return CS.Barotrauma.AnimationParams
function CS.Barotrauma.AnimationParams.Create(fullPath, speciesName, animationType, animationParamsType) end

---@return boolean
function CS.Barotrauma.AnimationParams.Deserialize() end

---@param filePaths fun(): string
---@param type CS.Barotrauma.AnimationType
---@return fun(): string
function CS.Barotrauma.AnimationParams.FilterAndSortFiles(filePaths, type) end

---@param speciesName CS.Barotrauma.Identifier
---@param animType CS.Barotrauma.AnimationType
---@return string
function CS.Barotrauma.AnimationParams.GetDefaultFileName(speciesName, animType) end

---@param speciesName CS.Barotrauma.Identifier
---@param animType CS.Barotrauma.AnimationType
---@return string
function CS.Barotrauma.AnimationParams.GetDefaultFilePath(speciesName, animType) end

---@param speciesName CS.Barotrauma.Identifier
---@return string
---@overload fun(root: CS.Barotrauma.ContentXElement, filePath: string): string
function CS.Barotrauma.AnimationParams.GetFolder(speciesName) end

---@param type CS.Barotrauma.AnimationType
---@param isHumanoid boolean
---@return CS.System.Type
function CS.Barotrauma.AnimationParams.GetParamTypeFromAnimType(type, isHumanoid) end

---@protected
---@param file CS.Barotrauma.ContentPath
---@param speciesName CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.AnimationParams.Load(file, speciesName) end

---@protected
---@param footAngles table<integer, number>
---@return string
function CS.Barotrauma.AnimationParams.ParseFootAngles(footAngles) end

function CS.Barotrauma.AnimationParams.Redo() end

---@return boolean
function CS.Barotrauma.AnimationParams.Serialize() end

---@protected
---@param footAngles table<integer, number>
---@param value string
function CS.Barotrauma.AnimationParams.SetFootAngles(footAngles, value) end

function CS.Barotrauma.AnimationParams.StoreSnapshot() end

function CS.Barotrauma.AnimationParams.Undo() end

---@protected
---@param newPath CS.Barotrauma.ContentPath
function CS.Barotrauma.AnimationParams.UpdatePath(newPath) end

---@protected
---@generic T
---@param generic0 userdata
---@param character CS.Barotrauma.Character
---@param animType CS.Barotrauma.AnimationType
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return T
---@overload fun(generic0: userdata, speciesName: CS.Barotrauma.Identifier, animSpecies: CS.Barotrauma.Identifier, fallbackSpecies: CS.Barotrauma.Identifier, animType: CS.Barotrauma.AnimationType, file: CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>, throwErrors?: boolean): T
function CS.Barotrauma.AnimationParams.GetAnimParams(generic0, character, animType, file, throwErrors) end

---@protected
---@generic T
---@param generic0 userdata
---@param character CS.Barotrauma.Character
---@param animType CS.Barotrauma.AnimationType
---@return T
function CS.Barotrauma.AnimationParams.GetDefaultAnimParams(generic0, character, animType) end

---@enum CS.Barotrauma.AnimationType
CS.Barotrauma.AnimationType = {
    NotDefined = 0,
    Walk = 1,
    Run = 2,
    SwimSlow = 3,
    SwimFast = 4,
    Crouch = 5,
}

---@class CS.Barotrauma.ApplicableResourceCollection
---@field Cost CS.Barotrauma.UpgradeResourceCost
---@field Count integer
---@field MatchingItems CS.Barotrauma.ItemPrefab[]
---@overload fun(matchingItems: (fun(): CS.Barotrauma.ItemPrefab), count: integer, cost: CS.Barotrauma.UpgradeResourceCost): CS.Barotrauma.ApplicableResourceCollection
CS.Barotrauma.ApplicableResourceCollection = {}

---@param cost CS.Barotrauma.UpgradeResourceCost
---@return CS.Barotrauma.ApplicableResourceCollection
function CS.Barotrauma.ApplicableResourceCollection.CreateFor(cost) end

---@class CS.Barotrauma.ArtifactEvent: CS.Barotrauma.Event
---@field DebugDrawPos CS.Microsoft.Xna.Framework.Vector2
---@field Item CS.Barotrauma.Item
---@field SpawnPending boolean
---@field SpawnPos CS.Microsoft.Xna.Framework.Vector2
---@field State integer
---@field private item CS.Barotrauma.Item
---@field private itemPrefab CS.Barotrauma.ItemPrefab
---@field private spawnPending boolean
---@field private spawnPos CS.Microsoft.Xna.Framework.Vector2
---@field private state integer
---@overload fun(prefab: CS.Barotrauma.EventPrefab, seed: integer): CS.Barotrauma.ArtifactEvent
CS.Barotrauma.ArtifactEvent = {}

---@return string
function CS.Barotrauma.ArtifactEvent.GetDebugInfo() end

---@protected
---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.ArtifactEvent.InitEventSpecific(parentSet) end

---@private
function CS.Barotrauma.ArtifactEvent.SpawnItem() end

---@return string
function CS.Barotrauma.ArtifactEvent.ToString() end

---@param deltaTime number
function CS.Barotrauma.ArtifactEvent.Update(deltaTime) end

---@class CS.Barotrauma.AssemblyExtensions
CS.Barotrauma.AssemblyExtensions = {}

---@param assembly CS.System.Reflection.Assembly
---@return fun(): CS.System.Type
function CS.Barotrauma.AssemblyExtensions.GetSafeTypes(assembly) end

--- Attacks are used to deal damage to characters, structures and items. They can be defined in the weapon components of the items or the limb definitions of the characters. The limb attacks can also be used by the player, when they control a monster or have some appendage, like a husk stinger.
---@class CS.Barotrauma.Attack
---@field AfterAttack CS.Barotrauma.AIBehaviorAfterAttack
---@field AfterAttackDelay number
---@field AfterAttackSecondary CS.Barotrauma.AIBehaviorAfterAttack
---@field AfterAttackSecondaryDelay number
---@field AfterAttackTimer number
---@field AimRotationTorque number
---@field AimWithLimbs string
---@field ApplyForceOnLimbs string
---@field ApplyForcesOnlyOnce boolean
---@field AttackTimer number
---@field AvoidFriendlyFire boolean
---@field Blink boolean
--- Only affects ai decision making. All the conditionals has to be met in order to select the attack. TODO: allow to define conditionals using any (implemented in StatusEffect -> move from there to PropertyConditional?)
---@field Conditionals CS.Barotrauma.PropertyConditional[]
---@field Context CS.Barotrauma.AttackContext
---@field CoolDown number
---@field CoolDownRandomFactor number
---@field CoolDownTimer number
---@field CreateWallDamageProjectiles boolean
---@field CurrentRandomCoolDown number
--- Used for multiplying all the damage.
---@field DamageMultiplier number
---@field DamageRange number
---@field Duration number
---@field EmitStructureDamageParticles boolean
---@field Force number
---@field FullSpeedAfterAttack boolean
---@field HasRootForce boolean
---@field HitDetectionType CS.Barotrauma.HitDetection
--- Used for multiplying the physics forces.
---@field ImpactMultiplier number
--- The attack is considered to be running from the moment it starts until the AttackTimer reaches the Duration of the attack, or until the attack lands successfully. E.g. from the moment the monster decides to lunge itself towards the target until it hits a target or until it completes that lunge.
---@field IsRunning boolean
---@field ItemDamage number
---@field LevelWallDamage number
---@field MinPreferredRange number
---@field MinRange number
---@field Name string
---@field OnlyHumans boolean
---@field Penetration number
---@field Priority number
---@field PriorityIgnoresDistance boolean
---@field Range number
--- Used for multiplying all the ranges.
---@field RangeMultiplier number
---@field Ranged boolean
---@field RequiredAngle number
---@field RequiredAngleToShoot number
---@field Retreat boolean
---@field Reverse boolean
---@field RootForceWorldEnd CS.Microsoft.Xna.Framework.Vector2
---@field RootForceWorldMiddle CS.Microsoft.Xna.Framework.Vector2
---@field RootForceWorldStart CS.Microsoft.Xna.Framework.Vector2
---@field RootTransitionEasing CS.Barotrauma.TransitionMode
---@field SecondaryCoolDown number
---@field SecondaryCoolDownTimer number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SeverLimbsProbability number
---@field SnapRopeOnNewAttack boolean
---@field SourceItem CS.Barotrauma.Item
---@field StatusEffects fun(): CS.Barotrauma.StatusEffect
---@field StructureDamage number
---@field StructureSoundType string
---@field Stun number
---@field SubmarineImpactMultiplier number
---@field SwayAmount number
---@field SwayFrequency number
---@field TargetForce number
---@field TargetForceWorld CS.Microsoft.Xna.Framework.Vector2
---@field TargetImpulse number
---@field TargetImpulseWorld CS.Microsoft.Xna.Framework.Vector2
---@field TargetLimbType CS.Barotrauma.LimbType
---@field TargetType CS.Barotrauma.AttackTarget
---@field Torque number
---@field Afflictions table<CS.Barotrauma.Affliction, CS.System.Xml.Linq.XElement>
--- The indices of the limbs that are rotated when aiming a ranged attack. Only the first limb is required to point towards the target.
---@field AimWithLimbIndices integer[]
--- The indices of the limbs Force is applied on (if none, force is applied only to the limb the attack is attached to)
---@field ForceOnLimbIndices integer[]
---@field private _damageMultiplier number | nil
---@field private _damageRange number
---@field private _itemDamage number
---@field private _levelWallDamage number
---@field private _range number
---@field private _structureDamage number
---@field private initialDamageMultiplier number
--- Particle emitter to use when the attack deals damage.
---@field private particleEmitter CS.Barotrauma.Particles.ParticleEmitter
--- Sound to play when the attack deals damage.
---@field private sound CS.Barotrauma.RoundSound
--- StatusEffects to apply when the attack triggers. StatusEffect types of 'OnUse' are executed always, 'OnFailure' only when the attack doesn't deal damage and 'OnSuccess' executes when some damage is dealt.
---@field private statusEffects CS.Barotrauma.StatusEffect[]
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.Attack
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string, sourceItem: CS.Barotrauma.Item): CS.Barotrauma.Attack
---@overload fun(damage: number, bleedingDamage: number, burnDamage: number, structureDamage: number, itemDamage: number, range?: number): CS.Barotrauma.Attack
CS.Barotrauma.Attack = {}

---@param conditionalEffectType CS.Barotrauma.ActionType
---@param attacker CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param playSound? boolean
---@param sourceBody CS.Barotrauma.PhysicsBody
---@param sourceLimb CS.Barotrauma.Limb
function CS.Barotrauma.Attack.ApplyStatusEffects(conditionalEffectType, attacker, targetLimb, worldPosition, deltaTime, playSound, sourceBody, sourceLimb) end

---@param easing? CS.Barotrauma.TransitionMode
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Attack.CalculateAttackPhase(easing) end

---@private
---@param deltaTime number
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Attack.DamageParticles(deltaTime, worldPosition) end

---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
function CS.Barotrauma.Attack.Deserialize(element, parentDebugName) end

---@param attacker CS.Barotrauma.Character
---@param target CS.Barotrauma.IDamageable
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param playSound? boolean
---@param sourceBody CS.Barotrauma.PhysicsBody
---@param sourceLimb CS.Barotrauma.Limb
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Attack.DoDamage(attacker, target, worldPosition, deltaTime, playSound, sourceBody, sourceLimb) end

---@param attacker CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param playSound? boolean
---@param sourceBody CS.Barotrauma.PhysicsBody
---@param sourceLimb CS.Barotrauma.Limb
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Attack.DoDamageToLimb(attacker, targetLimb, worldPosition, deltaTime, playSound, sourceBody, sourceLimb) end

---@private
---@param entity CS.Barotrauma.Entity
---@return CS.Barotrauma.AttackTarget
function CS.Barotrauma.Attack.GetAttackTargetTypeFromEntity(entity) end

---@private
---@param target CS.Barotrauma.ISpatialEntity
---@param sourceWorldPosition CS.Microsoft.Xna.Framework.Vector2
---@param sourceItem CS.Barotrauma.Item
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Attack.GetImpulseDirection(target, sourceWorldPosition, sourceItem) end

---@param deltaTime number
---@param multiplier? number
---@return number
function CS.Barotrauma.Attack.GetItemDamage(deltaTime, multiplier) end

---@param deltaTime number
---@return number
function CS.Barotrauma.Attack.GetLevelWallDamage(deltaTime) end

---@param multiplier number
---@return CS.Barotrauma.Affliction[]
function CS.Barotrauma.Attack.GetMultipliedAfflictions(multiplier) end

---@param deltaTime number
---@return number
function CS.Barotrauma.Attack.GetStructureDamage(deltaTime) end

--- Returns the total damage (vitality decrease) this attack causes on characters.
---@return number
function CS.Barotrauma.Attack.GetTotalCharacterDamage() end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Attack.InitProjSpecific(element) end

---@param context CS.Barotrauma.AttackContext
---@return boolean
---@overload fun(contexts: (fun(): CS.Barotrauma.AttackContext)): boolean
function CS.Barotrauma.Attack.IsValidContext(context) end

---@param targetType CS.Barotrauma.AttackTarget
---@return boolean
---@overload fun(target: CS.Barotrauma.Entity): boolean
function CS.Barotrauma.Attack.IsValidTarget(targetType) end

---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
function CS.Barotrauma.Attack.ReloadAfflictions(element, parentDebugName) end

function CS.Barotrauma.Attack.ResetAttackTimer() end

function CS.Barotrauma.Attack.ResetCoolDown() end

function CS.Barotrauma.Attack.ResetDamageMultiplier() end

---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Attack.Serialize(element) end

---@param applyRandom boolean
function CS.Barotrauma.Attack.SetCoolDown(applyRandom) end

---@param value number
function CS.Barotrauma.Attack.SetInitialDamageMultiplier(value) end

---@param user CS.Barotrauma.Character
function CS.Barotrauma.Attack.SetUser(user) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Attack.UpdateAttackTimer(deltaTime, character) end

---@param deltaTime number
function CS.Barotrauma.Attack.UpdateCoolDown(deltaTime) end

---@enum CS.Barotrauma.AttackContext
CS.Barotrauma.AttackContext = {
    Any = 0,
    Water = 1,
    Ground = 2,
    Inside = 3,
    Outside = 4,
    NotDefined = 5,
}

---@enum CS.Barotrauma.AttackPattern
CS.Barotrauma.AttackPattern = {
    Straight = 0,
    Sweep = 1,
    Circle = 2,
}

---@class CS.Barotrauma.AttackResult
---@field Damage number
--- Flat "virtual" damage that's not tied to any of the afflictions applied by the attack, e.g. when an affliction caused by someone reaches FlatKarmaChangeThreshold. Included in TotalDamageWithKarmaPenalty.
---@field FlatKarmaPenalty number
--- Total damage + the karma penalty of the afflictions (poisons etc) applied by the attack. Can be used as a measure of how harmful the attack was - only using the damage means that e.g. poisons that don't do any immediate, direct damage are not taken into account.
---@field TotalDamageWithKarmaPenalty number
---@field Afflictions CS.Barotrauma.Affliction[]
---@field AppliedDamageModifiers CS.Barotrauma.DamageModifier[]
---@field HitLimb CS.Barotrauma.Limb
---@overload fun(damage: number, appliedDamageModifiers: CS.Barotrauma.DamageModifier[]): CS.Barotrauma.AttackResult
---@overload fun(afflictions: CS.Barotrauma.Affliction[], hitLimb: CS.Barotrauma.Limb, appliedDamageModifiers: CS.Barotrauma.DamageModifier[], flatKarmaPenalty?: number): CS.Barotrauma.AttackResult
CS.Barotrauma.AttackResult = {}

--- Calculates the total damage of an attack: the real vitality damage and the "virtual" damage from karma penalties of afflictions (poisons etc).
---@private
function CS.Barotrauma.AttackResult.CalculateTotalDamageWithKarmaPenalty() end

--- Creates an attack result that doesn't do any actual damage, only a "virtual" karma penalty (e.g. when an affliction caused by someone reaches FlatKarmaChangeThreshold).
---@param karmaPenalty number
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.AttackResult.FromKarmaPenalty(karmaPenalty) end

---@enum CS.Barotrauma.AttackTarget
CS.Barotrauma.AttackTarget = {
    Any = 0,
    Character = 1,
    Structure = 2,
    Item = 4,
}

---@class CS.Barotrauma.AutoItemPlacer
---@field DefaultStartItemSet CS.Barotrauma.Identifier
---@field OutputDebugInfo boolean
CS.Barotrauma.AutoItemPlacer = {}

---@private
---@param subs fun(): CS.Barotrauma.Submarine
---@param regeneratedContainer CS.Barotrauma.Items.Components.ItemContainer
---@param skipItemProbability? number
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.AutoItemPlacer.CreateAndPlace(subs, regeneratedContainer, skipItemProbability) end

---@private
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param containers CS.Barotrauma.Items.Components.ItemContainer[]
---@param validContainer CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Items.Components.ItemContainer, CS.Barotrauma.PreferredContainer>
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.AutoItemPlacer.CreateItems(itemPrefab, containers, validContainer) end

---@private
---@param preferredContainer CS.Barotrauma.PreferredContainer
---@param allContainers fun(): CS.Barotrauma.Items.Components.ItemContainer
---@param validContainers table<CS.Barotrauma.Items.Components.ItemContainer, CS.Barotrauma.PreferredContainer>
---@param primary boolean
---@return table<CS.Barotrauma.Items.Components.ItemContainer, CS.Barotrauma.PreferredContainer>
function CS.Barotrauma.AutoItemPlacer.GetValidContainers(preferredContainer, allContainers, validContainers, primary) end

--- Spawns loot in the specified container.
---@param sub CS.Barotrauma.Submarine
---@param regeneratedContainer CS.Barotrauma.Items.Components.ItemContainer
---@param skipItemProbability? number
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.AutoItemPlacer.RegenerateLoot(sub, regeneratedContainer, skipItemProbability) end

---@param startItemSet CS.Barotrauma.Identifier | nil
function CS.Barotrauma.AutoItemPlacer.SpawnItems(startItemSet) end

---@private
---@param sub CS.Barotrauma.Submarine
---@param startItemSet CS.Barotrauma.Identifier | nil
function CS.Barotrauma.AutoItemPlacer.SpawnStartItems(sub, startItemSet) end

---@class CS.Barotrauma.AutomaticMission
---@field DisallowBetweenOtherFactionOutposts boolean
---@field LevelType CS.Barotrauma.LevelData.LevelType
--- How far from a the player's current location can the mission be triggered in? Defaults to 0 (triggers in the same location).
---@field MaxDistanceFromCurrentLocation integer
--- How far from a faction outpost can the mission be triggered in?
---@field MaxDistanceFromFactionOutpost integer
---@field MaxProbability number
---@field MaxReputation number
---@field MinProbability number
---@field MinReputation number
---@field MissionTag CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.AutomaticMission
CS.Barotrauma.AutomaticMission = {}

---@param campaignMode CS.Barotrauma.CampaignMode
---@param map CS.Barotrauma.Map
function CS.Barotrauma.AutomaticMission.CreateAcrossMap(campaignMode, map) end

---@param campaignMode CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
---@return CS.Barotrauma.Mission[]
---@overload fun(campaignMode: CS.Barotrauma.CampaignMode, locationConnection: CS.Barotrauma.LocationConnection): CS.Barotrauma.Mission[]
---@overload fun(campaignMode: CS.Barotrauma.CampaignMode, locationOrConnection: CS.Barotrauma.Either<CS.Barotrauma.Location, CS.Barotrauma.LocationConnection>): CS.Barotrauma.Mission[]
function CS.Barotrauma.AutomaticMission.CreateForLevel(campaignMode, location) end

---@private
---@param faction CS.Barotrauma.Faction
---@return boolean
function CS.Barotrauma.AutomaticMission.IsValidForFaction(faction) end

---@private
---@param campaignMode CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
---@param faction CS.Barotrauma.Faction
---@return boolean
function CS.Barotrauma.AutomaticMission.IsValidForLocation(campaignMode, location, faction) end

---@private
---@param campaignMode CS.Barotrauma.CampaignMode
---@param locationConnection CS.Barotrauma.LocationConnection
---@param faction CS.Barotrauma.Faction
---@return boolean
function CS.Barotrauma.AutomaticMission.IsValidForLocationConnection(campaignMode, locationConnection, faction) end

---@private
---@param campaignMode CS.Barotrauma.CampaignMode
---@param levelData CS.Barotrauma.LevelData
---@param faction CS.Barotrauma.Faction
---@param locationOrConnection CS.Barotrauma.Either<CS.Barotrauma.Location, CS.Barotrauma.LocationConnection>
---@param alreadyCreatedMissions CS.Barotrauma.Mission[]
---@return CS.Barotrauma.Mission
function CS.Barotrauma.AutomaticMission.TryCreateRandomMission(campaignMode, levelData, faction, locationOrConnection, alreadyCreatedMissions) end

---@class CS.Barotrauma.AutonomousObjective
---@field Identifier CS.Barotrauma.Identifier
--- The order is ignored in "normal" non-outpost levels
---@field IgnoreAtNonOutpost boolean
--- The order is ignored in outpost levels. Doesn't apply to outpost NPCs.
---@field IgnoreAtOutpost boolean
---@field Option CS.Barotrauma.Identifier
---@field PriorityModifier number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.AutonomousObjective
CS.Barotrauma.AutonomousObjective = {}

---@class CS.Barotrauma.BackgroundCreature
---@field CurrentLightSpriteDeformation CS.Microsoft.Xna.Framework.Vector2[]
---@field CurrentSpriteDeformation CS.Microsoft.Xna.Framework.Vector2[]
---@field Depth number
---@field Position CS.Microsoft.Xna.Framework.Vector3
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Steering CS.Microsoft.Xna.Framework.Vector2
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field Prefab CS.Barotrauma.BackgroundCreaturePrefab
---@field Swarm CS.Barotrauma.Swarm
---@field Visible boolean
---@field private alpha number
---@field private checkWallsTimer number
---@field private drawPosition CS.Microsoft.Xna.Framework.Vector2
---@field private flashTimer number
---@field private flippedHorizontally boolean
---@field private lightSpriteDeformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field private obstacleDiff CS.Microsoft.Xna.Framework.Vector2
---@field private obstacleDist number
---@field private position CS.Microsoft.Xna.Framework.Vector2
---@field private spriteDeformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field private steeringManager CS.Barotrauma.SteeringManager
---@field private uniqueSpriteDeformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field private velocity CS.Microsoft.Xna.Framework.Vector3
---@field private wanderZPhase number
---@field private CheckWallsInterval number
---@field private MaxDepth number
---@overload fun(prefab: CS.Barotrauma.BackgroundCreaturePrefab, position: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.BackgroundCreature
CS.Barotrauma.BackgroundCreature = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, cam: CS.Barotrauma.Camera, sprite: CS.Barotrauma.Sprite, deformableSprite: CS.Barotrauma.DeformableSprite, currentSpriteDeformation: CS.Microsoft.Xna.Framework.Vector2[], color: CS.Microsoft.Xna.Framework.Color)
function CS.Barotrauma.BackgroundCreature.Draw(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.BackgroundCreature.DrawLightSprite(spriteBatch, cam) end

---@param cam CS.Barotrauma.Camera
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.BackgroundCreature.GetDrawPosition(cam) end

---@param cam CS.Barotrauma.Camera
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.BackgroundCreature.GetExtents(cam) end

---@return number
function CS.Barotrauma.BackgroundCreature.GetScale() end

---@param deltaTime number
function CS.Barotrauma.BackgroundCreature.Update(deltaTime) end

---@private
---@param deltaTime number
---@param flippedHorizontally boolean
function CS.Barotrauma.BackgroundCreature.UpdateDeformations(deltaTime, flippedHorizontally) end

---@class CS.Barotrauma.BackgroundCreatureManager
---@field VisibleCreatures fun(): CS.Barotrauma.BackgroundCreature
---@field private checkVisibleTimer number
---@field private creatures CS.Barotrauma.BackgroundCreature[]
---@field private visibleCreatures CS.Barotrauma.BackgroundCreature[]
---@field private MaxCreatures integer
---@field private VisibilityCheckInterval number
---@overload fun(): CS.Barotrauma.BackgroundCreatureManager
CS.Barotrauma.BackgroundCreatureManager = {}

function CS.Barotrauma.BackgroundCreatureManager.Clear() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.BackgroundCreatureManager.DrawLights(spriteBatch, cam) end

---@param level CS.Barotrauma.Level
---@param count integer
---@param position CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.BackgroundCreatureManager.SpawnCreatures(level, count, position) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.BackgroundCreatureManager.Update(deltaTime, cam) end

---@class CS.Barotrauma.BackgroundCreaturePrefab: CS.Barotrauma.Prefab
---@field Commonness number
---@field DeformableLightSprite CS.Barotrauma.DeformableSprite
---@field DeformableSprite CS.Barotrauma.DeformableSprite
---@field DisableFlipping boolean
---@field DisableRotation boolean
---@field FadeOut boolean
---@field FadeOutDepth number
---@field FlashDuration number
---@field FlashInterval number
---@field LightSprite CS.Barotrauma.Sprite
---@field MaxCount integer
---@field MaxDepth number
---@field MinDepth number
---@field Name string
---@field Scale number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Speed number
---@field Sprite CS.Barotrauma.Sprite
--- Only used for editing sprite deformation parameters. The actual LevelObjects use separate SpriteDeformation instances.
---@field SpriteDeformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field SwarmCohesion number
---@field SwarmMax integer
---@field SwarmMin integer
---@field SwarmRadius number
---@field WanderAmount number
---@field WanderZAmount number
---@field Config CS.System.Xml.Linq.XElement
--- Overrides the commonness of the object in a specific level type. Key = name of the level type, value = commonness in that level type.
---@field OverrideCommonness table<CS.Barotrauma.Identifier, number>
---@field private name string
---@field Prefabs fun(): CS.Barotrauma.BackgroundCreaturePrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.BackgroundCreaturePrefabsFile): CS.Barotrauma.BackgroundCreaturePrefab
CS.Barotrauma.BackgroundCreaturePrefab = {}

function CS.Barotrauma.BackgroundCreaturePrefab.Dispose() end

---@param levelData CS.Barotrauma.LevelData
---@return number
function CS.Barotrauma.BackgroundCreaturePrefab.GetCommonness(levelData) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.BackgroundCreaturePrefab.ParseIdentifier(element) end

---@class CS.Barotrauma.BackgroundCreaturePrefabsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.BackgroundCreaturePrefab>
---@field protected Prefabs fun(): CS.Barotrauma.BackgroundCreaturePrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.BackgroundCreaturePrefabsFile
CS.Barotrauma.BackgroundCreaturePrefabsFile = {}

---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.BackgroundCreaturePrefabsFile.CalculateHash() end

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.BackgroundCreaturePrefab
function CS.Barotrauma.BackgroundCreaturePrefabsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.BackgroundCreaturePrefabsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.BackgroundCreaturePrefabsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.BackgroundMusic: CS.Barotrauma.SoundPrefab
---@field ContinueFromPreviousTime boolean
---@field DuckVolume boolean
---@field ForceIntensityTrack number | nil
---@field IntensityRange CS.Microsoft.Xna.Framework.Vector2
--- The music is forced to play at least for this long when it triggers, even if the situation changes and makes the music no longer suitable.
---@field MinimumPlayDuration number
---@field MuteIntensityTracks boolean
---@field PreviousTime integer
---@field StartFromRandomTime boolean
---@field Type CS.Barotrauma.Identifier
---@field BackgroundMusicPrefabs fun(): CS.Barotrauma.BackgroundMusic
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.SoundsFile): CS.Barotrauma.BackgroundMusic
CS.Barotrauma.BackgroundMusic = {}

---@class CS.Barotrauma.BackgroundSection
---@field Color CS.Microsoft.Xna.Framework.Color
---@field ColorStrength number
---@field DirtColor CS.Microsoft.Xna.Framework.Color
---@field GrimeSprite CS.Barotrauma.Sprite
---@field Index integer
---@field Noise CS.Microsoft.Xna.Framework.Vector2
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field RowIndex integer
---@field private color CS.Microsoft.Xna.Framework.Color
---@field private colorVector4 CS.Microsoft.Xna.Framework.Vector4
---@overload fun(rect: CS.Microsoft.Xna.Framework.Rectangle, index: integer, rowIndex: integer): CS.Barotrauma.BackgroundSection
---@overload fun(rect: CS.Microsoft.Xna.Framework.Rectangle, index: integer, colorStrength: number, color: CS.Microsoft.Xna.Framework.Color, rowIndex: integer): CS.Barotrauma.BackgroundSection
CS.Barotrauma.BackgroundSection = {}

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.BackgroundSection.GetStrengthAdjustedColor() end

---@param to CS.Microsoft.Xna.Framework.Color
---@param amount number
---@return boolean
function CS.Barotrauma.BackgroundSection.LerpColor(to, amount) end

---@param color CS.Microsoft.Xna.Framework.Color
---@return boolean
function CS.Barotrauma.BackgroundSection.SetColor(color) end

---@param colorStrength number
---@return number
function CS.Barotrauma.BackgroundSection.SetColorStrength(colorStrength) end

---@class CS.Barotrauma.BallastFloraFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.BallastFloraPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.BallastFloraPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.BallastFloraFile
CS.Barotrauma.BallastFloraFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.BallastFloraPrefab
function CS.Barotrauma.BallastFloraFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.BallastFloraFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.BallastFloraFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.BallastFloraPrefab: CS.Barotrauma.Prefab
---@field DisplayName CS.Barotrauma.LocalizedString
---@field Element CS.Barotrauma.ContentXElement
---@field OriginalName string
---@field Disposed boolean
---@field Prefabs fun(): CS.Barotrauma.BallastFloraPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.BallastFloraFile): CS.Barotrauma.BallastFloraPrefab
CS.Barotrauma.BallastFloraPrefab = {}

function CS.Barotrauma.BallastFloraPrefab.Dispose() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.BallastFloraPrefab
function CS.Barotrauma.BallastFloraPrefab.Find(identifier) end

---@class CS.Barotrauma.BaseSubFile: CS.Barotrauma.ContentFile
---@field UintIdentifier integer
CS.Barotrauma.BaseSubFile = {}

---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.BaseSubFile.CalculateHash() end

function CS.Barotrauma.BaseSubFile.LoadFile() end

function CS.Barotrauma.BaseSubFile.Sort() end

function CS.Barotrauma.BaseSubFile.UnloadFile() end

---@class CS.Barotrauma.BeaconMission: CS.Barotrauma.Mission
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field private beaconTags CS.Barotrauma.Identifier[]
---@field private monsterSets CS.Barotrauma.BeaconMission.MonsterSet[]
---@field private sonarLabel CS.Barotrauma.LocalizedString
---@field private swarmSpawned boolean
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.BeaconMission
CS.Barotrauma.BeaconMission = {}

---@param levelData CS.Barotrauma.LevelData
function CS.Barotrauma.BeaconMission.AdjustLevelData(levelData) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.BeaconMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.BeaconMission.EndMissionSpecific(completed) end

---@param tags CS.Barotrauma.Identifier[]
---@param levelData CS.Barotrauma.LevelData
---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.BeaconMission.GetRandomBeaconByTags(tags, levelData) end

---@private
---@param monsterElement CS.System.Xml.Linq.XElement
---@param set CS.Barotrauma.BeaconMission.MonsterSet
function CS.Barotrauma.BeaconMission.LoadMonsters(monsterElement, set) end

---@protected
---@param deltaTime number
function CS.Barotrauma.BeaconMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.BeaconMission.MonsterSet
---@field Commonness number
---@field MonsterPrefabs fun(): CS.System.ValueTuple<CS.Barotrauma.CharacterPrefab, CS.Microsoft.Xna.Framework.Point>
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.BeaconMission.MonsterSet
CS.Barotrauma.BeaconMission.MonsterSet = {}

---@class CS.Barotrauma.BeaconStationFile: CS.Barotrauma.BaseSubFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.BeaconStationFile
CS.Barotrauma.BeaconStationFile = {}

---@class CS.Barotrauma.BeaconStationInfo: CS.Barotrauma.ExtraSubmarineInfo
---@field AllowDamagedDevices boolean
---@field AllowDamagedWalls boolean
---@field AllowDisconnectedWires boolean
---@field Placement CS.Barotrauma.Level.PlacementType
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.BeaconStationInfo
---@overload fun(original: CS.Barotrauma.BeaconStationInfo): CS.Barotrauma.BeaconStationInfo
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.BeaconStationInfo
CS.Barotrauma.BeaconStationInfo = {}

---@class CS.Barotrauma.BinaryOptionAction: CS.Barotrauma.EventAction
---@field ParentMission CS.Barotrauma.Mission
---@field Failure CS.Barotrauma.EventAction.SubactionGroup
---@field Success CS.Barotrauma.EventAction.SubactionGroup
---@field protected succeeded boolean | nil
CS.Barotrauma.BinaryOptionAction = {}

---@protected
---@return boolean
---@overload fun(goTo: string): boolean, string
function CS.Barotrauma.BinaryOptionAction.DetermineFinished() end

---@protected
---@return boolean | nil
function CS.Barotrauma.BinaryOptionAction.DetermineSuccess() end

---@return fun(): CS.Barotrauma.EventAction
function CS.Barotrauma.BinaryOptionAction.GetSubActions() end

---@protected
---@return boolean
function CS.Barotrauma.BinaryOptionAction.HasBeenDetermined() end

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.BinaryOptionAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.BinaryOptionAction.Reset(shouldEndConversations) end

---@param goTo string
---@return boolean
function CS.Barotrauma.BinaryOptionAction.SetGoToTarget(goTo) end

---@param deltaTime number
function CS.Barotrauma.BinaryOptionAction.Update(deltaTime) end

---@class CS.Barotrauma.Biome: CS.Barotrauma.PrefabWithUintIdentifier
---@field ActualMaxDifficulty number
---@field AdjustedMaxDifficulty number
---@field AllowedZones fun(): integer
---@field Description CS.Barotrauma.LocalizedString
---@field DisplayName CS.Barotrauma.LocalizedString
---@field EndBiomeLocationCount integer
---@field ExperienceFromMissionRewards number
---@field IsEndBiome boolean
---@field MinDifficulty number
---@field OldIdentifier CS.Barotrauma.Identifier
---@field private maxDifficulty number
---@field private submarineAvailability CS.Barotrauma.Biome.SubmarineAvailability | nil
---@field private submarineAvailabilityOverrides fun(): CS.Barotrauma.Biome.SubmarineAvailability
---@field Prefabs fun(): CS.Barotrauma.Biome
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.LevelGenerationParametersFile): CS.Barotrauma.Biome
CS.Barotrauma.Biome = {}

function CS.Barotrauma.Biome.Dispose() end

---@param subClass CS.Barotrauma.SubmarineClass
---@param locationType CS.Barotrauma.Identifier
---@return integer
function CS.Barotrauma.Biome.HighestSubmarineTierAvailable(subClass, locationType) end

---@param info CS.Barotrauma.SubmarineInfo
---@param locationType CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Biome.IsSubmarineAvailable(info, locationType) end

---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Biome.ParseIdentifier(element) end

---@class CS.Barotrauma.Biome.SubmarineAvailability
---@field Class CS.Barotrauma.SubmarineClass
---@field LocationType CS.Barotrauma.Identifier
---@field MaxTier integer
---@overload fun(LocationType: CS.Barotrauma.Identifier, Class?: CS.Barotrauma.SubmarineClass, MaxTier?: integer): CS.Barotrauma.Biome.SubmarineAvailability
CS.Barotrauma.Biome.SubmarineAvailability = {}

---@enum CS.Barotrauma.BotStatus
CS.Barotrauma.BotStatus = {
    PendingHireToActiveService = 0,
    PendingHireToReserveBench = 1,
    ActiveService = 2,
    ReserveBench = 3,
}

---@class CS.Barotrauma.BrokenItemSprite
---@field FadeIn boolean
---@field MaxConditionPercentage number
---@field Offset CS.Microsoft.Xna.Framework.Point
---@field Sprite CS.Barotrauma.Sprite
---@overload fun(sprite: CS.Barotrauma.Sprite, maxCondition: number, fadeIn: boolean, offset: CS.Microsoft.Xna.Framework.Point): CS.Barotrauma.BrokenItemSprite
CS.Barotrauma.BrokenItemSprite = {}
