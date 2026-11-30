---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.MapCreatures.Behavior

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior
---@field Anger number
---@field AttackItemPrefab CS.Barotrauma.Identifier
---@field AvailablePower number
---@field BaseBranchScale number
---@field BaseFlowerScale number
---@field BaseLeafScale number
---@field BranchDepth number
---@field BranchHealth integer
---@field BreakthroughPoint integer
---@field BurstSound string
---@field EntityList fun(): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior
---@field ExplosionResistance number
---@field FireVulnerability number
---@field FlowerProbability number
---@field HasBrokenThrough boolean
---@field HealthRegenPerBranch number
---@field LeafProbability number
---@field MaxAnger number
---@field MaxBranchHealthRegenDistance integer
---@field MaxPowerCapacity number
---@field Name string
---@field Parent CS.Barotrauma.Hull
---@field PowerConsumptionDuration number
---@field PowerConsumptionMax number
---@field PowerConsumptionMin number
---@field PowerRequirement number
---@field Prefab CS.Barotrauma.BallastFloraPrefab
---@field PulseDeflateSpeed number
---@field PulseDelay number
---@field PulseInflateSpeed number
---@field RootColor CS.Microsoft.Xna.Framework.Color
---@field RootHealth integer
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Sight integer
---@field SubmergedWaterResistance number
---@field BranchSprites table<CS.Barotrauma.Items.Components.VineTileType, CS.Barotrauma.Items.Components.VineSprite>
---@field Branches CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch[]
---@field ClaimedBatteries fun(): CS.Barotrauma.Items.Components.PowerContainer
---@field ClaimedJunctionBoxes fun(): CS.Barotrauma.Items.Components.PowerTransfer
---@field ClaimedTargets fun(): CS.Barotrauma.Item
---@field DamageParticles CS.Barotrauma.Particles.ParticleEmitter[]
---@field DamagedFlowerSprites CS.Barotrauma.Sprite[]
---@field DamagedLeafSprites CS.Barotrauma.Sprite[]
---@field DeathParticles CS.Barotrauma.Particles.ParticleEmitter[]
---@field FlowerSprites CS.Barotrauma.Sprite[]
---@field GrowthWarps integer
---@field HiddenFlowerSprites CS.Barotrauma.Sprite[]
---@field IgnoredTargets table<CS.Barotrauma.Item, integer>
---@field LeafSprites CS.Barotrauma.Sprite[]
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field PowerConsumptionTimer number
---@field StateMachine CS.Barotrauma.MapCreatures.Behavior.BallastFloraStateMachine
---@field Targets CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.AITarget[]
---@field private anger number
---@field private availablePower number
---@field private bodies CS.FarseerPhysics.Dynamics.Body[]
---@field branchAtlas CS.Barotrauma.Sprite
---@field private branchesVulnerableToFire CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch[]
---@field decayAtlas CS.Barotrauma.Sprite
---@field private defenseCooldown number
---@field private fireCheckCooldown number
---@field private flowerVariants integer
---@field private isDead boolean
---@field private leafVariants integer
---@field private root CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@field private selfDamageTimer number
---@field private tempClaimedTargets CS.System.Tuple<integer, integer>[]
---@field private toBeRemoved CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch[]
---@field private toxinsCooldown number
---@field private toxinsSpawnTimer number
---@field private toxinsTimer number
---@field AlwaysShowBallastFloraSprite boolean
---@field private _entityList CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior[]
---@overload fun(parent: CS.Barotrauma.Hull, prefab: CS.Barotrauma.BallastFloraPrefab, offset: CS.Microsoft.Xna.Framework.Vector2, firstGrowth?: boolean): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior = {}

---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@param target CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchContainsTarget(branch, target) end

---@private
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BreakThrough() end

---@private
---@return boolean
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.CanGrowMore() end

---@private
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.CheckDisconnectedFromRoot() end

---@param target CS.Barotrauma.Item
---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@param load? boolean
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.ClaimTarget(target, branch, load) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param header CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.ClientRead(msg, header) end

---@private
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param checkOtherBranches? boolean
---@return boolean
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.CollidesWithWorld(rect, checkOtherBranches) end

--- Create a body for a branch which works as the hitbox for flamer
---@private
---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.CreateBody(branch) end

---@private
---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.CreateDamageParticle(branch, deltaTime) end

---@private
---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.CreateDeathParticle(branch, deltaTime) end

---@private
---@return integer
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.CreateID() end

---@private
---@param pos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.CreateShapnel(pos) end

---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@param amount number
---@param type CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.AttackType
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.DamageBranch(branch, amount, type, attacker) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.Draw(spriteBatch) end

---@private
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.GenerateRoot() end

---@private
---@return integer
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.GetDesiredRootGrowthAmount() end

---@param deltaTime number
---@return number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.GetGrowthSpeed(deltaTime) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.GetWorldPosition() end

---@private
---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@return boolean
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.IsInWater(branch) end

