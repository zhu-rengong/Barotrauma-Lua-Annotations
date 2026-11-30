---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.MedicalClinicUI
---@field private container CS.Barotrauma.GUIComponent
---@field private crewHealList CS.Barotrauma.MedicalClinicUI.CrewHealList | nil
---@field private isWaitingForServer boolean
---@field private medicalClinic CS.Barotrauma.MedicalClinic
---@field private pendingHealList CS.Barotrauma.MedicalClinicUI.PendingHealList | nil
---@field private playerBalanceElement CS.Barotrauma.CampaignUI.PlayerBalanceElement | nil
---@field private prevResolution CS.Microsoft.Xna.Framework.Point
---@field private refreshTimer number
---@field private selectedCrewAfflictionList CS.Barotrauma.MedicalClinicUI.PopupAfflictionList | nil
---@field private selectedCrewElement CS.Barotrauma.GUIFrame
---@field private refreshTimerMax number
---@overload fun(clinic: CS.Barotrauma.MedicalClinic, parent: CS.Barotrauma.GUIComponent): CS.Barotrauma.MedicalClinicUI
CS.Barotrauma.MedicalClinicUI = {}

---@private
---@param elementsToDisable CS.Barotrauma.GUIComponent[]
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param afflictions CS.Barotrauma.MedicalClinic.NetAffliction[]
function CS.Barotrauma.MedicalClinicUI.AddPending(elementsToDisable, crewMember, afflictions) end

function CS.Barotrauma.MedicalClinicUI.ClosePopup() end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param info CS.Barotrauma.CharacterInfo
function CS.Barotrauma.MedicalClinicUI.CreateCharacterBlock(parent, info) end

---@private
---@param healElement CS.Barotrauma.MedicalClinicUI.CrewElement
---@param parent CS.Barotrauma.GUIComponent
---@param prefab CS.Barotrauma.AfflictionPrefab
---@param strength number
function CS.Barotrauma.MedicalClinicUI.CreateCrewAfflictionIcon(healElement, parent, prefab, strength) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param healList CS.Barotrauma.MedicalClinicUI.CrewHealList
---@param info CS.Barotrauma.CharacterInfo
---@param panel CS.Barotrauma.GUIComponent
function CS.Barotrauma.MedicalClinicUI.CreateCrewEntry(parent, healList, info, panel) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.MedicalClinicUI.CreateLeftSidePanel(parent) end

---@private
---@param parent CS.Barotrauma.GUIListBox
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param affliction CS.Barotrauma.MedicalClinic.NetAffliction
---@param healElement CS.Barotrauma.MedicalClinicUI.PendingHealElement
function CS.Barotrauma.MedicalClinicUI.CreatePendingAffliction(parent, crewMember, affliction, healElement) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param healList CS.Barotrauma.MedicalClinicUI.PendingHealList
---@param afflictions CS.Barotrauma.MedicalClinic.NetAffliction[]
function CS.Barotrauma.MedicalClinicUI.CreatePendingHealElement(parent, crewMember, healList, afflictions) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param affliction CS.Barotrauma.MedicalClinic.NetAffliction
---@return CS.Barotrauma.MedicalClinicUI.CreatedPopupAfflictionElement
function CS.Barotrauma.MedicalClinicUI.CreatePopupAffliction(parent, crewMember, affliction) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.MedicalClinicUI.CreateRightSidePanel(parent) end

---@private
function CS.Barotrauma.MedicalClinicUI.CreateUI() end

---@param text string
---@param textBlock CS.Barotrauma.GUITextBlock
---@param bounds CS.Microsoft.Xna.Framework.Rectangle
---@param layoutGroups CS.Barotrauma.GUILayoutGroup[] | nil
function CS.Barotrauma.MedicalClinicUI.EnsureTextDoesntOverflow(text, textBlock, bounds, layoutGroups) end

---@private
---@param result CS.Barotrauma.MedicalClinic.RequestResult
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.MedicalClinicUI.GetErrorText(result) end

---@private
---@return CS.Barotrauma.MedicalClinic.NetCrewMember[]
function CS.Barotrauma.MedicalClinicUI.GetPendingCharacters() end

function CS.Barotrauma.MedicalClinicUI.OnDeselected() end

---@private
function CS.Barotrauma.MedicalClinicUI.OnMedicalClinicUpdated() end

---@private
---@param ... CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.MedicalClinicUI.RecalculateLayouts(...) end

function CS.Barotrauma.MedicalClinicUI.RequestLatestPending() end

---@private
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param location CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MedicalClinicUI.SelectCharacter(crewMember, location) end

---@private
---@param state CS.Barotrauma.MedicalClinicUI.ElementState
---@param elements CS.Barotrauma.GUIComponent[]
function CS.Barotrauma.MedicalClinicUI.ToggleElements(state, elements) end

---@param deltaTime number
function CS.Barotrauma.MedicalClinicUI.Update(deltaTime) end

---@private
---@param healElement CS.Barotrauma.MedicalClinicUI.CrewElement
function CS.Barotrauma.MedicalClinicUI.UpdateAfflictionList(healElement) end

---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
function CS.Barotrauma.MedicalClinicUI.UpdateAfflictions(crewMember) end

function CS.Barotrauma.MedicalClinicUI.UpdateCrewPanel() end

---@private
function CS.Barotrauma.MedicalClinicUI.UpdatePending() end

---@private
---@param element CS.Barotrauma.MedicalClinicUI.PendingHealElement
function CS.Barotrauma.MedicalClinicUI.UpdatePendingAfflictions(element) end

---@private
function CS.Barotrauma.MedicalClinicUI.UpdatePopupAfflictions() end

---@class CS.Barotrauma.MedicalClinicUI.AfflictionElement
---@field Target CS.Barotrauma.MedicalClinic.NetAffliction
---@field UIElement CS.Barotrauma.GUIComponent
---@field UIImage CS.Barotrauma.GUIImage
---@overload fun(target: CS.Barotrauma.MedicalClinic.NetAffliction, element: CS.Barotrauma.GUIComponent, icon: CS.Barotrauma.GUIImage): CS.Barotrauma.MedicalClinicUI.AfflictionElement
CS.Barotrauma.MedicalClinicUI.AfflictionElement = {}

---@class CS.Barotrauma.MedicalClinicUI.CreatedPopupAfflictionElement
---@field AllCreatedElements CS.Barotrauma.GUIComponent[]
---@field MainElement CS.Barotrauma.GUIComponent
---@overload fun(MainElement: CS.Barotrauma.GUIComponent, AllCreatedElements: CS.Barotrauma.GUIComponent[]): CS.Barotrauma.MedicalClinicUI.CreatedPopupAfflictionElement
CS.Barotrauma.MedicalClinicUI.CreatedPopupAfflictionElement = {}

---@class CS.Barotrauma.MedicalClinicUI.CrewElement
---@field AfflictionList CS.Barotrauma.GUIListBox
---@field Afflictions CS.Barotrauma.MedicalClinicUI.AfflictionElement[]
---@field OverflowIndicator CS.Barotrauma.GUIComponent
---@field Target CS.Barotrauma.CharacterInfo
---@field UIElement CS.Barotrauma.GUIComponent
---@overload fun(target: CS.Barotrauma.CharacterInfo, overflowIndicator: CS.Barotrauma.GUIComponent, element: CS.Barotrauma.GUIComponent, afflictionList: CS.Barotrauma.GUIListBox): CS.Barotrauma.MedicalClinicUI.CrewElement
CS.Barotrauma.MedicalClinicUI.CrewElement = {}

---@class CS.Barotrauma.MedicalClinicUI.CrewHealList
---@field HealElements CS.Barotrauma.MedicalClinicUI.CrewElement[]
---@field HealList CS.Barotrauma.GUIListBox
---@field Panel CS.Barotrauma.GUIComponent
---@field TreatAllButton CS.Barotrauma.GUIComponent
---@overload fun(healList: CS.Barotrauma.GUIListBox, panel: CS.Barotrauma.GUIComponent, treatAllButton: CS.Barotrauma.GUIComponent): CS.Barotrauma.MedicalClinicUI.CrewHealList
CS.Barotrauma.MedicalClinicUI.CrewHealList = {}

---@enum CS.Barotrauma.MedicalClinicUI.ElementState
CS.Barotrauma.MedicalClinicUI.ElementState = {
    Enabled = 0,
    Disabled = 1,
}

---@class CS.Barotrauma.MedicalClinicUI.PendingAfflictionElement
---@field Price CS.Barotrauma.GUITextBlock
---@field Target CS.Barotrauma.MedicalClinic.NetAffliction
---@field UIElement CS.Barotrauma.GUIComponent
---@overload fun(target: CS.Barotrauma.MedicalClinic.NetAffliction, element: CS.Barotrauma.GUIComponent, price: CS.Barotrauma.GUITextBlock): CS.Barotrauma.MedicalClinicUI.PendingAfflictionElement
CS.Barotrauma.MedicalClinicUI.PendingAfflictionElement = {}

---@class CS.Barotrauma.MedicalClinicUI.PendingHealElement
---@field AfflictionList CS.Barotrauma.GUIListBox
---@field Afflictions CS.Barotrauma.MedicalClinicUI.PendingAfflictionElement[]
---@field Target CS.Barotrauma.MedicalClinic.NetCrewMember
---@field UIElement CS.Barotrauma.GUIComponent
---@overload fun(target: CS.Barotrauma.MedicalClinic.NetCrewMember, element: CS.Barotrauma.GUIComponent, afflictionList: CS.Barotrauma.GUIListBox): CS.Barotrauma.MedicalClinicUI.PendingHealElement
CS.Barotrauma.MedicalClinicUI.PendingHealElement = {}

---@param target CS.Barotrauma.MedicalClinic.NetAffliction
---@return CS.Barotrauma.MedicalClinicUI.PendingAfflictionElement | nil
function CS.Barotrauma.MedicalClinicUI.PendingHealElement.FindAfflictionElement(target) end

