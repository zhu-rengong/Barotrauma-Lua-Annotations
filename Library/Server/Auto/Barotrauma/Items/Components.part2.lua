---@meta

--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.Items.Components

---@class CS.Barotrauma.Items.Components.RangedWeapon: CS.Barotrauma.Items.Components.ItemComponent
---@field AIHoldAimTimer number
---@field BarrelPos string
---@field CurrentChargeTime number
---@field CurrentChargingState CS.Barotrauma.Items.Components.RangedWeapon.ChargingState
---@field DualWieldAccuracyPenalty number
---@field DualWieldReloadTimePenaltyMultiplier number
---@field HoldTrigger boolean
---@field LastProjectile CS.Barotrauma.Items.Components.Projectile
---@field LaunchImpulse number
---@field MaxChargeTime number
---@field Penetration number
---@field ProjectileCount integer
---@field Reload number
---@field ReloadNoSkill number
---@field ReloadSkillRequirement number
---@field ReloadTimer number
---@field Spread number
---@field TransformedBarrelPos CS.Microsoft.Xna.Framework.Vector2
---@field UnskilledSpread number
---@field WeaponDamageModifier number
---@field private barrelPos CS.Microsoft.Xna.Framework.Vector2
---@field private ignoredBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private reload number
---@field private suitableProjectiles fun(): CS.Barotrauma.Identifier
---@field private tryingToCharge boolean
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.RangedWeapon
CS.Barotrauma.Items.Components.RangedWeapon = {}

--- Lerps between the original penalty and a neutral value, which should be 1 for multipliers and 0 for additive penalties.
---@private
---@param character CS.Barotrauma.Character
---@param originalPenalty number
---@param neutralValue number
---@return number
function CS.Barotrauma.Items.Components.RangedWeapon.ApplyDualWieldPenaltyReduction(character, originalPenalty, neutralValue) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.RangedWeapon.Equip(character) end

---@param triggerOnUseOnContainers? boolean
---@return CS.Barotrauma.Items.Components.Projectile
function CS.Barotrauma.Items.Components.RangedWeapon.FindProjectile(triggerOnUseOnContainers) end

---@private
---@param user CS.Barotrauma.Character
---@return number
function CS.Barotrauma.Items.Components.RangedWeapon.GetSpread(user) end

