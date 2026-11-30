---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Items.Components

---@class CS.Barotrauma.Items.Components.OutpostTerminal: CS.Barotrauma.Items.Components.ItemComponent
---@field private selectionUI CS.Barotrauma.SubmarineSelection
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.OutpostTerminal
CS.Barotrauma.Items.Components.OutpostTerminal = {}

---@protected
function CS.Barotrauma.Items.Components.OutpostTerminal.RemoveComponentSpecific() end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.OutpostTerminal.Select(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.OutpostTerminal.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.OxygenDetector: CS.Barotrauma.Items.Components.ItemComponent
---@field OxygenSignal string
---@field private prevSentOxygenValue integer
---@field LowOxygenPercentage integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.OxygenDetector
CS.Barotrauma.Items.Components.OxygenDetector = {}

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenDetector.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.OxygenGenerator: CS.Barotrauma.Items.Components.Powered
---@field CurrFlow number
---@field GeneratedAmount number
--- Deteriorate when generating oxygen
---@field ShouldCauseDeterioration boolean
---@field private generatedAmount number
---@field private totalHullVolume number
---@field private ventList CS.System.ValueTuple<CS.Barotrauma.Items.Components.Vent, number>[]
---@field private ventUpdateTimer number
---@field private VentUpdateInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.OxygenGenerator
CS.Barotrauma.Items.Components.OxygenGenerator = {}

--- Power consumption of the Oxygen Generator. Only consume power when active and adjust consumption based on condition.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.OxygenGenerator.GetCurrentPowerConsumption(connection) end

---@param targetVent CS.Barotrauma.Items.Components.Vent
---@return number
function CS.Barotrauma.Items.Components.OxygenGenerator.GetVentOxygenFlow(targetVent) end

--- Finds all the linked vents and calculates how much oxygen should be distributed to each of them based on the hull volumes.
function CS.Barotrauma.Items.Components.OxygenGenerator.GetVents() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenGenerator.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenGenerator.UpdateBroken(deltaTime, cam) end

---@private
---@param deltaOxygen number
---@param deltaTime number
function CS.Barotrauma.Items.Components.OxygenGenerator.UpdateVents(deltaOxygen, deltaTime) end

---@class CS.Barotrauma.Items.Components.Pickable: CS.Barotrauma.Items.Components.ItemComponent
--- Which slots the item can be placed in when this component is used to pick it up. Each entry is one combination of slots, ie. several entries mean any one of them will do, while several flags within a single entry mean the item needs all of them at once (eg. "RightHand,LeftHand" = either hand, "bothhands" = both hands simultaneously). Read-only, because AllowedSlots caches these from all of that item's components. Use InvSlotType}) to change them during runtime.
---@field AllowedSlots fun(): CS.Barotrauma.InvSlotType
--- Which type of slot the item is allowed to go to by default if not defined in the XML.
---@field protected DefaultAllowedSlot CS.Barotrauma.InvSlotType
---@field IsAttached boolean
--- True while a timed pick is currently underway. Only possible when PickingTime > 0.
---@field protected IsPickInProgress boolean
---@field Picker CS.Barotrauma.Character
--- True once the pick timer has reached the item's PickingTime, or PickingTime is 0.
---@field PickingDone boolean
---@field private activePicker CS.Barotrauma.Character
---@field protected allowedSlots CS.Barotrauma.InvSlotType[]
---@field private pickTimer number
---@field protected picker CS.Barotrauma.Character
---@field private pickingCoroutine CS.Barotrauma.CoroutineHandle
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Pickable
CS.Barotrauma.Items.Components.Pickable = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Pickable.ClientEventRead(msg, sendingTime) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Pickable.Drop(dropper, setTransform) end

---@protected
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Pickable.DropConnectedWires(character) end

---@param picker CS.Barotrauma.Character
---@return boolean
---@overload fun(picker: CS.Barotrauma.Character, pickDroppedStack: boolean, playSound?: boolean): boolean
function CS.Barotrauma.Items.Components.Pickable.OnPicked(picker) end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Pickable.Pick(picker) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Pickable.ServerEventWrite(msg, c, extraData) end

---@param slots fun(): CS.Barotrauma.InvSlotType
function CS.Barotrauma.Items.Components.Pickable.SetAllowedSlots(slots) end

---@protected
---@param picker CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Pickable.StopPicking(picker) end

---@private
---@param picker CS.Barotrauma.Character
---@param requiredTime number
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Items.Components.Pickable.WaitForPick(picker, requiredTime) end

---@enum CS.Barotrauma.Items.Components.PickerAction
CS.Barotrauma.Items.Components.PickerAction = {
    UprootOrPlant = 0,
    EmptyPlanter = 1,
}

---@enum CS.Barotrauma.Items.Components.PlantItemType
CS.Barotrauma.Items.Components.PlantItemType = {
    Seed = 0,
    Fertilizer = 1,
}

---@class CS.Barotrauma.Items.Components.PlantSlot
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field Size integer
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.PlantSlot
---@overload fun(offset: CS.Microsoft.Xna.Framework.Vector2, size: integer): CS.Barotrauma.Items.Components.PlantSlot
CS.Barotrauma.Items.Components.PlantSlot = {}

---@class CS.Barotrauma.Items.Components.Planter: CS.Barotrauma.Items.Components.Pickable
---@field CurrentWater number
--- Workaround to the Planter component being Pickable despite all of the vanilla planter items also having a Holdable component. That means that even if we'd make the Holdable only go to the hand slots, it would still go to the "Any" slots too because of this Planter component that would by default allow the item go to "Any". We could also make Planter not be a subclass of Pickable, but it could cause backwards compatibility issues, and the "picking" action is used for uprooting.
---@field protected DefaultAllowedSlot CS.Barotrauma.InvSlotType
---@field DontTransferInventoryBetweenSubs boolean
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field Fertilizer number
---@field FertilizerCapacity number
---@field HasBeenPlaced boolean
--- Whether the planter has sufficient input voltage to operate (wire output, interfacing with planter goggles, indicator light). For backwards compatibility, falls back to true if the planter has no "Powered" component.
---@field HasPower boolean
---@field MaxWater number
--- Current fertilizer level as a normalized value (0-1).
---@field NormalizedFertilizerLevel number
--- Current water level as a normalized value (0-1).
---@field NormalizedWaterLevel number
--- Amount of plant light available for this planter's growables. Uses raycast-based line-of-sight checks from average growable position to sources of plant light. Clamped to get a 0-100% value for simplicity, though actually the light amounts are absolute and arbitrary.
---@field PlantLightAmount number
---@field private PlantLightRecalculationInterval number
---@field Salinity number
---@field SaltAbsorptionRate number
---@field ShowTargetWaterLevel boolean
---@field TargetWaterLevel number
---@field WaterAboveTarget boolean
---@field WateringWhenFlooded number
---@field GrowableSeeds CS.Barotrauma.Items.Components.Growable[]
---@field PlantSlots table<integer, CS.Barotrauma.Items.Components.PlantSlot>
---@field private SuitableSeeds CS.Barotrauma.RelatedItem[]
---@field private buttonsContainer CS.Barotrauma.GUILayoutGroup
---@field private cachedPlantLightAmount number
---@field private container CS.Barotrauma.Items.Components.ItemContainer
---@field private currentHealthIndex integer
---@field private dragDroppedItem CS.Barotrauma.Item
---@field private emptyButton CS.Barotrauma.GUIButton
---@field private emptyingForbiddenIcon CS.Barotrauma.GUIImage
---@field private fertilizer number
---@field private fertilizerMeter CS.Barotrauma.GUIProgressBar
---@field private fertilizerPercentSignal string
--- Cached average midpoint of all vines across all growables in this planter, as a local offset from the planter's position. Updated when vines are added.
---@field private growablesAverageMidpoint CS.Microsoft.Xna.Framework.Vector2
---@field private growthTickTimer number
---@field private hasConnectionPanel boolean
---@field private healthEvaluationDuration number
---@field private healthEvaluationTimer number
---@field private healthPercentSignal string
---@field private healthStatusBlock CS.Barotrauma.GUITextBlock
---@field private isEvaluatingHealth boolean
---@field private lastKnownHull CS.Barotrauma.Hull
---@field private lightSignal string
---@field private lightStatusBlock CS.Barotrauma.GUITextBlock
---@field private pendingAction CS.Barotrauma.Items.Components.PickerAction
---@field private plantLightRecalculationTimer number
---@field private plantNameBlock CS.Barotrauma.GUITextBlock
---@field private powerStatusBlock CS.Barotrauma.GUITextBlock
---@field private poweredComponent CS.Barotrauma.Items.Components.Powered
---@field private prevSentFertilizerPercent integer
---@field private prevSentHealthPercent integer
---@field private prevSentLight integer
---@field private prevSentSalinityFixed integer
---@field private prevSentWaterPercent integer
---@field private salinity number
---@field private salinitySignal string
---@field private saltMeter CS.Barotrauma.GUIProgressBar
---@field private seedIconSlot CS.Barotrauma.GUICustomComponent
---@field private targetWaterLevel number
---@field private targetWaterSlider CS.Barotrauma.GUIScrollBar
---@field private targetWaterValueLabel CS.Barotrauma.GUITextBlock
---@field private uprootButton CS.Barotrauma.GUIButton
---@field private uprootingForbiddenIcon CS.Barotrauma.GUIImage
---@field private water number
---@field private waterMeter CS.Barotrauma.GUIProgressBar
---@field private waterPercentSignal string
---@field DebugGrowthMultiplier number | nil
---@field GrowthTickDelay number
---@field private MsgEmptying string
---@field private MsgInspectPlant string
---@field private MsgPlanterTooSmall string
---@field private MsgPlanting string
---@field private MsgUprooting string
---@field private NullItem CS.Barotrauma.Items.Components.SuitablePlantItem
---@field NullSlot CS.Barotrauma.Items.Components.PlantSlot
---@field private PlantHealthKeys string[]
---@field private PlantPhaseKeys string[]
---@field SeawaterSalinity number
---@field private SectionSpacingHeight number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Planter
CS.Barotrauma.Items.Components.Planter = {}

---@param fertilizerAmount number
---@param user CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.Items.Components.Planter.AddFertilizer(fertilizerAmount, user, deltaTime) end

---@param waterAmount number
---@param user CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.Items.Components.Planter.AddWater(waterAmount, user, deltaTime) end

--- Calculates the total plant light reaching this planter using LoS raycast checks.
---@private
---@return number
function CS.Barotrauma.Items.Components.Planter.CalculatePlantLight() end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Planter.CalculateSize() end

---@param potentialGrowable CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.CanPlantItem(potentialGrowable, user) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Planter.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Planter.ClientEventWrite(msg, extraData) end

---@protected
function CS.Barotrauma.Items.Components.Planter.CreateGUI() end

---@private
---@param parent CS.Barotrauma.GUILayoutGroup
---@param labelText string
---@return CS.Barotrauma.GUIProgressBar
function CS.Barotrauma.Items.Components.Planter.CreateMeter(parent, labelText) end

---@private
---@param parent CS.Barotrauma.GUILayoutGroup
---@param relativeHeight number
function CS.Barotrauma.Items.Components.Planter.CreateSpacing(parent, relativeHeight) end

---@private
---@param parent CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.Items.Components.Planter.CreateWaterRegulationControls(parent) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Planter.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param component CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.Planter.DrawSeedIconSlot(spriteBatch, component) end

--- Empties the planter by removing all growables (destroying them, not harvesting) and resetting water, fertilizer, and salinity to the prefab values.
---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.EmptyPlanter(character) end

---@private
---@param growable CS.Barotrauma.Items.Components.Growable
---@return integer
function CS.Barotrauma.Items.Components.Planter.GetCurrentPlantHealthIndex(growable) end

---@private
---@param growable CS.Barotrauma.Items.Components.Growable
---@return integer
function CS.Barotrauma.Items.Components.Planter.GetCurrentPlantPhaseIndex(growable) end

---@param growable CS.Barotrauma.Items.Components.Growable
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Items.Components.Planter.GetFertilizerMeterColor(growable) end

---@private
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Items.Components.Planter.GetSeedIconSlotRect() end

---@private
---@param character CS.Barotrauma.Character
---@param overridingItem CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.SuitablePlantItem
function CS.Barotrauma.Items.Components.Planter.GetSuitableItem(character, overridingItem) end

---@param growable CS.Barotrauma.Items.Components.Growable
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Items.Components.Planter.GetWaterMeterColor(growable) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Planter.HasAnyFinishedGrowing() end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Planter.HasAnythingToEmpty() end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Planter.HasGrowables() end

---@param character CS.Barotrauma.Character
---@param addMessage boolean
---@param msg CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.Items.Components.Planter.HasRequiredItems(character, addMessage, msg) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Planter.InitProjSpecific(element) end

---@return boolean
function CS.Barotrauma.Items.Components.Planter.IsMouseOnSeedIconSlot() end

function CS.Barotrauma.Items.Components.Planter.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Planter.OnMapLoaded() end

--- OnPicked (the picking action) is implemented as either uprooting the plant or planting a seed, depending on whether the character has a seed in hand.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.OnPicked(character) end

---@param planter CS.Barotrauma.Items.Components.Planter
function CS.Barotrauma.Items.Components.Planter.OpenPlanterEditor(planter) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.Pick(character) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Planter.ReceiveSignal(signal, connection) end

---@private
function CS.Barotrauma.Items.Components.Planter.SendSettingsUpdate() end

---@private
---@param visible boolean
function CS.Barotrauma.Items.Components.Planter.SetPlantSpecificUIVisible(visible) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.StartEmptying(character) end

---@private
---@param character CS.Barotrauma.Character
---@param knownSuitableSeed CS.Barotrauma.Items.Components.SuitablePlantItem | nil
---@return boolean
function CS.Barotrauma.Items.Components.Planter.StartUprootingOrPlanting(character, knownSuitableSeed) end

--- Attempts to plant a seed dragged and dropped into the planter. Validates that the seed matches the planter's conditions, so we can show correct feedback in the UI.
---@param potentialGrowable CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.TryPlantItem(potentialGrowable, user) end

--- Attempts to remove a plant from the planter.
---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.TryUpRoot(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Planter.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Planter.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@private
---@param growable CS.Barotrauma.Items.Components.Growable
---@param deltaTime number
function CS.Barotrauma.Items.Components.Planter.UpdatePlantHealthEvaluation(growable, deltaTime) end

--- Recalculates the average midpoint of all vines across all growables, to get the approximate midpoint of what's actually growing in the planter.
function CS.Barotrauma.Items.Components.Planter.UpdatePlantMidpoint() end

---@private
---@param user CS.Barotrauma.Character
---@param progress number
---@param emptyColor CS.Microsoft.Xna.Framework.Color
---@param fullColor CS.Microsoft.Xna.Framework.Color
---@param textTag string
function CS.Barotrauma.Items.Components.Planter.UpdateProgressBars(user, progress, emptyColor, fullColor, textTag) end

---@class CS.Barotrauma.Items.Components.Planter.EventData
---@field PlantedSeed CS.Barotrauma.Item
---@field SyncEvent CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent
---@overload fun(SyncEvent: CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent, PlantedSeed: CS.Barotrauma.Item): CS.Barotrauma.Items.Components.Planter.EventData
CS.Barotrauma.Items.Components.Planter.EventData = {}

---@enum CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent
CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent = {
    Uproot = 0,
    Plant = 1,
    Settings = 2,
    Empty = 3,
}

---@class CS.Barotrauma.Items.Components.PowerContainer: CS.Barotrauma.Items.Components.Powered
---@field Capacity number
---@field Charge number
---@field ChargePercentage number
---@field CurrPowerOutput number
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field Efficiency number
---@field ExponentialRechargeSpeed boolean
---@field FlipIndicator boolean
---@field HasBeenTuned boolean
---@field IndicatorPosition CS.Microsoft.Xna.Framework.Vector2
---@field IndicatorSize CS.Microsoft.Xna.Framework.Vector2
---@field IsHorizontal boolean
---@field MaxOutPut number
---@field MaxRechargeSpeed number
---@field OutputDisabled boolean
---@field protected Priority CS.Barotrauma.Items.Components.PowerPriority
---@field RechargeRatio number
---@field RechargeSpeed number
---@field RechargeWarningIndicatorHigh number
---@field RechargeWarningIndicatorLow number
--- Batteries deteriorate when charging/discharging
---@field ShouldCauseDeterioration boolean
---@field private adjustedCapacity number
---@field private capacity number
---@field private charge number
---@field private chargeIndicator CS.Barotrauma.GUIProgressBar
---@field private currPowerOutput number
---@field private efficiency number
---@field private flipIndicator boolean
---@field protected indicatorPosition CS.Microsoft.Xna.Framework.Vector2
---@field protected indicatorSize CS.Microsoft.Xna.Framework.Vector2
---@field protected isHorizontal boolean
---@field private isRunning boolean
---@field private lastSentCharge number
---@field private maxRechargeSpeed number
---@field private prevCharge number
---@field private rechargeSpeed number
---@field private rechargeSpeedSlider CS.Barotrauma.GUIScrollBar
---@field aiRechargeTargetRatio number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.PowerContainer
CS.Barotrauma.Items.Components.PowerContainer = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.PowerContainer.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerContainer.ClientEventWrite(msg, extraData) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.PowerContainer.CrewAIOperate(deltaTime, character, objective) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.PowerContainer.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@return number
function CS.Barotrauma.Items.Components.PowerContainer.GetCapacity() end

--- Finalized power out from the container for the connection, provided the given grid information Output power based on the maxpower all batteries can output. So all batteries can equally share powerout based on their output capabilities.
---@param connection CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.PowerContainer.GetConnectionPowerOut(connection, power, minMaxPower, load) end

--- Returns the power consumption if checking the powerIn connection, or a negative value if the output can provide power when checking powerOut. Power consumption is proportional to set recharge speed and if there is less than max charge.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.PowerContainer.GetCurrentPowerConsumption(connection) end

--- When the corresponding grid connection is resolved, adjust the container's charge.
---@param conn CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerContainer.GridResolved(conn) end

---@private
function CS.Barotrauma.Items.Components.PowerContainer.InitProjSpecific() end

--- Minimum and maximum output for the queried connection. Powerin min max equals CurrPowerConsumption as its abnormal for there to be power out. PowerOut min power out is zero and max is the maxout unless below 10% charge where the output is scaled relative to the 10% charge.
---@param connection CS.Barotrauma.Items.Components.Connection
---@param load? number
---@return CS.Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.PowerContainer.MinMaxPowerOut(connection, load) end

function CS.Barotrauma.Items.Components.PowerContainer.OnItemLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.PowerContainer.Pick(picker) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerContainer.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerContainer.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerContainer.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.PowerDistributor: CS.Barotrauma.Items.Components.PowerTransfer
---@field protected Priority CS.Barotrauma.Items.Components.PowerPriority
---@field private cachedGroupData CS.System.Xml.Linq.XElement[]
---@field private groupList CS.Barotrauma.GUIListBox
---@field private noConnectionsText CS.Barotrauma.GUITextBlock
---@field private powerGroups CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup[]
---@field private MaxNameLength integer
---@field private SupplyRatioStep number
---@field private SupplyRatioSteps integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.PowerDistributor
CS.Barotrauma.Items.Components.PowerDistributor = {}

---@private
---@param group CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@return number
function CS.Barotrauma.Items.Components.PowerDistributor.CalculatePowerOut(group) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.PowerDistributor.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerDistributor.ClientEventWrite(msg, extraData) end

---@param original CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.PowerDistributor.Clone(original) end

---@protected
function CS.Barotrauma.Items.Components.PowerDistributor.CreateGUI() end

---@param connection CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.PowerDistributor.GetConnectionPowerOut(connection, power, minMaxPower, load) end

---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.PowerDistributor.GetCurrentPowerConsumption(connection) end

---@private
---@param conn CS.Barotrauma.Items.Components.Connection
---@return boolean
function CS.Barotrauma.Items.Components.PowerDistributor.IsShortCircuited(conn) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.PowerDistributor.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.PowerDistributor.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerDistributor.ReceiveSignal(signal, connection) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.PowerDistributor.Save(parentElement) end

---@protected
function CS.Barotrauma.Items.Components.PowerDistributor.SendSignals() end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@return nil
---@return CS.Barotrauma.Items.Components.PowerDistributor.EventType
---@return CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@return string
---@return number
function CS.Barotrauma.Items.Components.PowerDistributor.SharedEventRead(msg) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerDistributor.SharedEventWrite(msg, extraData) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerDistributor.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.PowerDistributor.EventData
---@field EventType CS.Barotrauma.Items.Components.PowerDistributor.EventType
---@field PowerGroup CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@overload fun(PowerGroup: CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup, EventType: CS.Barotrauma.Items.Components.PowerDistributor.EventType): CS.Barotrauma.Items.Components.PowerDistributor.EventData
CS.Barotrauma.Items.Components.PowerDistributor.EventData = {}

---@enum CS.Barotrauma.Items.Components.PowerDistributor.EventType
CS.Barotrauma.Items.Components.PowerDistributor.EventType = {
    NameChange = 0,
    RatioChange = 1,
}

---@class CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@field DisplayName CS.Barotrauma.LocalizedString
---@field DisplayRatio number
---@field IsVisible boolean
---@field ModifiedLoad number
---@field Name string
---@field SupplyRatio number
---@field Load number
---@field PowerOut CS.Barotrauma.Items.Components.Connection
---@field RatioInput CS.Barotrauma.Items.Components.Connection
---@field RatioOutput CS.Barotrauma.Items.Components.Connection
---@field private distributor CS.Barotrauma.Items.Components.PowerDistributor
---@field private divider CS.Barotrauma.GUIFrame
---@field private frame CS.Barotrauma.GUIFrame
---@field private groupContent CS.Barotrauma.GUIFrame
---@field private loadDisplayNameLabel CS.Barotrauma.GUITextBlock
---@field private name string
---@field private nameBox CS.Barotrauma.GUITextBox
---@field private nameGroup CS.Barotrauma.GUILayoutGroup
---@field private powerUnitLabels CS.Barotrauma.GUITextBlock[]
---@field private ratioSlider CS.Barotrauma.GUIScrollBar
---@field private supplyRatio number
---@overload fun(distributor: CS.Barotrauma.Items.Components.PowerDistributor, power: CS.Barotrauma.Items.Components.Connection, element: CS.System.Xml.Linq.XElement, ratioInput: CS.Barotrauma.Items.Components.Connection, ratioOutput: CS.Barotrauma.Items.Components.Connection): CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup = {}

function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.CreateGUI() end

---@param signal CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.ReceiveRatioSignal(signal) end

function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.SendRatioSignal() end

function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.UpdateGUI() end

---@private
function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.UpdateNameBox() end

---@private
function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.UpdateSlider() end

--- Order in which power sources will provide to a grid, lower number is higher priority
---@enum CS.Barotrauma.Items.Components.PowerPriority
CS.Barotrauma.Items.Components.PowerPriority = {
    Default = 0,
    Reactor = 1,
    Relay = 3,
    Battery = 5,
}

---@class CS.Barotrauma.Items.Components.PowerRange
---@field Max number
---@field Min number
--- Used by reactors to communicate their maximum output to each other so they can divide the grid load between each other in a sensible way
---@field ReactorMaxOutput number
---@field Zero CS.Barotrauma.Items.Components.PowerRange
---@operator add(CS.Barotrauma.Items.Components.PowerRange): CS.Barotrauma.Items.Components.PowerRange
---@operator sub(CS.Barotrauma.Items.Components.PowerRange): CS.Barotrauma.Items.Components.PowerRange
---@overload fun(min: number, max: number): CS.Barotrauma.Items.Components.PowerRange
---@overload fun(min: number, max: number, reactorMaxOutput: number): CS.Barotrauma.Items.Components.PowerRange
CS.Barotrauma.Items.Components.PowerRange = {}

---@class CS.Barotrauma.Items.Components.PowerSourceGroup
---@field Connections CS.Barotrauma.Items.Components.Connection[]
---@field MinMaxPower CS.Barotrauma.Items.Components.PowerRange
---@overload fun(): CS.Barotrauma.Items.Components.PowerSourceGroup
CS.Barotrauma.Items.Components.PowerSourceGroup = {}

---@class CS.Barotrauma.Items.Components.PowerTransfer: CS.Barotrauma.Items.Components.Powered
---@field CanBeOverloaded boolean
---@field CanTransfer boolean
--- Additional load coming from somewhere else than the devices connected to the junction box (e.g. ballast flora or piezo crystals). Goes back to zero automatically if you stop setting the value.
---@field ExtraLoad number
---@field FireProbability number
---@field IsActive boolean
---@field Overload boolean
---@field OverloadVoltage number
---@field PowerConnections CS.Barotrauma.Items.Components.Connection[]
---@field PowerLoad number
---@field RecreateGUIOnResolutionChange boolean
---@field ShouldCauseDeterioration boolean
---@field ZapSoundTag string
---@field private canTransfer boolean
---@field private connectedRecipients table<CS.Barotrauma.Items.Components.Connection, fun(): CS.Barotrauma.Items.Components.Connection>
---@field private connectionDirty table<CS.Barotrauma.Items.Components.Connection, boolean>
---@field private extraLoad number
---@field private extraLoadSetTime number
---@field protected guiContent CS.Barotrauma.GUIComponent
---@field private highVoltageIndicator CS.Barotrauma.GUITickBox
---@field protected isBroken boolean
---@field protected loadDisplay CS.Barotrauma.GUITextBlock
---@field private loadLabel CS.Barotrauma.GUITextBlock
---@field private loadSignal string
---@field private lowVoltageIndicator CS.Barotrauma.GUITickBox
---@field private overloadCooldownTimer number
---@field protected powerDisplay CS.Barotrauma.GUITextBlock
---@field private powerIndicator CS.Barotrauma.GUITickBox
---@field private powerLabel CS.Barotrauma.GUITextBlock
---@field protected powerLoad number
---@field private powerSignal string
---@field protected prevLanguage CS.Barotrauma.LanguageIdentifier
---@field private prevSentLoadValue integer
---@field private prevSentPowerValue integer
---@field private signalConnections fun(): CS.Barotrauma.Items.Components.Connection
---@field private OverloadCooldown number
---@field private recipientsToRefresh fun(): CS.Barotrauma.Items.Components.PowerTransfer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.PowerTransfer
CS.Barotrauma.Items.Components.PowerTransfer = {}

---@protected
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.PowerTransfer.CreateDefaultPowerUI(parent) end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.CreateGUI() end

---@private
---@param c CS.Barotrauma.Items.Components.Connection
---@param connected fun(): CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerTransfer.GetConnected(c, connected) end

---@param conn CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.PowerTransfer.GetConnectionPowerOut(conn, power, minMaxPower, load) end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.PowerTransfer.InitProjectSpecific(element) end

function CS.Barotrauma.Items.Components.PowerTransfer.OnItemLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.PowerTransfer.Pick(picker) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerTransfer.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.RefreshConnections() end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.RemoveComponentSpecific() end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.SendSignals() end

function CS.Barotrauma.Items.Components.PowerTransfer.SetAllConnectionsDirty() end

---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerTransfer.SetConnectionDirty(connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerTransfer.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateBroken(deltaTime, cam) end

---@protected
---@param deltaTime number
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateExtraLoad(deltaTime) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@protected
---@param deltaTime number
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateOvervoltage(deltaTime) end

---@class CS.Barotrauma.Items.Components.Powered: CS.Barotrauma.Items.Components.ItemComponent
---@field CurrPowerConsumption number
---@field HasPower boolean
---@field IsActive boolean
---@field MinVoltage number
---@field PowerConsumption number
---@field PoweredByTinkering boolean
---@field PoweredList fun(): CS.Barotrauma.Items.Components.Powered
---@field protected Priority CS.Barotrauma.Items.Components.PowerPriority
--- Essentially Voltage / MinVoltage (= how much of the minimum required voltage has been satisfied), clamped between 0 and 1. Can be used by status effects or sounds to check if the item has enough power to run
---@field RelativeVoltage number
--- Deteriorate when powered. Specific types of Powered components can override this as needed.
---@field ShouldCauseDeterioration boolean
---@field Voltage number
---@field VulnerableToEMP boolean
---@field protected powerInIsPowerOut boolean
--- Throws an error if there is more than one power out connection. Use powerOuts if a component should handle multiple outputs.
---@field protected powerOut CS.Barotrauma.Items.Components.Connection
--- The amount of power currently consumed by the item. Negative values mean that the item is providing power to connected items
---@field protected currPowerConsumption number
--- The minimum voltage required for the item to work
---@field private minVoltage number
--- The maximum amount of power the item can draw from connected items
---@field protected powerConsumption number
---@field protected powerIn CS.Barotrauma.Items.Components.Connection
---@field private powerOnSound CS.Barotrauma.RoundSound
---@field private powerOnSoundPlayed boolean
---@field protected powerOuts CS.Barotrauma.Items.Components.Connection[]
--- Current voltage of the item (load / power)
---@field private voltage number
---@field ChangedConnections fun(): CS.Barotrauma.Items.Components.Connection
---@field Grids table<integer, CS.Barotrauma.Items.Components.GridInfo>
--- Maximum voltage factor when the device is being overvolted. I.e. how many times more effectively the device can function when it's being overvolted
---@field protected MaxOverVoltageFactor number
---@field protected UpdateInterval number
--- List of all powered ItemComponents
---@field private poweredList CS.Barotrauma.Items.Components.Powered[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Powered
CS.Barotrauma.Items.Components.Powered = {}

--- Returns the amount of power that can be supplied by batteries directly connected to the item
---@protected
---@return number
function CS.Barotrauma.Items.Components.Powered.GetAvailableInstantaneousBatteryPower() end

--- Finalize how much power the device will be outputting to the connection
---@param conn CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.Powered.GetConnectionPowerOut(conn, power, minMaxPower, load) end

--- Current power consumption of the device (or amount of generated power if negative)
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Powered.GetCurrentPowerConsumption(connection) end

---@protected
---@return fun(): CS.Barotrauma.Items.Components.PowerContainer
function CS.Barotrauma.Items.Components.Powered.GetDirectlyConnectedBatteries() end

--- Can be overridden to perform updates for the device after the connected grid has resolved its power calculations, i.e. storing voltage for later updates
---@param conn CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Powered.GridResolved(conn) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Powered.InitProjectSpecific(element) end

--- Minimum and maximum power the connection can provide
---@param conn CS.Barotrauma.Items.Components.Connection
---@param load? number
---@return CS.Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.Powered.MinMaxPowerOut(conn, load) end

function CS.Barotrauma.Items.Components.Powered.OnItemLoaded() end

---@private
---@param conn CS.Barotrauma.Items.Components.Connection
---@return CS.Barotrauma.Items.Components.GridInfo
---@overload fun(conn: CS.Barotrauma.Items.Components.Connection, gridID: integer): CS.Barotrauma.Items.Components.GridInfo
function CS.Barotrauma.Items.Components.Powered.PropagateGrid(conn) end

---@protected
function CS.Barotrauma.Items.Components.Powered.RemoveComponentSpecific() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Powered.Update(deltaTime, cam) end

--- Allocate electrical devices into their grids based on connections
---@param useCache? boolean
function CS.Barotrauma.Items.Components.Powered.UpdateGrids(useCache) end

---@protected
---@param deltaTime number
function CS.Barotrauma.Items.Components.Powered.UpdateOnActiveEffects(deltaTime) end

--- Update the power calculations of all devices and grids Updates grids in the order of ConnCurrConsumption - Get load of device/ flag it as an outputting connection -- If outputting power -- MinMaxPower - Minimum and Maximum power output of the connection for devices to coordinate ConnPowerOut - Final power output based on the sum of the MinMaxPower -- Finally -- GridResolved - Indicate that a connection's grid has been finished being calculated Power outputting devices are calculated in stages based on their priority Reactors will output first, followed by relays then batteries.
---@param deltaTime number
function CS.Barotrauma.Items.Components.Powered.UpdatePower(deltaTime) end

---@param conn1 CS.Barotrauma.Items.Components.Connection
---@param conn2 CS.Barotrauma.Items.Components.Connection
---@return boolean
function CS.Barotrauma.Items.Components.Powered.ValidPowerConnection(conn1, conn2) end

---@class CS.Barotrauma.Items.Components.ProducedItem
---@field FertilizerConsumedPerFruiting number
---@field Probability number
---@field ProbabilityAtMaxCondition number
---@field ProbabilityAtMinCondition number
---@field Prefab CS.Barotrauma.ItemPrefab
---@field Producer CS.Barotrauma.Item
---@field StatusEffects CS.Barotrauma.StatusEffect[]
---@overload fun(producer: CS.Barotrauma.Item, prefab: CS.Barotrauma.ItemPrefab): CS.Barotrauma.Items.Components.ProducedItem
---@overload fun(producer: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ProducedItem
CS.Barotrauma.Items.Components.ProducedItem = {}

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ProducedItem.LoadSubElements(element) end

---@class CS.Barotrauma.Items.Components.Projectile: CS.Barotrauma.Items.Components.ItemComponent
---@field Attack CS.Barotrauma.Attack
---@field Attacker CS.Barotrauma.Character
---@field DamageDoors boolean
---@field DamageUser boolean
---@field DeactivationTime number
--- The time remaining for the projectile to become inactive (see DeactivationTime)
---@field DeactivationTimer number
---@field DoesStick boolean
---@field FriendlyFire boolean
---@field GoThroughLightTargets boolean
---@field HitScanCount integer
---@field HitScanMaxRange number
---@field Hits fun(): CS.FarseerPhysics.Dynamics.Body
---@field Hitscan boolean
---@field IgnoreProjectilesOfSameTypeWhileActive boolean
---@field IgnoreProjectilesWhileActive boolean
---@field ImpulseSpread number
---@field IsStuckToTarget boolean
---@field JointBreakPoint number
---@field LaunchImpulse number
---@field LaunchRotation number
---@field LaunchRotationRadians number
---@field LightTargetMassThreshold number
---@field MaxCharactersToHit integer
---@field MaxJointTranslation number
---@field MaxStructuresToHit integer
---@field MaxTargetsToHit integer
---@field Prismatic boolean
--- Is the projectile currently active, i.e. will the projectile do damage when it hits something. Can be used by status effects.
---@field ProjectileActive boolean
---@field RemoveOnHit boolean
---@field Spread number
---@field SpreadCounter integer
---@field StaticSpread boolean
---@field StickDuration number
---@field StickTarget CS.FarseerPhysics.Dynamics.Body
---@field StickToCharacters boolean
---@field StickToDeflective boolean
---@field StickToDoors boolean
---@field StickToItems boolean
---@field StickToLightTargets boolean
---@field StickToStructures boolean
---@field User CS.Barotrauma.Character
---@field IgnoredBodies CS.FarseerPhysics.Dynamics.Body[]
---@field LaunchSub CS.Barotrauma.Submarine
--- The item that launched this projectile (if any)
---@field Launcher CS.Barotrauma.Item
---@field private _user CS.Barotrauma.Character
---@field private currentHitScanIndex integer
---@field protected deactivationTimer number
---@field private hits fun(): CS.FarseerPhysics.Dynamics.Body
---@field private impactQueue fun(): CS.Barotrauma.Items.Components.Projectile.Impact
---@field private jointAxis CS.Microsoft.Xna.Framework.Vector2
---@field private lastTarget CS.FarseerPhysics.Dynamics.Fixture
---@field private launchPos CS.Microsoft.Xna.Framework.Vector2
---@field private maxJointTranslationInSimUnits number
---@field private originalCollisionCategories CS.FarseerPhysics.Dynamics.Category
---@field private originalCollisionTargets CS.FarseerPhysics.Dynamics.Category
---@field private particleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private projectileActive boolean
---@field private removePending boolean
---@field private spreadIndex integer
---@field private stickJoint CS.FarseerPhysics.Dynamics.Joints.Joint
---@field private stickTargetCharacter CS.Barotrauma.Character
---@field private stickTimer number
---@field private targets CS.Barotrauma.ISerializableEntity[]
--- Continuous collision detection is used while the projectile is moving faster than this.
---@field protected ContinuousCollisionThreshold number
---@field HitScanAbsoluteMaxRange number
---@field WaterDragCoefficient number
---@field private spreadPool number[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Projectile
CS.Barotrauma.Items.Components.Projectile = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Projectile.ClientEventRead(msg, sendingTime) end

---@private
function CS.Barotrauma.Items.Components.Projectile.DisableProjectileCollisions() end

---@private
---@param dir CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.DoHitscan(dir) end

---@protected
---@param impulse CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.DoLaunch(impulse) end

---@private
---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param submarine CS.Barotrauma.Submarine
---@return CS.Barotrauma.Items.Components.Projectile.HitscanResult[]
function CS.Barotrauma.Items.Components.Projectile.DoRayCast(rayStart, rayEnd, submarine) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Projectile.Drop(dropper, setTransform) end

---@private
function CS.Barotrauma.Items.Components.Projectile.EnableProjectileCollisions() end

--- Gets the final rotation of the projectile after being launched, taking LaunchRotationRadians and the orientation of the projectile's physics body into account.
---@private
---@param unmodifiedLaunchRotation number
---@return number
function CS.Barotrauma.Items.Components.Projectile.GetLaunchRotation(unmodifiedLaunchRotation) end

---@private
---@return number
function CS.Barotrauma.Items.Components.Projectile.GetLightTargetMassThreshold() end

---@return number
function CS.Barotrauma.Items.Components.Projectile.GetSpreadFromPool() end

---@private
---@param target CS.FarseerPhysics.Dynamics.Fixture
---@param collisionNormal CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.HandleProjectileCollision(target, collisionNormal, velocity) end

---@private
function CS.Barotrauma.Items.Components.Projectile.HideItem() end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Projectile.InitProjSpecific(element) end

---@param body CS.Barotrauma.PhysicsBody
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.IsAttachedTo(body) end

---@private
---@param user CS.Barotrauma.Character
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param damageMultiplier? number
---@param launchImpulseModifier? number
function CS.Barotrauma.Items.Components.Projectile.Launch(user, simPosition, rotation, damageMultiplier, launchImpulseModifier) end

---@private
---@param startLocation CS.Microsoft.Xna.Framework.Vector2
---@param endLocation CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.LaunchProjSpecific(startLocation, endLocation) end

---@private
---@param hits fun(): CS.FarseerPhysics.Dynamics.Body
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.MaxTargetsToHitReached(hits) end

function CS.Barotrauma.Items.Components.Projectile.OnItemLoaded() end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param target CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.OnProjectileCollision(f1, target, contact) end

---@protected
function CS.Barotrauma.Items.Components.Projectile.RemoveComponentSpecific() end

function CS.Barotrauma.Items.Components.Projectile.ResetSpreadCounter() end

---@param user CS.Barotrauma.Character
---@param weaponPos CS.Microsoft.Xna.Framework.Vector2
---@param spawnPos CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param ignoredBodies CS.FarseerPhysics.Dynamics.Body[]
---@param createNetworkEvent boolean
---@param damageMultiplier? number
---@param launchImpulseModifier? number
function CS.Barotrauma.Items.Components.Projectile.Shoot(user, weaponPos, spawnPos, rotation, ignoredBodies, createNetworkEvent, damageMultiplier, launchImpulseModifier) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreCharacterCollision(character) end

--- Is the target fixture a character collider we should ignore a collision with? Projectiles only hit character colliders when SimplePhysicsEnabled is on, otherwise they must hit the actual limbs.
---@private
---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreCharacterFixture(fixture) end

--- Should the collision with the target submarine be ignored (e.g. did the projectile collide with the wall behind the turret when being launched)
---@param target CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
---@overload fun(target: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact): boolean, CS.FarseerPhysics.Dynamics.Fixture
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreSubmarineCollision(target, contact) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.StickTargetRemoved() end

---@private
---@param targetBody CS.FarseerPhysics.Dynamics.Body
---@param axis CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.StickToTarget(targetBody, axis) end

function CS.Barotrauma.Items.Components.Projectile.Unstick() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Projectile.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param launchImpulseModifier? number
---@return boolean
---@overload fun(deltaTime: number, character: CS.Barotrauma.Character): boolean
function CS.Barotrauma.Items.Components.Projectile.Use(character, launchImpulseModifier) end

---@class CS.Barotrauma.Items.Components.Projectile.HitscanResult
---@field Fixture CS.FarseerPhysics.Dynamics.Fixture
---@field Fraction number
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@field Point CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@overload fun(fixture: CS.FarseerPhysics.Dynamics.Fixture, point: CS.Microsoft.Xna.Framework.Vector2, normal: CS.Microsoft.Xna.Framework.Vector2, fraction: number, sub: CS.Barotrauma.Submarine): CS.Barotrauma.Items.Components.Projectile.HitscanResult
CS.Barotrauma.Items.Components.Projectile.HitscanResult = {}

---@class CS.Barotrauma.Items.Components.Projectile.Impact
---@field Fixture CS.FarseerPhysics.Dynamics.Fixture
---@field LinearVelocity CS.Microsoft.Xna.Framework.Vector2
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@overload fun(fixture: CS.FarseerPhysics.Dynamics.Fixture, normal: CS.Microsoft.Xna.Framework.Vector2, velocity: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Items.Components.Projectile.Impact
CS.Barotrauma.Items.Components.Projectile.Impact = {}

---@enum CS.Barotrauma.Items.Components.Projectile.StickTargetType
CS.Barotrauma.Items.Components.Projectile.StickTargetType = {
    Structure = 0,
    Limb = 1,
    Character = 2,
    Item = 3,
    Submarine = 4,
    LevelWall = 5,
    Unknown = 6,
}

---@class CS.Barotrauma.Items.Components.Propulsion: CS.Barotrauma.Items.Components.ItemComponent
---@field ApplyToHands boolean
---@field FixedForce CS.Microsoft.Xna.Framework.Vector2
---@field Force number
---@field MaxVelocity number
---@field Particles string
---@field UsableIn CS.Barotrauma.Items.Components.Propulsion.UseEnvironment
---@field private particles string
---@field private useState number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Propulsion
CS.Barotrauma.Items.Components.Propulsion = {}

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Propulsion.Update(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Propulsion.Use(deltaTime, character) end

---@enum CS.Barotrauma.Items.Components.Propulsion.UseEnvironment
CS.Barotrauma.Items.Components.Propulsion.UseEnvironment = {
    Air = 0,
    Water = 1,
    Both = 2,
    None = 3,
}

---@class CS.Barotrauma.Items.Components.Pump: CS.Barotrauma.Items.Components.Powered
---@field CanCauseLethalPressure boolean
---@field CurrFlow number
---@field CurrentBrokenVolume number
---@field CurrentStress number
---@field Disabled boolean
---@field FlowPercentage number
---@field HasPower boolean
---@field Hijacked boolean
---@field IsAutoControlled boolean
---@field IsHullFull boolean
---@field IsOn boolean
---@field MaxFlow number
---@field PowerButton CS.Barotrauma.GUIButton
--- Pumps deteriorate when actively pumping.
---@field ShouldCauseDeterioration boolean
---@field UpdateWhenInactive boolean
---@field TargetLevel number | nil
---@field private autoControlIndicator CS.Barotrauma.GUITickBox
---@field private currFlow number
---@field private disabled boolean
---@field private flickerFrequency number
---@field private flickerTimer number
---@field private flowPercentage number
---@field private hijacked boolean
---@field private isActiveLockTimer number
---@field private linkedHulls CS.Barotrauma.Hull[]
---@field private maxFlow number
---@field private powerLight CS.Barotrauma.GUITickBox
---@field private pumpInEmitters CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Barotrauma.Particles.ParticleEmitter>[]
---@field private pumpOutEmitters CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Barotrauma.Particles.ParticleEmitter>[]
---@field private pumpSpeedLockTimer number
---@field private pumpSpeedSlider CS.Barotrauma.GUIScrollBar
---@field private TinkeringSpeedIncrease number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Pump
CS.Barotrauma.Items.Components.Pump = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Pump.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Pump.ClientEventWrite(msg, extraData) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.Pump.CrewAIOperate(deltaTime, character, objective) end

--- Power consumption of the Pump. Only consume power when active and adjust consumption based on condition.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Pump.GetCurrentPowerConsumption(connection) end

---@param identifier CS.Barotrauma.Identifier
---@param allowMultiplePerShip? boolean
function CS.Barotrauma.Items.Components.Pump.InfectBallast(identifier, allowMultiplePerShip) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Pump.InitProjSpecific(element) end

function CS.Barotrauma.Items.Components.Pump.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Pump.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.Pump.RemoveComponentSpecific() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Pump.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Pump.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Pump.UpdateProjSpecific(deltaTime) end

---@class CS.Barotrauma.Items.Components.Quality: CS.Barotrauma.Items.Components.ItemComponent
---@field QualityLevel integer
---@field private qualityLevel integer
---@field private statValues table<CS.Barotrauma.Items.Components.Quality.StatType, number>
---@field MaxQuality integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Quality
CS.Barotrauma.Items.Components.Quality = {}

---@param name CS.Barotrauma.LocalizedString
---@param description CS.Barotrauma.LocalizedString
---@return nil
---@return CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Quality.AddTooltipInfo(name, description) end

---@param submarine CS.Barotrauma.Submarine
---@param level CS.Barotrauma.Level
---@param randSync? CS.Barotrauma.Rand.RandSync
---@return integer
function CS.Barotrauma.Items.Components.Quality.GetSpawnedItemQuality(submarine, level, randSync) end

---@param statType CS.Barotrauma.Items.Components.Quality.StatType
---@return number
function CS.Barotrauma.Items.Components.Quality.GetValue(statType) end

---@enum CS.Barotrauma.Items.Components.Quality.StatType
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

---@class CS.Barotrauma.Items.Components.RangedWeapon: CS.Barotrauma.Items.Components.ItemComponent
---@field AIHoldAimTimer number
---@field BarrelPos string
---@field BarrelScreenPos CS.Microsoft.Xna.Framework.Vector2
---@field ChargeSoundWindupPitchSlide CS.Microsoft.Xna.Framework.Vector2
---@field CrossHairScale number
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
---@field private _chargeSoundWindupPitchSlide CS.Microsoft.Xna.Framework.Vector2
---@field private barrelPos CS.Microsoft.Xna.Framework.Vector2
---@field private chargeSound CS.Barotrauma.RoundSound
---@field private chargeSoundChannel CS.Barotrauma.Sounds.SoundChannel
--- The orientation of the item is briefly wrong after the character holding it flips and before the holding logic forces it to the correct position. We disable the crosshair briefly during that time to prevent it from momentarily jumping to an incorrect position.
---@field private crossHairPosDirtyTimer number
---@field protected crosshairPointerPos CS.Microsoft.Xna.Framework.Vector2
---@field protected crosshairPointerSprite CS.Barotrauma.Sprite
---@field protected crosshairPos CS.Microsoft.Xna.Framework.Vector2
---@field protected crosshairSprite CS.Barotrauma.Sprite
---@field protected currentCrossHairPointerScale number
---@field protected currentCrossHairScale number
---@field private ignoredBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private particleEmitterCharges CS.Barotrauma.Particles.ParticleEmitter[]
---@field private particleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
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

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.RangedWeapon.DrawHUD(spriteBatch, character) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.RangedWeapon.Equip(character) end

---@param triggerOnUseOnContainers? boolean
---@return CS.Barotrauma.Items.Components.Projectile
function CS.Barotrauma.Items.Components.RangedWeapon.FindProjectile(triggerOnUseOnContainers) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.RangedWeapon.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.RangedWeapon.FlipY(relativeToSub) end

---@private
---@param user CS.Barotrauma.Character
---@return number
function CS.Barotrauma.Items.Components.RangedWeapon.GetSpread(user) end

---@private
---@param rangedWeaponElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.RangedWeapon.InitProjSpecific(rangedWeaponElement) end

---@private
---@param projectile CS.Barotrauma.Items.Components.Projectile
---@return boolean
function CS.Barotrauma.Items.Components.RangedWeapon.IsSuitableProjectile(projectile) end

---@private
function CS.Barotrauma.Items.Components.RangedWeapon.LaunchProjSpecific() end

---@protected
function CS.Barotrauma.Items.Components.RangedWeapon.RemoveComponentSpecific() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.RangedWeapon.SecondaryUse(deltaTime, character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.RangedWeapon.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.RangedWeapon.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.RangedWeapon.UpdateProjSpecific(deltaTime) end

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
---@field AutoTempSwitch CS.Barotrauma.GUIButton
---@field CorrectTurbineOutput number
---@field CurrentlyControlledBySignals boolean
---@field ExplosionDamagesOtherSubs boolean
---@field FireDelay number
---@field FissionRate number
---@field FissionRateScrollBar CS.Barotrauma.GUIScrollBar
---@field IsInfographicVisible boolean
---@field MeltdownDelay number
---@field MeltedDownThisRound boolean
---@field protected OutputControlRate number
---@field protected OutputControlRateScrollBar CS.Barotrauma.GUIScrollBar
---@field PowerButton CS.Barotrauma.GUIButton
---@field protected PowerGenerationRate number
---@field protected PowerGenerationRateScrollBar CS.Barotrauma.GUIScrollBar
---@field RecreateGUIOnResolutionChange boolean
--- Reactors deteriorate when powered up (generating heat/power)
---@field ShouldCauseDeterioration boolean
---@field TargetFissionRate number
---@field protected TargetOutputControlRate number
---@field protected TargetPowerGenerationRate number
---@field TargetTurbineOutput number
---@field Temperature number
---@field TemperatureCritical boolean
---@field TriggerInfographic boolean
---@field TurbineOutput number
---@field TurbineOutputScrollBar CS.Barotrauma.GUIScrollBar
---@field private allowedFissionRate CS.Microsoft.Xna.Framework.Vector2
---@field private allowedTemperature CS.Microsoft.Xna.Framework.Vector2
---@field private allowedTurbineOutput CS.Microsoft.Xna.Framework.Vector2
---@field private autoTempLight CS.Barotrauma.GUITickBox
---@field private buttonArea CS.Barotrauma.GUILayoutGroup
---@field private criticalHeatWarning CS.Barotrauma.GUITickBox
---@field private criticalOutputWarning CS.Barotrauma.GUITickBox
---@field private fireDelay number
---@field private fireTimer number
---@field private fissionRate number
---@field private fissionRateMeter CS.Barotrauma.Sprite
---@field private graph CS.Barotrauma.GUICustomComponent
---@field private graphLine CS.Barotrauma.Sprite
---@field private graphTimer number
---@field private infographic CS.Barotrauma.GUIFrame
---@field private inventoryContainer CS.Barotrauma.GUIFrame
---@field private inventoryWindow CS.Barotrauma.GUIFrame
---@field private lastReceivedFissionRateSignalTime number
---@field private lastReceivedTurbineOutputSignalTime number
---@field private loadColor CS.Microsoft.Xna.Framework.Color
---@field private loadGraph number[]
---@field private lowTemperatureWarning CS.Barotrauma.GUITickBox
---@field private meltDownDelay number
---@field private meltDownTimer number
---@field private meterPointer CS.Barotrauma.Sprite
---@field private offRangeColor CS.Microsoft.Xna.Framework.Color
---@field private optimalFissionRate CS.Microsoft.Xna.Framework.Vector2
---@field private optimalRangeColor CS.Microsoft.Xna.Framework.Color
---@field private optimalTemperature CS.Microsoft.Xna.Framework.Vector2
---@field private optimalTurbineOutput CS.Microsoft.Xna.Framework.Vector2
---@field private outputColor CS.Microsoft.Xna.Framework.Color
---@field private outputGraph number[]
---@field private paddedFrame CS.Barotrauma.GUILayoutGroup
---@field private powerLight CS.Barotrauma.GUITickBox
---@field private sectorSprite CS.Barotrauma.Sprite
---@field private signalControlledTargetFissionRate number | nil
---@field private signalControlledTargetTurbineOutput number | nil
---@field private tempMeterBar CS.Barotrauma.Sprite
---@field private tempMeterFrame CS.Barotrauma.Sprite
---@field private tempRangeIndicator CS.Barotrauma.Sprite
---@field private temperature number
---@field private temperatureBoost number
---@field private temperatureBoostDownButton CS.Barotrauma.GUIButton
---@field private temperatureBoostSoundDown CS.Barotrauma.RoundSound
---@field private temperatureBoostSoundUp CS.Barotrauma.RoundSound
---@field private temperatureBoostUpButton CS.Barotrauma.GUIButton
---@field private temperatureColors CS.Microsoft.Xna.Framework.Color[]
---@field private turbineOutput number
---@field private turbineOutputMeter CS.Barotrauma.Sprite
---@field private updateGraphInterval integer
---@field private warningButtons table<string, CS.Barotrauma.GUIButton>
---@field private warningColor CS.Microsoft.Xna.Framework.Color
---@field private GraphSize integer
---@field private TemperatureBoostAmount number
---@field private warningTexts string[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Reactor
CS.Barotrauma.Items.Components.Reactor = {}

---@private
---@param amount number
function CS.Barotrauma.Items.Components.Reactor.ApplyTemperatureBoost(amount) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Reactor.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Reactor.ClientEventWrite(msg, extraData) end

---@protected
function CS.Barotrauma.Items.Components.Reactor.CreateGUI() end

---@private
function CS.Barotrauma.Items.Components.Reactor.CreateInfrographic() end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.Reactor.DrawFissionRateMeter(spriteBatch, container) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
---@overload fun(graph: number[], spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, rect: CS.Microsoft.Xna.Framework.Rectangle, maxVal: number, xOffset: number, color: CS.Microsoft.Xna.Framework.Color)
function CS.Barotrauma.Items.Components.Reactor.DrawGraph(spriteBatch, container) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param meterSprite CS.Barotrauma.Sprite
---@param value number
---@param range CS.Microsoft.Xna.Framework.Vector2
---@param optimalRange CS.Microsoft.Xna.Framework.Vector2
---@param allowedRange CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Reactor.DrawMeter(spriteBatch, rect, meterSprite, value, range, optimalRange, allowedRange) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.Reactor.DrawTempMeter(spriteBatch, container) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.Reactor.DrawTurbineOutputMeter(spriteBatch, container) end

---@private
---@param fissionRate number
---@return number
function CS.Barotrauma.Items.Components.Reactor.GetGeneratedHeat(fissionRate) end

---@private
function CS.Barotrauma.Items.Components.Reactor.InitInventoryUI() end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Reactor.InitProjSpecific(element) end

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

function CS.Barotrauma.Items.Components.Reactor.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Reactor.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.Reactor.RemoveComponentSpecific() end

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

---@protected
---@param deltaTime number
function CS.Barotrauma.Items.Components.Reactor.UpdateGraphs(deltaTime) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Reactor.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@protected
function CS.Barotrauma.Items.Components.Reactor.UpdateUIElementStates() end

---@private
---@generic T
---@param generic0 userdata
---@param graph T[]
---@param newValue T
function CS.Barotrauma.Items.Components.Reactor.UpdateGraph(generic0, graph, newValue) end

---@enum CS.Barotrauma.Items.Components.Reactor.InfographicArrowStyle
CS.Barotrauma.Items.Components.Reactor.InfographicArrowStyle = {
    Straight = 0,
    Curved = 1,
}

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
---@field protected OutputControlRateScrollBar CS.Barotrauma.GUIScrollBar
--- What should the output rate be set to when the reactor is powered down?
---@field protected OutputRateWhenPoweredDown number
--- A value between 0-100, represents how much heat the engine is generating (in normal reactors, the fission rate)
---@field protected PowerGenerationRate number
---@field protected PowerGenerationRateScrollBar CS.Barotrauma.GUIScrollBar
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.ReactorBase.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ReactorBase.ClientEventWrite(msg, extraData) end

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

---@protected
function CS.Barotrauma.Items.Components.ReactorBase.SetScrollBarsToMatchRates() end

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

---@protected
---@param deltaTime number
function CS.Barotrauma.Items.Components.ReactorBase.UpdateGraphs(deltaTime) end

--- Creates a network event if there are unsent changes (or periodically on the server). Called from both Camera) and Camera), so changes made when the reactor breaks (e.g. powering down after a meltdown or the singularity escaping) still get synced.
---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.ReactorBase.UpdateNetworkEvents(deltaTime) end

---@protected
function CS.Barotrauma.Items.Components.ReactorBase.UpdateUIElementStates() end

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

---@class CS.Barotrauma.Items.Components.RelativeEntityRect
---@field RelativePosition CS.Microsoft.Xna.Framework.Vector2
---@field RelativeSize CS.Microsoft.Xna.Framework.Vector2
---@overload fun(worldBorders: CS.Microsoft.Xna.Framework.RectangleF, entityRect: CS.Microsoft.Xna.Framework.RectangleF): CS.Barotrauma.Items.Components.RelativeEntityRect
CS.Barotrauma.Items.Components.RelativeEntityRect = {}

---@return nil
---@return number
---@return number
---@return number
---@return number
function CS.Barotrauma.Items.Components.RelativeEntityRect.Deconstruct() end

---@param frame CS.Microsoft.Xna.Framework.RectangleF
---@param skipOffset? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.RelativeEntityRect.PositionRelativeTo(frame, skipOffset) end

---@param frame CS.Microsoft.Xna.Framework.RectangleF
---@param skipOffset? boolean
---@return CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.Items.Components.RelativeEntityRect.RectangleRelativeTo(frame, skipOffset) end

---@param frame CS.Microsoft.Xna.Framework.RectangleF
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.RelativeEntityRect.SizeRelativeTo(frame) end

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

---@param order? integer
function CS.Barotrauma.Items.Components.RemoteController.AddToGUIUpdateList(order) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.RemoteController.DrawHUD(spriteBatch, character) end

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

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.RemoteController.UpdateHUDComponentSpecific(character, deltaTime, cam) end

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
---@field private particleEmitterHitCharacter CS.Barotrauma.Particles.ParticleEmitter[]
---@field private particleEmitterHitItem CS.System.ValueTuple<CS.Barotrauma.RelatedItem, CS.Barotrauma.Particles.ParticleEmitter>[]
---@field private particleEmitterHitStructure CS.Barotrauma.Particles.ParticleEmitter[]
---@field private particleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private pickedPosition CS.Microsoft.Xna.Framework.Vector2
---@field private prevProgressBarState number
---@field private prevProgressBarTarget CS.Barotrauma.Item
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
---@param emitter CS.Barotrauma.Particles.ParticleEmitter
---@param deltaTime number
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param targetSub CS.Barotrauma.Submarine
---@param turretAmmo CS.Barotrauma.Items.Components.TurretAmmo
function CS.Barotrauma.Items.Components.RepairTool.EmitParticle(emitter, deltaTime, simPosition, targetSub, turretAmmo) end

---@private
---@param user CS.Barotrauma.Character
---@param hitPosition CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param degreeOfSuccess number
---@param targetBody CS.FarseerPhysics.Dynamics.Body
---@return boolean
function CS.Barotrauma.Items.Components.RepairTool.FixBody(user, hitPosition, deltaTime, degreeOfSuccess, targetBody) end

---@private
---@param user CS.Barotrauma.Character
---@param deltaTime number
---@param targetCharacter CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.RepairTool.FixCharacterProjSpecific(user, deltaTime, targetCharacter) end

---@private
---@param user CS.Barotrauma.Character
---@param deltaTime number
---@param targetItem CS.Barotrauma.Item
---@param showProgressBar boolean
function CS.Barotrauma.Items.Components.RepairTool.FixItemProjSpecific(user, deltaTime, targetItem, showProgressBar) end

---@private
---@param user CS.Barotrauma.Character
---@param deltaTime number
---@param targetStructure CS.Barotrauma.Structure
---@param sectionIndex integer
function CS.Barotrauma.Items.Components.RepairTool.FixStructureProjSpecific(user, deltaTime, targetStructure, sectionIndex) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.RepairTool.InitProjSpecific(element) end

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

---@private
---@param deltaTime number
---@param raystart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.RepairTool.UseProjSpecific(deltaTime, raystart, rayEnd) end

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
---@field Description string
---@field DeteriorationSpeed number
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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
---@field RepairButton CS.Barotrauma.GUIButton
---@field RepairThreshold number
---@field SabotageButton CS.Barotrauma.GUIButton
---@field SabotageDeteriorationDuration number
---@field SkillRequirementMultiplier number
---@field StressDeteriorationDecreaseSpeed number
---@field StressDeteriorationIncreaseSpeed number
---@field StressDeteriorationMultiplier number
---@field StressDeteriorationThreshold number
---@field TinkerButton CS.Barotrauma.GUIButton
---@field TinkeringPowersDevices boolean
---@field TinkeringStrength number
---@field FakeBrokenTimer number
---@field LastActiveTime number
---@field private conditionSignal string
---@field private currentFixerAction CS.Barotrauma.Items.Components.Repairable.FixActions
---@field private currentRepairItem CS.Barotrauma.Item
---@field private deteriorationTimer number
---@field private extraButtonContainer CS.Barotrauma.GUILayoutGroup
---@field private header CS.Barotrauma.LocalizedString
---@field private isTinkering boolean
---@field private particleEmitterConditionRanges CS.Microsoft.Xna.Framework.Vector2[]
---@field private particleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private prevSentConditionValue integer
---@field private progressBar CS.Barotrauma.GUIProgressBar
---@field private progressBarOverlayText CS.Barotrauma.GUITextBlock
---@field private qteCooldown number
---@field private qteSuccess boolean
---@field private qteTimer number
---@field private repairButtonText CS.Barotrauma.LocalizedString
---@field private repairSoundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private repairingText CS.Barotrauma.LocalizedString
---@field private requestStartFixAction CS.Barotrauma.Items.Components.Repairable.FixActions
---@field private sabotageButtonText CS.Barotrauma.LocalizedString
---@field private sabotagingText CS.Barotrauma.LocalizedString
---@field private skillRequirementMultiplier number
---@field private skillTextContainer CS.Barotrauma.GUIComponent
---@field private tinkerButtonText CS.Barotrauma.LocalizedString
---@field private tinkeringDuration number
---@field private tinkeringPowersDevices boolean
---@field private tinkeringStrength number
---@field private tinkeringText CS.Barotrauma.LocalizedString
---@field private updateDeteriorationCounter integer
---@field private wasBroken boolean
---@field private wasGoodCondition boolean
---@field private QteCooldownDuration number
---@field private QteDuration number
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Repairable.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Repairable.ClientEventWrite(msg, extraData) end

---@protected
function CS.Barotrauma.Items.Components.Repairable.CreateGUI() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Repairable.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Repairable.DrawHUD(spriteBatch, character) end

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
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Repairable.InitProjSpecific(element) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.IsTinkerable(character) end

function CS.Barotrauma.Items.Components.Repairable.OnItemLoaded() end

---@private
function CS.Barotrauma.Items.Components.Repairable.QTEAction() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Repairable.ReceiveSignal(signal, connection) end

---@private
function CS.Barotrauma.Items.Components.Repairable.RecreateGUI() end

---@protected
function CS.Barotrauma.Items.Components.Repairable.RemoveComponentSpecific() end

---@param qteSuccess boolean
function CS.Barotrauma.Items.Components.Repairable.RepairBoost(qteSuccess) end

---@param character CS.Barotrauma.Character
---@param skills CS.Barotrauma.Skill[]
---@return number
function CS.Barotrauma.Items.Components.Repairable.RepairDegreeOfSuccess(character, skills) end

function CS.Barotrauma.Items.Components.Repairable.ResetDeterioration() end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.ShouldDeteriorate() end

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Repairable.ShouldDrawHUDComponentSpecific(character) end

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

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Repairable.UpdateProjSpecific(deltaTime) end

---@enum CS.Barotrauma.Items.Components.Repairable.FixActions
CS.Barotrauma.Items.Components.Repairable.FixActions = {
    None = 0,
    Repair = 1,
    Sabotage = 2,
    Tinker = 3,
}

---@class CS.Barotrauma.Items.Components.Rope: CS.Barotrauma.Items.Components.ItemComponent
---@field BarrelLengthMultiplier number
---@field BreakFromMiddle boolean
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field IncreaseForceForEscapingTargets boolean
---@field LerpForces boolean
---@field MaxAngle number
---@field MaxLength number
---@field MinPullDistance number
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field ProjectilePullForce number
---@field ReelSoundPitchSlide CS.Microsoft.Xna.Framework.Vector2
---@field SnapAnimDuration number
---@field SnapOnCollision boolean
---@field SnapWhenNotAimed boolean
---@field SnapWhenWeaponFiredAgain boolean
---@field Snapped boolean
---@field SourcePullForce number
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field SpriteWidth integer
---@field TargetMinMass number
---@field TargetPullForce number
---@field Tile boolean
---@field private _reelSoundPitchSlide CS.Microsoft.Xna.Framework.Vector2
---@field private currentRopeLength number
---@field private endSprite CS.Barotrauma.Sprite
---@field private isReelingIn boolean
---@field private launchDir CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private raycastTimer number
---@field private reelSound CS.Barotrauma.RoundSound
---@field private reelSoundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private snapSound CS.Barotrauma.RoundSound
---@field private snapTimer number
---@field private snapped boolean
---@field private source CS.Barotrauma.ISpatialEntity
---@field private sprite CS.Barotrauma.Sprite
---@field private startSprite CS.Barotrauma.Sprite
---@field private target CS.Barotrauma.Item
---@field private RayCastInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Rope
CS.Barotrauma.Items.Components.Rope = {}

---@param source CS.Barotrauma.ISpatialEntity
---@param target CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Rope.Attach(source, target) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Rope.ClientEventRead(msg, sendingTime) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Rope.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param startPos CS.Microsoft.Xna.Framework.Vector2
---@param endPos CS.Microsoft.Xna.Framework.Vector2
---@param width integer
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Rope.DrawRope(spriteBatch, startPos, endPos, width, overrideColor) end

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
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Rope.InitProjSpecific(element) end

---@private
---@param sound CS.Barotrauma.RoundSound
---@param position CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Rope.PlaySound(sound, position) end

---@protected
function CS.Barotrauma.Items.Components.Rope.RemoveComponentSpecific() end

---@private
function CS.Barotrauma.Items.Components.Rope.ResetSource() end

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

---@private
function CS.Barotrauma.Items.Components.Rope.UpdateProjSpecific() end

---@class CS.Barotrauma.Items.Components.Scanner: CS.Barotrauma.Items.Components.ItemComponent
---@field AlwaysDisplayProgressBar boolean
--- Should the progress bar be displayed. Use when AlwaysDisplayProgressBar is set to false.
---@field DisplayProgressBar boolean
---@field private Holdable CS.Barotrauma.Items.Components.Holdable
---@field private IsScanCompleted boolean
---@field ScanDuration number
---@field ScanRadius number
---@field ScanTimer number
---@field OnScanCompleted fun(obj: CS.Barotrauma.Items.Components.Scanner)
---@field OnScanStarted fun(obj: CS.Barotrauma.Items.Components.Scanner)
---@field private scanTimer number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Scanner
CS.Barotrauma.Items.Components.Scanner = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Scanner.ClientEventRead(msg, sendingTime) end

function CS.Barotrauma.Items.Components.Scanner.OnItemLoaded() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Scanner.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.Scanner.UpdateProjSpecific() end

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
---@field DisplayOffset CS.Microsoft.Xna.Framework.Vector2
---@field DisplayRadius number
--- Current scale of the display, taking zoom into account. In other words, the scaling factor of world coordinates to coordinates on the display.
---@field DisplayScale number
---@field GUISizeCalculation CS.Microsoft.Xna.Framework.Vector2
---@field HasMineralScanner boolean
---@field private MineralClusters CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Barotrauma.Item[]>[]
---@field Range number
---@field RecreateGUIOnResolutionChange boolean
---@field RightLayout boolean
---@field SonarModeSwitch CS.Barotrauma.GUIButton
---@field UseDirectionalPing boolean
---@field UseMineralScanner boolean
---@field UseTransducers boolean
---@field Zoom number
---@field private activePings CS.Barotrauma.Items.Components.Sonar.ActivePing[]
---@field private activePingsCount integer
---@field private activeTickBox CS.Barotrauma.GUITickBox
---@field private aiPingCheckPending boolean
--- Used in DrawOffsetMarker to cache the randomized location of the marker
---@field private cachedLocations table<CS.Barotrauma.Identifier, CS.Barotrauma.CachedLocation>
---@field private center CS.Microsoft.Xna.Framework.Vector2
---@field private connectedSubUpdateTimer number
---@field private connectedSubs CS.Barotrauma.Submarine[]
---@field private connectedTransducers CS.Barotrauma.Items.Components.Sonar.ConnectedTransducer[]
---@field private controlContainer CS.Barotrauma.GUIFrame
---@field private currentMode CS.Barotrauma.Items.Components.Sonar.Mode
---@field private currentPingIndex integer
---@field private directionalModeSwitch CS.Barotrauma.GUIButton
---@field private directionalPingBackground CS.Barotrauma.Sprite
---@field private directionalPingButton CS.Barotrauma.Sprite[]
---@field private directionalPingCircle CS.Barotrauma.Sprite
---@field private displayBorderSize number
---@field private disruptedDirections CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, number>[]
---@field private disruptionUpdateTimer number
---@field private dynamicDockingIndicator boolean
---@field private hasMineralScanner boolean
---@field private isConnectedToSteering boolean
---@field private lineSprite CS.Barotrauma.Sprite
---@field private longRangeUpdateTimer number
---@field private lowerAreaFrame CS.Barotrauma.GUIFrame
---@field private markerColor CS.Microsoft.Xna.Framework.Color
---@field private markerDistances table<any, CS.Barotrauma.CachedDistance>
--- Can be null if the property HasMineralScanner is false
---@field private mineralScannerSwitch CS.Barotrauma.GUIButton
---@field private nearbyObjectUpdateTimer number
---@field private nearbyObjects CS.Barotrauma.LevelObject[]
---@field private negativeColor CS.Microsoft.Xna.Framework.Color
---@field private networkUpdateTimer number
---@field private passiveTickBox CS.Barotrauma.GUITickBox
---@field private pathFinder CS.Barotrauma.PathFinder
---@field private pingCircle CS.Barotrauma.Sprite
---@field private pingDirection CS.Microsoft.Xna.Framework.Vector2
---@field private pingDragDirection CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private positiveColor CS.Microsoft.Xna.Framework.Color
---@field private prevDockingDist number
---@field private prevPassivePingRadius number
---@field private range number
---@field private screenBackground CS.Barotrauma.Sprite
---@field private screenOverlay CS.Barotrauma.Sprite
---@field private showDirectionalIndicatorTimer number
---@field private signalWarningText CS.Barotrauma.GUITextBlock
---@field private sonarBlip CS.Barotrauma.Sprite
---@field private sonarBlips CS.Barotrauma.Items.Components.SonarBlip[]
---@field private sonarView CS.Barotrauma.GUICustomComponent
---@field private targetIcons table<CS.Barotrauma.Identifier, CS.System.Tuple<CS.Barotrauma.Sprite, CS.Microsoft.Xna.Framework.Color>>
---@field private textBlocksToScaleAndNormalize CS.Barotrauma.GUITextBlock[]
---@field private unsentChanges boolean
---@field private useDirectionalPing boolean
---@field private warningColor CS.Microsoft.Xna.Framework.Color
---@field private zoom number
---@field private zoomSlider CS.Barotrauma.GUIScrollBar
---@field private ConnectedSubUpdateInterval number
---@field DefaultSonarRange number
---@field private DirectionalPingDotProduct number
---@field private DirectionalPingSector number
---@field private DisruptionUpdateInterval number
---@field private LongRangeUpdateInterval number
---@field private MaxZoom number
---@field private MinZoom number
---@field private NearbyObjectUpdateInterval number
---@field PassivePowerConsumption number
---@field private PingFrequency number
---@field SonarList CS.Barotrauma.Items.Components.Sonar[]
---@field private blipColorGradient table<CS.Barotrauma.Items.Components.Sonar.BlipType, CS.Microsoft.Xna.Framework.Color[]>
---@field private caveLabel CS.Barotrauma.LocalizedString
---@field controlBoxOffset CS.Microsoft.Xna.Framework.Vector2
---@field controlBoxSize CS.Microsoft.Xna.Framework.Vector2
---@field private enemyLabel CS.Barotrauma.LocalizedString
---@field private sonarAreaSize number
---@field private targetGroups table<string, CS.Barotrauma.Character[]>
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Sonar
CS.Barotrauma.Items.Components.Sonar = {}

---@private
function CS.Barotrauma.Items.Components.Sonar.AddMineralScannerSwitchToGUI() end

---@private
---@param blip CS.Barotrauma.Items.Components.SonarBlip
---@param transducerPos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Sonar.CheckBlipVisibility(blip, transducerPos) end

--- Based largely on existing CheckBlipVisibility() code
---@private
---@param resourcePos CS.Microsoft.Xna.Framework.Vector2
---@param transducerPos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Sonar.CheckResourceMarkerVisibility(resourcePos, transducerPos) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Sonar.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Sonar.ClientEventWrite(msg, extraData) end

---@private
---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@param pingSource CS.Microsoft.Xna.Framework.Vector2
---@param transducerPos CS.Microsoft.Xna.Framework.Vector2
---@param pingRadius number
---@param prevPingRadius number
---@param lineStep number
---@param zStep number
---@param range number
---@param pingStrength number
---@param passive boolean
---@param blipType? CS.Barotrauma.Items.Components.Sonar.BlipType
---@param needsToBeInSector CS.Barotrauma.AITarget
function CS.Barotrauma.Items.Components.Sonar.CreateBlipsForLine(point1, point2, pingSource, transducerPos, pingRadius, prevPingRadius, lineStep, zStep, range, pingStrength, passive, blipType, needsToBeInSector) end

---@private
---@param sub CS.Barotrauma.Submarine
---@param pingSource CS.Microsoft.Xna.Framework.Vector2
---@param transducerPos CS.Microsoft.Xna.Framework.Vector2
---@param pingRadius number
---@param prevPingRadius number
---@param range number
---@param passive boolean
function CS.Barotrauma.Items.Components.Sonar.CreateBlipsForSubmarineWalls(sub, pingSource, transducerPos, pingRadius, prevPingRadius, range, passive) end

---@protected
function CS.Barotrauma.Items.Components.Sonar.CreateGUI() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.Sonar.CrewAIOperate(deltaTime, character, objective) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param blip CS.Barotrauma.Items.Components.SonarBlip
---@param transducerPos CS.Microsoft.Xna.Framework.Vector2
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param strength number
---@param blipScale number
function CS.Barotrauma.Items.Components.Sonar.DrawBlip(spriteBatch, blip, transducerPos, center, strength, blipScale) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param steering CS.Barotrauma.Items.Components.Steering
---@param transducerCenter CS.Microsoft.Xna.Framework.Vector2
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Sonar.DrawDockingIndicator(spriteBatch, steering, transducerCenter) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param transducerCenter CS.Microsoft.Xna.Framework.Vector2
---@param signalStrength number
function CS.Barotrauma.Items.Components.Sonar.DrawDockingPorts(spriteBatch, transducerCenter, signalStrength) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param width integer
function CS.Barotrauma.Items.Components.Sonar.DrawLine(spriteBatch, start, __end__, color, width) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param width integer
function CS.Barotrauma.Items.Components.Sonar.DrawLineSprite(spriteBatch, start, __end__, color, width) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param label string
---@param iconIdentifier CS.Barotrauma.Identifier
---@param targetIdentifier any
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param transducerPosition CS.Microsoft.Xna.Framework.Vector2
---@param scale number
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param onlyShowTextOnMouseOver? boolean
function CS.Barotrauma.Items.Components.Sonar.DrawMarker(spriteBatch, label, iconIdentifier, targetIdentifier, worldPosition, transducerPosition, scale, center, radius, onlyShowTextOnMouseOver) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param label string
---@param iconIdentifier CS.Barotrauma.Identifier
---@param targetIdentifier CS.Barotrauma.Identifier
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param transducerPosition CS.Microsoft.Xna.Framework.Vector2
---@param distanceThresholds CS.Barotrauma.Range<number>
---@param offset CS.Barotrauma.Range<number>
---@param minOffset number
function CS.Barotrauma.Items.Components.Sonar.DrawOffsetMarker(spriteBatch, label, iconIdentifier, targetIdentifier, worldPosition, transducerPosition, distanceThresholds, offset, minOffset) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param transducerCenter CS.Microsoft.Xna.Framework.Vector2
---@param signalStrength number
function CS.Barotrauma.Items.Components.Sonar.DrawOwnSubmarineBorders(spriteBatch, transducerCenter, signalStrength) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Items.Components.Sonar.DrawSonar(spriteBatch, rect) end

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

---@private
---@param label string
---@param dist number
---@return string
function CS.Barotrauma.Items.Components.Sonar.GetSonarMarkerLabel(label, dist) end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Sonar.GetTransducerPos() end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Sonar.InitProjSpecific(element) end

---@private
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param onButton boolean
---@return boolean
function CS.Barotrauma.Items.Components.Sonar.MouseInDirectionalPingRing(rect, onButton) end

function CS.Barotrauma.Items.Components.Sonar.OnItemLoaded() end

---@protected
function CS.Barotrauma.Items.Components.Sonar.OnResolutionChanged() end

---@private
---@param pingSource CS.Microsoft.Xna.Framework.Vector2
---@param transducerPos CS.Microsoft.Xna.Framework.Vector2
---@param pingRadius number
---@param prevPingRadius number
---@param displayScale number
---@param range number
---@param passive boolean
---@param pingStrength? number
---@param needsToBeInSector CS.Barotrauma.AITarget
function CS.Barotrauma.Items.Components.Sonar.Ping(pingSource, transducerPos, pingRadius, prevPingRadius, displayScale, range, passive, pingStrength, needsToBeInSector) end

---@private
function CS.Barotrauma.Items.Components.Sonar.PreventMineralScannerOverlap() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Sonar.ReceiveSignal(signal, connection) end

---@param explosion CS.Barotrauma.Explosion
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Sonar.RegisterExplosion(explosion, worldPosition) end

---@protected
function CS.Barotrauma.Items.Components.Sonar.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Sonar.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Sonar.ServerEventWrite(msg, c, extraData) end

---@private
---@param direction CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Sonar.SetPingDirection(direction) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Sonar.Update(deltaTime, cam) end

---@private
---@param pingSource CS.Microsoft.Xna.Framework.Vector2
---@param worldPingRadius number
function CS.Barotrauma.Items.Components.Sonar.UpdateDisruptions(pingSource, worldPingRadius) end

---@private
function CS.Barotrauma.Items.Components.Sonar.UpdateGUIElements() end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Sonar.UpdateHUDComponentSpecific(character, deltaTime, cam) end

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

---@enum CS.Barotrauma.Items.Components.Sonar.BlipType
CS.Barotrauma.Items.Components.Sonar.BlipType = {
    Default = 0,
    Disruption = 1,
    Destructible = 2,
    Door = 3,
    LongRange = 4,
}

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

---@class CS.Barotrauma.Items.Components.SonarBlip
---@field Alpha number
---@field BlipType CS.Barotrauma.Items.Components.Sonar.BlipType
---@field FadeTimer number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Rotation number | nil
---@field Scale number
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, fadeTimer: number, scale: number, blipType?: CS.Barotrauma.Items.Components.Sonar.BlipType): CS.Barotrauma.Items.Components.SonarBlip
CS.Barotrauma.Items.Components.SonarBlip = {}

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

---@enum CS.Barotrauma.Items.Components.SoundSelectionMode
CS.Barotrauma.Items.Components.SoundSelectionMode = {
    Random = 0,
    CharacterSpecific = 1,
    ItemSpecific = 2,
    All = 3,
    Manual = 4,
}

---@class CS.Barotrauma.Items.Components.Sprayer: CS.Barotrauma.Items.Components.RangedWeapon
---@field CleanStrength number
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field InventoryHotkeyTooltip CS.Barotrauma.LocalizedString
---@field LiquidContainer CS.Barotrauma.Items.Components.ItemContainer
---@field Range number
---@field SprayStrength number
---@field LiquidColors table<CS.Barotrauma.Identifier, CS.Microsoft.Xna.Framework.Color>
---@field private color CS.Microsoft.Xna.Framework.Color
---@field private inventoryHotkeyTooltip CS.Barotrauma.LocalizedString
--- Particles emitted from the barrel of the sprayer towards the position it's aimed at.
---@field private particleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
--- Particles emitted from the position of the wall section the spray hits.
---@field private particleEmittersHitPosition CS.Barotrauma.Particles.ParticleEmitter[]
---@field private rayStartWorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field private sprayArray CS.Microsoft.Xna.Framework.Point[]
---@field private spraySetting integer
---@field private targetHull CS.Barotrauma.Hull
---@field private targetSections CS.Barotrauma.BackgroundSection[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Sprayer
CS.Barotrauma.Items.Components.Sprayer = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Sprayer.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Sprayer.DrawHUD(spriteBatch, character) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Sprayer.InitProjSpecific(element) end

function CS.Barotrauma.Items.Components.Sprayer.OnItemLoaded() end

---@param user CS.Barotrauma.Character
---@param deltaTime number
---@param applyColors boolean
function CS.Barotrauma.Items.Components.Sprayer.Spray(user, deltaTime, applyColors) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Sprayer.UpdateHUDComponentSpecific(character, deltaTime, cam) end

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
---@field DebugWiring boolean
---@field FadeOutRange number
---@field OverlayColor CS.Microsoft.Xna.Framework.Color
---@field Range number
---@field ShowDeadCharacters boolean
---@field ShowPlantInfo boolean
---@field ShowTexts boolean
---@field ThermalGoggles boolean
---@field VisibleCharacters fun(): CS.Barotrauma.Character
---@field private currentPlanterInfoPanel CS.Barotrauma.GUIComponent
---@field private elementVisibilityChecks table<CS.Barotrauma.GUIComponent, fun(): boolean>
---@field private equipper CS.Barotrauma.Character
---@field private isEquippable boolean
---@field private lastFocusedPlanter CS.Barotrauma.Items.Components.Planter
---@field private lastPlantCount integer
---@field private thermalEffectState number
---@field private updateTimer number
---@field private visibleCharacters CS.Barotrauma.Character[]
---@field private BleedingTexts CS.Barotrauma.LocalizedString[]
---@field private OxygenTexts CS.Barotrauma.LocalizedString[]
---@field private UpdateInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.StatusHUD
CS.Barotrauma.Items.Components.StatusHUD = {}

---@param order? integer
function CS.Barotrauma.Items.Components.StatusHUD.AddToGUIUpdateList(order) end

---@private
---@param textTag string
---@param height integer
---@param parent CS.Barotrauma.GUIComponent
---@param labelColor CS.Microsoft.Xna.Framework.Color | nil
---@param font CS.Barotrauma.GUIFont
---@overload fun(label: CS.Barotrauma.LocalizedString, height: integer, parent: CS.Barotrauma.GUIComponent, labelColor: (CS.Microsoft.Xna.Framework.Color | nil), font: CS.Barotrauma.GUIFont)
function CS.Barotrauma.Items.Components.StatusHUD.CreateLabel(textTag, height, parent, labelColor, font) end

---@private
---@param textTag string
---@param valueGetter fun(): CS.Barotrauma.LocalizedString
---@param height integer
---@param parent CS.Barotrauma.GUIComponent
---@param labelGetter fun(): CS.Barotrauma.LocalizedString
---@param textColor CS.Microsoft.Xna.Framework.Color | nil
---@param labelColor CS.Microsoft.Xna.Framework.Color | nil
---@return CS.Barotrauma.GUIComponent
---@overload fun(label: CS.Barotrauma.LocalizedString, valueGetter: (fun(): CS.Barotrauma.LocalizedString), height: integer, parent: CS.Barotrauma.GUIComponent, labelGetter: (fun(): CS.Barotrauma.LocalizedString), textColor: (CS.Microsoft.Xna.Framework.Color | nil), labelColor: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.StatusHUD.CreateLabeledValue(textTag, valueGetter, height, parent, labelGetter, textColor, labelColor) end

---@private
---@param textTag string
---@param valueGetter fun(): CS.Barotrauma.LocalizedString
---@param progressGetter fun(): number
---@param height integer
---@param parent CS.Barotrauma.GUIComponent
---@param colorGetter fun(): CS.Microsoft.Xna.Framework.Color
---@param minThreshold number | nil
---@param maxThreshold number | nil
---@param centerTextGetter fun(): CS.Barotrauma.LocalizedString
---@param textColorGetter fun(): CS.Microsoft.Xna.Framework.Color
---@overload fun(label: CS.Barotrauma.LocalizedString, valueGetter: (fun(): CS.Barotrauma.LocalizedString), progressGetter: (fun(): number), height: integer, parent: CS.Barotrauma.GUIComponent, colorGetter: (fun(): CS.Microsoft.Xna.Framework.Color), minThreshold: (number | nil), maxThreshold: (number | nil), centerTextGetter: (fun(): CS.Barotrauma.LocalizedString), textColorGetter: (fun(): CS.Microsoft.Xna.Framework.Color))
function CS.Barotrauma.Items.Components.StatusHUD.CreateMeter(textTag, valueGetter, progressGetter, height, parent, colorGetter, minThreshold, maxThreshold, centerTextGetter, textColorGetter) end

---@private
---@param planter CS.Barotrauma.Items.Components.Planter
function CS.Barotrauma.Items.Components.StatusHUD.CreatePlanterInfo(planter) end

---@private
---@param planter CS.Barotrauma.Items.Components.Planter
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.StatusHUD.CreatePlanterInfoPanel(planter) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param target CS.Barotrauma.Character
---@param alpha? number
function CS.Barotrauma.Items.Components.StatusHUD.DrawCharacterHealthStateInfo(spriteBatch, target, alpha) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.StatusHUD.DrawHUD(spriteBatch, character) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param refEntity CS.Barotrauma.Entity
---@param user CS.Barotrauma.Character
---@param overlayColor CS.Microsoft.Xna.Framework.Color
---@param range number
---@param effectState number
---@param showDeadCharacters boolean
function CS.Barotrauma.Items.Components.StatusHUD.DrawThermalOverlay(spriteBatch, refEntity, user, overlayColor, range, effectState, showDeadCharacters) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.StatusHUD.Drop(dropper, setTransform) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.StatusHUD.Equip(character) end

function CS.Barotrauma.Items.Components.StatusHUD.OnItemLoaded() end

---@private
---@param panel CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.StatusHUD.RefreshPlanterInfoPanelSize(panel) end

---@protected
function CS.Barotrauma.Items.Components.StatusHUD.RemoveComponentSpecific() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.StatusHUD.Unequip(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.StatusHUD.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.StatusHUD.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.Steering: CS.Barotrauma.Items.Components.Powered
---@field AIRamTimer number
---@field AutoPilot boolean
---@field ControlContainer CS.Barotrauma.GUIComponent
---@field ControlledSub CS.Barotrauma.Submarine
--- Can be used by status effects to disable all the UI controls
---@field DisableControls boolean
---@field DockingAssistThreshold number
---@field DockingModeEnabled boolean
---@field LevelEndSelected boolean
---@field LevelStartSelected boolean
---@field MaintainPos boolean
---@field NeutralBallastLevel number
---@field PosToMaintain CS.Microsoft.Xna.Framework.Vector2 | nil
---@field RecreateGUIOnResolutionChange boolean
---@field SteerRadius number | nil
---@field SteeringInput CS.Microsoft.Xna.Framework.Vector2
---@field SteeringPath CS.Barotrauma.SteeringPath
---@field TargetVelocity CS.Microsoft.Xna.Framework.Vector2
---@field TargetVelocityLengthSquared number
---@field UseAutoDocking boolean
---@field ActiveDockingSource CS.Barotrauma.Items.Components.DockingPort
---@field DockingSources CS.Barotrauma.Items.Components.DockingPort[]
---@field DockingTarget CS.Barotrauma.Items.Components.DockingPort
---@field private aiTacticalTarget CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private autoPilot boolean
---@field private autoPilotLevelEndTip CS.Barotrauma.LocalizedString
---@field private autoPilotLevelStartTip CS.Barotrauma.LocalizedString
---@field private autoPilotMaintainPosTip CS.Barotrauma.LocalizedString
---@field private autopilotIndicator CS.Barotrauma.GUITickBox
---@field private autopilotRayCastTimer number
---@field private autopilotRecalculatePathTimer number
---@field private avoidStrength CS.Microsoft.Xna.Framework.Vector2
---@field private checkConnectedPortsTimer number
---@field private connectedPorts CS.Barotrauma.Items.Components.DockingPort[]
---@field private connectedSubUpdateTimer number
---@field private connectedSubs CS.Barotrauma.Submarine[]
---@field private controlledSub CS.Barotrauma.Submarine
---@field private debugDrawObstacles CS.Barotrauma.Items.Components.Steering.ObstacleDebugInfo[]
---@field private disableControls boolean
---@field private dockText CS.Barotrauma.LocalizedString
---@field private dockingButton CS.Barotrauma.GUIButton
---@field private dockingContainer CS.Barotrauma.GUIComponent
---@field private dockingModeEnabled boolean
---@field private dockingNetworkMessagePending boolean
---@field private enterOutpostPrompt CS.Barotrauma.GUIMessageBox
---@field private exitOutpostPrompt CS.Barotrauma.GUIMessageBox
---@field private iceSpireWarningText CS.Barotrauma.GUITextBlock
---@field private inputCumulation number
---@field private keyboardInput CS.Microsoft.Xna.Framework.Vector2
---@field private lastReceivedSteeringSignalTime number
---@field private levelEndSelected boolean
---@field private levelEndTickBox CS.Barotrauma.GUITickBox
---@field private levelStartSelected boolean
---@field private levelStartTickBox CS.Barotrauma.GUITickBox
---@field private maintainPos boolean
---@field private maintainPosIndicator CS.Barotrauma.Sprite
---@field private maintainPosOriginIndicator CS.Barotrauma.Sprite
---@field private maintainPosTickBox CS.Barotrauma.GUITickBox
---@field private manualPilotIndicator CS.Barotrauma.GUITickBox
---@field private navigateTactically boolean
---@field private networkUpdateTimer number
---@field private neutralBallastLevel number
---@field private noPowerTip CS.Barotrauma.LocalizedString
---@field private pathFinder CS.Barotrauma.PathFinder
---@field private posToMaintain CS.Microsoft.Xna.Framework.Vector2 | nil
--- Set when RefreshPosToMaintain couldn't determine the controlled sub yet (no signal from the transducers yet).
---@field private posToMaintainRefreshPending boolean
---@field private pressureWarningText CS.Barotrauma.GUITextBlock
---@field private searchedConnectedDockingPort boolean
---@field private showIceSpireWarning boolean
---@field private sonar CS.Barotrauma.Items.Components.Sonar
---@field private statusContainer CS.Barotrauma.GUIComponent
---@field private steerArea CS.Barotrauma.GUIComponent
---@field private steerRadius number
---@field private steeringAdjustSpeed number
---@field private steeringIndicator CS.Barotrauma.Sprite
---@field private steeringInput CS.Microsoft.Xna.Framework.Vector2
---@field private steeringModeSwitch CS.Barotrauma.GUIButton
---@field private steeringPath CS.Barotrauma.SteeringPath
---@field private swapDestinationOrder boolean | nil
---@field private targetVelocity CS.Microsoft.Xna.Framework.Vector2
---@field private tipContainer CS.Barotrauma.GUITextBlock
---@field private undockText CS.Barotrauma.LocalizedString
---@field private unsentChanges boolean
---@field private user CS.Barotrauma.Character
---@field private AIPilotMaxSpeed number
---@field private AutoPilotMaxSpeed number
---@field private AutoPilotSteeringLerp number
---@field AutopilotMinDistToPathNode number
---@field private AutopilotRayCastInterval number
---@field private CheckConnectedPortsInterval number
---@field private ConnectedSubUpdateInterval number
--- How fast the steering vector adjusts when the nav terminal is operated by something else than a character (= signals)
---@field private DefaultSteeringAdjustSpeed number
--- How many units before crush depth the pressure warning is shown
---@field PressureWarningThreshold number
---@field private RecalculatePathInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Steering
CS.Barotrauma.Items.Components.Steering = {}

--- Makes the sonar view CustomComponent render the steering HUD, preventing it from being drawn behing the sonar
---@param sonarView CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.Steering.AttachToSonarHUD(sonarView) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Steering.CanSeePosition(worldPosition) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Steering.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Steering.ClientEventWrite(msg, extraData) end

---@private
function CS.Barotrauma.Items.Components.Steering.CreateDockingNetworkEvent() end

---@protected
function CS.Barotrauma.Items.Components.Steering.CreateGUI() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.Steering.CrewAIOperate(deltaTime, character, objective) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param transducerCenter CS.Microsoft.Xna.Framework.Vector2
---@param displayScale number
---@param displayRadius number
---@param center CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Steering.DebugDrawHUD(spriteBatch, transducerCenter, displayScale, displayRadius, center) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Items.Components.Steering.DrawHUD(spriteBatch, rect) end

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

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Steering.InitProjSpecific(element) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Steering.IsValidOutpostToEnter() end

--- Map the rectangular steering vector to a circular area using FG-Squircular Mapping which preserves the angle of the vector.
---@private
---@param steeringVector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Steering.MapSquareToCircle(steeringVector) end

---@private
---@param btn CS.Barotrauma.GUIButton
---@param userdata any
---@return boolean
function CS.Barotrauma.Items.Components.Steering.NudgeButtonClicked(btn, userdata) end

function CS.Barotrauma.Items.Components.Steering.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Steering.OnMapLoaded() end

---@protected
function CS.Barotrauma.Items.Components.Steering.OnResolutionChanged() end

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

---@private
function CS.Barotrauma.Items.Components.Steering.SendDockingSignal() end

function CS.Barotrauma.Items.Components.Steering.SetDestinationLevelEnd() end

function CS.Barotrauma.Items.Components.Steering.SetDestinationLevelStart() end

---@param targetPosition CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Items.Components.Steering.SetDestinationTactical(targetPosition) end

function CS.Barotrauma.Items.Components.Steering.SetMaintainPosition() end

--- Sets the value of the specified tickbox, or if it hasn't been instantiated (yet?), just the value of the backing field.
---@private
---@param tickBox CS.Barotrauma.GUITickBox
---@param backingValue boolean
---@param newValue boolean
---@return nil
---@return boolean
function CS.Barotrauma.Items.Components.Steering.TrySetTickBoxSelected(tickBox, backingValue, newValue) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Steering.Update(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Steering.UpdateAutoPilot(deltaTime) end

---@private
function CS.Barotrauma.Items.Components.Steering.UpdateGUIElements() end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Steering.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.Steering.UpdatePath() end

---@enum CS.Barotrauma.Items.Components.Steering.Destination
CS.Barotrauma.Items.Components.Steering.Destination = {
    MaintainPos = 0,
    LevelEnd = 1,
    LevelStart = 2,
}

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
---@field private fillerBlock CS.Barotrauma.GUITextBlock
---@field private historyBox CS.Barotrauma.GUIListBox
---@field private inputBox CS.Barotrauma.GUITextBox
---@field private inputElements CS.Barotrauma.GUIComponent[]
---@field private layoutGroup CS.Barotrauma.GUILayoutGroup
---@field private messageHistory CS.Barotrauma.Items.Components.TerminalMessage[]
---@field private prevColorSignal string
---@field private shouldSelectInputBox boolean
---@field private textColor CS.Microsoft.Xna.Framework.Color
---@field private welcomeMessage string
---@field private MaxMessageLength integer
---@field private MaxMessages integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Terminal
CS.Barotrauma.Items.Components.Terminal = {}

---@param order? integer
function CS.Barotrauma.Items.Components.Terminal.AddToGUIUpdateList(order) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Terminal.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Terminal.ClientEventWrite(msg, extraData) end

---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.Terminal.CreateFillerBlock() end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Terminal.InitProjSpecific(element) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Terminal.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Terminal.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Terminal.ReceiveSignal(signal, connection) end

--- Refreshes the visibility of the input box and the layout of the UI depending on whether the terminal is readonly or not.
---@private
function CS.Barotrauma.Items.Components.Terminal.RefreshInputElements() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Terminal.Save(parentElement) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Terminal.Select(character) end

---@private
---@param input string
function CS.Barotrauma.Items.Components.Terminal.SendOutput(input) end

---@private
---@param input string
---@param addToHistory boolean
---@param color CS.Microsoft.Xna.Framework.Color
---@param isWelcomeMessage boolean
function CS.Barotrauma.Items.Components.Terminal.ShowOnDisplay(input, addToHistory, color, isWelcomeMessage) end

---@class CS.Barotrauma.Items.Components.Terminal.ClientEventData
---@field Text string
---@overload fun(text: string): CS.Barotrauma.Items.Components.Terminal.ClientEventData
CS.Barotrauma.Items.Components.Terminal.ClientEventData = {}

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
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.TriggerComponent.ClientEventRead(msg, sendingTime) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.TriggerComponent.Draw(spriteBatch, editing, itemDepth, overrideColor) end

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
---@field BarrelSprite CS.Barotrauma.Sprite
---@field BaseRotation number
---@field ChargeSoundWindupPitchSlide CS.Microsoft.Xna.Framework.Vector2
---@field ChargeSprites fun(): CS.Barotrauma.Sprite
--- MaxChargeTime with the multiplier of the currently loaded ammo applied.
---@field CurrentMaxChargeTime number
---@field DamageMultiplier number
---@field DelayBetweenBursts number
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field FiringOffset CS.Microsoft.Xna.Framework.Vector2
---@field FiringRotation number
---@field FiringRotationSpeedModifier number
---@field FixedFiringPos CS.Microsoft.Xna.Framework.Vector2
---@field FixedFiringRotation number
---@field FriendlyTag CS.Barotrauma.Identifier
---@field FriendlyTeamType CS.Barotrauma.Items.Components.Turret.TeamType
---@field HideBarrelWhenBroken boolean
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
---@field RailSprite CS.Barotrauma.Sprite
---@field RailSpriteSpin number
---@field RandomAimAmount number
---@field RandomAimMaxTime number
---@field RandomAimMinTime number
---@field RandomMovement boolean
---@field RecoilDistance number
---@field RecoilTime number
---@field Reload number
---@field ReloadWhenOutOfPower number
---@field RetractionDelay number
---@field RetractionDurationMultiplier number
---@field private RetractionTime number
---@field RotationLimits CS.Microsoft.Xna.Framework.Vector2
---@field RotationSpeedHighSkill number
---@field RotationSpeedLowSkill number
---@field ShotsPerBurst integer
---@field ShowChargeIndicator boolean
---@field ShowProjectileIndicator boolean
---@field SingleChargedShot boolean
---@field SpinningBarrelDistance number
---@field SpinningBarrelSprites fun(): CS.Barotrauma.Sprite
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
---@field UIElementHeight integer
---@field User CS.Barotrauma.Character
---@field WeaponIndicatorSprite CS.Barotrauma.Sprite
---@field private _chargeSoundWindupPitchSlide CS.Microsoft.Xna.Framework.Vector2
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
---@field private chargeSound CS.Barotrauma.RoundSound
---@field private chargeSoundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private chargeSprites CS.Barotrauma.Items.Components.Turret.ChargeSprite[]
---@field private crosshairPointerPos CS.Microsoft.Xna.Framework.Vector2
---@field private crosshairPointerSprite CS.Barotrauma.Sprite
---@field private crosshairPos CS.Microsoft.Xna.Framework.Vector2
---@field private crosshairSprite CS.Barotrauma.Sprite
---@field private currentBarrelSpin number
---@field private currentChargeTime number
---@field private currentChargingState CS.Barotrauma.Items.Components.Turret.ChargingState
---@field private currentLoaderIndex integer
---@field private currentTarget CS.Barotrauma.ISpatialEntity
---@field private debugDrawTargetPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private endMoveSound CS.Barotrauma.RoundSound
---@field private failedLaunchAttempts integer
---@field private fixedFiringPos CS.Microsoft.Xna.Framework.Vector2
---@field private flashLength number
---@field private flashLoaderBroken boolean
---@field private flashLowPower boolean
---@field private flashNoAmmo boolean
---@field private flashTimer number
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
---@field private loopChargeSound boolean
---@field private maxRotation number
---@field private minRotation number
---@field private moveSound CS.Barotrauma.RoundSound
---@field private moveSoundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private oldRotation CS.Microsoft.Xna.Framework.Vector2
---@field private particleEmitterCharges CS.Barotrauma.Particles.ParticleEmitter[]
---@field private particleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private powerIndicator CS.Barotrauma.GUIProgressBar
---@field private prevAngle number
---@field private prevBaseRotation number
---@field private prevScale number
---@field private prevTargetRotation number
---@field private previousAmmo CS.Barotrauma.Item
---@field private projectileSpeed number
---@field private railSprite CS.Barotrauma.Sprite
---@field private railSpriteBroken CS.Barotrauma.Sprite
---@field private railSpriteRotation number
---@field private randomAimTimer number
---@field private receivedPositionSignal boolean
---@field private receivedPositionSignalPrevFrame boolean
---@field private recoilTimer number
---@field private reload number
---@field private resetActiveUserTimer number
---@field private resetUserTimer number
---@field private shotCounter integer
---@field private spinningBarrelSprites CS.Barotrauma.Sprite[]
---@field private startMoveSound CS.Barotrauma.RoundSound
---@field private targetRotation number
---@field private transformedBarrelPos CS.Microsoft.Xna.Framework.Vector2
---@field private transformedFixedFiringPos CS.Microsoft.Xna.Framework.Vector2
---@field private tryingToCharge boolean
---@field private updatePending boolean
---@field private updateTimer number
---@field private useFixedFiringPos boolean
---@field private waitTimer number
---@field private widgets table<string, CS.Barotrauma.Widget>
---@field private CrewAIFindTargetMinInverval number
---@field private CrewAiFindTargetMaxInterval number
---@field private HalfCircle number
--- Sentinel value that represents the turret being launched without a projectile in network events
---@field private LaunchWithoutProjectileId integer
---@field private LineOfSightCheckInterval number
---@field private MaxCircle number
--- Bots don't try to aim ahead a moving target by more than this amount. If the target is very fast and/or the projectile very slow, we'd need to aim so far ahead it'd most likely fail anyway.
---@field private MaximumAimAhead number
--- Bots consider the projectile to move at least this fast when calculating how far ahead a moving target they need to aim. Aiming ahead doesn't work reliably with very slow projectiles, because we'd need to take into account drag and gravity, and the target would most likely move in a different direction anyway before the projectile reaches it.
---@field private MinimumProjectileVelocityForAimAhead number
---@field private QuarterCircle number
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
---@param currentRotation number
---@param newRotation number
---@param rangeLockedRotation number
---@return nil
---@return number
function CS.Barotrauma.Items.Components.Turret.AngleWrapAdjustment(currentRotation, newRotation, rangeLockedRotation) end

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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Turret.ClientEventRead(msg, sendingTime) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.Turret.CrewAIOperate(deltaTime, character, objective) end

---@private
---@param rotation number
---@param newRotation number
---@return boolean
function CS.Barotrauma.Items.Components.Turret.DetectAngleWrapAround(rotation, newRotation) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Turret.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Turret.DrawHUD(spriteBatch, character) end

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

---@private
---@return nil
---@return number
---@return number
function CS.Barotrauma.Items.Components.Turret.GetAvailablePower() end

--- NOTE: this may not be the same as the firing direction if the turret uses FixedFiringPos (i.e. fires in a fixed direction regardless of the barrel).
---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetBarrelDirection() end

---@param useOffset? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetBarrelFiringPosition(useOffset) end

---@return nil
---@return number
---@return number
---@return number
---@return boolean
function CS.Barotrauma.Items.Components.Turret.GetBatteryStatus() end

--- Turret doesn't consume grid power, directly takes from the batteries on its grid instead.
---@param conn CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Turret.GetCurrentPowerConsumption(conn) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetDrawPos() end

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

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Turret.GetRecoilOffset() end

--- Returns correct angle between -2PI and +2PI
---@private
---@param drawPosition CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.Items.Components.Turret.GetRotationAngle(drawPosition) end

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

---@private
---@param id string
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param size? integer
---@param thickness? number
---@param initMethod fun(obj: CS.Barotrauma.Widget)
---@return CS.Barotrauma.Widget
function CS.Barotrauma.Items.Components.Turret.GetWidget(id, spriteBatch, size, thickness, initMethod) end

---@return boolean
function CS.Barotrauma.Items.Components.Turret.HasPowerToShoot() end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Turret.InitProjSpecific(element) end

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

---@private
function CS.Barotrauma.Items.Components.Turret.LaunchProjSpecific() end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Turret.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.Turret.Move(amount, ignoreContacts) end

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

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Turret.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
function CS.Barotrauma.Items.Components.Turret.UpdateEditing(deltaTime) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Turret.UpdateHUDComponentSpecific(character, deltaTime, cam) end

function CS.Barotrauma.Items.Components.Turret.UpdateLightComponents() end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Turret.UpdateProjSpecific(deltaTime) end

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

---@class CS.Barotrauma.Items.Components.VineSprite
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field SourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field AbsoluteOrigin CS.Microsoft.Xna.Framework.Vector2
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.VineSprite
CS.Barotrauma.Items.Components.VineSprite = {}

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

---@param name CS.Barotrauma.LocalizedString
---@param description CS.Barotrauma.LocalizedString
---@return nil
---@return CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
---@overload fun(damageModifiers: (fun(): CS.Barotrauma.DamageModifier), skillModifiers: (fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, number>), description: CS.Barotrauma.LocalizedString): nil, CS.Barotrauma.LocalizedString
---@overload fun(thisWearable: CS.Barotrauma.Items.Components.Wearable, damageModifiers: (fun(): CS.Barotrauma.DamageModifier), skillModifiers: (fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, number>), description: CS.Barotrauma.LocalizedString): nil, CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Wearable.AddTooltipInfo(name, description) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Wearable.ClientEventRead(msg, sendingTime) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Wearable.Drop(dropper, setTransform) end

---@param character CS.Barotrauma.Character
---@overload fun(character: CS.Barotrauma.Character, disableEquipEffects: boolean)
function CS.Barotrauma.Items.Components.Wearable.Equip(character) end

---@private
---@param description CS.Barotrauma.LocalizedString
---@param damageModifier CS.Barotrauma.DamageModifier
---@param afflictionIdentifier CS.Barotrauma.Identifier
---@return nil
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Wearable.GetDamageModifierText(description, damageModifier, afflictionIdentifier) end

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
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field JamTimer number
---@field LinkToChat boolean
---@field MinChatMessageInterval number
---@field Range number
---@field TeamID CS.Barotrauma.CharacterTeamType
---@field private channel integer
---@field private channelMemory integer[]
---@field private chatMsgCooldown number
---@field private jamTimer number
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.WifiComponent.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.WifiComponent.ClientEventWrite(msg, extraData) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.WifiComponent.Draw(spriteBatch, editing, itemDepth, overrideColor) end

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

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.WifiComponent.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.WifiComponent.RemoveComponentSpecific() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.WifiComponent.Save(parentElement) end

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
---@field DraggingWire CS.Barotrauma.Items.Components.Wire
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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
---@field private lastReceivedSignal CS.Barotrauma.Items.Components.Wire.VisualSignal
---@field private locked boolean
---@field private newNodePos CS.Microsoft.Xna.Framework.Vector2
---@field private nodes CS.Microsoft.Xna.Framework.Vector2[]
---@field private overrideSprite CS.Barotrauma.Sprite
---@field private sections CS.Barotrauma.Items.Components.Wire.WireSection[]
---@field private shouldClearConnections boolean
---@field private wireSprite CS.Barotrauma.Sprite
---@field private MaxAttachDistance number
---@field private MaxNodeCount integer
---@field private MaxNodesPerNetworkEvent integer
---@field private MinNodeDistance number
---@field private dataSignalColors CS.Microsoft.Xna.Framework.Color[]
---@field private defaultWireSprite CS.Barotrauma.Sprite
---@field private draggingWire CS.Barotrauma.Items.Components.Wire
---@field editorHighlightColor CS.Microsoft.Xna.Framework.Color
---@field editorSelectedColor CS.Microsoft.Xna.Framework.Color
---@field private highlightedNodeIndex integer | nil
---@field higlightColor CS.Microsoft.Xna.Framework.Color
---@field private selectedNodeIndex integer | nil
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Wire.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Wire.ClientEventWrite(msg, extraData) end

--- Tries to add the given connection to this wire. Note that this only affects the wire - adding the wire to the connection is done in Wire)
---@param newConnection CS.Barotrauma.Items.Components.Connection
---@param connectionIndex integer
---@param addNode? boolean
---@param sendNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.Items.Components.Wire.Connect(newConnection, connectionIndex, addNode, sendNetworkEvent) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param alpha? number
function CS.Barotrauma.Items.Components.Wire.DebugDraw(spriteBatch, alpha) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, editing: boolean, offset: CS.Microsoft.Xna.Framework.Vector2, itemDepth?: number, overrideColor: (CS.Microsoft.Xna.Framework.Color | nil))
function CS.Barotrauma.Items.Components.Wire.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param depth number
function CS.Barotrauma.Items.Components.Wire.DrawHangingWire(spriteBatch, start, depth) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Wire.Drop(dropper, setTransform) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Wire.Equip(character) end

---@param element CS.System.Xml.Linq.XElement
---@return fun(): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.ExtractNodes(element) end

---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.Items.Components.Wire.ExtractWireSprite(element) end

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

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Wire.GetDrawOffset() end

---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.Items.Components.Wire.GetNodes() end

---@private
---@param signal CS.Barotrauma.Items.Components.Signal
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Items.Components.Wire.GetSignalColor(signal) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Wire.InitProjSpecific(element) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.Wire.IsConnectedTo(item) end

---@return boolean
function CS.Barotrauma.Items.Components.Wire.IsMouseOn() end

---@param worldView CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.Items.Components.Wire.IsVisible(worldView) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Wire.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.Wire.Move(amount, ignoreContacts) end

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

---@param signal CS.Barotrauma.Items.Components.Signal
---@param source CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Wire.RegisterSignal(signal, source) end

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

---@param wires CS.Barotrauma.Items.Components.Wire[]
function CS.Barotrauma.Items.Components.Wire.UpdateEditing(wires) end

function CS.Barotrauma.Items.Components.Wire.UpdateSections() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Wire.Use(deltaTime, character) end

---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return boolean
function CS.Barotrauma.Items.Components.Wire.ValidateEventData(data) end

---@class CS.Barotrauma.Items.Components.Wire.ClientEventData
---@field NodeCount integer
---@overload fun(nodeCount: integer): CS.Barotrauma.Items.Components.Wire.ClientEventData
CS.Barotrauma.Items.Components.Wire.ClientEventData = {}

---@class CS.Barotrauma.Items.Components.Wire.VisualSignal
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Direction integer
---@field TimeSent number
---@overload fun(TimeSent: number, Color: CS.Microsoft.Xna.Framework.Color, Direction: integer): CS.Barotrauma.Items.Components.Wire.VisualSignal
CS.Barotrauma.Items.Components.Wire.VisualSignal = {}

---@class CS.Barotrauma.Items.Components.Wire.WireSection
---@field End CS.Microsoft.Xna.Framework.Vector2
---@field Start CS.Microsoft.Xna.Framework.Vector2
---@field Length number
---@field private angle number
---@field private cachedWidth number
---@field private ["end"] CS.Microsoft.Xna.Framework.Vector2
---@field shiftedVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@field private start CS.Microsoft.Xna.Framework.Vector2
---@field vertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@overload fun(start: CS.Microsoft.Xna.Framework.Vector2, end: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Items.Components.Wire.WireSection
CS.Barotrauma.Items.Components.Wire.WireSection = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch
---@param wireSprite CS.Barotrauma.Sprite
---@param color CS.Microsoft.Xna.Framework.Color
---@param offset CS.Microsoft.Xna.Framework.Vector2
---@param depth number
---@param width? number
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch, wireSprite: CS.Barotrauma.Sprite, start: CS.Microsoft.Xna.Framework.Vector2, end: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, depth: number, width?: number)
function CS.Barotrauma.Items.Components.Wire.WireSection.Draw(spriteBatch, wireSprite, color, offset, depth, width) end

---@private
---@param wireSprite CS.Barotrauma.Sprite
---@param width number
function CS.Barotrauma.Items.Components.Wire.WireSection.RecalculateVertices(wireSprite, width) end

---@class CS.Barotrauma.Items.Components.XorComponent: CS.Barotrauma.Items.Components.BooleanOperatorComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.XorComponent
CS.Barotrauma.Items.Components.XorComponent = {}

---@protected
---@param numTrueInputs integer
---@return boolean
function CS.Barotrauma.Items.Components.XorComponent.GetOutput(numTrueInputs) end