---@class CS.Barotrauma.MedicalClinicUI.PendingHealList
---@field ErrorBlock CS.Barotrauma.GUITextBlock
---@field HealButton CS.Barotrauma.GUIButton
---@field HealElements CS.Barotrauma.MedicalClinicUI.PendingHealElement[]
---@field HealList CS.Barotrauma.GUIListBox
---@field PriceBlock CS.Barotrauma.GUITextBlock
---@overload fun(healList: CS.Barotrauma.GUIListBox, priceBlock: CS.Barotrauma.GUITextBlock, healButton: CS.Barotrauma.GUIButton, errorBlock: CS.Barotrauma.GUITextBlock): CS.Barotrauma.MedicalClinicUI.PendingHealList
CS.Barotrauma.MedicalClinicUI.PendingHealList = {}

---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@return CS.Barotrauma.MedicalClinicUI.PendingHealElement | nil
function CS.Barotrauma.MedicalClinicUI.PendingHealList.FindCrewElement(crewMember) end

---@param newElement CS.Barotrauma.MedicalClinicUI.PendingHealElement
function CS.Barotrauma.MedicalClinicUI.PendingHealList.UpdateElement(newElement) end

---@class CS.Barotrauma.MedicalClinicUI.PopupAffliction
---@field ElementsToDisable CS.Barotrauma.GUIComponent[]
---@field Target CS.Barotrauma.MedicalClinic.NetAffliction
---@field TargetElement CS.Barotrauma.GUIComponent
---@overload fun(elementsToDisable: CS.Barotrauma.GUIComponent[], component: CS.Barotrauma.GUIComponent, target: CS.Barotrauma.MedicalClinic.NetAffliction): CS.Barotrauma.MedicalClinicUI.PopupAffliction
CS.Barotrauma.MedicalClinicUI.PopupAffliction = {}

---@class CS.Barotrauma.MedicalClinicUI.PopupAfflictionList
---@field Afflictions fun(): CS.Barotrauma.MedicalClinicUI.PopupAffliction
---@field ListElement CS.Barotrauma.GUIListBox
---@field Target CS.Barotrauma.MedicalClinic.NetCrewMember
---@field TreatAllButton CS.Barotrauma.GUIButton
---@overload fun(crewMember: CS.Barotrauma.MedicalClinic.NetCrewMember, listElement: CS.Barotrauma.GUIListBox, treatAllButton: CS.Barotrauma.GUIButton): CS.Barotrauma.MedicalClinicUI.PopupAfflictionList
CS.Barotrauma.MedicalClinicUI.PopupAfflictionList = {}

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
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field FailureMessage CS.Barotrauma.LocalizedString
---@field Name CS.Barotrauma.LocalizedString
---@field NeutralResultMessage CS.Barotrauma.LocalizedString
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
--- Minerals spawned by the mission. Note that minerals that were already present in the level may have also been used as targets. Each list of items represents a separate cluster of minerals.
---@field SpawnedResources fun(): CS.Barotrauma.Item[]
---@field State integer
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

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MineralMission.ClientReadInitial(msg) end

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
--- Is the mission at a state at which the only thing left to do is to reach the end of the level?
---@field DisplayAsCompleted boolean
--- Is the mission at a state at which the mission cannot be completed anymore?
---@field DisplayAsFailed boolean
---@field DisplayTargetHudIcons boolean
---@field Expired boolean
---@field Failed boolean
--- Shown if the mission has Failed, or if the mission was not completed successfully and FailureMessage is not defined.
---@field FailureMessage CS.Barotrauma.LocalizedString
---@field HudIconTargets fun(): CS.Barotrauma.Entity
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
---@field ShownMessages fun(): CS.Barotrauma.LocalizedString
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
--- Whether the server determined the mission failed, received at the end of the round. The client can't always determine it itself (e.g. if the mission was failed with ForceFailure by a server-side event).
---@field private failedStateFromServer boolean | nil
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
---@field private shownMessages CS.Barotrauma.LocalizedString[]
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

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Mission.ClientRead(msg) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Mission.ClientReadInitial(msg) end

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
---@param header CS.Barotrauma.LocalizedString
---@param message CS.Barotrauma.LocalizedString
function CS.Barotrauma.Mission.CreateMessageBox(header, message) end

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

---@return CS.Microsoft.Xna.Framework.Color
---@overload fun(difficulty: integer): CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Mission.GetDifficultyColor() end

---@return CS.Barotrauma.RichString
function CS.Barotrauma.Mission.GetDifficultyToolTipText() end

--- Get the final reward, taking talent bonuses into account if the mission has concluded and the talents modified the reward accordingly.
---@param sub CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.Mission.GetFinalReward(sub) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.HumanPrefab
function CS.Barotrauma.Mission.GetHumanPrefabFromElement(element) end

--- Returns the full reward text of the mission (e.g. "Reward: 2,000 mk" or "Reward: 500 mk x 2 (out of max 5) = 1,000 mk")
---@param sub CS.Barotrauma.Submarine
---@return CS.Barotrauma.RichString
function CS.Barotrauma.Mission.GetMissionRewardText(sub) end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Mission.GetOverrideMusicType() end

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

---@return CS.Barotrauma.RichString
function CS.Barotrauma.Mission.GetReputationRewardText() end

--- Calculates the available monetary reward, taking into account universal modifiers such as campaign settings.
---@param sub CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.Mission.GetReward(sub) end

--- Returns the amount of marks you get from the reward (e.g. "3,000 mk")
---@protected
---@param sub CS.Barotrauma.Submarine
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Mission.GetRewardAmountText(sub) end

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

---@param failed boolean
function CS.Barotrauma.Mission.SetFailedStateFromServer(failed) end

---@param path fun(): CS.Barotrauma.Location
function CS.Barotrauma.Mission.SetPathToDestination(path) end

---@return boolean
function CS.Barotrauma.Mission.ShouldBeRemovedFromLocation() end

---@protected
---@param missionState integer
function CS.Barotrauma.Mission.ShowMessage(missionState) end

---@private
---@param header CS.Barotrauma.LocalizedString
---@param message CS.Barotrauma.LocalizedString
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Mission.ShowMessageBoxWhenRoundSummaryIsNotActive(header, message) end

---@private
---@param missionState integer
function CS.Barotrauma.Mission.ShowMessageProjSpecific(missionState) end

function CS.Barotrauma.Mission.ShowMissionStartMessageIfNeeded() end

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
---@field DisplayTargetHudIcons boolean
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
---@field HasPortraits boolean
---@field Headers CS.Barotrauma.LocalizedString[]
---@field HudIcon CS.Barotrauma.Sprite
---@field HudIconColor CS.Microsoft.Xna.Framework.Color
---@field HudIconMaxDistance number
---@field Icon CS.Barotrauma.Sprite
---@field IconColor CS.Microsoft.Xna.Framework.Color
--- Missions that aren't shown in menus can't be selected by the player, so they (and side objectives) are always selected automatically when available in a level.
---@field IsSelectedAutomatically boolean
--- Makes the mission not count for the maximum mission limit, and forces it to always be selected when it's available in a level.
---@field IsSideObjective boolean
---@field LoadSubmarines boolean
---@field MapIcon CS.Barotrauma.Sprite
---@field MapIconColor CS.Microsoft.Xna.Framework.Color
---@field MapIconScale number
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
---@field ProgressBarColor CS.Microsoft.Xna.Framework.Color
---@field ProgressBarLabel CS.Barotrauma.LocalizedString
---@field PulsateMapIcon boolean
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
---@field RotateMapIcon boolean
--- Should the arrival time (time after which the mission completes/fails) be shown on the campaign map? Only relevant if ShowOnMap is true.
---@field ShowArrivalTime boolean
--- Should the success/failure icon be shown on the mission in the round summary and tab menu? Can be disabled on missions where success/failure is not clear-cut from the player's point of view (e.g. encountering a neutral submarine that continues its journey counts as a failure).
---@field ShowCompletionState boolean
---@field ShowEndMessage CS.Barotrauma.MissionPrefab.CompletionCondition
--- Note: use ShowInMenus to get the state of the mission to be taken into account for missions that are only shown after reaching a certain state.
---@field ShowInMenus boolean
--- If set, the mission will be shown in menus after it reaches this state.
---@field ShowInMenusAfterReachingState integer
---@field ShowOffScreenIndicator boolean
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
---@field private hudIcon CS.Barotrauma.Sprite
---@field private hudIconColor CS.Microsoft.Xna.Framework.Color | nil
---@field private originalElement CS.Barotrauma.ContentXElement
---@field private overrideMusicOnState table<integer, CS.Barotrauma.Identifier>
---@field private portraits CS.Barotrauma.Sprite[]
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
function CS.Barotrauma.MissionPrefab.DisposeProjectSpecific() end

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

---@param state integer
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.MissionPrefab.GetOverrideMusicType(state) end

---@param randomSeed integer
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.MissionPrefab.GetPortrait(randomSeed) end

---@param subElement CS.Barotrauma.ContentXElement
---@param variantOf CS.Barotrauma.MissionPrefab
---@return string
function CS.Barotrauma.MissionPrefab.GetTexturePath(subElement, variantOf) end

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

---@private
---@param element CS.Barotrauma.ContentXElement
---@param variantOf CS.Barotrauma.MissionPrefab
function CS.Barotrauma.MissionPrefab.ParseConfigElementClient(element, variantOf) end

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

---@class CS.Barotrauma.ModDownloadScreen: CS.Barotrauma.Screen
---@field DownloadedPackages fun(): CS.Barotrauma.ContentPackage
---@field private confirmDownload boolean
---@field private currentDownload CS.Barotrauma.Networking.ServerContentPackage
---@field private downloadedPackages CS.Barotrauma.ContentPackage[]
---@field private pendingDownloads fun(): CS.Barotrauma.Networking.ServerContentPackage
---@field private waitingToEnablePackages boolean
---@overload fun(): CS.Barotrauma.ModDownloadScreen
CS.Barotrauma.ModDownloadScreen = {}

---@package
---@param transfer CS.Barotrauma.Networking.FileReceiver.FileTransferIn
function CS.Barotrauma.ModDownloadScreen.CurrentDownloadFinished(transfer) end

---@private
function CS.Barotrauma.ModDownloadScreen.DeletePrevDownloads() end

---@private
function CS.Barotrauma.ModDownloadScreen.DisconnectFromServer() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.ModDownloadScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
---@param errorMsg string
---@param analyticsId string
function CS.Barotrauma.ModDownloadScreen.LogAndThrowException(errorMsg, analyticsId) end

---@private
function CS.Barotrauma.ModDownloadScreen.RefreshAndSelectLobby() end

function CS.Barotrauma.ModDownloadScreen.Reset() end