---@private
---@param projectile CS.Barotrauma.Items.Components.Projectile
---@return boolean
function CS.Barotrauma.Items.Components.RangedWeapon.IsSuitableProjectile(projectile) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.RangedWeapon.SecondaryUse(deltaTime, character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.RangedWeapon.Update(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.RangedWeapon.Use(deltaTime, character) end

---@enum CS.Barotrauma.Items.Components.RangedWeapon.ChargingState
CS.Barotrauma.Items.Components.RangedWeapon.ChargingState = {
    Inactive = 0,
    WindingUp = 1,
    WindingDown = 2,
}

---@class CS.Barotrauma.Items.Components.Reactor: CS.Barotrauma.Items.Components.ReactorBase
---@field AllowTemperatureBoost boolean
---@field CorrectTurbineOutput number
---@field CurrentlyControlledBySignals boolean
---@field ExplosionDamagesOtherSubs boolean
---@field FireDelay number
---@field FissionRate number
---@field MeltdownDelay number
---@field MeltedDownThisRound boolean
---@field protected OutputControlRate number
---@field protected PowerGenerationRate number
--- Reactors deteriorate when powered up (generating heat/power)
---@field ShouldCauseDeterioration boolean
---@field TargetFissionRate number
---@field protected TargetOutputControlRate number
---@field protected TargetPowerGenerationRate number
---@field TargetTurbineOutput number
---@field Temperature number
---@field TemperatureCritical boolean
---@field TurbineOutput number
---@field private allowedFissionRate CS.Microsoft.Xna.Framework.Vector2
---@field private allowedTemperature CS.Microsoft.Xna.Framework.Vector2
---@field private allowedTurbineOutput CS.Microsoft.Xna.Framework.Vector2
---@field private blameOnBroken CS.Barotrauma.Networking.Client
---@field private fireDelay number
---@field private fireTimer number
---@field private fissionRate number
---@field private lastReceivedFissionRateSignalTime number
---@field private lastReceivedTurbineOutputSignalTime number
---@field private lastServerLogWriteTime number
---@field private meltDownDelay number
---@field private meltDownTimer number
---@field private nextServerLogWriteTime number | nil
---@field private optimalFissionRate CS.Microsoft.Xna.Framework.Vector2
---@field private optimalTemperature CS.Microsoft.Xna.Framework.Vector2
---@field private optimalTurbineOutput CS.Microsoft.Xna.Framework.Vector2
---@field private signalControlledTargetFissionRate number | nil
---@field private signalControlledTargetTurbineOutput number | nil
---@field private temperature number
---@field private temperatureBoost number
---@field private turbineOutput number
---@field private NetworkUpdateIntervalLow number
---@field private TemperatureBoostAmount number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Reactor
CS.Barotrauma.Items.Components.Reactor = {}

---@private
---@param fissionRate number
---@return number
function CS.Barotrauma.Items.Components.Reactor.GetGeneratedHeat(fissionRate) end

---@private
function CS.Barotrauma.Items.Components.Reactor.MeltDown() end

--- Min and Max power output of the reactor based on tolerance
---@param conn CS.Barotrauma.Items.Components.Connection
---@param load number
---@return CS.Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.Reactor.MinMaxPowerOut(conn, load) end

--- Do we need more fuel to generate enough power to match the current load.
---@protected
---@param minimumOutputRatio number
---@param minCondition? number
---@return boolean
function CS.Barotrauma.Items.Components.Reactor.NeedMoreFuel(minimumOutputRatio, minCondition) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Reactor.ReceiveSignal(signal, connection) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Reactor.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Reactor.ServerEventWrite(msg, c, extraData) end

---@return boolean
function CS.Barotrauma.Items.Components.Reactor.TooMuchFuel() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Reactor.Update(deltaTime, cam) end

---@param speed number
---@param deltaTime number
---@param operatingCharacter CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Reactor.UpdateAutoTemp(speed, deltaTime, operatingCharacter) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Reactor.UpdateBroken(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Reactor.UpdateFailures(deltaTime) end

---@class CS.Barotrauma.Items.Components.ReactorBase: CS.Barotrauma.Items.Components.Powered
---@field AutoTemp boolean
---@field AvailableFuel number
---@field CurrentlyControlledBySignals boolean
---@field FuelConsumptionRate number
---@field LastAIUser CS.Barotrauma.Character
---@field LastUser CS.Barotrauma.Character
---@field LastUserWasPlayer boolean
---@field Load number
---@field MaxPowerOutput number
--- A value between 0-100, represents how much power the generator is generating from the heat (in normal reactors, the turbine output)
---@field protected OutputControlRate number
--- What should the output rate be set to when the reactor is powered down?
---@field protected OutputRateWhenPoweredDown number
--- A value between 0-100, represents how much heat the engine is generating (in normal reactors, the fission rate)
---@field protected PowerGenerationRate number
--- What should the power generation rate be set to when the reactor is powered down?
---@field protected PowerGenerationRateWhenPoweredDown number
---@field PowerOn boolean
---@field protected Priority CS.Barotrauma.Items.Components.PowerPriority
---@field protected TargetOutputControlRate number
---@field protected TargetPowerGenerationRate number
---@field private _powerOn boolean
---@field private autoTemp boolean
---@field protected degreeOfSuccess number
---@field private fuelConsumptionRate number
---@field protected lastUser CS.Barotrauma.Character
---@field private lastUserWasTryingToBlowUpReactor boolean
---@field private maxPowerOutput number
---@field protected maxUpdatePowerOut number
---@field protected minUpdatePowerOut number
---@field protected prevAvailableFuel number
---@field protected sendUpdateTimer number
---@field protected unsentChanges boolean
---@field private NetworkUpdateIntervalHigh number
---@field private NetworkUpdateIntervalLow number
--- How fast the reactor controls move towards the desired value when controlled by signals.
---@field protected SignalControlledAdjustmentSpeed number
CS.Barotrauma.Items.Components.ReactorBase = {}

---@protected
---@param current number
---@param target number
---@param speed number
---@return number
function CS.Barotrauma.Items.Components.ReactorBase.AdjustValueWithoutOverShooting(current, target, speed) end

--- Sets the conditions of all contained items to 0
---@protected
function CS.Barotrauma.Items.Components.ReactorBase.BreakContainedItems() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.ReactorBase.CrewAIOperate(deltaTime, character, objective) end

--- Determine how much power to output based on the load. The load is divided between reactors according to their maximum output in multi-reactor setups.
---@param conn CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.ReactorBase.GetConnectionPowerOut(conn, power, minMaxPower, load) end

---@protected
---@param deltaTime number
---@return number
function CS.Barotrauma.Items.Components.ReactorBase.GetCurrentFuelConsumption(deltaTime) end

--- Returns a negative value (indicating the reactor generates power) when querying the power output connection.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.ReactorBase.GetCurrentPowerConsumption(connection) end

---@protected
---@return number
function CS.Barotrauma.Items.Components.ReactorBase.GetFuelConsumption() end

---@protected
---@return number
function CS.Barotrauma.Items.Components.ReactorBase.GetMaxOutput() end

--- Do we need more fuel to generate enough power to match the current load.
---@protected
---@param minimumOutputRatio number
---@param minCondition? number
---@return boolean
function CS.Barotrauma.Items.Components.ReactorBase.NeedMoreFuel(minimumOutputRatio, minCondition) end

function CS.Barotrauma.Items.Components.ReactorBase.OnMapLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ReactorBase.Pick(picker) end

function CS.Barotrauma.Items.Components.ReactorBase.PowerUpImmediately() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ReactorBase.ReceiveSignal(signal, connection) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.ReactorBase.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ReactorBase.ServerEventWrite(msg, c, extraData) end

---@return boolean
function CS.Barotrauma.Items.Components.ReactorBase.TooMuchFuel() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ReactorBase.Update(deltaTime, cam) end

---@param speed number
---@param deltaTime number
---@param operatingCharacter CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.ReactorBase.UpdateAutoTemp(speed, deltaTime, operatingCharacter) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ReactorBase.UpdateBroken(deltaTime, cam) end

--- Creates a network event if there are unsent changes (or periodically on the server). Called from both Camera) and Camera), so changes made when the reactor breaks (e.g. powering down after a meltdown or the singularity escaping) still get synced.
---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.ReactorBase.UpdateNetworkEvents(deltaTime) end

---@class CS.Barotrauma.Items.Components.RegExFindComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field ContinuousOutput boolean
---@field Expression string
---@field FalseOutput string
---@field MaxOutputLength integer
---@field Output string
---@field OutputEmptyCaptureGroup boolean
---@field UseCaptureGroup boolean
---@field private expression string
---@field private maxOutputLength integer
---@field private nonContinuousOutputSent boolean
---@field private output string
---@field private previousGroups CS.System.Text.RegularExpressions.Group[]
---@field private previousReceivedSignal string
---@field private previousResult boolean
---@field private receivedSignal string
---@field private regex CS.System.Text.RegularExpressions.Regex
---@field private stopwatch CS.System.Diagnostics.Stopwatch
---@field private timeOutsInARow integer
---@field private timedOut boolean
---@field private MaxTimeOutsInARow integer
---@field private shortTimeout CS.System.TimeSpan
--- The timeout should be a lot shorter (used to be 1 ms), but there seems to be an issue in .NET 8 that sometimes causes the evaluation to randomly take a significant amount of time (an expression that normally takes 20 ticks might sometimes take several milliseconds every few minutes). So let's use a relatively long timeout instead, and measure the actual time the expression took ourselves.
---@field private timeout CS.System.TimeSpan
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.RegExFindComponent
CS.Barotrauma.Items.Components.RegExFindComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.RegExFindComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.RegExFindComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.RelayComponent: CS.Barotrauma.Items.Components.PowerTransfer
---@field DisplayLoad number
---@field IsOn boolean
---@field MaxPower number
---@field protected Priority CS.Barotrauma.Items.Components.PowerPriority
---@field private bufferDiff number
---@field private internalLoadBuffer number
---@field private isOn boolean
---@field private loadEqnConstant number
---@field private maxPower number
---@field private newVoltage number | nil
---@field private prevExternalLoad number
---@field private prevInternalLoad number
---@field private prevVoltage number
---@field private thirdInverseMax number
---@field private connectionPairs table<string, string>
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.RelayComponent
CS.Barotrauma.Items.Components.RelayComponent = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.RelayComponent.ClientEventRead(msg, sendingTime) end

--- Power out for the relay connection. Relay will output the necessary power to the grid based on maximum power output of other relays and will undervolt and overvolt the grid following its supply grid.
---@param connection CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.RelayComponent.GetConnectionPowerOut(connection, power, minMaxPower, load) end

--- Relay power consumption. Load consumption is based on the internal buffer. This allows for the relay to react to demand and find equilibrium in loop configurations.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.RelayComponent.GetCurrentPowerConsumption(connection) end

--- Connection's grid resolved, determine the difference to be added to the buffer. Ensure the prevVoltage voltage is updated once both grids are resolved.
---@param conn CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.RelayComponent.GridResolved(conn) end

--- Minimum and maximum power out for the relay. Max out is adjusted to allow for other relays to compensate if this relay is undervolted.
---@param connection CS.Barotrauma.Items.Components.Connection
---@param load? number
---@return CS.Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.RelayComponent.MinMaxPowerOut(connection, load) end

function CS.Barotrauma.Items.Components.RelayComponent.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.RelayComponent.ReceiveSignal(signal, connection) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.RelayComponent.RelayCanOutput() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.RelayComponent.ServerEventWrite(msg, c, extraData) end

---@private
function CS.Barotrauma.Items.Components.RelayComponent.SetLoadFormulaValues() end

---@param on boolean
---@param isNetworkMessage boolean
function CS.Barotrauma.Items.Components.RelayComponent.SetState(on, isNetworkMessage) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.RelayComponent.Update(deltaTime, cam) end

---@private
---@param addToBuffer number
---@param newVoltage number
function CS.Barotrauma.Items.Components.RelayComponent.UpdateBuffer(addToBuffer, newVoltage) end

---@class CS.Barotrauma.Items.Components.RemoteController: CS.Barotrauma.Items.Components.ItemComponent
---@field OnlyInOwnSub boolean
---@field Range number
---@field Target CS.Barotrauma.Identifier
---@field TargetItem CS.Barotrauma.Item
---@field private currentSub CS.Barotrauma.Submarine
---@field private currentTarget CS.Barotrauma.Item
---@field private currentUser CS.Barotrauma.Character
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.RemoteController
CS.Barotrauma.Items.Components.RemoteController = {}

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.RemoteController.Equip(character) end

---@private
---@param user CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.RemoteController.FindTarget(user) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.RemoteController.Select(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.RemoteController.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.RepairTool: CS.Barotrauma.Items.Components.ItemComponent
---@field BarrelPos CS.Microsoft.Xna.Framework.Vector2
---@field BarrelRotation number
---@field DeattachSpeed number
---@field DisallowUsingByCharacters boolean
---@field ExtinguishAmount number
---@field FertilizerAmount number
---@field FireDamage number
---@field FireProbability number
---@field HitBrokenDoors boolean
---@field HitItems boolean
---@field IgnoreCharacters boolean
---@field LevelWallFixAmount number
---@field MaxOverlappingWallDist number
---@field Range number
---@field RepairMultiple boolean
---@field RepairMultipleWalls boolean
---@field RepairThroughHoles boolean
---@field RepairThroughWalls boolean
---@field Spread number
---@field StructureFixAmount number
---@field TargetForce number
---@field TransformedBarrelPos CS.Microsoft.Xna.Framework.Vector2
---@field private TurretRotation number
---@field UnskilledSpread number
---@field UsableIn CS.Barotrauma.Items.Components.RepairTool.UseEnvironment
---@field WaterAmount number
---@field private activeTimer number
---@field private debugRayEndPos CS.Microsoft.Xna.Framework.Vector2
---@field private debugRayStartPos CS.Microsoft.Xna.Framework.Vector2
---@field private fireSourcesInRange CS.Barotrauma.FireSource[]
---@field private fixableEntities fun(): CS.Barotrauma.Identifier
---@field private hitCharacters fun(): CS.Barotrauma.Character
---@field private ignoredBodies CS.FarseerPhysics.Dynamics.Body[]
--- Is the repair tool currently firing (being used)?
---@field private isFiring boolean
---@field private lastPickedFraction number
---@field private nonFixableEntities fun(): CS.Barotrauma.Identifier
---@field private pickedPosition CS.Microsoft.Xna.Framework.Vector2
---@field private previousGap CS.Barotrauma.Gap
---@field private repairTimeOut number
---@field private repairTimer number
---@field private sinTime number
--- If set, controls the rotation of the tool.
---@field private turret CS.Barotrauma.Items.Components.Turret
--- How far above the planter the cursor should be positioned when watering/fertilizing
---@field private AbovePlanterHeight number
---@field private currentTargets CS.Barotrauma.ISerializableEntity[]
---@field private hitBodies CS.FarseerPhysics.Dynamics.Body[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.RepairTool
CS.Barotrauma.Items.Components.RepairTool = {}

---@private
---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param collisionCategories CS.FarseerPhysics.Dynamics.Category
---@param watering boolean
---@param fertilizing boolean
---@param deltaTime number
---@param user CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.RepairTool.ApplySprayToPlanters(rayStart, collisionCategories, watering, fertilizing, deltaTime, user) end

---@private
---@param statusEffect CS.Barotrauma.StatusEffect
---@param user CS.Barotrauma.Character
---@param deltaTime number
---@param actionType CS.Barotrauma.ActionType
---@param targetItem CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@param limb CS.Barotrauma.Limb
---@param structure CS.Barotrauma.Structure
function CS.Barotrauma.Items.Components.RepairTool.ApplyStatusEffectOnTarget(statusEffect, user, deltaTime, actionType, targetItem, character, limb, structure) end

---@private
---@param user CS.Barotrauma.Character
---@param deltaTime number
---@param actionType CS.Barotrauma.ActionType
---@param targetItem CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@param limb CS.Barotrauma.Limb
---@param structure CS.Barotrauma.Structure
function CS.Barotrauma.Items.Components.RepairTool.ApplyStatusEffectsOnTarget(user, deltaTime, actionType, targetItem, character, limb, structure) end

--- Approximate reach of the repair tool, taking the length of the character's arm and the barrel position into account.
---@param character CS.Barotrauma.Character
---@return number
function CS.Barotrauma.Items.Components.RepairTool.CalculateReach(character) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.RepairTool.CrewAIOperate(deltaTime, character, objective) end

---@private
---@param user CS.Barotrauma.Character
---@param hitPosition CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param degreeOfSuccess number
---@param targetBody CS.FarseerPhysics.Dynamics.Body
---@return boolean
function CS.Barotrauma.Items.Components.RepairTool.FixBody(user, hitPosition, deltaTime, degreeOfSuccess, targetBody) end

function CS.Barotrauma.Items.Components.RepairTool.OnItemLoaded() end

---@private
---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param user CS.Barotrauma.Character
---@param degreeOfSuccess number
---@param ignoredBodies CS.FarseerPhysics.Dynamics.Body[]
---@param maxFraction? number
function CS.Barotrauma.Items.Components.RepairTool.Repair(rayStart, rayEnd, deltaTime, user, degreeOfSuccess, ignoredBodies, maxFraction) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.RepairTool.Update(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.RepairTool.Use(deltaTime, character) end

---@enum CS.Barotrauma.Items.Components.RepairTool.UseEnvironment
CS.Barotrauma.Items.Components.RepairTool.UseEnvironment = {
    Air = 0,
    Water = 1,
    Both = 2,
    None = 3,
}

---@class CS.Barotrauma.Items.Components.Repairable: CS.Barotrauma.Items.Components.ItemComponent
--- Setting this to true (e.g. continuously with a status effect) makes the item deteriorate for a short while, like it would when actively used. Useful for items that don't have any component that causes deterioration by itself (see ShouldCauseDeterioration).
---@field CauseDeterioration boolean
---@field CurrentFixer CS.Barotrauma.Character
---@field CurrentFixerAction CS.Barotrauma.Items.Components.Repairable.FixActions
---@field DeteriorationSpeed number
---@field FixDurationHighSkill number
---@field FixDurationLowSkill number
---@field ForceDeteriorationTimer number
---@field IsBelowRepairIconThreshold boolean
---@field IsBelowRepairThreshold boolean
---@field IsTinkering boolean
---@field MaxDeteriorationDelay number
---@field MaxStressDeteriorationMultiplier number
---@field MinDeteriorationCondition number
---@field MinDeteriorationDelay number
---@field MinSabotageCondition number
---@field RepairThreshold number
---@field SabotageDeteriorationDuration number
---@field SkillRequirementMultiplier number
---@field StressDeteriorationDecreaseSpeed number
---@field StressDeteriorationIncreaseSpeed number
---@field StressDeteriorationMultiplier number
---@field StressDeteriorationThreshold number
---@field TinkeringPowersDevices boolean
---@field TinkeringStrength number
---@field LastActiveTime number
---@field private conditionSignal string
---@field private currentFixerAction CS.Barotrauma.Items.Components.Repairable.FixActions
---@field private currentRepairItem CS.Barotrauma.Item
---@field private deteriorationTimer number
---@field private header CS.Barotrauma.LocalizedString
---@field private isTinkering boolean
---@field private prevLoggedFixAction CS.Barotrauma.Items.Components.Repairable.FixActions
---@field private prevLoggedFixer CS.Barotrauma.Character
---@field private prevSentConditionValue integer
---@field private skillRequirementMultiplier number
---@field private tinkeringDuration number
---@field private tinkeringPowersDevices boolean
---@field private tinkeringStrength number
---@field private updateDeteriorationCounter integer
---@field private wasBroken boolean
---@field private wasGoodCondition boolean
---@field private UpdateDeteriorationInterval integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Repairable
CS.Barotrauma.Items.Components.Repairable = {}

---@param powerConsumption number
---@return nil
---@return number
function CS.Barotrauma.Items.Components.Repairable.AdjustPowerConsumption(powerConsumption) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.CanTinker(character) end

--- Check if the character manages to succesfully repair the item. Also applies the success/failure status effects if necessary.
---@param character CS.Barotrauma.Character
---@param bestRepairItem CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.CheckCharacterSuccess(character, bestRepairItem) end

---@private
---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Repairable.GetBestRepairItem(character) end

---@private
---@return number
function CS.Barotrauma.Items.Components.Repairable.GetDeteriorationDelayMultiplier() end

---@private
---@param character CS.Barotrauma.Character
---@return number
function CS.Barotrauma.Items.Components.Repairable.GetMaxRepairConditionMultiplier(character) end

---@return number
function CS.Barotrauma.Items.Components.Repairable.GetSkillMultiplier() end

---@private
---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.Affliction
function CS.Barotrauma.Items.Components.Repairable.GetTinkerExhaustion(character) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.IsTinkerable(character) end

function CS.Barotrauma.Items.Components.Repairable.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Repairable.OnMapLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Repairable.ReceiveSignal(signal, connection) end

---@param qteSuccess boolean
function CS.Barotrauma.Items.Components.Repairable.RepairBoost(qteSuccess) end

---@param character CS.Barotrauma.Character
---@param skills CS.Barotrauma.Skill[]
---@return number
function CS.Barotrauma.Items.Components.Repairable.RepairDegreeOfSuccess(character, skills) end

function CS.Barotrauma.Items.Components.Repairable.ResetDeterioration() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Repairable.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Repairable.ServerEventWrite(msg, c, extraData) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.ShouldDeteriorate() end

---@param character CS.Barotrauma.Character
---@param action CS.Barotrauma.Items.Components.Repairable.FixActions
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.StartRepairing(character, action) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.StopRepairing(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Repairable.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Repairable.UpdateBroken(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Repairable.UpdateDeterioration(deltaTime) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Repairable.UpdateFixAnimation(character) end

---@enum CS.Barotrauma.Items.Components.Repairable.FixActions
CS.Barotrauma.Items.Components.Repairable.FixActions = {
    None = 0,
    Repair = 1,
    Sabotage = 2,
    Tinker = 3,
}

---@class CS.Barotrauma.Items.Components.Rope: CS.Barotrauma.Items.Components.ItemComponent
---@field BarrelLengthMultiplier number
---@field IncreaseForceForEscapingTargets boolean
---@field LerpForces boolean
---@field MaxAngle number
---@field MaxLength number
---@field MinPullDistance number
---@field ProjectilePullForce number
---@field SnapAnimDuration number
---@field SnapOnCollision boolean
---@field SnapWhenNotAimed boolean
---@field SnapWhenWeaponFiredAgain boolean
---@field Snapped boolean
---@field SourcePullForce number
---@field TargetMinMass number
---@field TargetPullForce number
---@field private currentRopeLength number
---@field private isReelingIn boolean
---@field private launchDir CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private raycastTimer number
---@field private snapTimer number
---@field private snapped boolean
---@field private source CS.Barotrauma.ISpatialEntity
---@field private target CS.Barotrauma.Item
---@field private RayCastInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Rope
CS.Barotrauma.Items.Components.Rope = {}

---@param source CS.Barotrauma.ISpatialEntity
---@param target CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Rope.Attach(source, target) end

---@private
---@param target CS.Barotrauma.ISpatialEntity
---@return CS.Barotrauma.PhysicsBody
function CS.Barotrauma.Items.Components.Rope.GetBodyToPull(target) end

--- Get the position the rope starts from (taking into account barrel positions if needed)
---@private
---@param useDrawPosition? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Rope.GetSourcePos(useDrawPosition) end

---@private
function CS.Barotrauma.Items.Components.Rope.ResetSource() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Rope.ServerEventWrite(msg, c, extraData) end

---@private
---@param source CS.Barotrauma.ISpatialEntity
function CS.Barotrauma.Items.Components.Rope.SetSource(source) end

function CS.Barotrauma.Items.Components.Rope.Snap() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Rope.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Rope.UpdateBroken(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.Scanner: CS.Barotrauma.Items.Components.ItemComponent
---@field AlwaysDisplayProgressBar boolean
--- Should the progress bar be displayed. Use when AlwaysDisplayProgressBar is set to false.
---@field DisplayProgressBar boolean
---@field private Holdable CS.Barotrauma.Items.Components.Holdable
---@field private IsScanCompleted boolean
---@field private LastSentScanTimer number
---@field ScanDuration number
---@field ScanRadius number
---@field ScanTimer number
---@field OnScanCompleted fun(obj: CS.Barotrauma.Items.Components.Scanner)
---@field OnScanStarted fun(obj: CS.Barotrauma.Items.Components.Scanner)
---@field private scanTimer number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Scanner
CS.Barotrauma.Items.Components.Scanner = {}

function CS.Barotrauma.Items.Components.Scanner.OnItemLoaded() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Scanner.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Scanner.Update(deltaTime, cam) end

--- Creates a collider that can selectively block items or characters based on the configuration. The collider is automatically enabled when the Holdable component is attached. It can also be manually controlled using ColliderEnabled.
---@class CS.Barotrauma.Items.Components.SelectiveColliderComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field AllowPassingIfSelectedByAnotherCharacter boolean
---@field BlockClosestWayPoint boolean
---@field ClosestWayPointDistance number
--- Can be used by status effects to enable/disable the collider.
---@field ColliderEnabled boolean
---@field DisableColliderIfBroken boolean
---@field DisableColliderIfNotAttached boolean
---@field ItemTagsAllowedToPass CS.Barotrauma.Identifier[]
---@field SpeciesAllowedToPass CS.Barotrauma.Identifier[]
---@field private collider CS.Barotrauma.PhysicsBody
---@field private colliderEnabled boolean
---@field private currentHull CS.Barotrauma.Hull
---@field private currentWayPoint CS.Barotrauma.WayPoint
---@field private lastRotation number
---@field private lastSimPosition CS.Microsoft.Xna.Framework.Vector2
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.SelectiveColliderComponent
CS.Barotrauma.Items.Components.SelectiveColliderComponent = {}

---@private
---@param sender CS.FarseerPhysics.Dynamics.Fixture
---@param other CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.OnCollision(sender, other, contact) end

---@protected
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.RemoveComponentSpecific() end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.ShouldBlockCharacter(character) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.ShouldBlockItem(item) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.SelectiveColliderComponent.UpdateBroken(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.Signal
---@field TimeSinceCreated number
---@field CreationTime number
---@field power number
---@field sender CS.Barotrauma.Character
---@field source CS.Barotrauma.Item
---@field stepsTaken integer
---@field strength number
---@field value string
---@overload fun(value: string, stepsTaken?: integer, sender: CS.Barotrauma.Character, source: CS.Barotrauma.Item, power?: number, strength?: number): CS.Barotrauma.Items.Components.Signal
CS.Barotrauma.Items.Components.Signal = {}

---@package
---@param stepsTaken integer
---@return CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.Items.Components.Signal.WithStepsTaken(stepsTaken) end

---@class CS.Barotrauma.Items.Components.SignalCheckComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field FalseOutput string
---@field MaxOutputLength integer
---@field Output string
---@field TargetSignal string
---@field private falseOutput string
---@field private maxOutputLength integer
---@field private output string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.SignalCheckComponent
CS.Barotrauma.Items.Components.SignalCheckComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.SignalCheckComponent.ReceiveSignal(signal, connection) end

---@class CS.Barotrauma.Items.Components.SmokeDetector: CS.Barotrauma.Items.Components.ItemComponent
---@field FalseOutput string
---@field FireInRange boolean
---@field MaxOutputLength integer
---@field Output string
---@field private falseOutput string
---@field private fireCheckTimer number
---@field private maxOutputLength integer
---@field private output string
---@field private FireCheckInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.SmokeDetector
CS.Barotrauma.Items.Components.SmokeDetector = {}

---@private
---@return boolean
function CS.Barotrauma.Items.Components.SmokeDetector.IsFireInRange() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.SmokeDetector.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.Sonar: CS.Barotrauma.Items.Components.Powered
---@field CenterOnTransducers boolean
---@field ConnectedTransducers fun(): CS.Barotrauma.Items.Components.SonarTransducer
---@field CurrentMode CS.Barotrauma.Items.Components.Sonar.Mode
---@field DetectSubmarineWalls boolean
---@field HasMineralScanner boolean
---@field Range number
---@field UseDirectionalPing boolean
---@field UseMineralScanner boolean
---@field UseTransducers boolean
---@field Zoom number
---@field private activePings CS.Barotrauma.Items.Components.Sonar.ActivePing[]
---@field private activePingsCount integer
---@field private aiPingCheckPending boolean
---@field private connectedTransducers CS.Barotrauma.Items.Components.Sonar.ConnectedTransducer[]
---@field private currentMode CS.Barotrauma.Items.Components.Sonar.Mode
---@field private currentPingIndex integer
---@field private hasMineralScanner boolean
---@field private pingDirection CS.Microsoft.Xna.Framework.Vector2
---@field private range number
---@field private useDirectionalPing boolean
---@field private zoom number
---@field DefaultSonarRange number
---@field private DirectionalPingDotProduct number
---@field private DirectionalPingSector number
---@field private MaxZoom number
---@field private MinZoom number
---@field PassivePowerConsumption number
---@field private PingFrequency number
---@field SonarList CS.Barotrauma.Items.Components.Sonar[]
---@field private targetGroups table<string, CS.Barotrauma.Character[]>
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Sonar
CS.Barotrauma.Items.Components.Sonar = {}

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.Sonar.CrewAIOperate(deltaTime, character, objective) end

---@private
---@return fun(): CS.Barotrauma.AITarget
function CS.Barotrauma.Items.Components.Sonar.GetAITargets() end

--- Power consumption of the sonar. Only consume power when active and adjust the consumption based on the sonar mode.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Sonar.GetCurrentPowerConsumption(connection) end

---@private
---@param dir CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Sonar.GetDirectionName(dir) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Sonar.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.Sonar.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Sonar.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Sonar.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Sonar.Update(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Sonar.Use(deltaTime, character) end

---@class CS.Barotrauma.Items.Components.Sonar.ActivePing
---@field Direction CS.Microsoft.Xna.Framework.Vector2
---@field IsDirectional boolean
---@field PrevPingRadius number
---@field State number
---@overload fun(): CS.Barotrauma.Items.Components.Sonar.ActivePing
CS.Barotrauma.Items.Components.Sonar.ActivePing = {}

---@class CS.Barotrauma.Items.Components.Sonar.ConnectedTransducer
---@field DisconnectTimer number
---@field SignalStrength number
---@field Transducer CS.Barotrauma.Items.Components.SonarTransducer
---@overload fun(transducer: CS.Barotrauma.Items.Components.SonarTransducer, signalStrength: number, disconnectTimer: number): CS.Barotrauma.Items.Components.Sonar.ConnectedTransducer
CS.Barotrauma.Items.Components.Sonar.ConnectedTransducer = {}

---@enum CS.Barotrauma.Items.Components.Sonar.Mode
CS.Barotrauma.Items.Components.Sonar.Mode = {
    Active = 0,
    Passive = 1,
}

---@class CS.Barotrauma.Items.Components.SonarTransducer: CS.Barotrauma.Items.Components.Powered
---@field ConnectedSonar CS.Barotrauma.Items.Components.Sonar
---@field private sendSignalTimer number
---@field private SendSignalInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.SonarTransducer
CS.Barotrauma.Items.Components.SonarTransducer = {}

---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.SonarTransducer.GetCurrentPowerConsumption(connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.SonarTransducer.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.Sprayer: CS.Barotrauma.Items.Components.RangedWeapon
---@field CleanStrength number
---@field LiquidContainer CS.Barotrauma.Items.Components.ItemContainer
---@field Range number
---@field SprayStrength number
---@field LiquidColors table<CS.Barotrauma.Identifier, CS.Microsoft.Xna.Framework.Color>
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Sprayer
CS.Barotrauma.Items.Components.Sprayer = {}

function CS.Barotrauma.Items.Components.Sprayer.OnItemLoaded() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Sprayer.Use(deltaTime, character) end

--- Zero-allocation enumerable for iterating status effects of a given ActionType. Automatically resolves status effect overrides via StatusEffect). When used in a foreach loop, no heap allocation occurs. LINQ operations (e.g. Concat) allocate via the explicit IEnumerable`1 implementation.
---@class CS.Barotrauma.Items.Components.StatusEffectEnumerable
---@overload fun(list: CS.Barotrauma.StatusEffect[], item: CS.Barotrauma.Item): fun(): CS.Barotrauma.StatusEffect
CS.Barotrauma.Items.Components.StatusEffectEnumerable = {}

---@return CS.Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator
---@overload fun(): CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.StatusEffect>
---@overload fun(): CS.System.Collections.IEnumerator
function CS.Barotrauma.Items.Components.StatusEffectEnumerable.GetEnumerator() end

---@class CS.Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator
---@field Current CS.Barotrauma.StatusEffect
---@field private index integer
---@overload fun(list: CS.Barotrauma.StatusEffect[], item: CS.Barotrauma.Item): CS.Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator
CS.Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator = {}

---@return boolean
function CS.Barotrauma.Items.Components.StatusEffectEnumerable.Enumerator.MoveNext() end

---@class CS.Barotrauma.Items.Components.StatusHUD: CS.Barotrauma.Items.Components.ItemComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.StatusHUD
CS.Barotrauma.Items.Components.StatusHUD = {}

---@class CS.Barotrauma.Items.Components.Steering: CS.Barotrauma.Items.Components.Powered
---@field AIRamTimer number
---@field AutoPilot boolean
---@field ControlledSub CS.Barotrauma.Submarine
---@field DockingAssistThreshold number
---@field DockingModeEnabled boolean
---@field LevelEndSelected boolean
---@field LevelStartSelected boolean
---@field MaintainPos boolean
---@field NeutralBallastLevel number
---@field PosToMaintain CS.Microsoft.Xna.Framework.Vector2 | nil
---@field SteeringInput CS.Microsoft.Xna.Framework.Vector2
---@field SteeringPath CS.Barotrauma.SteeringPath
---@field TargetVelocity CS.Microsoft.Xna.Framework.Vector2
---@field TargetVelocityLengthSquared number
---@field UnsentChanges boolean
---@field UseAutoDocking boolean
---@field DockingSources CS.Barotrauma.Items.Components.DockingPort[]
---@field private aiTacticalTarget CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private autoPilot boolean
---@field private autopilotRayCastTimer number
---@field private autopilotRecalculatePathTimer number
---@field private avoidStrength CS.Microsoft.Xna.Framework.Vector2
---@field private connectedSubUpdateTimer number
---@field private connectedSubs CS.Barotrauma.Submarine[]
---@field private controlledSub CS.Barotrauma.Submarine
---@field private debugDrawObstacles CS.Barotrauma.Items.Components.Steering.ObstacleDebugInfo[]
---@field private dockingModeEnabled boolean
---@field private lastReceivedSteeringSignalTime number
---@field private navigateTactically boolean
---@field private networkUpdateTimer number
---@field private neutralBallastLevel number
---@field private pathFinder CS.Barotrauma.PathFinder
---@field private posToMaintain CS.Microsoft.Xna.Framework.Vector2 | nil
--- Set when RefreshPosToMaintain couldn't determine the controlled sub yet (no signal from the transducers yet).
---@field private posToMaintainRefreshPending boolean
---@field private searchedConnectedDockingPort boolean
---@field private showIceSpireWarning boolean
---@field private sonar CS.Barotrauma.Items.Components.Sonar
---@field private steeringAdjustSpeed number
---@field private steeringInput CS.Microsoft.Xna.Framework.Vector2
---@field private steeringPath CS.Barotrauma.SteeringPath
---@field private targetVelocity CS.Microsoft.Xna.Framework.Vector2
---@field private unsentChanges boolean
---@field private user CS.Barotrauma.Character
---@field private AIPilotMaxSpeed number
---@field private AutoPilotMaxSpeed number
---@field private AutoPilotSteeringLerp number
---@field AutopilotMinDistToPathNode number
---@field private AutopilotRayCastInterval number
---@field private ConnectedSubUpdateInterval number
--- How fast the steering vector adjusts when the nav terminal is operated by something else than a character (= signals)
---@field private DefaultSteeringAdjustSpeed number
--- How many units before crush depth the pressure warning is shown
---@field PressureWarningThreshold number
---@field private RecalculatePathInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Steering
CS.Barotrauma.Items.Components.Steering = {}

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Steering.CanSeePosition(worldPosition) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.Steering.CrewAIOperate(deltaTime, character, objective) end

---@private
function CS.Barotrauma.Items.Components.Steering.FindConnectedDockingPort() end

---@private
---@param node CS.Barotrauma.PathNode
---@param nextNode CS.Barotrauma.PathNode
---@return number | nil
function CS.Barotrauma.Items.Components.Steering.GetNodePenalty(node, nextNode) end

--- Get optimal velocity for moving towards a position
---@private
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param slowdownAmount number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Steering.GetSteeringVelocity(worldPosition, slowdownAmount) end

---@private
---@param user CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.Items.Components.Steering.IncreaseSkillLevel(user, deltaTime) end

function CS.Barotrauma.Items.Components.Steering.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Steering.OnMapLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Steering.ReceiveSignal(signal, connection) end

--- Refreshes which submarine this steering component controls: either the sub the item is in, or the sub the connected sonar transducers are in.
---@private
function CS.Barotrauma.Items.Components.Steering.RefreshControlledSub() end

--- Sets the position the autopilot tries to maintain to the current position of the sub.
function CS.Barotrauma.Items.Components.Steering.RefreshPosToMaintain() end

---@protected
function CS.Barotrauma.Items.Components.Steering.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Steering.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Steering.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.Steering.SetDestinationLevelEnd() end

function CS.Barotrauma.Items.Components.Steering.SetDestinationLevelStart() end

---@param targetPosition CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Items.Components.Steering.SetDestinationTactical(targetPosition) end

function CS.Barotrauma.Items.Components.Steering.SetMaintainPosition() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Steering.Update(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Steering.UpdateAutoPilot(deltaTime) end

---@private
function CS.Barotrauma.Items.Components.Steering.UpdatePath() end

---@class CS.Barotrauma.Items.Components.Steering.EventData
---@field DockingButtonClicked boolean
---@overload fun(dockingButtonClicked: boolean): CS.Barotrauma.Items.Components.Steering.EventData
CS.Barotrauma.Items.Components.Steering.EventData = {}

---@class CS.Barotrauma.Items.Components.Steering.ObstacleDebugInfo
---@field AvoidStrength CS.Microsoft.Xna.Framework.Vector2
---@field Dot number
---@field Intersection CS.Microsoft.Xna.Framework.Vector2 | nil
---@field Point1 CS.Microsoft.Xna.Framework.Vector2
---@field Point2 CS.Microsoft.Xna.Framework.Vector2
---@overload fun(edge: CS.Voronoi2.GraphEdge, intersection: (CS.Microsoft.Xna.Framework.Vector2 | nil), dot: number, avoidStrength: CS.Microsoft.Xna.Framework.Vector2, translation: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Items.Components.Steering.ObstacleDebugInfo
CS.Barotrauma.Items.Components.Steering.ObstacleDebugInfo = {}

---@class CS.Barotrauma.Items.Components.StringComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field TimeFrame number
---@field protected receivedSignal string[]
---@field protected timeFrame number
---@field protected timeSinceReceived number[]
CS.Barotrauma.Items.Components.StringComponent = {}

---@protected
---@param signal1 string
---@param signal2 string
---@return string
function CS.Barotrauma.Items.Components.StringComponent.Calculate(signal1, signal2) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.StringComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.StringComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.SubtractComponent: CS.Barotrauma.Items.Components.ArithmeticComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.SubtractComponent
CS.Barotrauma.Items.Components.SubtractComponent = {}

---@protected
---@param signal1 number
---@param signal2 number
---@return number
function CS.Barotrauma.Items.Components.SubtractComponent.Calculate(signal1, signal2) end

---@class CS.Barotrauma.Items.Components.SuitablePlantItem
---@field ErrorMessage string
---@field Item CS.Barotrauma.Item
---@field ProgressBarMessage string
---@field Type CS.Barotrauma.Items.Components.PlantItemType | nil
---@overload fun(errorMessage: string): CS.Barotrauma.Items.Components.SuitablePlantItem
---@overload fun(item: CS.Barotrauma.Item, type: CS.Barotrauma.Items.Components.PlantItemType, progressBarMessage: string, errorMessage: string): CS.Barotrauma.Items.Components.SuitablePlantItem
CS.Barotrauma.Items.Components.SuitablePlantItem = {}

---@return boolean
function CS.Barotrauma.Items.Components.SuitablePlantItem.IsNull() end

---@class CS.Barotrauma.Items.Components.Terminal: CS.Barotrauma.Items.Components.ItemComponent
---@field AutoHideScrollbar boolean
---@field AutoScrollToBottom boolean
---@field DisplayedWelcomeMessage CS.Barotrauma.LocalizedString
---@field LineStartSymbol string
---@field private OutputValue string
---@field Readonly boolean
--- Can be used to display messages on the terminal via status effects
---@field ShowMessage string
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field UseMonospaceFont boolean
---@field WelcomeMessage string
---@field WelcomeMessageDisplayed boolean
---@field private _readonly boolean
---@field private messageHistory CS.Barotrauma.Items.Components.TerminalMessage[]
---@field private prevColorSignal string
---@field private textColor CS.Microsoft.Xna.Framework.Color
---@field private welcomeMessage string
---@field private MaxMessageLength integer
---@field private MaxMessages integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Terminal
CS.Barotrauma.Items.Components.Terminal = {}

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Terminal.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Terminal.OnItemLoaded() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Terminal.OnLoadCharacterInventory(character) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Terminal.ReceiveSignal(signal, connection) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Terminal.Save(parentElement) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Terminal.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Terminal.ServerEventWrite(msg, c, extraData) end

---@private
---@param input string
---@param addToHistory boolean
---@param color CS.Microsoft.Xna.Framework.Color
---@param isWelcomeMessage boolean
function CS.Barotrauma.Items.Components.Terminal.ShowOnDisplay(input, addToHistory, color, isWelcomeMessage) end

function CS.Barotrauma.Items.Components.Terminal.SyncHistory() end

---@class CS.Barotrauma.Items.Components.Terminal.ServerEventData
---@field MsgIndex integer
---@field MsgToSend string
---@overload fun(msgIndex: integer, msgToSend: string): CS.Barotrauma.Items.Components.Terminal.ServerEventData
CS.Barotrauma.Items.Components.Terminal.ServerEventData = {}

---@class CS.Barotrauma.Items.Components.TerminalMessage
---@field Color CS.Microsoft.Xna.Framework.Color
---@field IsWelcomeMessage boolean
---@field Text string
---@overload fun(text: string, color: CS.Microsoft.Xna.Framework.Color, isWelcomeMessage: boolean): CS.Barotrauma.Items.Components.TerminalMessage
CS.Barotrauma.Items.Components.TerminalMessage = {}

---@return nil
---@return string
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Items.Components.TerminalMessage.Deconstruct() end

---@class CS.Barotrauma.Items.Components.Throwable: CS.Barotrauma.Items.Components.Holdable
---@field CurrentThrower CS.Barotrauma.Character
---@field ThrowForce number
---@field private ignoredBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private midAir boolean
---@field private throwAngle number
---@field private throwState CS.Barotrauma.Items.Components.Throwable.ThrowState
---@field private ContinuousCollisionThreshold number
---@field private ThrowAngleEnd number
---@field private ThrowAngleStart number
---@field WaterDragCoefficient number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Throwable
CS.Barotrauma.Items.Components.Throwable = {}

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Throwable.Drop(dropper, setTransform) end

---@private
---@param fixtureA CS.FarseerPhysics.Dynamics.Fixture
---@param fixtureB CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Items.Components.Throwable.OnCollision(fixtureA, fixtureB, contact) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Throwable.SecondaryUse(deltaTime, character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Throwable.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Throwable.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Throwable.Use(deltaTime, character) end

---@enum CS.Barotrauma.Items.Components.Throwable.ThrowState
CS.Barotrauma.Items.Components.Throwable.ThrowState = {
    None = 0,
    Initiated = 1,
    Throwing = 2,
}

---@enum CS.Barotrauma.Items.Components.TileSide
CS.Barotrauma.Items.Components.TileSide = {
    None = 0,
    Top = 1,
    Left = 2,
    Bottom = 4,
    Right = 8,
}

---@class CS.Barotrauma.Items.Components.TriggerComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field ApplyEffectsToCharactersInsideSub boolean
---@field BodyOffset CS.Microsoft.Xna.Framework.Vector2
---@field private CurrentForceFluctuation number
---@field DirectionalForce CS.Microsoft.Xna.Framework.Vector2
---@field DistanceBasedForce boolean
---@field Force number
---@field ForceFluctuation boolean
---@field ForceFluctuationFrequency number
---@field ForceFluctuationInterval number
---@field ForceFluctuationStrength number
---@field private ForceFluctuationTimer number
---@field Height number
---@field HorizontalForce boolean
---@field IsActive boolean
---@field MaxVelocity number
---@field MoveOutsideSub boolean
---@field PhysicsBody CS.Barotrauma.PhysicsBody
---@field Radius number
---@field private RadiusInDisplayUnits number
---@field RelativeDirectionalForce boolean
---@field private TimeInLevel number
---@field TriggerActive boolean
---@field private TriggeredOnce boolean
---@field VerticalForce boolean
---@field Width number
--- Attacks applied to entities inside the trigger
---@field private attacks CS.Barotrauma.Attack[]
---@field private bodyOffset CS.Microsoft.Xna.Framework.Vector2
---@field private conditionals CS.Barotrauma.PropertyConditional.LogicalComparison
---@field private currentHeight number
---@field private currentRadius number
---@field private currentWidth number
---@field private forceFluctuationFrequency number
---@field private forceFluctuationInterval number
---@field private forceFluctuationStrength number
---@field private height number
---@field private radius number
---@field private statusEffectTargets CS.Barotrauma.ISerializableEntity[]
--- Effects applied to entities inside the trigger
---@field private statusEffects CS.Barotrauma.StatusEffect[]
---@field private triggerOnce boolean
---@field private triggerSpeciesOrGroup CS.Barotrauma.Identifier
---@field private triggeredBy CS.Barotrauma.LevelTrigger.TriggererType
---@field private triggerers fun(): CS.Barotrauma.Entity
---@field private width number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.TriggerComponent
CS.Barotrauma.Items.Components.TriggerComponent = {}

---@private
---@param body CS.Barotrauma.PhysicsBody
---@param multiplier? number
function CS.Barotrauma.Items.Components.TriggerComponent.ApplyForce(body, multiplier) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.TriggerComponent.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.TriggerComponent.FlipY(relativeToSub) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.TriggerComponent.Move(amount, ignoreContacts) end

---@private
---@param sender CS.FarseerPhysics.Dynamics.Fixture
---@param other CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Items.Components.TriggerComponent.OnCollision(sender, other, contact) end

function CS.Barotrauma.Items.Components.TriggerComponent.OnItemLoaded() end

function CS.Barotrauma.Items.Components.TriggerComponent.OnMapLoaded() end

---@private
---@param sender CS.FarseerPhysics.Dynamics.Fixture
---@param other CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
function CS.Barotrauma.Items.Components.TriggerComponent.OnSeparation(sender, other, contact) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.TriggerComponent.ReceiveSignal(signal, connection) end

---@private
function CS.Barotrauma.Items.Components.TriggerComponent.RefreshPhysicsBodySize() end

---@protected
function CS.Barotrauma.Items.Components.TriggerComponent.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.TriggerComponent.ServerEventWrite(msg, c, extraData) end

---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.TriggerComponent.SetPhysicsBodyPosition(ignoreContacts) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.TriggerComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.TrigonometricFunctionComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field Function CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.FunctionType
---@field UseRadians boolean
---@field private receivedSignal number[]
---@field protected signalSender CS.Barotrauma.Character
---@field private timeSinceReceived number[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.TrigonometricFunctionComponent
CS.Barotrauma.Items.Components.TrigonometricFunctionComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.Update(deltaTime, cam) end

---@enum CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.FunctionType
CS.Barotrauma.Items.Components.TrigonometricFunctionComponent.FunctionType = {
    Sin = 0,
    Cos = 1,
    Tan = 2,
    Asin = 3,
    Acos = 4,
    Atan = 5,
}

---@class CS.Barotrauma.Items.Components.Turret: CS.Barotrauma.Items.Components.Powered
---@field AICurrentTargetPriorityMultiplier number
---@field AIKeepAimingWhenProjectilesActive boolean
---@field AIMaxActiveProjectiles integer
--- Has the AIMaxActiveProjectiles been reached?
---@field AIMaxActiveProjectilesReached boolean
---@field AIMinAimDistance number
---@field AIRange number
---@field ActiveProjectiles fun(): CS.Barotrauma.Items.Components.Projectile
---@field AimDelay boolean
---@field AllowAutoOperateWithWiring boolean
---@field AlternatingFiringOffset boolean
---@field AutoOperate boolean
---@field BarrelPos CS.Microsoft.Xna.Framework.Vector2
---@field BarrelRotation number
---@field BaseRotation number
--- MaxChargeTime with the multiplier of the currently loaded ammo applied.
---@field CurrentMaxChargeTime number
---@field DamageMultiplier number
---@field DelayBetweenBursts number
---@field FiringOffset CS.Microsoft.Xna.Framework.Vector2
---@field FiringRotation number
---@field FiringRotationSpeedModifier number
---@field FixedFiringPos CS.Microsoft.Xna.Framework.Vector2
---@field FixedFiringRotation number
---@field FriendlyTag CS.Barotrauma.Identifier
---@field FriendlyTeamType CS.Barotrauma.Items.Components.Turret.TeamType
---@field HudTint CS.Microsoft.Xna.Framework.Color
---@field IsBeingActivelyUsed boolean
---@field IsReloading boolean
--- TotalTimeUnpaused when the turret was fired the last time.
---@field LastFiredTime number
--- The TurretAmmo of the most recent shot. Use this for things that react to the shot (launch particles, an ElectricalDischarger triggered by the shot), because by then the ammo box may already be empty and no longer count as the active ammo.
---@field LastLaunchedTurretAmmo CS.Barotrauma.Items.Components.TurretAmmo
---@field LaunchImpulse number
---@field LaunchWithoutProjectile boolean
---@field LaunchWithoutRequiredItemsInLoaders boolean
---@field MaxActiveProjectiles integer
--- Has the MaxActiveProjectiles been reached?
---@field MaxActiveProjectilesReached boolean
---@field MaxAngleOffset number
---@field MaxChargeTime number
---@field OffsetOnSelectedMultiplier number
---@field ProjectileCount integer
---@field RandomAimAmount number
---@field RandomAimMaxTime number
---@field RandomAimMinTime number
---@field RandomMovement boolean
---@field RecoilTime number
---@field Reload number
---@field ReloadWhenOutOfPower number
---@field RetractionDelay number
---@field RetractionDurationMultiplier number
---@field RotationLimits CS.Microsoft.Xna.Framework.Vector2
---@field RotationSpeedHighSkill number
---@field RotationSpeedLowSkill number
---@field ShotsPerBurst integer
---@field SingleChargedShot boolean
---@field Spread number
---@field SpringDampingHighSkill number
---@field SpringDampingLowSkill number
---@field SpringStiffnessHighSkill number
---@field SpringStiffnessLowSkill number
---@field TargetCharacters boolean
---@field TargetHumans boolean
---@field TargetItems boolean
---@field TargetMonsters boolean
---@field TargetSubmarines boolean
---@field TransformedBarrelPos CS.Microsoft.Xna.Framework.Vector2
---@field User CS.Barotrauma.Character
---@field private _maxAngleOffset number
---@field private _user CS.Barotrauma.Character
---@field private activeProjectiles CS.Barotrauma.Items.Components.Projectile[]
---@field private aiFindTargetTimer number
---@field private angularVelocity number
---@field private barrelPos CS.Microsoft.Xna.Framework.Vector2
---@field private barrelRotation number
---@field private barrelSprite CS.Barotrauma.Sprite
---@field private barrelSpriteBroken CS.Barotrauma.Sprite
---@field private cam CS.Barotrauma.Camera
---@field private chargeSprites CS.Barotrauma.Items.Components.Turret.ChargeSprite[]
---@field private currentChargeTime number
---@field private currentChargingState CS.Barotrauma.Items.Components.Turret.ChargingState
---@field private currentLoaderIndex integer
---@field private currentTarget CS.Barotrauma.ISpatialEntity
---@field private failedLaunchAttempts integer
---@field private fixedFiringPos CS.Microsoft.Xna.Framework.Vector2
---@field private flipFiringOffset boolean
---@field private hasBeenActivelyUsed boolean
---@field private isSlowTurret boolean
---@field private isUseBeingCalled boolean
---@field private lastCanSeeTargetCheck CS.System.ValueTuple<CS.Barotrauma.Character, boolean, number>
--- The reload time applied by the most recent launch (including the delay between bursts and reload modifiers).
---@field private lastLaunchReload number
---@field private lastLineOfSightCheck CS.System.ValueTuple<CS.FarseerPhysics.Dynamics.Body, CS.FarseerPhysics.Dynamics.Body, number>
---@field private lastProjectile CS.Barotrauma.Items.Components.Projectile
---@field private lightComponents CS.Barotrauma.Items.Components.LightComponent[]
---@field private loadedBaseRotation number | nil
---@field private loadedFriendlyTeamType CS.Barotrauma.Items.Components.Turret.TeamType | nil
---@field private loadedRotationLimits CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private maxRotation number
---@field private minRotation number
---@field private prevBaseRotation number
---@field private prevScale number
---@field private prevTargetRotation number
---@field private previousAmmo CS.Barotrauma.Item
---@field private projectileSpeed number
---@field private railSprite CS.Barotrauma.Sprite
---@field private railSpriteBroken CS.Barotrauma.Sprite
---@field private randomAimTimer number
---@field private receivedPositionSignal boolean
---@field private receivedPositionSignalPrevFrame boolean
---@field private reload number
---@field private resetActiveUserTimer number
---@field private resetUserTimer number
---@field private shotCounter integer
---@field private spinningBarrelSprites CS.Barotrauma.Sprite[]
---@field private targetRotation number
---@field private transformedBarrelPos CS.Microsoft.Xna.Framework.Vector2
---@field private transformedFixedFiringPos CS.Microsoft.Xna.Framework.Vector2
---@field private tryingToCharge boolean
---@field private updatePending boolean
---@field private updateTimer number
---@field private useFixedFiringPos boolean
---@field private waitTimer number
---@field private CrewAIFindTargetMinInverval number
---@field private CrewAiFindTargetMaxInterval number
--- Sentinel value that represents the turret being launched without a projectile in network events
---@field private LaunchWithoutProjectileId integer
---@field private LineOfSightCheckInterval number
--- Bots don't try to aim ahead a moving target by more than this amount. If the target is very fast and/or the projectile very slow, we'd need to aim so far ahead it'd most likely fail anyway.
---@field private MaximumAimAhead number
--- Bots consider the projectile to move at least this fast when calculating how far ahead a moving target they need to aim. Aiming ahead doesn't work reliably with very slow projectiles, because we'd need to take into account drag and gravity, and the target would most likely move in a different direction anyway before the projectile reaches it.
---@field private MinimumProjectileVelocityForAimAhead number
---@field private ResetActiveUseAfter number
---@field private ResetUserAfter number
---@field private SetAutoOperateConnection string
---@field private TinkeringDamageIncrease number
---@field private TinkeringPowerCostReduction number
---@field private TinkeringReloadDecrease number
---@field private ToggleAutoOperateConnection string
---@field private projectiles CS.Barotrauma.Items.Components.Projectile[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Turret
CS.Barotrauma.Items.Components.Turret = {}

---@private
---@param offset CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param chargeRatio number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.CalculateChargePositionOffset(offset, rotation, chargeRatio) end

---@private
---@param targetRot number
---@param chargeRatio number
---@return number
function CS.Barotrauma.Items.Components.Turret.CalculateChargeRotation(targetRot, chargeRatio) end

---@private
---@param targetBody CS.FarseerPhysics.Dynamics.Body
---@param friendlyTag CS.Barotrauma.Identifier
---@param targetSubmarines? boolean
---@param allowShootingIfNothingInWay? boolean
---@param ignoreTeam? boolean
---@return boolean
function CS.Barotrauma.Items.Components.Turret.CanShoot(targetBody, friendlyTag, targetSubmarines, allowShootingIfNothingInWay, ignoreTeam) end

---@private
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@return CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Items.Components.Turret.CheckLineOfSight(start, __end__) end

---@private
---@param projectileContainer CS.Barotrauma.Item
---@param projectiles CS.Barotrauma.Items.Components.Projectile[]
---@return nil
---@return boolean
function CS.Barotrauma.Items.Components.Turret.CheckProjectileContainer(projectileContainer, projectiles) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.Turret.CrewAIOperate(deltaTime, character, objective) end

---@private
function CS.Barotrauma.Items.Components.Turret.FindLightComponents() end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Turret.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Turret.FlipY(relativeToSub) end

--- Finds the item in the turret or the linked loaders that the turret would fire (or use to spawn the projectile, e.g. a pulse laser ammo box). Uses the same search order as GetLoadedProjectiles.
---@private
---@return CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Turret.GetActiveAmmo() end

--- Returns the TurretAmmo component of the ammunition the turret would fire next, or null if there's none (or the ammo doesn't modify the turret's stats).
---@return CS.Barotrauma.Items.Components.TurretAmmo
function CS.Barotrauma.Items.Components.Turret.GetActiveTurretAmmo() end

--- NOTE: this may not be the same as the firing direction if the turret uses FixedFiringPos (i.e. fires in a fixed direction regardless of the barrel).
---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetBarrelDirection() end

---@param useOffset? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetBarrelFiringPosition(useOffset) end

--- Turret doesn't consume grid power, directly takes from the batteries on its grid instead.
---@param conn CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Turret.GetCurrentPowerConsumption(conn) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetFiringDirection() end

--- Returns the firing position (where the projectiles spawn, usually the end of the barrel) in world coordinates.
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetFiringPosition() end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetFixedFiringPosition() end

---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Turret.GetLinkedLoaders() end

---@return fun(): CS.Barotrauma.Items.Components.Projectile
function CS.Barotrauma.Items.Components.Turret.GetLoadedProjectiles() end

---@return number
function CS.Barotrauma.Items.Components.Turret.GetPowerRequiredToShoot() end

---@private
---@return number
function CS.Barotrauma.Items.Components.Turret.GetTargetPriorityModifier() end

--- Returns the barrel position (origin of the barrel), taking the scale and current rotation of the turret into account. Relative to the top-left corner of the item's rect.
---@param rotationRad number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetTransformedBarrelPos(rotationRad) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetTransformedBarrelWorldPosition() end

--- Returns the barrel position (origin of the barrel), taking the scale and current rotation of the turret into account. Relative to the top-left corner of the item's rect.
---@param rotationRad number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetTransformedFixedFiringPos(rotationRad) end

---@private
---@return CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.Items.Components.Turret.GetTurretTeam() end

---@return boolean
function CS.Barotrauma.Items.Components.Turret.HasPowerToShoot() end

---@private
---@param submarine CS.Barotrauma.Submarine
---@param targetCharacter CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Turret.IsAllowedToShootAtSub(submarine, targetCharacter) end

---@private
---@param otherTeam CS.Barotrauma.CharacterTeamType
---@return boolean
function CS.Barotrauma.Items.Components.Turret.IsFriendlyTeam(otherTeam) end

---@private
---@param targetPos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Turret.IsPointingTowards(targetPos) end

---@private
---@param target CS.Barotrauma.Item
---@param sqrDist number
---@return boolean
function CS.Barotrauma.Items.Components.Turret.IsTargetItemCloseEnough(target, sqrDist) end

---@private
---@param target CS.Barotrauma.ISpatialEntity
---@return boolean
function CS.Barotrauma.Items.Components.Turret.IsValidTarget(target) end

---@private
---@param target CS.Barotrauma.Character
---@param friendlyTag CS.Barotrauma.Identifier
---@param ignoreTeam boolean
---@return boolean
function CS.Barotrauma.Items.Components.Turret.IsValidTargetForAutoOperate(target, friendlyTag, ignoreTeam) end

---@private
---@param angle number
---@return boolean
---@overload fun(target: CS.Microsoft.Xna.Framework.Vector2): boolean
---@overload fun(target: CS.Microsoft.Xna.Framework.Vector2, targetSize: CS.Microsoft.Xna.Framework.Vector2): boolean
function CS.Barotrauma.Items.Components.Turret.IsWithinAimingRadius(angle) end

---@private
---@param projectile CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param launchRotation number | nil
---@param tinkeringStrength? number
function CS.Barotrauma.Items.Components.Turret.Launch(projectile, user, launchRotation, tinkeringStrength) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Turret.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Turret.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Turret.OnMapLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Turret.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.Turret.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Turret.ServerEventWrite(msg, c, extraData) end

---@private
---@param container CS.Barotrauma.Items.Components.ItemContainer
function CS.Barotrauma.Items.Components.Turret.ShiftItemsInProjectileContainer(container) end

---@private
---@param sub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Items.Components.Turret.ShouldAttackOutpost(sub) end

---@private
---@param projectile CS.Barotrauma.Items.Components.Projectile
function CS.Barotrauma.Items.Components.Turret.TryDetermineProjectileSpeed(projectile) end

---@private
---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param ignorePower? boolean
---@return boolean
function CS.Barotrauma.Items.Components.Turret.TryLaunch(deltaTime, character, ignorePower) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Turret.Update(deltaTime, cam) end

---@param deltaTime number
---@param ignorePower boolean
---@param friendlyTag CS.Barotrauma.Identifier
---@param ignoreTeam? boolean
function CS.Barotrauma.Items.Components.Turret.UpdateAutoOperate(deltaTime, ignorePower, friendlyTag, ignoreTeam) end

function CS.Barotrauma.Items.Components.Turret.UpdateLightComponents() end

---@private
function CS.Barotrauma.Items.Components.Turret.UpdateTransformedBarrelPos() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Turret.Use(deltaTime, character) end

---@class CS.Barotrauma.Items.Components.Turret.ChargeSprite
---@field ChargeOffset CS.Microsoft.Xna.Framework.Vector2
---@field ChargeRotation number
---@field Sprite CS.Barotrauma.Sprite
---@overload fun(Sprite: CS.Barotrauma.Sprite, ChargeOffset: CS.Microsoft.Xna.Framework.Vector2, ChargeRotation: number): CS.Barotrauma.Items.Components.Turret.ChargeSprite
CS.Barotrauma.Items.Components.Turret.ChargeSprite = {}

---@enum CS.Barotrauma.Items.Components.Turret.ChargingState
CS.Barotrauma.Items.Components.Turret.ChargingState = {
    Inactive = 0,
    WindingUp = 1,
    WindingDown = 2,
}

---@class CS.Barotrauma.Items.Components.Turret.EventData
---@field Projectile CS.Barotrauma.Item
---@overload fun(projectile: CS.Barotrauma.Item, turret: CS.Barotrauma.Items.Components.Turret): CS.Barotrauma.Items.Components.Turret.EventData
CS.Barotrauma.Items.Components.Turret.EventData = {}

---@enum CS.Barotrauma.Items.Components.Turret.TeamType
CS.Barotrauma.Items.Components.Turret.TeamType = {
    OwnSub = 0,
    Team1 = 1,
    Team2 = 2,
    FriendlyNPC = 3,
    NoneTeam = 4,
}

--- Modifies a turret when this item is the ammunition the turret would fire next (e.g. an ammo box in a linked loader). The turret's own values are never modified, so the multipliers stack with customized values, upgrades and skill bonuses.
---@class CS.Barotrauma.Items.Components.TurretAmmo: CS.Barotrauma.Items.Components.ItemComponent
---@field DischargeChildArcVariance number | nil
--- Colors and arc shapes to use for the turret's ElectricalDischarger instead of the discharger's own (null = use the discharger's own). Defined with a Discharge child element.
---@field DischargeColor1 CS.Microsoft.Xna.Framework.Color | nil
---@field DischargeColor2 CS.Microsoft.Xna.Framework.Color | nil
---@field DischargeDurationMultiplier number
---@field DischargeElectricityScale CS.Microsoft.Xna.Framework.Vector2 | nil
---@field DischargeMainArcVariance number | nil
---@field DischargeRangeMultiplier number
---@field DischargeRaycastRangeMultiplier number
---@field DischargeSparkColor CS.Microsoft.Xna.Framework.Color | nil
---@field DischargeWallRangeMultiplier number
--- Color to use for the line drawn by the turret's LineDrawer (e.g. the cutting laser's beam) instead of the LineDrawer's own color. Defined with a Line child element.
---@field LineColor CS.Microsoft.Xna.Framework.Color | nil
--- Particle prefab whose sprite is used to render the line drawn by the turret's LineDrawer, instead of the LineDrawer's own. Empty = use the LineDrawer's own. Defined with a Line child element.
---@field LineParticle CS.Barotrauma.Identifier
--- Multiplier for the width of the line drawn by the turret's LineDrawer. Defined with a Line child element.
---@field LineWidthMultiplier number
---@field MaxChargeTimeMultiplier number
---@field PowerConsumptionMultiplier number
---@field ReloadMultiplier number
---@field StructureFixAmountMultiplier number
--- Status effects the turret's RepairTool applies on the targets it hits, in addition to its own effects. Defined with HitStatusEffect child elements. Not defined as regular StatusEffects, because those would be applied on the ammo item itself when the turret uses it.
---@field private hitStatusEffects CS.Barotrauma.StatusEffect[]
--- Colors to use for the turret's light components (by component identifier) instead of the lights' own colors. Defined with LightColor child elements.
---@field private lightColors table<CS.Barotrauma.Identifier, CS.Microsoft.Xna.Framework.Color>
--- Colors to use for the turret's (or the components it drives, like a RepairTool) particle emitters by emitter id, instead of the emitters' own colors. Defined with ParticleEmitterColor child elements.
---@field private particleEmitterColors table<CS.Barotrauma.Identifier, CS.Microsoft.Xna.Framework.Color>
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.TurretAmmo
CS.Barotrauma.Items.Components.TurretAmmo = {}

---@param type CS.Barotrauma.ActionType
---@return fun(): CS.Barotrauma.StatusEffect
function CS.Barotrauma.Items.Components.TurretAmmo.GetHitStatusEffects(type) end

--- Returns the color defined for the light component with the given identifier, or null if the light should use its own color.
---@param lightComponentId CS.Barotrauma.Identifier
---@return CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.TurretAmmo.GetLightColor(lightComponentId) end

--- Returns the color defined for the particle emitter, or null if the emitter should use its own color.
---@param emitterId CS.Barotrauma.Identifier
---@return CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.TurretAmmo.GetParticleEmitterColor(emitterId) end

---@class CS.Barotrauma.Items.Components.Vent: CS.Barotrauma.Items.Components.ItemComponent
---@field FixedOxygenConsumptionFromOtherVents number
---@field LinkWithOtherVentsIdOrTag string
---@field MaxOxygenFlowToOtherVents number
--- How much the vent is currently increasing the oxygen level in the current hull per second. Does not take oxygenFlowFromOtherVents into account.
---@field OxygenFlow number
--- Can be used by status effects to temporarily disable this vent.
---@field OxygenFlowBlockedTime number
---@field ShouldOxygenFlowToHull boolean
--- A smoother version of TotalOxygenFlow. Slowly goes back to zero when there's no oxygen flow. Intended to be used for sound and animation purposes, so a vent that's quickly turning on and off doesn't keep "jittering" and repeatedly starting and stopping the sound.
---@field SmoothedTotalOxygenFlow number
--- How much the vent is currently increasing the oxygen level in the current hull per second, also taking into account oxygenFlowFromOtherVents.
---@field TotalOxygenFlow number
---@field private LastOxygenFlowTime number
---@field private hasAutomaticallyLinkedToVents boolean
---@field private oxygenFlow number
---@field private oxygenFlowFromOtherVents number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Vent
CS.Barotrauma.Items.Components.Vent = {}

---@private
function CS.Barotrauma.Items.Components.Vent.LinkToVents() end

function CS.Barotrauma.Items.Components.Vent.OnMapLoaded() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Vent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.VineTile
---@field GrowthStep number
---@field AdjacentPositions table<CS.Barotrauma.Items.Components.TileSide, CS.Microsoft.Xna.Framework.Vector2>
---@field BlockedSides CS.Barotrauma.Items.Components.TileSide
---@field DecayDelay number
---@field FailedGrowthAttempts integer
---@field FlowerConfig CS.Barotrauma.Items.Components.FoliageConfig
---@field FlowerStep number
---@field HealthColor CS.Microsoft.Xna.Framework.Color
---@field LeafConfig CS.Barotrauma.Items.Components.FoliageConfig
---@field private Parent CS.Barotrauma.Items.Components.Growable
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field Sides CS.Barotrauma.Items.Components.TileSide
---@field Type CS.Barotrauma.Items.Components.VineTileType
---@field VineStep number
---@field private diameter number
---@field private growthStep number
---@field offset CS.Microsoft.Xna.Framework.Vector2
--- GrowthStep at which the vine, its flowers and leaves are all fully grown.
---@field FullyGrownWithFlowers number
---@field Size integer
--- GrowthStep at which the vine itself is fully grown, and the flowers and leaves start growing.
---@field VineGrownFloweringStarted number
---@overload fun(parent: CS.Barotrauma.Items.Components.Growable, position: CS.Microsoft.Xna.Framework.Vector2, type: CS.Barotrauma.Items.Components.VineTileType, flowerConfig: (CS.Barotrauma.Items.Components.FoliageConfig | nil), leafConfig: (CS.Barotrauma.Items.Components.FoliageConfig | nil), rect: (CS.Microsoft.Xna.Framework.Rectangle | nil)): CS.Barotrauma.Items.Components.VineTile
CS.Barotrauma.Items.Components.VineTile = {}

---@return boolean
function CS.Barotrauma.Items.Components.VineTile.CanGrowMore() end

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, growable: CS.Barotrauma.Items.Components.Growable): CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Items.Components.VineTile.CreatePlantRect(pos) end

--- Returns a random side that is not occupied.
---@param random CS.System.Random
---@return CS.Barotrauma.Items.Components.TileSide
function CS.Barotrauma.Items.Components.VineTile.GetRandomFreeSide(random) end

---@param planter CS.Barotrauma.Items.Components.Planter
---@param slotOffset CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.VineTile.GetWorldPosition(planter, slotOffset) end

---@param side CS.Barotrauma.Items.Components.TileSide
---@return boolean
function CS.Barotrauma.Items.Components.VineTile.IsSideBlocked(side) end

---@param deltaTime number
---@param growthInterval number
function CS.Barotrauma.Items.Components.VineTile.UpdateScale(deltaTime, growthInterval) end

function CS.Barotrauma.Items.Components.VineTile.UpdateType() end

---@enum CS.Barotrauma.Items.Components.VineTileType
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

---@class CS.Barotrauma.Items.Components.WaterDetector: CS.Barotrauma.Items.Components.ItemComponent
---@field FalseOutput string
---@field MaxOutputLength integer
---@field Output string
---@field WaterDetected boolean
---@field WaterPercentage integer
---@field private falseOutput string
---@field private isInWater boolean
---@field private maxOutputLength integer
---@field private output string
---@field private prevSentWaterPercentageValue integer
---@field private stateSwitchDelay number
---@field private waterPercentageSignal string
---@field private StateSwitchInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.WaterDetector
CS.Barotrauma.Items.Components.WaterDetector = {}

---@param hull CS.Barotrauma.Hull
---@return integer
function CS.Barotrauma.Items.Components.WaterDetector.GetWaterPercentage(hull) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.WaterDetector.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.Wearable: CS.Barotrauma.Items.Components.Pickable
---@field AllowUseWhenWorn boolean
---@field AutoEquipWhenFull boolean
---@field DamageModifiers fun(): CS.Barotrauma.DamageModifier
---@field DisplayContainedStatus boolean
--- Which limb(s) is this item currently serving as a prosthetic for?
---@field ProstheticForLimbs fun(): CS.Barotrauma.Limb
---@field ProstheticsLimbTypes fun(): CS.Barotrauma.LimbType
---@field Variant integer
--- How deep down does the item protect from pressure? Determined by status effects.
---@field PressureProtection number
---@field SkillModifiers table<CS.Barotrauma.Identifier, number>
---@field Variants integer
---@field WearableStatValues table<CS.Barotrauma.StatTypes, number>
---@field private damageModifiers CS.Barotrauma.DamageModifier[]
--- Did the wearable have the required items when it was last updated? Used to refresh the wearer's stat values if e.g. the battery in the item runs out.
---@field private hadRequiredItems boolean
---@field private limbType CS.Barotrauma.LimbType[]
---@field private loadedVariant integer
--- Which limb(s) is this item currently serving as a prosthetic for?
---@field private prostheticForLimbs CS.Barotrauma.Limb[]
--- Which types of limbs this item replaces as a prosthetic?
---@field private prostheticsLimbTypes CS.Barotrauma.LimbType[]
---@field private variant integer
---@field private wearableElements CS.Barotrauma.ContentXElement[]
---@field private wearableSprites CS.Barotrauma.WearableSprite[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Wearable
CS.Barotrauma.Items.Components.Wearable = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Wearable.ClientEventRead(msg, sendingTime) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Wearable.Drop(dropper, setTransform) end

---@param character CS.Barotrauma.Character
---@overload fun(character: CS.Barotrauma.Character, disableEquipEffects: boolean)
function CS.Barotrauma.Items.Components.Wearable.Equip(character) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Wearable.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Wearable.OnItemLoaded() end

---@protected
function CS.Barotrauma.Items.Components.Wearable.RemoveComponentSpecific() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Wearable.Save(parentElement) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Wearable.ServerEventWrite(msg, c, extraData) end

---@private
---@param character CS.Barotrauma.Character
---@param disableEquipEffects? boolean
---@return boolean
function CS.Barotrauma.Items.Components.Wearable.TryEquipProsthetic(character, disableEquipEffects) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Wearable.Unequip(character) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Wearable.UnequipProsthetic(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Wearable.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Wearable.UpdateBroken(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.WifiComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field AllowCrossTeamCommunication boolean
---@field Channel integer
---@field DiscardDuplicateChatMessages boolean
---@field JamTimer number
---@field LinkToChat boolean
---@field MinChatMessageInterval number
---@field Range number
---@field TeamID CS.Barotrauma.CharacterTeamType
---@field private channel integer
---@field private channelMemory integer[]
---@field private chatMsgCooldown number
---@field private jamTimer number
---@field private networkReceivedChannelMemory integer[]
---@field private prevSignal string
---@field private range number
---@field private signalInConnection CS.Barotrauma.Items.Components.Connection
---@field private signalOutConnection CS.Barotrauma.Items.Components.Connection
---@field private ChannelMemorySize integer
---@field private MaxChannel integer
---@field private MinChannel integer
---@field private list CS.Barotrauma.Items.Components.WifiComponent[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.WifiComponent
CS.Barotrauma.Items.Components.WifiComponent = {}

---@param sender CS.Barotrauma.Items.Components.WifiComponent
---@return boolean
function CS.Barotrauma.Items.Components.WifiComponent.CanReceive(sender) end

---@param ignoreJamming? boolean
---@return boolean
---@overload fun(sender: CS.Barotrauma.Items.Components.WifiComponent): boolean
function CS.Barotrauma.Items.Components.WifiComponent.CanTransmit(ignoreJamming) end

---@param index integer
---@return integer
function CS.Barotrauma.Items.Components.WifiComponent.GetChannelMemory(index) end

--- Returns the wifi components that can receive signals from this one
---@return fun(): CS.Barotrauma.Items.Components.WifiComponent
function CS.Barotrauma.Items.Components.WifiComponent.GetReceiversInRange() end

--- Returns the wifi components that can transmit signals to this one
---@return fun(): CS.Barotrauma.Items.Components.WifiComponent
function CS.Barotrauma.Items.Components.WifiComponent.GetTransmittersInRange() end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.WifiComponent.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.WifiComponent.OnItemLoaded() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.WifiComponent.OnLoadCharacterInventory(character) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.WifiComponent.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.WifiComponent.RemoveComponentSpecific() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.WifiComponent.Save(parentElement) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.WifiComponent.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.WifiComponent.ServerEventWrite(msg, c, extraData) end

---@param index integer
---@param value integer
function CS.Barotrauma.Items.Components.WifiComponent.SetChannelMemory(index, value) end

---@protected
---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Items.Components.WifiComponent.SharedEventRead(msg) end

---@protected
---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Items.Components.WifiComponent.SharedEventWrite(msg) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param sentFromChat boolean
function CS.Barotrauma.Items.Components.WifiComponent.TransmitSignal(signal, sentFromChat) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.WifiComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.Wire: CS.Barotrauma.Items.Components.ItemComponent
---@field Connections CS.Barotrauma.Items.Components.Connection[]
---@field DropOnConnect boolean
---@field HiddenInGame boolean
---@field Length number
---@field Locked boolean
---@field MaxLength number
--- The maximum extents of the wire nodes, relative to the submarine the wire is in.
---@field MaxNodePosition CS.Microsoft.Xna.Framework.Vector2
--- The minimum extents of the wire nodes, relative to the submarine the wire is in.
---@field MinNodePosition CS.Microsoft.Xna.Framework.Vector2
---@field NoAutoLock boolean
---@field UseSpriteDepth boolean
---@field Width number
---@field Hidden boolean
---@field private canPlaceNode boolean
---@field private connections CS.Barotrauma.Items.Components.Connection[]
---@field private currLength number
---@field private editNodeDelay number
---@field private locked boolean
---@field private newNodePos CS.Microsoft.Xna.Framework.Vector2
---@field private nodes CS.Microsoft.Xna.Framework.Vector2[]
---@field private sections CS.Barotrauma.Items.Components.Wire.WireSection[]
---@field private shouldClearConnections boolean
---@field private MaxAttachDistance number
---@field private MaxNodeCount integer
---@field private MaxNodesPerNetworkEvent integer
---@field private MinNodeDistance number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Wire
CS.Barotrauma.Items.Components.Wire = {}

---@private
---@param newConnection CS.Barotrauma.Items.Components.Connection
---@param selectedIndex integer
function CS.Barotrauma.Items.Components.Wire.AddNode(newConnection, selectedIndex) end

---@private
function CS.Barotrauma.Items.Components.Wire.CalculateExtents() end

---@private
function CS.Barotrauma.Items.Components.Wire.CleanNodes() end

---@param user CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Wire.ClearConnections(user) end

--- Tries to add the given connection to this wire. Note that this only affects the wire - adding the wire to the connection is done in Wire)
---@param newConnection CS.Barotrauma.Items.Components.Connection
---@param connectionIndex integer
---@param addNode? boolean
---@param sendNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.Items.Components.Wire.Connect(newConnection, connectionIndex, addNode, sendNetworkEvent) end

function CS.Barotrauma.Items.Components.Wire.CreateNetworkEvent() end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Wire.Drop(dropper, setTransform) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Wire.Equip(character) end

---@param element CS.System.Xml.Linq.XElement
---@return fun(): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.ExtractNodes(element) end

function CS.Barotrauma.Items.Components.Wire.FixNodeEnds() end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Wire.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Wire.FlipY(relativeToSub) end

---@private
---@param user CS.Barotrauma.Character
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.GetAttachPosition(user) end

---@private
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param maxDist number
---@return integer
---@return number
function CS.Barotrauma.Items.Components.Wire.GetClosestNodeIndex(pos, maxDist) end

---@private
---@param mousePos CS.Microsoft.Xna.Framework.Vector2
---@param maxDist number
---@return integer
---@return number
function CS.Barotrauma.Items.Components.Wire.GetClosestSectionIndex(mousePos, maxDist) end

---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.Items.Components.Wire.GetNodes() end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.Wire.IsConnectedTo(item) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Wire.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param index integer
---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.MoveNode(index, amount) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.MoveNodes(amount) end

---@param connection CS.Barotrauma.Items.Components.Connection
---@return CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Wire.OtherConnection(connection) end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Wire.Pick(picker) end

---@protected
function CS.Barotrauma.Items.Components.Wire.RemoveComponentSpecific() end

---@param item CS.Barotrauma.Item
---@overload fun(connection: CS.Barotrauma.Items.Components.Connection)
function CS.Barotrauma.Items.Components.Wire.RemoveConnection(item) end

---@private
---@param position CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.RoundNode(position) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Wire.Save(parentElement) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Wire.SecondaryUse(deltaTime, character) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Wire.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Wire.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.Wire.SetConnectedDirty() end

---@param nodes fun(): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.SetNodes(nodes) end

---@protected
function CS.Barotrauma.Items.Components.Wire.ShallowRemoveComponentSpecific() end

--- Tries to add the given connection to this wire. Note that this only affects the wire - adding the wire to the connection is done in Wire)
---@param newConnection CS.Barotrauma.Items.Components.Connection
---@param addNode? boolean
---@param sendNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.Items.Components.Wire.TryConnect(newConnection, addNode, sendNetworkEvent) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Wire.Unequip(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Wire.Update(deltaTime, cam) end

function CS.Barotrauma.Items.Components.Wire.UpdateSections() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Wire.Use(deltaTime, character) end

---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return boolean
function CS.Barotrauma.Items.Components.Wire.ValidateEventData(data) end

---@class CS.Barotrauma.Items.Components.Wire.ServerEventData
---@field EventIndex integer
---@overload fun(eventIndex: integer): CS.Barotrauma.Items.Components.Wire.ServerEventData
CS.Barotrauma.Items.Components.Wire.ServerEventData = {}

---@class CS.Barotrauma.Items.Components.Wire.WireSection
---@field End CS.Microsoft.Xna.Framework.Vector2
---@field Start CS.Microsoft.Xna.Framework.Vector2
---@field Length number
---@field private angle number
---@field private ["end"] CS.Microsoft.Xna.Framework.Vector2
---@field private start CS.Microsoft.Xna.Framework.Vector2
---@overload fun(start: CS.Microsoft.Xna.Framework.Vector2, end: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Items.Components.Wire.WireSection
CS.Barotrauma.Items.Components.Wire.WireSection = {}

---@class CS.Barotrauma.Items.Components.XorComponent: CS.Barotrauma.Items.Components.BooleanOperatorComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.XorComponent
CS.Barotrauma.Items.Components.XorComponent = {}

---@protected
---@param numTrueInputs integer
---@return boolean
function CS.Barotrauma.Items.Components.XorComponent.GetOutput(numTrueInputs) end