function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.Kill() end

---@private
---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.LineCollides(point1, point2) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.LoadPrefab(element) end

---@param element CS.System.Xml.Linq.XElement
---@param idRemap CS.Barotrauma.IdRemap
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.LoadSave(element, idRemap) end

---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.LoadTargets(element) end

---@private
---@param newBranch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.OnBranchGrowthSuccess(newBranch) end

function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.OnMapLoaded() end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@return CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.ReadBranch(msg) end

function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.Remove() end

---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.RemoveBranch(branch) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.RemoveClaim(item) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.Save(element) end

---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.SetHull(branch) end

---@param parent CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@param side CS.Barotrauma.Items.Components.TileSide
---@param isRootGrowth? boolean
---@param forcePosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@return boolean
---@return CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch[]
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.TryGrowBranch(parent, side, isRootGrowth, forcePosition) end

---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.Update(deltaTime) end

---@private
---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@param parent CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.UpdateConnections(branch, parent) end

---@private
---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.UpdateDamage(deltaTime) end

--- Update which branches are currently in range of fires
---@private
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.UpdateFireSources() end

---@private
---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.UpdatePowerDrain(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.UpdateSelfDamage(deltaTime) end

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.AITarget
---@field Priority integer
---@field Tags CS.Barotrauma.Identifier[]
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.AITarget
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.AITarget = {}

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.AITarget.Matches(item) end

---@enum CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.AttackType
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.AttackType = {
    Fire = 0,
    Explosives = 1,
    Other = 2,
    CutFromRoot = 3,
}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchCreateEventData
---@field NetworkHeader CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
---@field NewBranch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@field Parent CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@overload fun(newBranch: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch, parent: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchCreateEventData
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchCreateEventData = {}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchDamageEventData
---@field NetworkHeader CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
---@field Branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@overload fun(branch: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchDamageEventData
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchDamageEventData = {}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchRemoveEventData
---@field NetworkHeader CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
---@field Branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@overload fun(branch: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchRemoveEventData
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.BranchRemoveEventData = {}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.IEventData: CS.Barotrauma.Networking.NetEntityEvent.IData
---@field NetworkHeader CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.IEventData = {}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.InfectEventData
---@field NetworkHeader CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
---@field Infect CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.InfectEventData.InfectState
---@field Infector CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@field Item CS.Barotrauma.Item
---@overload fun(item: CS.Barotrauma.Item, infect: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.InfectEventData.InfectState, infector: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.InfectEventData
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.InfectEventData = {}

---@enum CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.InfectEventData.InfectState
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.InfectEventData.InfectState = {
    Yes = 0,
    No = 1,
}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.KillEventData
---@field NetworkHeader CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
---@overload fun(): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.KillEventData
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.KillEventData = {}

---@enum CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader = {
    Spawn = 0,
    Kill = 1,
    BranchCreate = 2,
    BranchRemove = 3,
    BranchDamage = 4,
    Infect = 5,
    Remove = 6,
}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.RemoveEventData
---@field NetworkHeader CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
---@overload fun(): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.RemoveEventData
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.RemoveEventData = {}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.SpawnEventData
---@field NetworkHeader CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.NetworkHeader
---@overload fun(): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.SpawnEventData
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.SpawnEventData = {}

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch: CS.Barotrauma.Items.Components.VineTile
--- How far from the root this branch is
---@field BranchDepth integer
---@field Health number
---@field ParentBranch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@field AccumulatedDamage number
---@field AttackItem CS.Barotrauma.Item
---@field ClaimedItem CS.Barotrauma.Item
---@field ClaimedItemId integer
---@field Connections table<CS.Barotrauma.Items.Components.TileSide, CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch>
---@field CurrentHull CS.Barotrauma.Hull
---@field DamageVisualizationTimer number
---@field DisconnectedFromRoot boolean
---@field ID integer
---@field IsRoot boolean
--- Decorative branches that grow around the root
---@field IsRootGrowth boolean
---@field MaxHealth number
---@field ParentBallastFlora CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior
---@field Pulse number
---@field RemoveTimer number
---@field Removed boolean
---@field ShakeAmount CS.Microsoft.Xna.Framework.Vector2
---@field SpawningItem boolean
---@field private health number
---@field private inflate boolean
---@field private parentBranch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@field private pulseDelay number
---@overload fun(parent: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior, parentBranch: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch, position: CS.Microsoft.Xna.Framework.Vector2, type: CS.Barotrauma.Items.Components.VineTileType, flowerConfig: (CS.Barotrauma.Items.Components.FoliageConfig | nil), leafConfig: (CS.Barotrauma.Items.Components.FoliageConfig | nil), rect: (CS.Microsoft.Xna.Framework.Rectangle | nil)): CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch = {}

function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch.UpdateHealth() end

---@param deltaTime number
---@param inflateSpeed number
---@param deflateSpeed number
---@param delay number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch.UpdatePulse(deltaTime, inflateSpeed, deflateSpeed, delay) end

---@class CS.Barotrauma.MapCreatures.Behavior.BallastFloraStateMachine
---@field State CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState
---@field private lastState CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState
---@field private parent CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior
---@overload fun(parent: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior): CS.Barotrauma.MapCreatures.Behavior.BallastFloraStateMachine
CS.Barotrauma.MapCreatures.Behavior.BallastFloraStateMachine = {}

---@param newState CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraStateMachine.EnterState(newState) end

---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.BallastFloraStateMachine.Update(deltaTime) end

---@class CS.Barotrauma.MapCreatures.Behavior.DefendWithPumpState
---@field private allAvailableDoors CS.Barotrauma.Items.Components.Door[]
---@field private allAvailablePumps CS.Barotrauma.Items.Components.Pump[]
---@field private attacker CS.Barotrauma.Character
---@field private filled boolean
---@field private isFinished boolean
---@field private jammedDoors CS.Barotrauma.Items.Components.Door[]
---@field private targetBranch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@field private targetPumps CS.Barotrauma.Items.Components.Pump[]
---@field private timer number
---@field private tryDrown boolean
---@overload fun(branch: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch, items: (fun(): CS.Barotrauma.Item), attacker: CS.Barotrauma.Character): CS.Barotrauma.MapCreatures.Behavior.DefendWithPumpState
CS.Barotrauma.MapCreatures.Behavior.DefendWithPumpState = {}

function CS.Barotrauma.MapCreatures.Behavior.DefendWithPumpState.Enter() end

function CS.Barotrauma.MapCreatures.Behavior.DefendWithPumpState.Exit() end

---@return CS.Barotrauma.MapCreatures.Behavior.ExitState
function CS.Barotrauma.MapCreatures.Behavior.DefendWithPumpState.GetState() end

---@private
---@param pump CS.Barotrauma.Items.Components.Pump
function CS.Barotrauma.MapCreatures.Behavior.DefendWithPumpState.SetPump(pump) end

---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.DefendWithPumpState.Update(deltaTime) end

---@enum CS.Barotrauma.MapCreatures.Behavior.ExitState
CS.Barotrauma.MapCreatures.Behavior.ExitState = {
    Running = 0,
    Terminate = 1,
    ReturnLast = 2,
}

---@class CS.Barotrauma.MapCreatures.Behavior.GrowIdleState
---@field Behavior CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior
---@field private growthTimer number
---@overload fun(behavior: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior): CS.Barotrauma.MapCreatures.Behavior.GrowIdleState
CS.Barotrauma.MapCreatures.Behavior.GrowIdleState = {}

function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.Enter() end

function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.Exit() end

---@return CS.Barotrauma.MapCreatures.Behavior.ExitState
function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.GetState() end

---@protected
function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.Grow() end

---@private
---@return CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch[]
function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.GrowRandomly() end

---@private
---@param branch CS.Barotrauma.Items.Components.VineTile
---@return CS.Barotrauma.Item
function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.ScanForTargets(branch) end

---@private
---@param branch CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch
---@return boolean
function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.TryScanTargets(branch) end

---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.Update(deltaTime) end

function CS.Barotrauma.MapCreatures.Behavior.GrowIdleState.UpdateIgnoredTargets() end

---@class CS.Barotrauma.MapCreatures.Behavior.GrowToTargetState: CS.Barotrauma.MapCreatures.Behavior.GrowIdleState
---@field Target CS.Barotrauma.Item
---@field TargetBranches CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch[]
---@field private isFinished boolean
---@overload fun(behavior: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior, starter: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBranch, target: CS.Barotrauma.Item): CS.Barotrauma.MapCreatures.Behavior.GrowToTargetState
CS.Barotrauma.MapCreatures.Behavior.GrowToTargetState = {}

function CS.Barotrauma.MapCreatures.Behavior.GrowToTargetState.Enter() end

---@private
---@param tile CS.Barotrauma.Items.Components.VineTile
---@param targetPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Items.Components.TileSide
function CS.Barotrauma.MapCreatures.Behavior.GrowToTargetState.GetClosestSide(tile, targetPos) end

---@return CS.Barotrauma.MapCreatures.Behavior.ExitState
function CS.Barotrauma.MapCreatures.Behavior.GrowToTargetState.GetState() end

---@protected
function CS.Barotrauma.MapCreatures.Behavior.GrowToTargetState.Grow() end

---@private
function CS.Barotrauma.MapCreatures.Behavior.GrowToTargetState.GrowTowardsTarget() end

---@class CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState
CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState = {}

function CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState.Enter() end

function CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState.Exit() end

---@return CS.Barotrauma.MapCreatures.Behavior.ExitState
function CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState.GetState() end

---@param deltaTime number
function CS.Barotrauma.MapCreatures.Behavior.IBallastFloraState.Update(deltaTime) end