function CS.Barotrauma.ModDownloadScreen.Select() end

---@param deltaTime number
function CS.Barotrauma.ModDownloadScreen.Update(deltaTime) end

--- Represents a mod project and provides functionality for constructing and saving content packages at runtime.
---@class CS.Barotrauma.ModProject
---@field AllFiles fun(): CS.Barotrauma.ModProject.File
---@field ExpectedHash CS.Barotrauma.Md5Hash
---@field Files fun(): CS.Barotrauma.ModProject.File
---@field Groups fun(): CS.Barotrauma.ModProject.Group
---@field Name string
---@field AccentColor CS.Microsoft.Xna.Framework.Color
---@field AltNames string[]
---@field InstallTime CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
---@field IsCore boolean
---@field ModVersion string
---@field SteamDlcAppId CS.Barotrauma.Option<CS.Steamworks.AppId>
---@field UgcId CS.Barotrauma.Option<CS.Barotrauma.ContentPackageId>
---@field private dependencies CS.Barotrauma.ContentPackage.Dependency[]
---@field private files CS.Barotrauma.ModProject.File[]
---@field private groups CS.Barotrauma.ModProject.Group[]
---@field private name string
---@overload fun(): CS.Barotrauma.ModProject
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage): CS.Barotrauma.ModProject
CS.Barotrauma.ModProject = {}

---@param file CS.Barotrauma.ModProject.File
---@param group CS.Barotrauma.ModProject.Group
function CS.Barotrauma.ModProject.AddFile(file, group) end

function CS.Barotrauma.ModProject.DiscardHashAndInstallTime() end

---@param file CS.Barotrauma.ModProject.File
---@return CS.Barotrauma.ModProject.Group
function CS.Barotrauma.ModProject.FindFileGroup(file) end

---@param file CS.Barotrauma.ModProject.File
---@return boolean
function CS.Barotrauma.ModProject.HasFile(file) end

---@param modVersion string
---@return string
function CS.Barotrauma.ModProject.IncrementModVersion(modVersion) end

---@param file CS.Barotrauma.ModProject.File
function CS.Barotrauma.ModProject.RemoveFile(file) end

---@param path string
---@param catchUnauthorizedAccessExceptions? boolean
function CS.Barotrauma.ModProject.Save(path, catchUnauthorizedAccessExceptions) end

---@return CS.System.Xml.Linq.XDocument
function CS.Barotrauma.ModProject.ToXDocument() end

---@class CS.Barotrauma.ModProject.File
---@field ContentName string
---@field Path string
---@field Type CS.System.Type
---@overload fun(f: CS.Barotrauma.ContentFile): CS.Barotrauma.ModProject.File
---@overload fun(path: string, type: CS.System.Type): CS.Barotrauma.ModProject.File
CS.Barotrauma.ModProject.File = {}

---@param file CS.Barotrauma.ContentFile
---@return CS.Barotrauma.ModProject.File
function CS.Barotrauma.ModProject.File.FromContentFile(file) end

---@param path string
---@param type CS.System.Type
---@return CS.Barotrauma.ModProject.File
function CS.Barotrauma.ModProject.File.FromPath(path, type) end

---@param otherFile CS.Barotrauma.ModProject.File
---@return boolean
function CS.Barotrauma.ModProject.File.IsSameFile(otherFile) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.ModProject.File.ToXElement() end

---@class CS.Barotrauma.ModProject.Group
---@field Conditionals CS.Barotrauma.ContentPackage.FileConditional[]
---@field Files CS.Barotrauma.ModProject.File[]
---@overload fun(fileGroup: CS.Barotrauma.ContentPackage.FileGroup): CS.Barotrauma.ModProject.Group
CS.Barotrauma.ModProject.Group = {}

---@param file CS.Barotrauma.ContentPackage.FileGroup
---@return CS.Barotrauma.ModProject.Group
function CS.Barotrauma.ModProject.Group.FromFileGroup(file) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.ModProject.Group.ToXElement() end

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
---@param client CS.Barotrauma.Networking.Client
---@return string
function CS.Barotrauma.ModUtils.Client.GetSteamId(client) end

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
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field private allMonsters CS.Barotrauma.Character[]
---@field private currentWaveIndex integer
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
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.MonsterMission
CS.Barotrauma.MonsterMission = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MonsterMission.ClientReadInitial(msg) end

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

---@enum CS.Barotrauma.MouseButton
CS.Barotrauma.MouseButton = {
    PrimaryMouse = 0,
    SecondaryMouse = 1,
    MiddleMouse = 2,
    MouseButton4 = 3,
    MouseButton5 = 4,
    MouseWheelUp = 5,
    MouseWheelDown = 6,
    None = -1,
}

---@class CS.Barotrauma.MultiPlayerCampaign: CS.Barotrauma.CampaignMode
---@field CampaignID integer
---@field LastSaveID integer
---@field Paused boolean
---@field PendingSaveID integer
---@field PersonalWallet CS.Barotrauma.Wallet
---@field RoundID integer
---@field Wallet CS.Barotrauma.Wallet
---@field SuppressStateSending boolean
---@field private lastSaveID integer
---@field private lastUpdateID table<CS.Barotrauma.MultiPlayerCampaign.NetFlags, integer>
---@field private pendingSaveID integer
--- Stores received from the server that are more recent than a save we don't have yet, applied once that save has been loaded (see ApplyPendingStores).
---@field private pendingStores CS.System.ValueTuple<integer, integer, CS.System.Xml.Linq.XElement> | nil
--- How close a player needs to be to an NPC offering a campaign interaction (InteractionType) for the server to accept the changes made through it (such as store purchases). Larger than the default max interaction distance to give legit clients some leeway if their position is a bit off.
---@field MaxCampaignInteractionDistance number
---@field private currentCampaignID integer
---@overload fun(settings: CS.Barotrauma.CampaignSettings): CS.Barotrauma.MultiPlayerCampaign
CS.Barotrauma.MultiPlayerCampaign = {}

--- Applies the stores received while the save they're more recent than was still being loaded, called after loading a save.
function CS.Barotrauma.MultiPlayerCampaign.ApplyPendingStores() end

---@private
---@param locationIndex integer
---@param storesElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.MultiPlayerCampaign.ApplyStores(locationIndex, storesElement) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MultiPlayerCampaign.ClientRead(msg) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MultiPlayerCampaign.ClientReadCrew(msg) end

---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MultiPlayerCampaign.ClientReadMoney(inc) end

--- The server rejected our store changes, which we've already applied on our end. Mark us being behind on that store data, so the server sends us its state.
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MultiPlayerCampaign.ClientReadStoreChangesRejected(inc) end

--- Replaces the stores at the current location with those of the server.
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MultiPlayerCampaign.ClientReadStores(inc) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.MultiPlayerCampaign.ClientWrite(msg) end

---@private
function CS.Barotrauma.MultiPlayerCampaign.CreateButtons() end

function CS.Barotrauma.MultiPlayerCampaign.DecrementAllLastUpdateIds() end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.MultiPlayerCampaign.DoInitialCameraTransition() end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
---@overload fun(transitionType: CS.Barotrauma.CampaignMode.TransitionType, newLevel: CS.Barotrauma.LevelData, leavingSub: CS.Barotrauma.Submarine, mirror: boolean): fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.MultiPlayerCampaign.DoLevelTransition() end

---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
function CS.Barotrauma.MultiPlayerCampaign.End(transitionType) end

---@protected
function CS.Barotrauma.MultiPlayerCampaign.EndCampaignProjSpecific() end

---@param client CS.Barotrauma.Networking.Client
---@return integer
function CS.Barotrauma.MultiPlayerCampaign.GetBalance(client) end

---@return CS.Barotrauma.SubmarineInfo[]
function CS.Barotrauma.MultiPlayerCampaign.GetCampaignSubs() end

---@return string
function CS.Barotrauma.MultiPlayerCampaign.GetCharacterDataPathForLoading() end

---@return string
function CS.Barotrauma.MultiPlayerCampaign.GetCharacterDataPathForSaving() end

---@param loadPath string
---@return string
function CS.Barotrauma.MultiPlayerCampaign.GetCharacterDataSavePath(loadPath) end

---@param flag CS.Barotrauma.MultiPlayerCampaign.NetFlags
---@return integer
function CS.Barotrauma.MultiPlayerCampaign.GetLastUpdateIdForFlag(flag) end

---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.Wallet
function CS.Barotrauma.MultiPlayerCampaign.GetWallet(client) end

function CS.Barotrauma.MultiPlayerCampaign.HUDScaleChanged() end

---@param character CS.Barotrauma.Character
---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@param maxDistance? number
---@return boolean
function CS.Barotrauma.MultiPlayerCampaign.HasCampaignInteractionAvailable(character, interactionType, maxDistance) end

function CS.Barotrauma.MultiPlayerCampaign.IncrementAllLastUpdateIds() end

---@param flag CS.Barotrauma.MultiPlayerCampaign.NetFlags
function CS.Barotrauma.MultiPlayerCampaign.IncrementLastUpdateIdForFlag(flag) end

function CS.Barotrauma.MultiPlayerCampaign.InitCampaignUI() end

---@private
function CS.Barotrauma.MultiPlayerCampaign.InitProjSpecific() end

--- Loads the campaign from an XML element. Creates the map if it hasn't been created yet, otherwise updates the state of the map.
---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.MultiPlayerCampaign.Load(element) end

---@protected
function CS.Barotrauma.MultiPlayerCampaign.LoadInitialLevel() end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.MultiPlayerCampaign
function CS.Barotrauma.MultiPlayerCampaign.LoadNew(element) end

---@param filePath string
function CS.Barotrauma.MultiPlayerCampaign.LoadState(filePath) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
function CS.Barotrauma.MultiPlayerCampaign.ReadPurchasedItems(msg, sender) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.SoldItem[]>
function CS.Barotrauma.MultiPlayerCampaign.ReadSoldItems(msg) end

---@param element CS.System.Xml.Linq.XElement
---@param isSavingOnLoading boolean
function CS.Barotrauma.MultiPlayerCampaign.Save(element, isSavingOnLoading) end

---@param flag CS.Barotrauma.MultiPlayerCampaign.NetFlags
---@param id integer
function CS.Barotrauma.MultiPlayerCampaign.SetLastUpdateIdForFlag(flag, id) end

--- Switch to the server's round. Campaign updates received for a different round are acknowledged without applying them (see ShouldApply in IReadMessage)), so mark us being behind on all data to make the server resend its current state. Otherwise e.g. a client joining mid-round would never get the store and mission state sent before it finished loading.
---@param roundId integer
function CS.Barotrauma.MultiPlayerCampaign.SetRoundID(roundId) end

function CS.Barotrauma.MultiPlayerCampaign.Start() end

---@param saveFiles CS.Barotrauma.CampaignMode.SaveInfo[]
function CS.Barotrauma.MultiPlayerCampaign.StartCampaignSetup(saveFiles) end

---@param mapSeed string
---@param settings CS.Barotrauma.CampaignSettings
---@return CS.Barotrauma.MultiPlayerCampaign
function CS.Barotrauma.MultiPlayerCampaign.StartNew(mapSeed, settings) end

---@protected
---@param client CS.Barotrauma.Networking.Client
---@param price integer
---@return boolean
function CS.Barotrauma.MultiPlayerCampaign.TryDeductFunds(client, price) end

---@protected
---@param deltaTime number
function CS.Barotrauma.MultiPlayerCampaign.UpdateGameModeSpecific(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.MultiPlayerCampaign.UpdateWhilePaused(deltaTime) end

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

---@class CS.Barotrauma.MultiPlayerCampaignSetupUI: CS.Barotrauma.CampaignSetupUI
---@field LoadGameMenuVisible boolean
---@field private campaignSettingElements CS.Barotrauma.CampaignSetupUI.CampaignSettingElements
---@field private deleteMpSaveButton CS.Barotrauma.GUIButton
---@field private prevInitialMoney integer
---@field private rollbackSaveButton CS.Barotrauma.GUIButton
---@field private PleaseWaitUserData string
---@overload fun(newGameContainer: CS.Barotrauma.GUIComponent, loadGameContainer: CS.Barotrauma.GUIComponent, saveFiles: CS.Barotrauma.CampaignMode.SaveInfo[]): CS.Barotrauma.MultiPlayerCampaignSetupUI
CS.Barotrauma.MultiPlayerCampaignSetupUI = {}

---@param saveFiles fun(): CS.Barotrauma.CampaignMode.SaveInfo
function CS.Barotrauma.MultiPlayerCampaignSetupUI.CreateLoadMenu(saveFiles) end

---@param message CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MultiPlayerCampaignSetupUI.OnBackupIndicesReceived(message) end

---@private
---@param savePath string
function CS.Barotrauma.MultiPlayerCampaignSetupUI.RequestBackupIndexData(savePath) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param obj any
---@return boolean
function CS.Barotrauma.MultiPlayerCampaignSetupUI.SelectSaveFile(component, obj) end

---@param button CS.Barotrauma.GUIButton
---@param userdata any
---@return boolean
function CS.Barotrauma.MultiPlayerCampaignSetupUI.StartGameClicked(button, userdata) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.MultiPlayerCampaignSetupUI.ViewBackupSaveMenu(button, obj) end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.MultiPlayerCampaignSetupUI.WaitForCampaignSetup() end

---@class CS.Barotrauma.MultiplayerPreferences
---@field Instance CS.Barotrauma.MultiplayerPreferences
---@field BeardIndex integer
---@field FaceAttachmentIndex integer
---@field FacialHairColor CS.Microsoft.Xna.Framework.Color
---@field HairColor CS.Microsoft.Xna.Framework.Color
---@field HairIndex integer
---@field JobPreferences CS.Barotrauma.MultiplayerPreferences.JobPreference[]
---@field MoustacheIndex integer
---@field PlayerName string
---@field SkinColor CS.Microsoft.Xna.Framework.Color
---@field TagSet fun(): CS.Barotrauma.Identifier
---@field TeamPreference CS.Barotrauma.CharacterTeamType
---@overload fun(): CS.Barotrauma.MultiplayerPreferences
---@overload fun(elements: (fun(): CS.System.Xml.Linq.XElement)): CS.Barotrauma.MultiplayerPreferences
CS.Barotrauma.MultiplayerPreferences = {}

---@param other fun(): CS.Barotrauma.MultiplayerPreferences.JobPreference
---@return boolean
function CS.Barotrauma.MultiplayerPreferences.AreJobPreferencesEqual(other) end

---@param ... CS.System.Xml.Linq.XElement
function CS.Barotrauma.MultiplayerPreferences.Init(...) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.MultiplayerPreferences.SaveTo(element) end

---@class CS.Barotrauma.MultiplayerPreferences.JobPreference
---@field JobIdentifier CS.Barotrauma.Identifier
---@field Variant integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.MultiplayerPreferences.JobPreference
---@overload fun(jobIdentifier: CS.Barotrauma.Identifier, variant: integer): CS.Barotrauma.MultiplayerPreferences.JobPreference
CS.Barotrauma.MultiplayerPreferences.JobPreference = {}

---@param obj any
---@return boolean
---@overload fun(other: CS.Barotrauma.MultiplayerPreferences.JobPreference): boolean
function CS.Barotrauma.MultiplayerPreferences.JobPreference.Equals(obj) end

---@return integer
function CS.Barotrauma.MultiplayerPreferences.JobPreference.GetHashCode() end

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
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field State integer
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

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.NestMission.ClientReadInitial(msg) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.NestMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.NestMission.EndMissionSpecific(completed) end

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

---@class CS.Barotrauma.NetCollection<T>
---@field Array T[]
---@field Empty fun(): T
---@overload fun(Array: T[]): fun(): T
---@overload fun(...: T): fun(): T
CS.Barotrauma.NetCollection = {}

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
---@field AFKSelected boolean
---@field CampaignCharacterDiscarded boolean
---@field CampaignFrame CS.Barotrauma.GUIFrame
---@field CampaignSetupFrame CS.Barotrauma.GUIFrame
---@field CharacterAppearanceCustomizationMenu CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu
---@field CharacterNameBox CS.Barotrauma.GUITextBox
---@field ChatInput CS.Barotrauma.GUITextBox
---@field EndButton CS.Barotrauma.GUIButton
---@field Favorite CS.Barotrauma.GUITickBox
---@field FileTransferFrame CS.Barotrauma.GUIComponent
---@field FileTransferProgressBar CS.Barotrauma.GUIProgressBar
---@field FileTransferProgressText CS.Barotrauma.GUITextBlock
---@field FileTransferTitle CS.Barotrauma.GUITextBlock
---@field HighlightedModeIndex integer
---@field JobInfoFrame CS.Barotrauma.GUIButton
---@field JobList CS.Barotrauma.GUIListBox
---@field JobPreferenceContainer CS.Barotrauma.GUIFrame
---@field JobPreferences CS.Barotrauma.JobVariant[]
---@field JobSelectionFrame CS.Barotrauma.GUIFrame
---@field LastUpdateID integer
---@field LevelSeed string
---@field LevelSeedBox CS.Barotrauma.GUITextBox
---@field LogButtons CS.Barotrauma.GUILayoutGroup
---@field MissionTypeFrame CS.Barotrauma.GUIFrame
---@field MissionTypes fun(): CS.Barotrauma.Identifier
---@field ModeList CS.Barotrauma.GUIListBox
--- Size of the outer border of the panels (= empty area round the contents of the panel)
---@field private PanelBorderSize integer
---@field PermadeathMode boolean
---@field PermanentlyDead boolean
---@field PlayerFrame CS.Barotrauma.GUIButton
---@field QuitCampaignButton CS.Barotrauma.GUIButton
---@field ReadyToStartBox CS.Barotrauma.GUITickBox
---@field SelectedMode CS.Barotrauma.GameModePreset
---@field SelectedModeIndex integer
---@field SelectedShuttle CS.Barotrauma.SubmarineInfo
---@field ServerMessageButton CS.Barotrauma.GUIButton
---@field SettingsButton CS.Barotrauma.GUIButton
---@field ShuttleList CS.Barotrauma.GUIDropDown
---@field Spectating boolean
---@field StartButton CS.Barotrauma.GUIButton
---@field SubList CS.Barotrauma.GUIListBox
---@field SubVisibilityButton CS.Barotrauma.GUIButton
---@field private TeamPreference CS.Barotrauma.CharacterTeamType
---@field TeamPreferenceListBox CS.Barotrauma.GUIListBox
---@field UsingShuttle boolean
---@field CampaignSetupUI CS.Barotrauma.MultiPlayerCampaignSetupUI
---@field FailedCampaignSubs CS.Barotrauma.NetLobbyScreen.FailedSubInfo[]
---@field FailedOwnedSubs CS.Barotrauma.NetLobbyScreen.FailedSubInfo[]
---@field FailedSelectedEnemySub CS.Barotrauma.NetLobbyScreen.FailedSubInfo | nil
---@field FailedSelectedShuttle CS.Barotrauma.NetLobbyScreen.FailedSubInfo | nil
---@field FailedSelectedSub CS.Barotrauma.NetLobbyScreen.FailedSubInfo | nil
---@field PlayerList CS.Barotrauma.GUIListBox
---@field SelectedEnemySub CS.Barotrauma.SubmarineInfo
---@field SelectedSub CS.Barotrauma.SubmarineInfo
---@field Team1Count integer
---@field Team2Count integer
---@field private afkBox CS.Barotrauma.GUITickBox
---@field private appearanceButton CS.Barotrauma.GUIButton
---@field private appearanceFrame CS.Barotrauma.GUIFrame
---@field private autoRestartBox CS.Barotrauma.GUITickBox
---@field private autoRestartText CS.Barotrauma.GUITextBlock
---@field private autoRestartTimer number
---@field private backgroundSprite CS.Barotrauma.Sprite
---@field private botSettingsElements CS.Barotrauma.GUIComponent[]
---@field private campaignCharacterInfo CS.Barotrauma.CharacterInfo
---@field private campaignDisabledElements CS.Barotrauma.GUIComponent[]
---@field private campaignHiddenElements CS.Barotrauma.GUIComponent[]
---@field private changesPendingText CS.Barotrauma.GUIComponent
---@field private characterInfoFrame CS.Barotrauma.GUIFrame
---@field private chatBox CS.Barotrauma.GUIListBox
---@field private chatInput CS.Barotrauma.GUITextBox
--- Tab buttons above the chat panel (chat and server log tabs)
---@field private chatPanelTabButtons CS.Barotrauma.GUIButton[]
---@field private chatRow CS.Barotrauma.GUILayoutGroup
---@field private chatSelector CS.Barotrauma.GUIDropDown
---@field private chatTabButton CS.Barotrauma.GUIButton
--- Elements that can only be used by the host or people with server settings management permissions (but are visible to everyone)
---@field private clientDisabledElements CS.Barotrauma.GUIComponent[]
--- Elements that are only visible to the host or people with server settings management permissions
---@field private clientHiddenElements CS.Barotrauma.GUIComponent[]
---@field private createPendingChangesText boolean
---@field private disembarkPerkDisabledDisclaimer CS.Barotrauma.GUIComponent
---@field private disembarkPerkFooterText CS.Barotrauma.GUITextBlock
---@field private disembarkPerkSettingList CS.Barotrauma.GUIListBox
---@field private disembarkPerkSettings CS.Barotrauma.GUIComponent[]
---@field private gameModeSettingsContent CS.Barotrauma.GUIFrame
---@field private gameModeSettingsLayout CS.Barotrauma.GUILayoutGroup
---@field private ironmanDisabledRespawnSettings CS.Barotrauma.GUIComponent[]
--- Used to prevent disembarkPerkSettingList.AfterSelected from firing when the server settings are updated.
---@field private isUpdatingPerks boolean
---@field private jobPreferencesButton CS.Barotrauma.GUIButton
---@field private joinOnGoingRoundButton CS.Barotrauma.GUIButton
---@field private lastUpdateID integer
---@field private levelDifficultySlider CS.Barotrauma.GUIScrollBar
---@field private levelSeed string
---@field private micCheckTimer number
---@field private micIcon CS.Barotrauma.GUIImage
---@field private micIconStyle CS.Barotrauma.Identifier
---@field private midRoundRespawnSettings CS.Barotrauma.GUIComponent[]
---@field private missionTypeList CS.Barotrauma.GUIListBox
---@field private missionTypeTickBoxes CS.Barotrauma.GUITickBox[]
---@field private noPerksAvailableDisclaimer CS.Barotrauma.GUIComponent
---@field private outpostDropdown CS.Barotrauma.GUIDropDown
---@field private outpostDropdownUpToDate boolean
---@field private permadeathDisabledRespawnSettings CS.Barotrauma.GUIComponent[]
---@field private permadeathEnabledRespawnSettings CS.Barotrauma.GUIComponent[]
---@field private playStyleIconContainer CS.Barotrauma.GUIComponent
---@field private playerInfoContent CS.Barotrauma.GUILayoutGroup
---@field private playstyleText CS.Barotrauma.GUITextBlock
---@field private prevIsPublic boolean | nil
---@field private prevPlayStyle CS.Barotrauma.Networking.PlayStyle | nil
---@field private prevResolutionForJobSelectionFrame CS.Microsoft.Xna.Framework.Point
---@field private publicOrPrivateText CS.Barotrauma.GUITextBlock
---@field private pvpOnlyElements CS.Barotrauma.GUIComponent[]
---@field private pvpTeamChoiceMiddleButton CS.Barotrauma.GUITextBlock
---@field private pvpTeamChoiceTeam1 CS.Barotrauma.GUITextBlock
---@field private pvpTeamChoiceTeam2 CS.Barotrauma.GUITextBlock
---@field private respawnIntervalElement CS.Barotrauma.GUIComponent
---@field private respawnModeLabel CS.Barotrauma.GUITextBlock
---@field private respawnModeSelection CS.Barotrauma.GUISelectionCarousel<CS.Barotrauma.Networking.RespawnMode>
---@field private respawnSettings CS.Barotrauma.GUIComponent[]
---@field private respawnTabButton CS.Barotrauma.GUIButton
--- Contains the elements that control starting the round (start button, spectate button, "ready to start" tickbox)
---@field private roundControlsHolder CS.Barotrauma.GUILayoutGroup
---@field private selectedModeIndex integer
---@field private serverLogBox CS.Barotrauma.GUIListBox
---@field private serverLogFilter CS.Barotrauma.GUITextBox
---@field private serverLogFilterTicks CS.Barotrauma.GUIListBox
---@field private serverLogReverseButton CS.Barotrauma.GUIButton
---@field private settingAssignedComponents table<CS.Barotrauma.GUIComponent, string>
---@field private shuttleTickBox CS.Barotrauma.GUITickBox
---@field private spectateBox CS.Barotrauma.GUITickBox
---@field private subPreviewContainer CS.Barotrauma.GUIComponent
---@field private subSearchBox CS.Barotrauma.GUITextBox
---@field private traitorDangerGroup CS.Barotrauma.GUILayoutGroup
---@field private traitorElements CS.Barotrauma.GUIComponent[]
---@field private traitorProbabilitySlider CS.Barotrauma.GUIScrollBar
---@field private upgradesTabButton CS.Barotrauma.GUIButton
---@field private visibilityMenuOrder CS.Barotrauma.SubmarineInfo[]
---@field CoalitionIconUserData string
---@field private MainPanelWidth number
---@field private MicCheckInterval number
--- Spacing between different elements in the panels
---@field private PanelSpacing number
---@field PleaseWaitPopupUserData string
---@field private RoundStartWarningBoxUserData string
---@field SeparatistsIconUserData string
---@field private SidePanelWidth number
---@field TeamChatSelected boolean
---@field private jobVariantTooltip CS.Barotrauma.GUIComponent
---@overload fun(): CS.Barotrauma.NetLobbyScreen
CS.Barotrauma.NetLobbyScreen = {}

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param jobPrefab CS.Barotrauma.JobPrefab
---@param team CS.Barotrauma.CharacterTeamType
---@param isPvPMode boolean
---@param selectedByPlayer boolean
---@return CS.Barotrauma.GUIImage[]
function CS.Barotrauma.NetLobbyScreen.AddJobSpritesToGUIComponent(parent, jobPrefab, team, isPvPMode, selectedByPlayer) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.NetLobbyScreen.AddPlayer(client) end

---@private
---@param subList CS.Barotrauma.GUIComponent
---@param sub CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.NetLobbyScreen.AddSubmarine(subList, sub) end

function CS.Barotrauma.NetLobbyScreen.AddToGUIUpdateList() end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param settingName string
function CS.Barotrauma.NetLobbyScreen.AssignComponentToServerSetting(component, settingName) end

function CS.Barotrauma.NetLobbyScreen.AssignComponentsToServerSettings() end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.NetLobbyScreen.BanPlayer(client) end

---@param serverSubmarine CS.Barotrauma.SubmarineInfo
---@param deliveryData CS.Barotrauma.NetLobbyScreen.SubmarineDeliveryData
---@return boolean
function CS.Barotrauma.NetLobbyScreen.CheckIfCampaignSubMatches(serverSubmarine, deliveryData) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.CloseJobInfo(button, obj) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.ClosePlayerFrame(button, userData) end

function CS.Barotrauma.NetLobbyScreen.CloseStartRoundWarning() end

---@private
---@param bottomBar CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateBottomPanelContents(bottomBar) end

---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateChangesPendingFrame(parent) end

---@private
function CS.Barotrauma.NetLobbyScreen.CreateChangesPendingText() end

---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateDisembarkPointPanel(parent) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateGameModeDropdown(parent) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateGameModePanel(parent) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateGameModeSettingsPanel(parent) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateGeneralSettingsPanel(parent) end

---@private
---@param jobPrefab CS.Barotrauma.JobVariant
---@param variantIndex integer
---@param variantCount integer
---@param slot CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIButton
function CS.Barotrauma.NetLobbyScreen.CreateJobVariantButton(jobPrefab, variantIndex, variantCount, slot) end

---@private
---@param jobPrefab CS.Barotrauma.JobPrefab
---@param team CS.Barotrauma.CharacterTeamType
---@param variant integer
---@param isPvPMode boolean
---@param parentSlot CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateJobVariantTooltip(jobPrefab, team, variant, isPvPMode, parentSlot) end

---@param parent CS.Barotrauma.GUIComponent
---@param labelTag string
---@param numElements integer
---@param toolTipTag string
---@return CS.Barotrauma.GUIDropDown
function CS.Barotrauma.NetLobbyScreen.CreateLabeledDropdown(parent, labelTag, numElements, toolTipTag) end

---@param parent CS.Barotrauma.GUIComponent
---@param labelTag string
---@param min integer
---@param max integer
---@param toolTipTag string
---@param font CS.Barotrauma.GUIFont
---@return CS.Barotrauma.GUINumberInput
function CS.Barotrauma.NetLobbyScreen.CreateLabeledNumberInput(parent, labelTag, min, max, toolTipTag, font) end

---@param parent CS.Barotrauma.GUIComponent
---@param headerTag string
---@param valueLabelTag string
---@param tooltipTag string
---@param step number | nil
---@param range CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIScrollBar
---@return CS.Barotrauma.GUITextBlock
---@overload fun(parent: CS.Barotrauma.GUIComponent, headerTag: string, valueLabelTag: string, tooltipTag: string, step: (number | nil), range: (CS.Microsoft.Xna.Framework.Vector2 | nil)): CS.Barotrauma.GUIComponent, CS.Barotrauma.GUIScrollBar, CS.Barotrauma.GUITextBlock, CS.Barotrauma.GUITextBlock
function CS.Barotrauma.NetLobbyScreen.CreateLabeledSlider(parent, headerTag, valueLabelTag, tooltipTag, step, range) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.NetLobbyScreen.CreateModerationContextMenu(client) end

---@param parent CS.Barotrauma.GUIComponent
---@param createPendingText? boolean
---@param alwaysAllowEditing? boolean
function CS.Barotrauma.NetLobbyScreen.CreatePlayerFrame(parent, createPendingText, alwaysAllowEditing) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateServerInfoContents(parent) end

---@private
---@param serverName string
---@param message string
function CS.Barotrauma.NetLobbyScreen.CreateServerMessagePopup(serverName, message) end

---@private
---@param rightPanel CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateSidePanelContents(rightPanel) end

---@param textTag string
---@param parent CS.Barotrauma.GUIComponent
---@param toolTipTag string
---@return CS.Barotrauma.GUITextBlock
function CS.Barotrauma.NetLobbyScreen.CreateSubHeader(textTag, parent, toolTipTag) end

---@private
---@param sub CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.NetLobbyScreen.CreateSubPreview(sub) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param subInfo CS.Barotrauma.SubmarineInfo
---@param subTextBlock CS.Barotrauma.GUITextBlock
---@param subList CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateSubmarineClassText(parent, subInfo, subTextBlock, subList) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateSubmarineInfoPanel(parent) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.CreateSubmarineListPanel(parent) end

---@private
function CS.Barotrauma.NetLobbyScreen.CreateSubmarineVisibilityMenu() end

function CS.Barotrauma.NetLobbyScreen.Deselect() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.NetLobbyScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param ... CS.Barotrauma.GUIComponent
---@return fun(arg1: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, arg2: CS.Barotrauma.GUICustomComponent)
---@overload fun(client: CS.Barotrauma.Networking.Client, otherComponents: CS.Barotrauma.GUIComponent[], spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, component: CS.Barotrauma.GUICustomComponent)
function CS.Barotrauma.NetLobbyScreen.DrawDownloadThrobber(client, ...) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param component CS.Barotrauma.GUICustomComponent
---@param jobVariant CS.Barotrauma.JobVariant
---@param team CS.Barotrauma.CharacterTeamType
---@param isPvPMode boolean
---@param itemsPerRow integer
function CS.Barotrauma.NetLobbyScreen.DrawJobVariantItems(spriteBatch, component, jobVariant, team, isPvPMode, itemsPerRow) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param component CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.NetLobbyScreen.DrawServerBanner(spriteBatch, component) end

---@param area CS.Barotrauma.GUITextBlock.ClickableArea
---@return CS.Barotrauma.Networking.Client
function CS.Barotrauma.NetLobbyScreen.ExtractClientFromClickableArea(area) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.NetLobbyScreen.GetSizeWithoutBorder(parent) end

---@return fun(): CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.NetLobbyScreen.GetSubList() end

---@param modeIndex integer
function CS.Barotrauma.NetLobbyScreen.HighlightMode(modeIndex) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.NetLobbyScreen.KickPlayer(client) end

---@param message CS.Barotrauma.Networking.ChatMessage
function CS.Barotrauma.NetLobbyScreen.NewChatMessage(message) end

function CS.Barotrauma.NetLobbyScreen.OnRoundEnded() end

---@private
---@param _ CS.Barotrauma.GUIComponent
---@param __ any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.OpenJobSelection(_, __) end

---@private
function CS.Barotrauma.NetLobbyScreen.RecalculateSubDescription() end

function CS.Barotrauma.NetLobbyScreen.RefreshChatrow() end

function CS.Barotrauma.NetLobbyScreen.RefreshEnabledElements() end

---@private
function CS.Barotrauma.NetLobbyScreen.RefreshGameModeContent() end

---@private
function CS.Barotrauma.NetLobbyScreen.RefreshGameModeSettingsContent() end

---@private
function CS.Barotrauma.NetLobbyScreen.RefreshMissionTypes() end

---@private
function CS.Barotrauma.NetLobbyScreen.RefreshOutpostDropdown() end

function CS.Barotrauma.NetLobbyScreen.RefreshPlaystyleIcons() end

function CS.Barotrauma.NetLobbyScreen.RefreshPvpTeamSelectionButtons() end

function CS.Barotrauma.NetLobbyScreen.RefreshStartButtonVisibility() end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.NetLobbyScreen.RemovePlayer(client) end

function CS.Barotrauma.NetLobbyScreen.ResetPvpTeamSelection() end

---@return boolean
function CS.Barotrauma.NetLobbyScreen.SaveAppearance() end

function CS.Barotrauma.NetLobbyScreen.Select() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param _ any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.SelectAppearanceTab(button, _) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.SelectJobPreferencesTab(button, userData) end

---@param modeIndex integer
function CS.Barotrauma.NetLobbyScreen.SelectMode(modeIndex) end

---@param selectedClient CS.Barotrauma.Networking.Client
---@return boolean
---@overload fun(component: CS.Barotrauma.GUITextBlock, area: CS.Barotrauma.GUITextBlock.ClickableArea)
function CS.Barotrauma.NetLobbyScreen.SelectPlayer(selectedClient) end

---@private
function CS.Barotrauma.NetLobbyScreen.SelectRespawnTab() end

---@param info CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.NetLobbyScreen.SelectShuttle(info) end

---@private
---@param buttonToEnable CS.Barotrauma.GUIButton
---@param buttonToDisable CS.Barotrauma.GUIButton
---@param elementsToEnable fun(): CS.Barotrauma.GUIComponent
---@param elementsToDisable fun(): CS.Barotrauma.GUIComponent
function CS.Barotrauma.NetLobbyScreen.SelectTabShared(buttonToEnable, buttonToDisable, elementsToEnable, elementsToDisable) end

---@private
function CS.Barotrauma.NetLobbyScreen.SelectUpgradesTab() end

---@param selected boolean
function CS.Barotrauma.NetLobbyScreen.SetAFKSelected(selected) end

---@param allowAFK boolean
function CS.Barotrauma.NetLobbyScreen.SetAllowAFK(allowAFK) end

---@param allowSpectating boolean
function CS.Barotrauma.NetLobbyScreen.SetAllowSpectating(allowSpectating) end

---@param enabled boolean
---@param timer? number
function CS.Barotrauma.NetLobbyScreen.SetAutoRestart(enabled, timer) end

---@param botCount integer
function CS.Barotrauma.NetLobbyScreen.SetBotCount(botCount) end

---@param botSpawnMode CS.Barotrauma.Networking.BotSpawnMode
function CS.Barotrauma.NetLobbyScreen.SetBotSpawnMode(botSpawnMode) end

---@param newCampaignCharacterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.NetLobbyScreen.SetCampaignCharacterInfo(newCampaignCharacterInfo) end

---@param difficulty number
function CS.Barotrauma.NetLobbyScreen.SetLevelDifficulty(difficulty) end

---@param missionTypes fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.NetLobbyScreen.SetMissionTypes(missionTypes) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.NetLobbyScreen.SetPlayerNameAndJobPreference(client) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.NetLobbyScreen.SetPlayerSpeaking(client) end

---@param client CS.Barotrauma.Networking.Client
---@param muted boolean
---@param mutedLocally boolean
function CS.Barotrauma.NetLobbyScreen.SetPlayerVoiceIconState(client, muted, mutedLocally) end

---@param spectate boolean
function CS.Barotrauma.NetLobbyScreen.SetSpectate(spectate) end

---@private
---@param dangerLevel integer
function CS.Barotrauma.NetLobbyScreen.SetTraitorDangerIndicators(dangerLevel) end

---@param dangerLevel integer
function CS.Barotrauma.NetLobbyScreen.SetTraitorDangerLevel(dangerLevel) end

---@param probability number
function CS.Barotrauma.NetLobbyScreen.SetTraitorProbability(probability) end

---@param component CS.Barotrauma.GUITextBlock
---@param area CS.Barotrauma.GUITextBlock.ClickableArea
function CS.Barotrauma.NetLobbyScreen.ShowPlayerContextMenu(component, area) end

function CS.Barotrauma.NetLobbyScreen.ShowSpectateButton() end

---@param waitUntilTime CS.Barotrauma.SerializableDateTime
---@param team1SubName string
---@param team1IncompatiblePerks CS.Barotrauma.DisembarkPerkPrefab[]
---@param team2SubName string
---@param team2IncompatiblePerks CS.Barotrauma.DisembarkPerkPrefab[]
function CS.Barotrauma.NetLobbyScreen.ShowStartRoundWarning(waitUntilTime, team1SubName, team1IncompatiblePerks, team2SubName, team2IncompatiblePerks) end

function CS.Barotrauma.NetLobbyScreen.StopWaitingForStartRound() end

---@private
---@param _ CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.SwitchJob(_, obj) end

---@param enabled boolean
function CS.Barotrauma.NetLobbyScreen.ToggleCampaignMode(enabled) end

---@param tickBox CS.Barotrauma.GUITickBox
---@return boolean
function CS.Barotrauma.NetLobbyScreen.ToggleSpectate(tickBox) end

---@param onYes fun()
function CS.Barotrauma.NetLobbyScreen.TryDiscardCampaignCharacter(onYes) end

---@param submarine CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.NetLobbyScreen.TryDisplayCampaignSubmarine(submarine) end

---@param subName string
---@param md5Hash string
---@param type CS.Barotrauma.SelectedSubType
---@param subList CS.Barotrauma.GUIListBox
---@param showPreview? boolean
---@return boolean
function CS.Barotrauma.NetLobbyScreen.TrySelectSub(subName, md5Hash, type, subList, showPreview) end

---@param deltaTime number
function CS.Barotrauma.NetLobbyScreen.Update(deltaTime) end

function CS.Barotrauma.NetLobbyScreen.UpdateDisembarkPointListFromServerSettings() end

---@private
---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.NetLobbyScreen.UpdateJobPreferences(characterInfo) end

function CS.Barotrauma.NetLobbyScreen.UpdateJobVariantSelectionIfNeeded() end

---@private
---@param deltaTime number
function CS.Barotrauma.NetLobbyScreen.UpdateMicIcon(deltaTime) end

---@private
---@param box CS.Barotrauma.GUIListBox
function CS.Barotrauma.NetLobbyScreen.UpdatePerkFooterText(box) end

---@private
---@param characterInfo CS.Barotrauma.CharacterInfo
---@param allowEditing? boolean
---@overload fun(characterInfo: CS.Barotrauma.CharacterInfo, allowEditing: boolean, parent: CS.Barotrauma.GUIComponent, createPendingText?: boolean)
function CS.Barotrauma.NetLobbyScreen.UpdatePlayerFrame(characterInfo, allowEditing) end

---@param preference CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.NetLobbyScreen.UpdateSelectedSub(preference) end

---@param subList CS.Barotrauma.GUIComponent
---@param submarines fun(): CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.NetLobbyScreen.UpdateSubList(subList, submarines) end

function CS.Barotrauma.NetLobbyScreen.UpdateSubVisibility() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.ViewJobInfo(button, obj) end

---@param component CS.Barotrauma.GUIComponent
---@param userData any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.VotableClicked(component, userData) end

---@param startButton CS.Barotrauma.GUIButton
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.NetLobbyScreen.WaitForStartRound(startButton) end

---@class CS.Barotrauma.NetLobbyScreen.FailedSubInfo
---@field Hash string
---@field Name string
---@overload fun(name: string, hash: string): CS.Barotrauma.NetLobbyScreen.FailedSubInfo
CS.Barotrauma.NetLobbyScreen.FailedSubInfo = {}

---@return nil
---@return string
---@return string
function CS.Barotrauma.NetLobbyScreen.FailedSubInfo.Deconstruct() end

---@param obj any
---@return boolean
function CS.Barotrauma.NetLobbyScreen.FailedSubInfo.Equals(obj) end

---@return integer
function CS.Barotrauma.NetLobbyScreen.FailedSubInfo.GetHashCode() end

---@private
---@param a string
---@param b string
---@return boolean
function CS.Barotrauma.NetLobbyScreen.FailedSubInfo.StringsEqual(a, b) end

---@enum CS.Barotrauma.NetLobbyScreen.SubmarineDeliveryData
CS.Barotrauma.NetLobbyScreen.SubmarineDeliveryData = {
    Owned = 0,
    Campaign = 1,
}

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

---@class CS.Barotrauma.NodeConnectionType
---@field AllowedConnections CS.Barotrauma.NodeConnectionType[]
---@field Label string
---@field NodeSide CS.Barotrauma.NodeConnectionType.Side
---@field Activate CS.Barotrauma.NodeConnectionType
---@field Add CS.Barotrauma.NodeConnectionType
---@field Failure CS.Barotrauma.NodeConnectionType
---@field Next CS.Barotrauma.NodeConnectionType
---@field Option CS.Barotrauma.NodeConnectionType
---@field Out CS.Barotrauma.NodeConnectionType
---@field Success CS.Barotrauma.NodeConnectionType
---@field Value CS.Barotrauma.NodeConnectionType
---@overload fun(side: CS.Barotrauma.NodeConnectionType.Side, name: string, allowedConnections: CS.Barotrauma.NodeConnectionType[]): CS.Barotrauma.NodeConnectionType
CS.Barotrauma.NodeConnectionType = {}

---@enum CS.Barotrauma.NodeConnectionType.Side
CS.Barotrauma.NodeConnectionType.Side = {
    Left = 0,
    Right = 1,
}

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

---@class CS.Barotrauma.P2POwnerDoSProtection
---@field private MaxPacketCount integer
---@field private kicksByEndpoint table<CS.Barotrauma.Networking.P2PEndpoint, integer>
---@field private nextCheckTime number
---@field private onExcessivePackets fun(endpoint: CS.Barotrauma.Networking.P2PEndpoint, shouldBan: boolean)
---@field private packetCounts table<CS.Barotrauma.Networking.P2PEndpoint, integer>
---@field private PacketCheckTimer integer
---@overload fun(onExcessivePackets: (fun(endpoint: CS.Barotrauma.Networking.P2PEndpoint, shouldBan: boolean))): CS.Barotrauma.P2POwnerDoSProtection
CS.Barotrauma.P2POwnerDoSProtection = {}

---@private
function CS.Barotrauma.P2POwnerDoSProtection.CheckAllEndPointsForExcessivePackets() end

---@private
---@param endpoint CS.Barotrauma.Networking.P2PEndpoint
---@param count integer
function CS.Barotrauma.P2POwnerDoSProtection.CheckForExcessivePackets(endpoint, count) end

---@param senderEndpoint CS.Barotrauma.Networking.P2PEndpoint
function CS.Barotrauma.P2POwnerDoSProtection.OnPacket(senderEndpoint) end

---@private
---@return boolean
function CS.Barotrauma.P2POwnerDoSProtection.ShouldCheck() end

---@class CS.Barotrauma.PanelAnimator
---@field LeftEnabled boolean
---@field RightEnabled boolean
---@field LeftVisible boolean
---@field RightVisible boolean
---@field private container CS.Barotrauma.GUIScissorComponent
---@field private leftAnimState number
---@field private leftButton CS.Barotrauma.GUIButton
---@field private leftFrame CS.Barotrauma.GUIFrame
---@field private middleFrame CS.Barotrauma.GUIComponent
---@field private rightAnimState number
---@field private rightButton CS.Barotrauma.GUIButton
---@field private rightFrame CS.Barotrauma.GUIFrame
---@overload fun(rectTransform: CS.Barotrauma.RectTransform, leftFrame: CS.Barotrauma.GUIFrame, middleFrame: CS.Barotrauma.GUIComponent, rightFrame: CS.Barotrauma.GUIFrame): CS.Barotrauma.PanelAnimator
CS.Barotrauma.PanelAnimator = {}

function CS.Barotrauma.PanelAnimator.Update() end

---@class CS.Barotrauma.ParamsEditor
---@field EditorBox CS.Barotrauma.GUIListBox
---@field Instance CS.Barotrauma.ParamsEditor
---@field Parent CS.Barotrauma.GUIComponent
---@field Color CS.Microsoft.Xna.Framework.Color
---@field private _instance CS.Barotrauma.ParamsEditor
---@overload fun(rectT: CS.Barotrauma.RectTransform): CS.Barotrauma.ParamsEditor
CS.Barotrauma.ParamsEditor = {}

function CS.Barotrauma.ParamsEditor.Clear() end

---@param rectT CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIListBox
function CS.Barotrauma.ParamsEditor.CreateEditorBox(rectT) end

--- Uses Linq queries. Don't use too frequently or reimplement.
---@return fun(): CS.Barotrauma.SerializableEntityEditor
function CS.Barotrauma.ParamsEditor.FindEntityEditors() end

---@class CS.Barotrauma.ParticleEditorScreen: CS.Barotrauma.EditorScreen
---@field Cam CS.Barotrauma.Camera
---@field private cam CS.Barotrauma.Camera
---@field private emitter CS.Barotrauma.Particles.ParticleEmitter
---@field private emitterPrefab CS.Barotrauma.Particles.ParticleEmitterPrefab
---@field private emitterProperties CS.Barotrauma.Particles.ParticleEmitterProperties
---@field private filterBox CS.Barotrauma.GUITextBox
---@field private filterLabel CS.Barotrauma.GUITextBlock
---@field private leftPanel CS.Barotrauma.GUIComponent
---@field private prefabList CS.Barotrauma.GUIListBox
---@field private rightPanel CS.Barotrauma.GUIComponent
---@field private selectedPrefab CS.Barotrauma.Particles.ParticlePrefab
---@field private sizeRefEnabled boolean
---@field private sizeRefOrigin CS.Microsoft.Xna.Framework.Vector2
---@field private sizeRefPosition CS.Microsoft.Xna.Framework.Vector2
---@field private sizeReference CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private sizeRefFilePath string
---@overload fun(): CS.Barotrauma.ParticleEditorScreen
CS.Barotrauma.ParticleEditorScreen = {}

---@private
function CS.Barotrauma.ParticleEditorScreen.CreateContextMenu() end

---@private
function CS.Barotrauma.ParticleEditorScreen.CreateUI() end

---@protected
function CS.Barotrauma.ParticleEditorScreen.DeselectEditorSpecific() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.ParticleEditorScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
---@param text string
function CS.Barotrauma.ParticleEditorScreen.FilterEmitters(text) end

---@private
function CS.Barotrauma.ParticleEditorScreen.RefreshPrefabList() end

function CS.Barotrauma.ParticleEditorScreen.Select() end

---@private
function CS.Barotrauma.ParticleEditorScreen.SerializeAll() end

---@private
function CS.Barotrauma.ParticleEditorScreen.SerializeEmitterToClipboard() end

---@private
---@param prefab CS.Barotrauma.Particles.ParticlePrefab
function CS.Barotrauma.ParticleEditorScreen.SerializeToClipboard(prefab) end

---@param deltaTime number
function CS.Barotrauma.ParticleEditorScreen.Update(deltaTime) end

---@class CS.Barotrauma.ParticlesFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.Particles.ParticlePrefab>
---@field protected Prefabs fun(): CS.Barotrauma.Particles.ParticlePrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.ParticlesFile
CS.Barotrauma.ParticlesFile = {}

---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.ParticlesFile.CalculateHash() end

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.Particles.ParticlePrefab
function CS.Barotrauma.ParticlesFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ParticlesFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ParticlesFile.MatchesSingular(identifier) end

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
---@field package DrawTimeGraph CS.Barotrauma.Graph
---@field package UpdateTimeGraph CS.Barotrauma.Graph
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
--- An offset used to corrections to positional errors look smoother. When a large positional correction needs to be done in multiplayer, the body is immediately moved to the correct position, but the draw position is interpolated to make the correction visually smoother. This value means the offset from the "actual" corrected position of the body to the "fake", interpolated draw position.
---@field NetworkPositionErrorOffset CS.Microsoft.Xna.Framework.Vector2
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
--- Last known state the server has told us about.
---@field LastServerState CS.Barotrauma.PosInfo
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
---@param parentDebugName string
---@return CS.Barotrauma.PosInfo
function CS.Barotrauma.PhysicsBody.ClientRead(msg, sendingTime, parentDebugName) end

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

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param color CS.Microsoft.Xna.Framework.Color
---@param forceColor? boolean
function CS.Barotrauma.PhysicsBody.DebugDraw(spriteBatch, color, forceColor) end

---@param radius number
---@param width number
---@param height number
---@return CS.Barotrauma.PhysicsBody.Shape
function CS.Barotrauma.PhysicsBody.DefineBodyShape(radius, width, height) end

---@param deformSprite CS.Barotrauma.DeformableSprite
---@param cam CS.Barotrauma.Camera
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param invert? boolean
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, sprite: CS.Barotrauma.Sprite, color: CS.Microsoft.Xna.Framework.Color, depth: (number | nil), scale?: number, mirrorX?: boolean, mirrorY?: boolean, origin: (CS.Microsoft.Xna.Framework.Vector2 | nil))
function CS.Barotrauma.PhysicsBody.Draw(deformSprite, cam, scale, color, invert) end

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

---@enum CS.Barotrauma.Pivot
CS.Barotrauma.Pivot = {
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

---@class CS.Barotrauma.PlayerInput
---@field private AllowInput boolean
---@field GetKeyboardState CS.Microsoft.Xna.Framework.Input.KeyboardState
---@field GetOldKeyboardState CS.Microsoft.Xna.Framework.Input.KeyboardState
---@field HorizontalScrollWheelSpeed integer
---@field LatestMousePosition CS.Microsoft.Xna.Framework.Vector2
---@field MaxDoubleClickDistance number
---@field MouseInsideWindow boolean
---@field MousePosition CS.Microsoft.Xna.Framework.Vector2
---@field MouseSpeed CS.Microsoft.Xna.Framework.Vector2
---@field MouseSpeedPerSecond CS.Microsoft.Xna.Framework.Vector2
---@field ScrollWheelSpeed integer
---@field private DoubleClickDelay number
---@field NumberKeys CS.Microsoft.Xna.Framework.Input.Keys[]
---@field PrimaryMouseLabel CS.Barotrauma.LocalizedString
---@field private SM_SWAPBUTTON integer
---@field SecondaryMouseLabel CS.Barotrauma.LocalizedString
---@field private allowInput boolean
---@field private keyboardState CS.Microsoft.Xna.Framework.Input.KeyboardState
---@field private lastPrimaryClickPosition CS.Microsoft.Xna.Framework.Point
---@field private lastSecondaryClickPosition CS.Microsoft.Xna.Framework.Point
---@field private latestMouseState CS.Microsoft.Xna.Framework.Input.MouseState
---@field private mouseState CS.Microsoft.Xna.Framework.Input.MouseState
---@field private oldKeyboardState CS.Microsoft.Xna.Framework.Input.KeyboardState
---@field private oldMouseState CS.Microsoft.Xna.Framework.Input.MouseState
---@field private primaryDoubleClicked boolean
---@field private secondaryDoubleClicked boolean
---@field private timeSincePrimaryClick number
---@field private timeSinceSecondaryClick number
---@field private wasWindowActive boolean
CS.Barotrauma.PlayerInput = {}

---@return boolean
function CS.Barotrauma.PlayerInput.DoubleClicked() end

---@private
---@param smIndex integer
---@return integer
function CS.Barotrauma.PlayerInput.GetSystemMetrics(smIndex) end

---@param index integer
---@return boolean
function CS.Barotrauma.PlayerInput.InventoryKeyHit(index) end

---@return boolean
function CS.Barotrauma.PlayerInput.IsAltDown() end

---@return boolean
function CS.Barotrauma.PlayerInput.IsCtrlDown() end

---@return boolean
function CS.Barotrauma.PlayerInput.IsShiftDown() end

---@param inputType CS.Barotrauma.InputType
---@return boolean
---@overload fun(button: CS.Microsoft.Xna.Framework.Input.Keys): boolean
function CS.Barotrauma.PlayerInput.KeyDown(inputType) end

---@param inputType CS.Barotrauma.InputType
---@return boolean
---@overload fun(button: CS.Microsoft.Xna.Framework.Input.Keys): boolean
function CS.Barotrauma.PlayerInput.KeyHit(inputType) end

---@param inputType CS.Barotrauma.InputType
---@return boolean
---@overload fun(button: CS.Microsoft.Xna.Framework.Input.Keys): boolean
function CS.Barotrauma.PlayerInput.KeyUp(inputType) end

---@return boolean
function CS.Barotrauma.PlayerInput.MidButtonClicked() end

---@return boolean
function CS.Barotrauma.PlayerInput.MidButtonDown() end

---@return boolean
function CS.Barotrauma.PlayerInput.MidButtonHeld() end

---@return boolean
function CS.Barotrauma.PlayerInput.Mouse4ButtonClicked() end

---@return boolean
function CS.Barotrauma.PlayerInput.Mouse4ButtonHeld() end

---@return boolean
function CS.Barotrauma.PlayerInput.Mouse5ButtonClicked() end

---@return boolean
function CS.Barotrauma.PlayerInput.Mouse5ButtonHeld() end

---@return boolean
function CS.Barotrauma.PlayerInput.MouseButtonsSwapped() end

---@return boolean
function CS.Barotrauma.PlayerInput.MouseWheelDownClicked() end

---@return boolean
function CS.Barotrauma.PlayerInput.MouseWheelUpClicked() end

---@return boolean
function CS.Barotrauma.PlayerInput.PrimaryMouseButtonClicked() end

---@return boolean
function CS.Barotrauma.PlayerInput.PrimaryMouseButtonDown() end

---@return boolean
function CS.Barotrauma.PlayerInput.PrimaryMouseButtonHeld() end

---@return boolean
function CS.Barotrauma.PlayerInput.PrimaryMouseButtonReleased() end

---@return boolean
function CS.Barotrauma.PlayerInput.SecondaryDoubleClicked() end

---@return boolean
function CS.Barotrauma.PlayerInput.SecondaryMouseButtonClicked() end

---@return boolean
function CS.Barotrauma.PlayerInput.SecondaryMouseButtonDown() end

---@return boolean
function CS.Barotrauma.PlayerInput.SecondaryMouseButtonHeld() end

---@return boolean
function CS.Barotrauma.PlayerInput.SecondaryMouseButtonReleased() end

---@param deltaTime number
function CS.Barotrauma.PlayerInput.Update(deltaTime) end

function CS.Barotrauma.PlayerInput.UpdateVariable() end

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

--- Called when the game mode overlays are drawn in SpriteBatch).
---@alias CS.Barotrauma.PluginGameModeDrawDelegate fun(mode: CS.Barotrauma.GameMode, spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch)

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

--- Original source: https://github.com/craftworkgames/MonoGame.Extended/blob/develop/Source/MonoGame.Extended/Shapes/Polygon.cs
---@class CS.Barotrauma.Polygon
---@field Bottom number
---@field Left number
---@field Right number
---@field Top number
---@field Vertices CS.Microsoft.Xna.Framework.Vector2[]
---@field private _isDirty boolean
---@field private _localVertices CS.Microsoft.Xna.Framework.Vector2[]
---@field private _offset CS.Microsoft.Xna.Framework.Vector2
---@field private _rotation number
---@field private _scale CS.Microsoft.Xna.Framework.Vector2
---@field private _transformedVertices CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(vertices: (fun(): CS.Microsoft.Xna.Framework.Vector2)): CS.Barotrauma.Polygon
CS.Barotrauma.Polygon = {}

---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@overload fun(x: number, y: number): boolean
function CS.Barotrauma.Polygon.Contains(point) end

---@param obj any
---@return boolean
---@overload fun(other: CS.Barotrauma.Polygon): boolean
function CS.Barotrauma.Polygon.Equals(obj) end

---@return integer
function CS.Barotrauma.Polygon.GetHashCode() end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.Polygon.GetTransformedVertices() end

---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Polygon.Offset(amount) end

---@param amount number
function CS.Barotrauma.Polygon.Rotate(amount) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Polygon.Scale(amount) end

---@param offset CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Polygon
function CS.Barotrauma.Polygon.TransformedCopy(offset, rotation, scale) end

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

--- A command that sets item properties
---@class CS.Barotrauma.PropertyCommand: CS.Barotrauma.Command
---@field private NewProperties any
---@field private OldProperties table<any, CS.Barotrauma.ISerializableEntity[]>
---@field PropertyCount integer
---@field private PropertyName CS.Barotrauma.Identifier
---@field private Receivers CS.Barotrauma.ISerializableEntity[]
---@field private sanitizedProperty string
---@overload fun(receivers: CS.Barotrauma.ISerializableEntity[], propertyName: CS.Barotrauma.Identifier, newData: any, oldData: table<any, CS.Barotrauma.ISerializableEntity[]>): CS.Barotrauma.PropertyCommand
---@overload fun(receiver: CS.Barotrauma.ISerializableEntity, propertyName: CS.Barotrauma.Identifier, newData: any, oldData: any): CS.Barotrauma.PropertyCommand
CS.Barotrauma.PropertyCommand = {}

function CS.Barotrauma.PropertyCommand.Cleanup() end

function CS.Barotrauma.PropertyCommand.Execute() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.PropertyCommand.GetDescription() end

---@param master CS.Barotrauma.PropertyCommand
---@return boolean
function CS.Barotrauma.PropertyCommand.MergeInto(master) end

---@private
function CS.Barotrauma.PropertyCommand.SanitizeProperty() end

---@private
---@param undo boolean
function CS.Barotrauma.PropertyCommand.SetProperties(undo) end

function CS.Barotrauma.PropertyCommand.UnExecute() end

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
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, quantity: integer): CS.Barotrauma.PurchasedItem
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
---@field private prevScores integer[]
---@field private scoreContainer CS.Barotrauma.GUIComponent
---@field private scoreTextShadows CS.Barotrauma.GUITextBlock[]
---@field private scoreTexts CS.Barotrauma.GUITextBlock[]
---@overload fun(preset: CS.Barotrauma.GameModePreset, missionPrefabs: (fun(): CS.Barotrauma.MissionPrefab)): CS.Barotrauma.PvPMode
---@overload fun(preset: CS.Barotrauma.GameModePreset, missionTypes: (fun(): CS.Barotrauma.Identifier), seed: string): CS.Barotrauma.PvPMode
CS.Barotrauma.PvPMode = {}

---@protected
function CS.Barotrauma.PvPMode.AddToGUIUpdateListGameModeSpecific() end

---@private
function CS.Barotrauma.PvPMode.InitUI() end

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
---@field private maxFrames integer
---@field Map CS.Barotrauma.Map
---@field Params CS.Barotrauma.RadiationParams
---@field private increasedAmount number
---@field private isHoveringOver boolean
---@field private lastIncrease number
---@field private radiationEdgeAnimSheet CS.Barotrauma.SpriteSheet
---@field private radiationMultiplier integer | nil
---@field private radiationTimer number
---@field private spriteIndex number
---@overload fun(map: CS.Barotrauma.Map, radiationParams: CS.Barotrauma.RadiationParams, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Radiation
CS.Barotrauma.Radiation = {}

---@param location CS.Barotrauma.Location
---@return number
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2): number
---@overload fun(entity: CS.Barotrauma.Entity): number
function CS.Barotrauma.Radiation.DepthInRadiation(location) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Microsoft.Xna.Framework.Rectangle
---@param zoom number
function CS.Barotrauma.Radiation.Draw(spriteBatch, container, zoom) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Radiation.DrawFront(spriteBatch) end

---@param amount number
function CS.Barotrauma.Radiation.IncreaseRadiation(amount) end

---@param deltaTime number
function CS.Barotrauma.Radiation.MapUpdate(deltaTime) end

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
