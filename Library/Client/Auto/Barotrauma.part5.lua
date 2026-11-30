---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.GameSettings.Config.AudioSettings
---@field AudioOutputDevice string
---@field DisableVoiceChatFilters boolean
---@field DynamicRangeCompressionEnabled boolean
---@field MicrophoneVolume number
---@field MusicVolume number
---@field MuteOnFocusLost boolean
---@field NoiseGateThreshold number
---@field SoundVolume number
---@field UiVolume number
---@field UseDirectionalVoiceChat boolean
---@field VoiceCaptureDevice string
---@field VoiceChatCutoffPrevention integer
---@field VoiceChatVolume number
---@field VoiceSetting CS.Barotrauma.VoiceMode
---@field VoipAttenuationEnabled boolean
---@overload fun(): CS.Barotrauma.GameSettings.Config.AudioSettings
CS.Barotrauma.GameSettings.Config.AudioSettings = {}

---@param elements fun(): CS.System.Xml.Linq.XElement
---@param fallback CS.Barotrauma.GameSettings.Config.AudioSettings | nil
---@return CS.Barotrauma.GameSettings.Config.AudioSettings
---@return CS.Barotrauma.GameSettings.Config.AudioSettings | nil
function CS.Barotrauma.GameSettings.Config.AudioSettings.FromElements(elements, fallback) end

---@return CS.Barotrauma.GameSettings.Config.AudioSettings
function CS.Barotrauma.GameSettings.Config.AudioSettings.GetDefault() end

---@class CS.Barotrauma.GameSettings.Config.GraphicsSettings
---@field ChromaticAberration boolean
---@field CompressTextures boolean
---@field Display integer
---@field DisplayMode CS.Barotrauma.WindowMode
---@field FrameLimit integer
---@field HUDScale number
---@field Height integer
---@field InventoryScale number
---@field LightMapScale number
---@field LosMode CS.Barotrauma.LosMode
---@field ParticleLimit integer
---@field RadialDistortion boolean
---@field Specularity boolean
---@field TextScale number
---@field VSync boolean
---@field VisibleLightLimit integer
---@field Width integer
---@field MinSupportedResolution CS.Microsoft.Xna.Framework.Point
---@overload fun(): CS.Barotrauma.GameSettings.Config.GraphicsSettings
CS.Barotrauma.GameSettings.Config.GraphicsSettings = {}

---@param elements fun(): CS.System.Xml.Linq.XElement
---@param fallback CS.Barotrauma.GameSettings.Config.GraphicsSettings | nil
---@return CS.Barotrauma.GameSettings.Config.GraphicsSettings
---@return CS.Barotrauma.GameSettings.Config.GraphicsSettings | nil
function CS.Barotrauma.GameSettings.Config.GraphicsSettings.FromElements(elements, fallback) end

---@return CS.Barotrauma.GameSettings.Config.GraphicsSettings
function CS.Barotrauma.GameSettings.Config.GraphicsSettings.GetDefault() end

---@class CS.Barotrauma.GameSettings.Config.InventoryKeyMapping
---@field Bindings CS.Barotrauma.KeyOrMouse[]
---@overload fun(elements: (fun(): CS.System.Xml.Linq.XElement), fallback: (CS.Barotrauma.GameSettings.Config.InventoryKeyMapping | nil)): CS.Barotrauma.GameSettings.Config.InventoryKeyMapping
CS.Barotrauma.GameSettings.Config.InventoryKeyMapping = {}

---@return CS.Barotrauma.GameSettings.Config.InventoryKeyMapping
function CS.Barotrauma.GameSettings.Config.InventoryKeyMapping.GetDefault() end

---@param index integer
---@param keyOrMouse CS.Barotrauma.KeyOrMouse
---@return CS.Barotrauma.GameSettings.Config.InventoryKeyMapping
function CS.Barotrauma.GameSettings.Config.InventoryKeyMapping.WithBinding(index, keyOrMouse) end

---@class CS.Barotrauma.GameSettings.Config.KeyMapping
---@field Bindings table<CS.Barotrauma.InputType, CS.Barotrauma.KeyOrMouse>
---@field private DefaultsQwerty table<CS.Barotrauma.InputType, CS.Barotrauma.KeyOrMouse>
---@overload fun(elements: (fun(): CS.System.Xml.Linq.XElement), fallback: (CS.Barotrauma.GameSettings.Config.KeyMapping | nil), configVersion: CS.System.Version): CS.Barotrauma.GameSettings.Config.KeyMapping
CS.Barotrauma.GameSettings.Config.KeyMapping = {}

---@return CS.Barotrauma.GameSettings.Config.KeyMapping
function CS.Barotrauma.GameSettings.Config.KeyMapping.GetDefault() end

---@param inputType CS.Barotrauma.InputType
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.GameSettings.Config.KeyMapping.KeyBindText(inputType) end

---@param type CS.Barotrauma.InputType
---@param bind CS.Barotrauma.KeyOrMouse
---@return CS.Barotrauma.GameSettings.Config.KeyMapping
function CS.Barotrauma.GameSettings.Config.KeyMapping.WithBinding(type, bind) end

---@class CS.Barotrauma.Gap: CS.Barotrauma.MapEntity
---@field ConnectedDoor CS.Barotrauma.Items.Components.Door
---@field FlowTargetHull CS.Barotrauma.Hull
--- "Diagonal" gaps are used on sloped walls to allow characters to pass through them either horizontally or vertically. Water still flows through them only horizontally or vertically
---@field IsDiagonal boolean
---@field IsHorizontal boolean
---@field IsRoomToRoom boolean
---@field LerpedFlowForce CS.Microsoft.Xna.Framework.Vector2
---@field Name string
---@field Open number
---@field PressureDistributionSpeed number
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field SelectableInEditor boolean
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Size number
---@field ConnectedWall CS.Barotrauma.Structure
---@field DisableHullRechecks boolean
---@field GlowEffectT number
---@field PassAmbientLight boolean
---@field private connectedDoor CS.Barotrauma.Items.Components.Door
---@field private flowForce CS.Microsoft.Xna.Framework.Vector2
---@field private flowTargetHull CS.Barotrauma.Hull
---@field private higherSurface number
---@field private lerpedFlowForce CS.Microsoft.Xna.Framework.Vector2
---@field private lowerSurface number
---@field private open number
---@field private openedTimer number
---@field private outsideColliderRaycastTimer number
---@field private outsideCollisionBlocker CS.FarseerPhysics.Dynamics.Body
--- How much overlapping gaps reduce the flow rate of this one?
---@field private overlappingGapFlowRateReduction number
---@field private overlappingGaps CS.Barotrauma.Gap[]
--- Do we need to recheck which gaps are overlapping with this one, and how much they should reduce this gap's flow?
---@field private overlappingGapsDirty boolean
---@field private particleTimer number
---@field properties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field private updateCount integer
---@field private wasRoomToRoom boolean
---@field private waterFlowThisFrame number
---@field GapList CS.Barotrauma.Gap[]
---@field private MaxFlowForce number
---@field private OutsideColliderRaycastIntervalHighPrio number
---@field private OutsideColliderRaycastIntervalLowPrio number
---@field ShowGaps boolean
---@field private checkedHulls fun(): CS.Barotrauma.Hull
---@overload fun(rectangle: CS.Microsoft.Xna.Framework.Rectangle): CS.Barotrauma.Gap
---@overload fun(rect: CS.Microsoft.Xna.Framework.Rectangle, submarine: CS.Barotrauma.Submarine): CS.Barotrauma.Gap
---@overload fun(rect: CS.Microsoft.Xna.Framework.Rectangle, isHorizontal: boolean, submarine: CS.Barotrauma.Submarine, isDiagonal?: boolean, id?: integer): CS.Barotrauma.Gap
CS.Barotrauma.Gap = {}

function CS.Barotrauma.Gap.AutoOrient() end

---@param width number
---@return boolean
function CS.Barotrauma.Gap.CanFitThrough(width) end

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.Gap.Clone() end

---@private
---@param inGame? boolean
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Gap.CreateEditingHUD(inGame) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param back? boolean
function CS.Barotrauma.Gap.Draw(sb, editing, back) end

---@private
---@param deltaTime number
function CS.Barotrauma.Gap.EmitParticles(deltaTime) end

---@param gaps fun(): CS.Barotrauma.Gap
---@param worldPos CS.Microsoft.Xna.Framework.Vector2
---@param allowedOrthogonalDist number
---@param allowRoomToRoom? boolean
---@return CS.Barotrauma.Gap
function CS.Barotrauma.Gap.FindAdjacent(gaps, worldPos, allowedOrthogonalDist, allowRoomToRoom) end

---@private
function CS.Barotrauma.Gap.FindHulls() end

--- Mark all gaps that are currently known to overlap with this one as needing a refresh of overlapping gaps
---@private
function CS.Barotrauma.Gap.FlagOverlappingGapsDirty() end

--- Gets the hull on the other side of this gap. Returns null if the gap doesn't connect exactly two hulls (but eg. outside).
---@param hull1 CS.Barotrauma.Hull
---@return CS.Barotrauma.Hull
function CS.Barotrauma.Gap.GetOtherLinkedHull(hull1) end

--- How much water can flow through the gap to the hull if the gap is connected outside.
---@private
---@param hull CS.Barotrauma.Hull
---@param deltaTime number
---@param ignoreCurrentWater? boolean
---@return number
function CS.Barotrauma.Gap.GetWaterFlowFromOutside(hull, deltaTime, ignoreCurrentWater) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Gap.IsMouseOn(position) end

---@param worldView CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.Gap.IsVisible(worldView) end

---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.Gap
function CS.Barotrauma.Gap.Load(element, submarine, idRemap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Gap.Move(amount, ignoreContacts) end

function CS.Barotrauma.Gap.OnMapLoaded() end

---@return boolean
function CS.Barotrauma.Gap.RefreshOutsideCollider() end

---@private
function CS.Barotrauma.Gap.RefreshOverlappingGaps() end

function CS.Barotrauma.Gap.Remove() end

function CS.Barotrauma.Gap.ResetWaterFlowThisFrame() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Gap.Save(parentElement) end

---@param disabled boolean
function CS.Barotrauma.Gap.SetDisabled(disabled) end

function CS.Barotrauma.Gap.ShallowRemove() end

--- Simulates water flow from the source to all the hulls it's connected to across the sub, as if the water was coming directly from outside. Used to prevent gaps from slowing down flooding when hulls are directly connected outside and highly pressurized.
---@private
---@param hull CS.Barotrauma.Hull
---@param maxFlow number
---@param deltaTime number
function CS.Barotrauma.Gap.SimulateWaterFlowFromOutsideToConnectedHulls(hull, maxFlow, deltaTime) end

---@private
---@param targetHull CS.Barotrauma.Hull
---@param gap CS.Barotrauma.Gap
---@param checkedHulls fun(): CS.Barotrauma.Hull
---@param originHull CS.Barotrauma.Hull
---@param maxFlow number
---@param deltaTime number
function CS.Barotrauma.Gap.SimulateWaterFlowFromOutsideToConnectedHullsRecursive(targetHull, gap, checkedHulls, originHull, maxFlow, deltaTime) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Gap.Update(deltaTime, cam) end

---@param cam CS.Barotrauma.Camera
---@param deltaTime number
function CS.Barotrauma.Gap.UpdateEditing(cam, deltaTime) end

function CS.Barotrauma.Gap.UpdateHulls() end

---@private
---@param hull CS.Barotrauma.Hull
function CS.Barotrauma.Gap.UpdateOutsideColliderState(hull) end

---@private
---@param hull1 CS.Barotrauma.Hull
---@param hull2 CS.Barotrauma.Hull
---@param deltaTime number
function CS.Barotrauma.Gap.UpdateOxygen(hull1, hull2, deltaTime) end

---@private
---@param deltaTime number
---@param hull1 CS.Barotrauma.Hull
function CS.Barotrauma.Gap.UpdateRoomToOut(deltaTime, hull1) end

---@private
---@param deltaTime number
---@param hull1 CS.Barotrauma.Hull
---@param hull2 CS.Barotrauma.Hull
function CS.Barotrauma.Gap.UpdateRoomToRoom(deltaTime, hull1, hull2) end

---@class CS.Barotrauma.GenericPrefabFile<T>: CS.Barotrauma.ContentFile
--- A list of all prefabs that were loaded from this file. Ideally your Prefab type should have a static PrefabCollection`1 field and this property should return that field.
---@field protected Prefabs fun(): T
CS.Barotrauma.GenericPrefabFile = {}

---@class CS.Barotrauma.GoToMission: CS.Barotrauma.Mission
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.GoToMission
CS.Barotrauma.GoToMission = {}

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.GoToMission.DetermineCompleted(transitionType) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GoToMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.Graph
---@field private values number[]
---@overload fun(arraySize?: integer): CS.Barotrauma.Graph
CS.Barotrauma.Graph = {}

---@return number
function CS.Barotrauma.Graph.Average() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param maxValue number | nil
---@param xOffset? number
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param doForEachValue fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, value: number, order: integer, position: CS.Microsoft.Xna.Framework.Vector2)
function CS.Barotrauma.Graph.Draw(spriteBatch, rect, maxValue, xOffset, color, doForEachValue) end

---@return number
function CS.Barotrauma.Graph.LargestValue() end

---@param newValue number
function CS.Barotrauma.Graph.Update(newValue) end

---@class CS.Barotrauma.GrimeSprite: CS.Barotrauma.Prefab
---@field Sprite CS.Barotrauma.Sprite
---@field IndexInFile integer
---@overload fun(spr: CS.Barotrauma.Sprite, file: CS.Barotrauma.DecalsFile, indexInFile: integer): CS.Barotrauma.GrimeSprite
CS.Barotrauma.GrimeSprite = {}

function CS.Barotrauma.GrimeSprite.Dispose() end

---@class CS.Barotrauma.GroundedMovementParams: CS.Barotrauma.AnimationParams
---@field BackwardsMovementMultiplier number
---@field ClimbBodyMoveDistance number
---@field ClimbBodyMoveForce number
---@field ClimbFootMoveForce number
---@field ClimbHandMoveForce number
---@field ClimbSpeed number
---@field ClimbStepHeight number
---@field HeadPosition number
---@field SlideSpeed number
---@field StepLiftAmount number
---@field StepLiftFrequency number
---@field StepLiftHeadMultiplier number
---@field StepLiftOffset number
---@field StepSize CS.Microsoft.Xna.Framework.Vector2
---@field TorsoPosition number
CS.Barotrauma.GroundedMovementParams = {}

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.GroundedMovementParams.Deserialize(element) end

--- The "HR manager" UI, which is used to hire/fire characters and rename crewmates.
---@class CS.Barotrauma.HRManagerUI
---@field private HasPermissionToHire boolean
---@field private PendingHires CS.Barotrauma.CharacterInfo[]
--- Is the player hiring a new character for themselves instead of bots for the crew? The window can only be used for one of these purposes at the same time.
---@field private ReplacingPermanentlyDeadCharacter boolean
---@field private ReserveBenchEnabled boolean
---@field private campaign CS.Barotrauma.CampaignMode
---@field private campaignUI CS.Barotrauma.CampaignUI
---@field private characterPreviewFrame CS.Barotrauma.GUIFrame
---@field private clearAllButton CS.Barotrauma.GUIButton
---@field private crewList CS.Barotrauma.GUIListBox
---@field private hadPermissionToHire boolean
---@field private hireableList CS.Barotrauma.GUIListBox
---@field private needsHireableRefresh boolean
---@field private parentComponent CS.Barotrauma.GUIComponent
---@field private pendingAndCrewPanel CS.Barotrauma.GUIComponent
---@field private pendingList CS.Barotrauma.GUIListBox
---@field private playerBalanceElement CS.Barotrauma.CampaignUI.PlayerBalanceElement | nil
---@field private resolutionWhenCreated CS.Microsoft.Xna.Framework.Point
---@field private sortingDropDown CS.Barotrauma.GUIDropDown
---@field private totalBlock CS.Barotrauma.GUITextBlock
---@field private validateHiresButton CS.Barotrauma.GUIButton
---@field private wasReplacingPermanentlyDeadCharacter boolean
---@overload fun(campaignUI: CS.Barotrauma.CampaignUI, parentComponent: CS.Barotrauma.GUIComponent): CS.Barotrauma.HRManagerUI
CS.Barotrauma.HRManagerUI = {}

--- Is there (going to be) no space left in active service?
---@private
---@return boolean
function CS.Barotrauma.HRManagerUI.ActiveServiceFull() end

---@private
---@param characterInfo CS.Barotrauma.CharacterInfo
---@param checkCrewSizeLimit? boolean
---@param createNetworkMessage? boolean
---@return boolean
function CS.Barotrauma.HRManagerUI.AddPendingHire(characterInfo, checkCrewSizeLimit, createNetworkMessage) end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@param listBox CS.Barotrauma.GUIListBox
---@param hideSalary? boolean
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.HRManagerUI.CreateCharacterFrame(characterInfo, listBox, hideSalary) end

---@private
---@param listBox CS.Barotrauma.GUIListBox
---@param characterFrame CS.Barotrauma.GUIFrame
---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.HRManagerUI.CreateCharacterPreviewFrame(listBox, characterFrame, characterInfo) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.HRManagerUI.CreateRenamingComponent(button, userData) end

---@private
function CS.Barotrauma.HRManagerUI.CreateUI() end

---@private
---@param characterInfo CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.HRManagerUI.EnoughReputationToHire(characterInfo) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param selection any
---@return boolean
function CS.Barotrauma.HRManagerUI.FireCharacter(button, selection) end

---@private
---@param listBox CS.Barotrauma.GUIListBox
function CS.Barotrauma.HRManagerUI.RefreshCrewFrames(listBox) end

--- This will simply update each of the HR view lists (hireables, pending hires, and crew) from the most up to date information. It is a sane version of UpdateLocationView that won't break things even if used outside of whatever arbitrary conditions that one was made for.
function CS.Barotrauma.HRManagerUI.RefreshHRView() end

function CS.Barotrauma.HRManagerUI.RefreshUI() end

---@private
---@param createNetworkMessage? boolean
---@return boolean
function CS.Barotrauma.HRManagerUI.RemoveAllPendingHires(createNetworkMessage) end

---@private
---@param characterInfo CS.Barotrauma.CharacterInfo
---@param setTotalHireCost? boolean
---@param createNetworkMessage? boolean
---@return boolean
function CS.Barotrauma.HRManagerUI.RemovePendingHire(characterInfo, setTotalHireCost, createNetworkMessage) end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@param newName string
---@return boolean
function CS.Barotrauma.HRManagerUI.RenameCharacter(characterInfo, newName) end

---@private
---@param listBox CS.Barotrauma.GUIListBox
---@param characterFrame CS.Barotrauma.GUIFrame
---@param characterInfo CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.HRManagerUI.SelectCharacter(listBox, characterFrame, characterInfo) end

---@param updatePending? boolean
---@param renameCharacter CS.System.ValueTuple<CS.Barotrauma.CharacterInfo, string>
---@param firedCharacter CS.Barotrauma.CharacterInfo
---@param validateHires? boolean
function CS.Barotrauma.HRManagerUI.SendCrewState(updatePending, renameCharacter, firedCharacter, validateHires) end

---@param location CS.Barotrauma.Location
---@param availableHires CS.Barotrauma.CharacterInfo[]
function CS.Barotrauma.HRManagerUI.SetHireables(location, availableHires) end

---@param characterInfos integer[]
---@param characterInfoReserveBenchStatuses boolean[]
---@param location CS.Barotrauma.Location
---@param checkCrewSizeLimit boolean
function CS.Barotrauma.HRManagerUI.SetPendingHires(characterInfos, characterInfoReserveBenchStatuses, location, checkCrewSizeLimit) end

---@private
function CS.Barotrauma.HRManagerUI.SetTotalHireCost() end

---@private
---@param list CS.Barotrauma.GUIListBox
---@param sortingMethod CS.Barotrauma.HRManagerUI.SortingMethod
function CS.Barotrauma.HRManagerUI.SortCharacters(list, sortingMethod) end

function CS.Barotrauma.HRManagerUI.Update() end

function CS.Barotrauma.HRManagerUI.UpdateCrew() end

---@overload fun(location: CS.Barotrauma.Location)
function CS.Barotrauma.HRManagerUI.UpdateHireables() end

---@private
---@param location CS.Barotrauma.Location
---@param removePending boolean
---@param prevLocation CS.Barotrauma.Location
function CS.Barotrauma.HRManagerUI.UpdateLocationView(location, removePending, prevLocation) end

---@param hires CS.Barotrauma.CharacterInfo[]
---@param takeMoney? boolean
---@param createNetworkEvent? boolean
---@param createNotification? boolean
---@return boolean
function CS.Barotrauma.HRManagerUI.ValidateHires(hires, takeMoney, createNetworkEvent, createNotification) end

---@enum CS.Barotrauma.HRManagerUI.SortingMethod
CS.Barotrauma.HRManagerUI.SortingMethod = {
    AlphabeticalAsc = 0,
    JobAsc = 1,
    PriceAsc = 2,
    PriceDesc = 3,
    SkillAsc = 4,
    SkillDesc = 5,
}

---@class CS.Barotrauma.HUD
CS.Barotrauma.HUD = {}

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.HUD.CloseHUD(rect) end

---@class CS.Barotrauma.HUDLayoutSettings
---@field BottomRightInfoArea CS.Microsoft.Xna.Framework.Rectangle
---@field ButtonAreaTop CS.Microsoft.Xna.Framework.Rectangle
---@field ChatBoxArea CS.Microsoft.Xna.Framework.Rectangle
---@field CrewArea CS.Microsoft.Xna.Framework.Rectangle
---@field HealthBarAfflictionArea CS.Microsoft.Xna.Framework.Rectangle
---@field HealthBarArea CS.Microsoft.Xna.Framework.Rectangle
---@field HealthWindowAreaLeft CS.Microsoft.Xna.Framework.Rectangle
---@field InventoryAreaLower CS.Microsoft.Xna.Framework.Rectangle
---@field InventoryTopY integer
---@field ItemHUDArea CS.Microsoft.Xna.Framework.Rectangle
---@field MessageAreaTop CS.Microsoft.Xna.Framework.Rectangle
---@field ObjectiveAnchor CS.Microsoft.Xna.Framework.Rectangle
---@field Padding integer
---@field PortraitArea CS.Microsoft.Xna.Framework.Rectangle
---@field TutorialObjectiveListArea CS.Microsoft.Xna.Framework.Rectangle
---@field VotingArea CS.Microsoft.Xna.Framework.Rectangle
---@field DebugDraw boolean
---@field private inventoryTopY integer
CS.Barotrauma.HUDLayoutSettings = {}

function CS.Barotrauma.HUDLayoutSettings.CreateAreas() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.HUDLayoutSettings.Draw(spriteBatch) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.RectTransform
function CS.Barotrauma.HUDLayoutSettings.ToRectTransform(rect, parent) end

---@class CS.Barotrauma.HUDProgressBar
---@field Progress number
---@field Text CS.Barotrauma.LocalizedString
---@field TextTag string
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field EmptyColor CS.Microsoft.Xna.Framework.Color
---@field FadeTimer number
---@field FullColor CS.Microsoft.Xna.Framework.Color
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field private parentSub CS.Barotrauma.Submarine
---@field private progress number
---@field private textTag string
---@field private worldPosition CS.Microsoft.Xna.Framework.Vector2
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, textTag: string, parentSubmarine: CS.Barotrauma.Submarine): CS.Barotrauma.HUDProgressBar
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, parentSubmarine: CS.Barotrauma.Submarine, emptyColor: CS.Microsoft.Xna.Framework.Color, fullColor: CS.Microsoft.Xna.Framework.Color, textTag: string): CS.Barotrauma.HUDProgressBar
CS.Barotrauma.HUDProgressBar = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.HUDProgressBar.Draw(spriteBatch, cam) end

---@param deltatime number
function CS.Barotrauma.HUDProgressBar.Update(deltatime) end

---@class CS.Barotrauma.HashlessFile: CS.Barotrauma.ContentFile
CS.Barotrauma.HashlessFile = {}

---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.HashlessFile.CalculateHash() end

---@class CS.Barotrauma.HireManager
---@field AvailableCharacters CS.Barotrauma.CharacterInfo[]
---@field PendingHires CS.Barotrauma.CharacterInfo[]
---@field MaxAvailableCharacters integer
---@overload fun(): CS.Barotrauma.HireManager
CS.Barotrauma.HireManager = {}

---@param location CS.Barotrauma.Location
---@param amount integer
function CS.Barotrauma.HireManager.GenerateCharacters(location, amount) end

---@private
---@param faction CS.Barotrauma.FactionPrefab
function CS.Barotrauma.HireManager.GenerateFactionCharacters(faction) end

---@param hires fun(): CS.Barotrauma.CharacterInfo
---@return integer
---@overload fun(hire: CS.Barotrauma.CharacterInfo): integer
function CS.Barotrauma.HireManager.GetSalaryFor(hires) end

function CS.Barotrauma.HireManager.Remove() end

---@param character CS.Barotrauma.CharacterInfo
function CS.Barotrauma.HireManager.RemoveCharacter(character) end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@param newName string
function CS.Barotrauma.HireManager.RenameCharacter(characterInfo, newName) end

---@enum CS.Barotrauma.HitDetection
CS.Barotrauma.HitDetection = {
    Distance = 0,
    Contact = 1,
    None = 2,
}

---@class CS.Barotrauma.Hull: CS.Barotrauma.MapEntity
---@field AmbientLight CS.Microsoft.Xna.Framework.Color
--- The average of the dirtiness values of the sections, 0 being no dirt, 1 meaning the entire hull is at maximum dirtiness.
---@field AverageDirtiness number
--- Average color of the background sections
---@field AveragePaintedColor CS.Microsoft.Xna.Framework.Color
---@field AvoidStaying boolean
---@field BackgroundSections CS.Barotrauma.BackgroundSection[]
---@field BallastFlora CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior
---@field CeilingHeight number
---@field DecalCount integer
---@field DisplayName CS.Barotrauma.LocalizedString
---@field DrawBelowWater boolean
---@field DrawOverWater boolean
---@field DrawSurface number
---@field FakeFireSources CS.Barotrauma.DummyFireSource[]
--- Can be used by conditionals
---@field FireCount integer
---@field FireSources CS.Barotrauma.FireSource[]
---@field private ForceAsWetRoom boolean
---@field IsAirlock boolean
--- Returns true if the blue component of the background color is twice as bright as the red and green. Can be used by StatusEffects.
---@field IsBlue boolean
--- Returns true if the green component of the background color is twice as bright as the red and blue. Can be used by StatusEffects.
---@field IsGreen boolean
--- Returns true if the red component of the background color is twice as bright as the blue and green. Can be used by StatusEffects.
---@field IsRed boolean
---@field IsWetRoom boolean
---@field LethalPressure number
---@field Linkable boolean
---@field Name string
--- Inherited flags from outpost generation. If the hull hasn't been given any (e.g. when the module is loaded in the sub editor instead of being part of a generated outpost), falls back to the flags of the outpost module the hull belongs to.
---@field OutpostModuleTags fun(): CS.Barotrauma.Identifier
---@field Oxygen number
---@field OxygenPercentage number
---@field Pressure number
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field RoomName string
---@field SelectableInEditor boolean
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field SupportsPaintedColors boolean
---@field Surface number
--- Can be used to temporarily make bots avoid staying in this hull.
---@field TemporaryAvoidStayingTime number
---@field Volume number
---@field WaterPercentage number
---@field WaterVolume number
---@field WaveVel number[]
---@field WaveY number[]
---@field WorldSurface number
---@field ConnectedGaps CS.Barotrauma.Gap[]
---@field OriginalAmbientLight CS.Microsoft.Xna.Framework.Color | nil
---@field Visible boolean
---@field private adjacentHulls fun(): CS.Barotrauma.Hull
---@field private ambientLight CS.Microsoft.Xna.Framework.Color
---@field private avoidStaying boolean
---@field private decals CS.Barotrauma.Decal[]
---@field private drawSurface number
---@field private isWetRoom boolean
---@field private leftDelta number[]
---@field private lethalPressure number
---@field private minimumPaintAmountToDraw number
---@field private moduleTags fun(): CS.Barotrauma.Identifier
---@field private networkUpdatePending boolean
---@field private networkUpdateTimer number
---@field private oxygen number
---@field private paintAmount number
---@field private pendingDecalUpdates fun(): CS.Barotrauma.Decal
--- Note that sector != section: a sector is a group of BackgroundSectionsPerNetworkEvent sections that are updated together in a single network event.
---@field private pendingSectorUpdates fun(): integer
---@field private pressure number
---@field properties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field private remoteBackgroundSections CS.Barotrauma.BackgroundSection[]
---@field private remoteDecals CS.Barotrauma.Hull.RemoteDecal[]
---@field private remoteFireSources CS.Barotrauma.Hull.NetworkFireSource[]
---@field private remoteOxygenPercentage number
---@field private remoteWaterVolume number
---@field private rightDelta number[]
---@field private roomName string
---@field private serverUpdateDelay number
---@field private surface number
---@field private update boolean
---@field private waterVolume number
---@field private waveVel number[]
---@field private waveY number[]
---@field xBackgroundMax integer
---@field yBackgroundMax integer
---@field BackgroundSectionSize integer
---@field BackgroundSectionsPerNetworkEvent integer
---@field private DecalAlphaRemoveThreshold number
---@field EditFire boolean
---@field EditWater boolean
---@field EntityGrids CS.Barotrauma.EntityGrid[]
---@field HullList CS.Barotrauma.Hull[]
---@field MaxCompress number
---@field MaxDecalsPerHull integer
---@field MaxFireSources integer
---@field OxygenConsumptionSpeed number
---@field OxygenDeteriorationSpeed number
---@field OxygenDistributionSpeed number
--- How fast the pressure in the hull builds up when there's a gap leading outside
---@field PressureBuildUpSpeed number
--- How fast the pressure in the hull goes back to normal when it's no longer full of water
---@field PressureDropSpeed number
---@field private SectionHeight integer
---@field private SectionWidth integer
---@field ShowHulls boolean
---@field WaveDampening number
---@field WaveSpread number
---@field WaveStiffness number
---@field WaveWidth integer
--- Used in Single)
---@field private cachedDistances table<CS.Barotrauma.Hull, number>
---@field private corners CS.Microsoft.Xna.Framework.Vector3[]
---@field private maxColorStrength number
---@field private minColorStrength number
---@field private prevCorners CS.Microsoft.Xna.Framework.Vector3[]
---@field private prevUVs CS.Microsoft.Xna.Framework.Vector2[]
--- Used in Single)
---@field private priorityQueue CS.System.Collections.Generic.PriorityQueue<CS.System.ValueTuple<CS.Barotrauma.Hull, CS.Microsoft.Xna.Framework.Vector2>, number>
---@field private uvCoords CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(rectangle: CS.Microsoft.Xna.Framework.Rectangle): CS.Barotrauma.Hull
---@overload fun(rectangle: CS.Microsoft.Xna.Framework.Rectangle, submarine: CS.Barotrauma.Submarine, id?: integer): CS.Barotrauma.Hull
CS.Barotrauma.Hull = {}

---@param decalId integer
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param scale number
---@param isNetworkEvent boolean
---@param multiplyByPrefabScale? boolean
---@param spriteIndex integer | nil
---@return CS.Barotrauma.Decal
---@overload fun(decalIdentifier: CS.Barotrauma.Identifier, worldPosition: CS.Microsoft.Xna.Framework.Vector2, scale: number, isNetworkEvent: boolean, multiplyByPrefabScale?: boolean, spriteIndex: (integer | nil)): CS.Barotrauma.Decal
function CS.Barotrauma.Hull.AddDecal(decalId, worldPosition, scale, isNetworkEvent, multiplyByPrefabScale, spriteIndex) end

---@param fireSource CS.Barotrauma.FireSource
function CS.Barotrauma.Hull.AddFireSource(fireSource) end

---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.Hull.AddToGrid(submarine) end

---@param deltaTime number
---@param item CS.Barotrauma.Item
function CS.Barotrauma.Hull.ApplyFlowForces(deltaTime, item) end

---@private
function CS.Barotrauma.Hull.ApplyRemoteState() end

---@private
---@param other CS.Barotrauma.Hull
---@param allowIndirect? boolean
---@return boolean
function CS.Barotrauma.Hull.CanSeeOther(other, allowIndirect) end

function CS.Barotrauma.Hull.CleanAllSections() end

---@param section CS.Barotrauma.BackgroundSection
---@param cleanVal number
---@param updateRequired boolean
function CS.Barotrauma.Hull.CleanSection(section, cleanVal, updateRequired) end

function CS.Barotrauma.Hull.CleanUpStaticReferences() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Hull.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Hull.ClientEventWrite(msg, extraData) end

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.Hull.Clone() end

---@private
function CS.Barotrauma.Hull.CreateBackgroundSections() end

---@private
---@param inGame? boolean
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Hull.CreateEditingHUD(inGame) end

---@return string
function CS.Barotrauma.Hull.CreateRoomName() end

---@param c CS.Barotrauma.Character
function CS.Barotrauma.Hull.DetectItemVisibility(c) end

--- Is this hull or any of the items inside it tagged as "airlock"?
---@private
function CS.Barotrauma.Hull.DetermineIsAirlock() end

--- Makes the hull more dirty.
---@param dirtyVal number
---@param gradientToBottom boolean
---@param requiresUpdate boolean
function CS.Barotrauma.Hull.DirtyAllSections(dirtyVal, gradientToBottom, requiresUpdate) end

---@param sections CS.Barotrauma.BackgroundSection[]
---@param dirtyVal number
---@param requiresUpdate boolean
function CS.Barotrauma.Hull.DirtySections(sections, dirtyVal, requiresUpdate) end

---@param index integer
---@param row integer
---@return boolean
function CS.Barotrauma.Hull.DoesSectionMatch(index, row) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param back? boolean
function CS.Barotrauma.Hull.Draw(spriteBatch, editing, back) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Hull.DrawDecals(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param depth? number
function CS.Barotrauma.Hull.DrawSectionColors(spriteBatch, depth) end

---@param deltaTime number
---@param amount number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param extinguishRealFires? boolean
---@param extinguishFakeFires? boolean
function CS.Barotrauma.Hull.Extinguish(deltaTime, amount, position, extinguishRealFires, extinguishFakeFires) end

--- Returns the hull which contains the point (or null if it isn't inside any)
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param guess CS.Barotrauma.Hull
---@param useWorldCoordinates? boolean
---@param inclusive? boolean
---@return CS.Barotrauma.Hull
function CS.Barotrauma.Hull.FindHull(position, guess, useWorldCoordinates, inclusive) end

--- Returns the hull which contains the point (or null if it isn't inside any). The difference to FindHull is that this method goes through all hulls without trying to first find the sub the point is inside and checking the hulls in that sub. = This is slower, use with caution in situations where the sub's extents or hulls may have changed after it was loaded.
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param guess CS.Barotrauma.Hull
---@param useWorldCoordinates? boolean
---@param inclusive? boolean
---@return CS.Barotrauma.Hull
function CS.Barotrauma.Hull.FindHullUnoptimized(position, guess, useWorldCoordinates, inclusive) end

---@param worldRect CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Barotrauma.EntityGrid
---@overload fun(submarine: CS.Barotrauma.Submarine): CS.Barotrauma.EntityGrid
function CS.Barotrauma.Hull.GenerateEntityGrid(worldRect) end

---@private
---@param connectedHulls fun(): CS.Barotrauma.Hull
---@param step integer
---@param searchDepth integer
---@param ignoreClosedGaps? boolean
---@return nil
---@return integer
function CS.Barotrauma.Hull.GetAdjacentHulls(connectedHulls, step, searchDepth, ignoreClosedGaps) end

--- Approximate distance from this hull to the target hull, moving through open gaps without passing through walls. Uses a Dijkstra's algorithm to find the shortest path.
---@param startWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param endWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param targetHull CS.Barotrauma.Hull
---@param maxDistance number
---@param distanceMultiplierPerClosedDoor? number
---@param minimumGapOpenness? number
---@return number
function CS.Barotrauma.Hull.GetApproximateDistance(startWorldPos, endWorldPos, targetHull, maxDistance, distanceMultiplierPerClosedDoor, minimumGapOpenness) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.BackgroundSection
function CS.Barotrauma.Hull.GetBackgroundSection(worldPosition) end

---@param backgroundSection CS.Barotrauma.BackgroundSection
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Hull.GetBackgroundSectionWorldPos(backgroundSection) end

---@param rectArea CS.Microsoft.Xna.Framework.Rectangle
---@return fun(): CS.Barotrauma.BackgroundSection
function CS.Barotrauma.Hull.GetBackgroundSectionsViaContaining(rectArea) end

---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Hull.GetBorders() end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Hull
function CS.Barotrauma.Hull.GetCleanTarget(worldPosition) end

---@param includingThis boolean
---@param searchDepth integer | nil
---@param ignoreClosedGaps? boolean
---@return fun(): CS.Barotrauma.Hull
function CS.Barotrauma.Hull.GetConnectedHulls(includingThis, searchDepth, ignoreClosedGaps) end

---@param linkedHulls CS.Barotrauma.Hull[]
---@param includeHiddenHulls? boolean
function CS.Barotrauma.Hull.GetLinkedHulls(linkedHulls, includeHiddenHulls) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return integer
---@overload fun(xPos: number): integer
function CS.Barotrauma.Hull.GetWaveIndex(position) end

---@param section CS.Barotrauma.BackgroundSection
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param strength number | nil
---@param requiresUpdate boolean
---@param isCleaning boolean
function CS.Barotrauma.Hull.IncreaseSectionColorOrStrength(section, color, strength, requiresUpdate, isCleaning) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Hull.IsMouseOn(position) end

---@param worldView CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.Hull.IsVisible(worldView) end

--- Does this hull have any doors leading outside?
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Hull.LeadsOutside(character) end

---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.Hull
function CS.Barotrauma.Hull.Load(element, submarine, idRemap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Hull.Move(amount, ignoreContacts) end

function CS.Barotrauma.Hull.OnMapLoaded() end

---@private
function CS.Barotrauma.Hull.RefreshAveragePaintedColorAndDirtiness() end

function CS.Barotrauma.Hull.Remove() end

---@param fire CS.Barotrauma.FireSource
function CS.Barotrauma.Hull.RemoveFire(fire) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Hull.Save(parentElement) end

---@param tags fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.Hull.SetModuleTags(tags) end

---@param section CS.Barotrauma.BackgroundSection
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param strength number | nil
function CS.Barotrauma.Hull.SetSectionColorOrStrength(section, color, strength) end

function CS.Barotrauma.Hull.ShallowRemove() end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param action fun(obj: CS.Barotrauma.Hull.BackgroundSectionNetworkUpdate)
---@return nil
---@return integer
function CS.Barotrauma.Hull.SharedBackgroundSectionRead(msg, action) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param backgroundSectionsEventData CS.Barotrauma.Hull.BackgroundSectionsEventData
---@return nil
---@return CS.Barotrauma.Hull.BackgroundSectionsEventData
function CS.Barotrauma.Hull.SharedBackgroundSectionsWrite(msg, backgroundSectionsEventData) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@return nil
---@return number
---@return CS.Barotrauma.Hull.NetworkFireSource[]
function CS.Barotrauma.Hull.SharedStatusRead(msg) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Hull.SharedStatusWrite(msg) end

---@return string
function CS.Barotrauma.Hull.ToString() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Hull.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Hull.UpdateCheats(deltaTime, cam) end

---@param cam CS.Barotrauma.Camera
---@param deltaTime number
function CS.Barotrauma.Hull.UpdateEditing(cam, deltaTime) end

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Hull.UpdateProjSpecific(deltaTime, cam) end

---@param cam CS.Barotrauma.Camera
---@param renderer CS.Barotrauma.WaterRenderer
---@overload fun(cam: CS.Barotrauma.Camera, entityGrid: CS.Barotrauma.EntityGrid, renderer: CS.Barotrauma.WaterRenderer)
function CS.Barotrauma.Hull.UpdateVertices(cam, renderer) end

---@class CS.Barotrauma.Hull.BackgroundSectionNetworkUpdate
---@field Color CS.Microsoft.Xna.Framework.Color
---@field ColorStrength number
---@field SectionIndex integer
---@overload fun(sectionIndex: integer, color: CS.Microsoft.Xna.Framework.Color, colorStrength: number): CS.Barotrauma.Hull.BackgroundSectionNetworkUpdate
CS.Barotrauma.Hull.BackgroundSectionNetworkUpdate = {}

---@class CS.Barotrauma.Hull.BackgroundSectionsEventData
---@field EventType CS.Barotrauma.Hull.EventType
---@field SectorStartIndex integer
---@overload fun(sectorStartIndex: integer): CS.Barotrauma.Hull.BackgroundSectionsEventData
CS.Barotrauma.Hull.BackgroundSectionsEventData = {}

---@class CS.Barotrauma.Hull.BallastFloraEventData
---@field EventType CS.Barotrauma.Hull.EventType
---@field Behavior CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior
---@field SubEventData CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.IEventData
---@overload fun(behavior: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior, subEventData: CS.Barotrauma.MapCreatures.Behavior.BallastFloraBehavior.IEventData): CS.Barotrauma.Hull.BallastFloraEventData
CS.Barotrauma.Hull.BallastFloraEventData = {}

---@class CS.Barotrauma.Hull.DecalEventData
---@field EventType CS.Barotrauma.Hull.EventType
---@field Decal CS.Barotrauma.Decal
---@overload fun(decal: CS.Barotrauma.Decal): CS.Barotrauma.Hull.DecalEventData
CS.Barotrauma.Hull.DecalEventData = {}

---@enum CS.Barotrauma.Hull.EventType
CS.Barotrauma.Hull.EventType = {
    Status = 0,
    MinValue = 0,
    Decal = 1,
    BackgroundSections = 2,
    BallastFlora = 3,
    MaxValue = 3,
}

---@class CS.Barotrauma.Hull.IEventData: CS.Barotrauma.Networking.NetEntityEvent.IData
---@field EventType CS.Barotrauma.Hull.EventType
CS.Barotrauma.Hull.IEventData = {}

---@class CS.Barotrauma.Hull.NetworkFireSource
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Size number
---@overload fun(hull: CS.Barotrauma.Hull, normalizedPosition: CS.Microsoft.Xna.Framework.Vector2, normalizedSize: number): CS.Barotrauma.Hull.NetworkFireSource
CS.Barotrauma.Hull.NetworkFireSource = {}

---@class CS.Barotrauma.Hull.RemoteDecal
---@field DecalAlpha number
---@field DecalId integer
---@field NormalizedPos CS.Microsoft.Xna.Framework.Vector2
---@field Scale number
---@field SpriteIndex integer
---@overload fun(decalId: integer, spriteIndex: integer, normalizedPos: CS.Microsoft.Xna.Framework.Vector2, scale: number, decalAlpha: number): CS.Barotrauma.Hull.RemoteDecal
CS.Barotrauma.Hull.RemoteDecal = {}

---@class CS.Barotrauma.Hull.StatusEventData
---@field EventType CS.Barotrauma.Hull.EventType
---@overload fun(): CS.Barotrauma.Hull.StatusEventData
CS.Barotrauma.Hull.StatusEventData = {}

---@class CS.Barotrauma.HumanAIController: CS.Barotrauma.AIController
---@field AimAccuracy number
---@field AimSpeed number
--- While enabled, the NPC doesn't consider anyone hostile based on their team or faction (e.g. the NPCs of an outpost that has surrendered). The underlying hostile teams and faction reputation are left as they are, so hostilities resume when this is disabled. The NPC doesn't fight back against the player team either, but it can still flee from them. Other targets (e.g. monsters) are unaffected.
---@field Ceasefire boolean
---@field CurrentHullSafety number
--- How far the character can seek new weapons from.
---@field FindWeaponsRange number
--- Affects how far the character can hear sounds created by AI targets with the tag ProvocativeToHumanAI. Used as a multiplier on the sound range of the target, e.g. a value of 0.5 would mean a target with a sound range of 1000 would need to be within 500 units for this character to hear it. Only affects the "fight intruders" objective, which makes the character go and inspect noises.
---@field Hearing number
---@field IsMentallyUnstable boolean
---@field private IsPastInitiateCombatOutsideTime boolean
---@field MentalStateManager CS.Barotrauma.MentalStateManager
---@field ObjectiveManager CS.Barotrauma.AIObjectiveManager
---@field PathSteering CS.Barotrauma.IndoorsSteeringManager
--- How far other characters can hear reports done by this character (e.g. reports for fires, intruders). Defaults to infinity.
---@field ReportRange number
---@field ShipCommandManager CS.Barotrauma.ShipCommandManager
---@field SortTimer number
--- Waypoints that are not linked to a sub (e.g. main path). NOTE: submarines can include waypoints that are outside hulls! When the AI is set to use level waypoints, it will ignore these, and only use waypoints that are part of the level.
---@field UseLevelWaypoints boolean
--- Resets each frame
---@field AutoFaceMovement boolean
---@field IgnoredItems CS.Barotrauma.Item[]
---@field UnreachableHulls fun(): CS.Barotrauma.Hull
---@field UnsafeHulls fun(): CS.Barotrauma.Hull
---@field private _aimAccuracy number
---@field private _aimSpeed number
---@field private crouchRaycastTimer number
---@field private dirtyHullSafetyCalculations fun(): CS.Barotrauma.Hull
---@field private draggedTimer number
---@field private enemyCheckInterval number
---@field private enemyCheckTimer number
---@field private enemySpotDistanceInside number
---@field private enemySpotDistanceOutside number
---@field private findItemState CS.Barotrauma.HumanAIController.FindItemState
---@field private flipTimer number
---@field private freezeAI boolean
--- Team(s) that should be considered hostile by the NPC.
---@field private hostileTeams fun(): CS.Barotrauma.CharacterTeamType
--- Accumulating list of attacks done to this character while the character is incapacitated or stunned
---@field private incapacitatedAttackResults table<CS.Barotrauma.Character, CS.Barotrauma.AttackResult>
---@field private initiateCombatOutsideUntilTime number | nil
---@field private insideSteering CS.Barotrauma.SteeringManager
---@field private isBlocked boolean
---@field private itemIndex integer
---@field private itemsToRelocate fun(): CS.Barotrauma.Item
---@field private knownHulls table<CS.Barotrauma.Hull, CS.Barotrauma.HumanAIController.HullSafety>
---@field private lastStructureDamageAccumulatorReset number
---@field private maxSteeringBuffer number
---@field private minSteeringBuffer number
---@field private objectiveManager CS.Barotrauma.AIObjectiveManager
---@field private obstacleRaycastIntervalLong number
---@field private obstacleRaycastIntervalShort number
---@field private obstacleRaycastTimer number
---@field private outsideSteering CS.Barotrauma.SteeringManager
--- List of previous attacks done to this character
---@field private previousAttackResults table<CS.Barotrauma.Character, CS.Barotrauma.AttackResult>
---@field private previousHealAmounts table<CS.Barotrauma.Character, number>
---@field private reactTimer number
---@field private refuseDraggingTimer number
---@field private reportProblemsInterval number
---@field private reportProblemsTimer number
---@field private respondToAttackTimer number
---@field private shouldCrouch boolean
---@field private steeringBuffer number
---@field private steeringBufferIncreaseSpeed number
---@field private structureDamageAccumulatedPerSecond table<CS.Barotrauma.Character, number>
---@field private structureDamageAccumulator table<CS.Barotrauma.Character, number>
---@field private unreachableClearTimer number
---@field private wasDead boolean
---@field DebugAI boolean
---@field DisableCrewAI boolean
---@field private FlipInterval number
---@field HULL_LOW_OXYGEN_PERCENTAGE number
---@field HULL_SAFETY_THRESHOLD number
---@field private MaxAccumulatedStructureDamagePerSecond number
---@field private RefuseDraggingDuration number
--- The bot breaks free if being dragged by a human player from another team for longer than this
---@field private RefuseDraggingThresholdHigh number
--- If the RefuseDraggingDuration is active (the bot recently broke free of being dragged), the bot breaks free much faster
---@field private RefuseDraggingThresholdLow number
---@field private RespondToAttackInterval number
--- Maximum distance between two enemies for them to be considered similar combat targets, used to prevent unnecessary target switching
---@field private SimilarCombatTargetDistance number
---@field private StructureDamageAccumulatorResetInterval number
---@field private characterWaitOnSwitch number
---@field private clearUnreachableInterval number
---@field private crouchRaycastInterval number
---@field private matchingItems CS.Barotrauma.Item[]
---@field private reactionTime number
---@field private sortObjectiveInterval number
---@overload fun(c: CS.Barotrauma.Character): CS.Barotrauma.HumanAIController
CS.Barotrauma.HumanAIController = {}

---@private
---@param accumulator table<CS.Barotrauma.Character, CS.Barotrauma.AttackResult>
---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.HumanAIController.AccumulateAttackResult(accumulator, attacker, attackResult) end

---@param mode CS.Barotrauma.AIObjectiveCombat.CombatMode
---@param target CS.Barotrauma.Character
---@param delay? number
---@param abortCondition fun(arg: CS.Barotrauma.AIObjective): boolean
---@param onAbort fun()
---@param onCompleted fun()
---@param allowHoldFire? boolean
---@param speakWarnings? boolean
function CS.Barotrauma.HumanAIController.AddCombatObjective(mode, target, delay, abortCondition, onAbort, onCompleted, allowHoldFire, speakWarnings) end

---@private
---@param damageAmount number
---@param attacker CS.Barotrauma.Character
---@return nil
---@return number
---@return number
function CS.Barotrauma.HumanAIController.AddStructureDamageToAccumulator(damageAmount, attacker) end

---@return boolean
function CS.Barotrauma.HumanAIController.AllowCampaignInteraction() end

--- Applies the reputation loss for stealing the item (calculated based on the item's value).
---@param item CS.Barotrauma.Item
---@return number
function CS.Barotrauma.HumanAIController.ApplyStealingReputationLoss(item) end

---@param hull CS.Barotrauma.Hull
function CS.Barotrauma.HumanAIController.AskToRecalculateHullSafety(hull) end

---@private
---@param hull CS.Barotrauma.Hull
---@param character CS.Barotrauma.Character
---@param visibleHulls fun(): CS.Barotrauma.Hull
---@return number
---@overload fun(hull: CS.Barotrauma.Hull, visibleHulls: (fun(): CS.Barotrauma.Hull), character: CS.Barotrauma.Character, ignoreWater?: boolean, ignoreOxygen?: boolean, ignoreFire?: boolean, ignoreEnemies?: boolean, ignorePressureProtection?: boolean): number
function CS.Barotrauma.HumanAIController.CalculateHullSafety(hull, character, visibleHulls) end

--- Returns hull safety for the character without ignoring any threats. Useful for example, when we need to calculate a safety value of the hull regardless of the protective equipment or buffs of the character. No caching involved (always recalculated).
---@param character CS.Barotrauma.Character
---@return number
function CS.Barotrauma.HumanAIController.CalculateObjectiveHullSafety(character) end

---@private
---@param deltaTime number
function CS.Barotrauma.HumanAIController.CheckCrouching(deltaTime) end

---@private
function CS.Barotrauma.HumanAIController.CheckForDraggedCorpses() end

---@private
---@param character CS.Barotrauma.Character
---@param target CS.Barotrauma.Character
---@param range number
---@return boolean
function CS.Barotrauma.HumanAIController.CheckReportRange(character, target, range) end

function CS.Barotrauma.HumanAIController.ClearForcedOrder() end

--- Makes the NPC stop considering the team hostile, undoing Character).
---@param team CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.HumanAIController.ClearHostileTeam(team) end

---@param predicate fun(arg: CS.Barotrauma.HumanAIController): boolean
---@return integer
---@overload fun(character: CS.Barotrauma.Character, predicate: (fun(arg: CS.Barotrauma.HumanAIController): boolean)): integer
function CS.Barotrauma.HumanAIController.CountBotsInTheCrew(predicate) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.HumanAIController.DebugDraw(spriteBatch) end

---@private
---@param character CS.Barotrauma.Character
---@param action fun(obj: CS.Barotrauma.HumanAIController)
---@param range? number
function CS.Barotrauma.HumanAIController.DoForEachBot(character, action, range) end

---@param deltaTime number
---@return boolean
function CS.Barotrauma.HumanAIController.Escape(deltaTime) end

---@param containableItem CS.Barotrauma.Item
---@return boolean
---@return CS.Barotrauma.Item
---@overload fun(character: CS.Barotrauma.Character, containableItem: CS.Barotrauma.Item, ignoredItems: CS.Barotrauma.Item[], itemIndex: integer): boolean, integer, CS.Barotrauma.Item
function CS.Barotrauma.HumanAIController.FindSuitableContainer(containableItem) end

---@private
---@param offender CS.Barotrauma.Character
---@param sub CS.Barotrauma.Submarine
---@param maxDist number
---@param checkVisibility boolean
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.HumanAIController.GetCharactersToReactToOffenses(offender, sub, maxDist, checkVisibility) end

---@param hull CS.Barotrauma.Hull
---@param character CS.Barotrauma.Character
---@param visibleHulls fun(): CS.Barotrauma.Hull
---@return number
---@overload fun(hull: CS.Barotrauma.Hull, visibleHulls: (fun(): CS.Barotrauma.Hull), character: CS.Barotrauma.Character, ignoreWater?: boolean, ignoreOxygen?: boolean, ignoreFire?: boolean, ignoreEnemies?: boolean): number
function CS.Barotrauma.HumanAIController.GetHullSafety(hull, character, visibleHulls) end

---@private
---@return number
function CS.Barotrauma.HumanAIController.GetReactionTime() end

---@param item CS.Barotrauma.Item
---@param includeOwnOutpost? boolean
function CS.Barotrauma.HumanAIController.HandleRelocation(item, includeOwnOutpost) end

---@param character CS.Barotrauma.Character
---@param conditionPercentage? number
---@param requireOxygenTank? boolean
---@return boolean
function CS.Barotrauma.HumanAIController.HasDivingGear(character, conditionPercentage, requireOxygenTank) end

--- Check whether the character has a diving mask in usable condition plus some oxygen.
---@param character CS.Barotrauma.Character
---@param conditionPercentage? number
---@param requireOxygenTank? boolean
---@return boolean
function CS.Barotrauma.HumanAIController.HasDivingMask(character, conditionPercentage, requireOxygenTank) end

--- Check whether the character has a diving suit in usable condition, suitable pressure protection for the depth, plus some oxygen.
---@param character CS.Barotrauma.Character
---@param conditionPercentage? number
---@param requireOxygenTank? boolean
---@param requireSuitablePressureProtection? boolean
---@return boolean
---@overload fun(character: CS.Barotrauma.Character, conditionPercentage?: number, requireOxygenTank?: boolean, requireSuitablePressureProtection?: boolean): boolean, CS.Barotrauma.Item
function CS.Barotrauma.HumanAIController.HasDivingSuit(character, conditionPercentage, requireOxygenTank, requireSuitablePressureProtection) end

---@param character CS.Barotrauma.Character
---@param tagOrIdentifier CS.Barotrauma.Identifier
---@param containedTag CS.Barotrauma.Identifier
---@param conditionPercentage? number
---@param requireEquipped? boolean
---@param recursive? boolean
---@param predicate fun(arg: CS.Barotrauma.Item): boolean
---@return boolean
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.HumanAIController.HasItem(character, tagOrIdentifier, containedTag, conditionPercentage, requireEquipped, recursive, predicate) end

function CS.Barotrauma.HumanAIController.InitMentalStateManager() end

---@param potentialEnemySubmarines fun(): CS.Barotrauma.Submarine
---@param crew fun(): CS.Barotrauma.Character
---@return CS.Barotrauma.ShipCommandManager
function CS.Barotrauma.HumanAIController.InitShipCommandManager(potentialEnemySubmarines, crew) end

---@param c CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.HumanAIController.IsActive(c) end

---@param character CS.Barotrauma.Character
---@param hull CS.Barotrauma.Hull
---@return boolean
function CS.Barotrauma.HumanAIController.IsBallastFloraNoticeable(character, hull) end

---@private
---@param self CS.Barotrauma.Character
---@param other CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.HumanAIController.IsBotInTheCrew(self, other) end

---@param other CS.Barotrauma.Character
---@param onlySameTeam? boolean
---@return boolean
---@overload fun(me: CS.Barotrauma.Character, other: CS.Barotrauma.Character, onlySameTeam?: boolean, ignoreHuskDisguising?: boolean): boolean
function CS.Barotrauma.HumanAIController.IsFriendly(other, onlySameTeam) end

--- Used for NPCs to check whether they are in a hostile faction towards the player.
---@return boolean
function CS.Barotrauma.HumanAIController.IsInHostileFaction() end

---@param target CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.HumanAIController.IsInHostileTeam(target) end

---@param target CS.Barotrauma.Items.Components.ItemComponent
---@param team CS.Barotrauma.CharacterTeamType
---@return boolean
---@return CS.Barotrauma.Character
function CS.Barotrauma.HumanAIController.IsItemTargetedBySomeone(target, team) end

---@param team CS.Barotrauma.CharacterTeamType
---@return boolean
function CS.Barotrauma.HumanAIController.IsTeamHostile(team) end

---@param predicate fun(arg: CS.Barotrauma.HumanAIController): boolean
---@return boolean
---@overload fun(character: CS.Barotrauma.Character, predicate: (fun(arg: CS.Barotrauma.HumanAIController): boolean)): boolean
function CS.Barotrauma.HumanAIController.IsTrueForAllBotsInTheCrew(predicate) end

---@param predicate fun(arg: CS.Barotrauma.HumanAIController): boolean
---@return boolean
---@overload fun(character: CS.Barotrauma.Character, predicate: (fun(arg: CS.Barotrauma.HumanAIController): boolean)): boolean
function CS.Barotrauma.HumanAIController.IsTrueForAnyBotInTheCrew(predicate) end

---@param predicate fun(arg: CS.Barotrauma.Character): boolean
---@param onlyActive? boolean
---@param onlyConnectedSubs? boolean
---@return boolean
function CS.Barotrauma.HumanAIController.IsTrueForAnyCrewMember(predicate, onlyActive, onlyConnectedSubs) end

---@param item CS.Barotrauma.Item
---@param thief CS.Barotrauma.Character
function CS.Barotrauma.HumanAIController.ItemTaken(item, thief) end

---@param hull CS.Barotrauma.Hull
---@param objectiveManager CS.Barotrauma.AIObjectiveManager
---@return boolean
---@return boolean
function CS.Barotrauma.HumanAIController.NeedsDivingGear(hull, objectiveManager) end

---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.HumanAIController.OnAttacked(attacker, attackResult) end

---@private
---@param character CS.Barotrauma.Character
---@param causeOfDeath CS.Barotrauma.CauseOfDeath
function CS.Barotrauma.HumanAIController.OnCharacterDeath(character, causeOfDeath) end

---@param healer CS.Barotrauma.Character
---@param healAmount number
function CS.Barotrauma.HumanAIController.OnHealed(healer, healAmount) end

---@param planter CS.Barotrauma.Item
---@param offender CS.Barotrauma.Character
function CS.Barotrauma.HumanAIController.PlantUprooted(planter, offender) end

--- Updates the hull safety for all ai characters in the team. The idea is that the crew communicates (magically) via radio about the threats. The safety levels need to be calculated for each bot individually, because the formula takes into account things like current orders. There's now a cached value per each hull, which should prevent too frequent calculations.
---@private
---@param character CS.Barotrauma.Character
---@param hull CS.Barotrauma.Hull
function CS.Barotrauma.HumanAIController.PropagateHullSafety(character, hull) end

---@private
---@param hull CS.Barotrauma.Hull
function CS.Barotrauma.HumanAIController.RefreshHullSafety(hull) end

---@private
---@param character CS.Barotrauma.Character
---@param order CS.Barotrauma.Order
---@param hull CS.Barotrauma.Hull
function CS.Barotrauma.HumanAIController.RefreshTargets(character, order, hull) end

---@param reporter CS.Barotrauma.Character
---@param order CS.Barotrauma.Order
---@param targetHull CS.Barotrauma.Hull
function CS.Barotrauma.HumanAIController.ReportProblem(reporter, order, targetHull) end

---@protected
function CS.Barotrauma.HumanAIController.ReportProblems() end

function CS.Barotrauma.HumanAIController.Reset() end

---@private
---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
---@param latestAttackResult CS.Barotrauma.AttackResult | nil
function CS.Barotrauma.HumanAIController.RespondToAttack(attacker, attackResult, latestAttackResult) end

---@param target CS.Barotrauma.AITarget
function CS.Barotrauma.HumanAIController.SelectTarget(target) end

---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.HumanAIController.SetForcedOrder(order) end

---@param order CS.Barotrauma.Order
---@param speak? boolean
---@return CS.Barotrauma.AIObjective
function CS.Barotrauma.HumanAIController.SetOrder(order, speak) end

---@private
---@param target CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.HumanAIController.ShouldActOffensivelyAgainstTarget(target) end

---@private
function CS.Barotrauma.HumanAIController.SpeakAboutIssues() end

---@private
function CS.Barotrauma.HumanAIController.SpotEnemies() end

--- Stop starting fights (and drop started ones) while outside from the given time on. Cleared when the bot gets back inside. If several sources set a time, the earliest one wins. The point is that dives are by nature time-limited, so it makes sense their duration can affect task prioritization.
---@param time number
function CS.Barotrauma.HumanAIController.StopInitiatingCombatOutsideAt(time) end

---@private
---@param hull CS.Barotrauma.Hull
---@param safety CS.Barotrauma.HumanAIController.HullSafety
function CS.Barotrauma.HumanAIController.StoreHullSafety(hull, safety) end

--- Makes the bot put the item in a suitable container (e.g. after taking an empty fuel rod out of a reactor). If no suitable container is found, the item is left where it is.
---@param item CS.Barotrauma.Item
function CS.Barotrauma.HumanAIController.StoreItem(item) end

---@param structure CS.Barotrauma.MapEntity
---@param damageAmount number
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.HumanAIController.StructureDamaged(structure, damageAmount, attacker) end

---@private
---@param humanAI CS.Barotrauma.HumanAIController
---@param targetCharacter CS.Barotrauma.Character
---@param combatMode CS.Barotrauma.AIObjectiveCombat.CombatMode
---@return boolean
function CS.Barotrauma.HumanAIController.TriggerSecurity(humanAI, targetCharacter, combatMode) end

--- Attempt to make the NPC consider another team hostile. Also triggers an event that notifies about this in the campaign mode. Requires certain conditions to be met: e.g. characters in the player team or dwellers in a player-owned outpost cannot consider the player team hostile.
---@param team CS.Barotrauma.CharacterTeamType
---@param triggerPets? boolean
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.HumanAIController.TryMarkTeamAsHostile(team, triggerPets, attacker) end

---@private
function CS.Barotrauma.HumanAIController.UnequipUnnecessaryItems() end

---@param deltaTime number
function CS.Barotrauma.HumanAIController.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.HumanAIController.UpdateDragged(deltaTime) end

---@private
---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param caller CS.Barotrauma.Character
---@param target T2
---@return boolean
function CS.Barotrauma.HumanAIController.AddTargets(generic0, generic1, caller, target) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param caller CS.Barotrauma.Character
---@param target T2
function CS.Barotrauma.HumanAIController.RemoveTargets(generic0, generic1, caller, target) end

---@generic T
---@param generic0 userdata
---@return boolean
---@return T
function CS.Barotrauma.HumanAIController.TryGetAttackTarget(generic0) end

---@enum CS.Barotrauma.HumanAIController.FindItemState
CS.Barotrauma.HumanAIController.FindItemState = {
    None = 0,
    DivingSuit = 1,
    DivingMask = 2,
    OtherItem = 3,
}

---@class CS.Barotrauma.HumanAIController.HullSafety
---@field IsStale boolean
---@field safety number
---@field timer number
---@overload fun(safety: number): CS.Barotrauma.HumanAIController.HullSafety
CS.Barotrauma.HumanAIController.HullSafety = {}

---@param safety number
function CS.Barotrauma.HumanAIController.HullSafety.Reset(safety) end

---@param deltaTime number
---@return boolean
function CS.Barotrauma.HumanAIController.HullSafety.Update(deltaTime) end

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

--- Allows accessing the element selected in the carousel in contexts where the type of T isn't known. Pretty hacky, but I could not think of a better way to do this (NetPropertyData in which this is used).
---@class CS.Barotrauma.IGUISelectionCarouselAccessor
CS.Barotrauma.IGUISelectionCarouselAccessor = {}

---@return any
function CS.Barotrauma.IGUISelectionCarouselAccessor.GetSelectedElement() end

---@param value any
function CS.Barotrauma.IGUISelectionCarouselAccessor.SelectElement(value) end

--- Implement this interface to insert extra entires to the text pickers created for the SerializableEntityEditors of the entity
---@class CS.Barotrauma.IHasExtraTextPickerEntries
CS.Barotrauma.IHasExtraTextPickerEntries = {}

---@return fun(): string
function CS.Barotrauma.IHasExtraTextPickerEntries.GetExtraTextPickerEntries() end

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

---@class CS.Barotrauma.ILevelRenderableObject
---@field Position CS.Microsoft.Xna.Framework.Vector3
CS.Barotrauma.ILevelRenderableObject = {}

---@class CS.Barotrauma.IMEPreviewTextHandler
---@field Font CS.Barotrauma.GUIFont
---@field HasText boolean
---@field private isSectioned boolean
---@field private previewText string
---@field private richTextData CS.Barotrauma.RichTextData[] | nil
---@field private textSize CS.Microsoft.Xna.Framework.Vector2
---@overload fun(font: CS.Barotrauma.GUIFont): CS.Barotrauma.IMEPreviewTextHandler
CS.Barotrauma.IMEPreviewTextHandler = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param textBlock CS.Barotrauma.GUITextBlock
function CS.Barotrauma.IMEPreviewTextHandler.DrawIMEPreview(spriteBatch, position, textBlock) end

function CS.Barotrauma.IMEPreviewTextHandler.Reset() end

---@param text string
---@param start integer
---@param length integer
function CS.Barotrauma.IMEPreviewTextHandler.UpdateText(text, start, length) end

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
---@field BackgroundFrame CS.Microsoft.Xna.Framework.Rectangle
---@field Capacity integer
---@field ContainedIndicatorHeight integer
---@field DraggingItemToWorld boolean
---@field EmptySlotCount integer
---@field ExtraStackSize integer
---@field IsDragAndDropGiveAllowed boolean
--- Is the cursor currently on any inventory element? This includes all inventory elements (the character's normal inventory slots, inventory slots in item UIs, the hovering subinventories)
---@field IsMouseOnInventory boolean
--- Is the cursor currently on a subinventory element (= the hovering inventory that pops up when you bring your cursor over e.g. a toolbelt or some other item you can put things inside)?
---@field IsMouseOnSubInventoryHoverArea boolean
---@field SelectedSlot CS.Barotrauma.Inventory.SlotReference
---@field SlotSpriteSmall CS.Barotrauma.Sprite
---@field SlotsPerRow integer
---@field UIScale number
---@field AllowSwappingContainedItems boolean
--- Normally false - we don't draw the UI because it's drawn when the player hovers the cursor over the item in their inventory. Enabled in special cases like equippable fabricators where the inventory is a part of the fabricator UI.
---@field DrawWhenEquipped boolean
---@field HideTimer number
---@field Locked boolean
---@field OpenState number
---@field Owner CS.Barotrauma.Entity
--- If set, the inventory is automatically positioned inside the rect
---@field RectTransform CS.Barotrauma.RectTransform
---@field ReplacedBy CS.Barotrauma.Inventory
---@field private allItemsBuffer fun(): CS.Barotrauma.Item[]
---@field private canMove boolean
--- Capacity, or the number of slots in the inventory.
---@field protected capacity integer
---@field private draggableIndicatorOffset CS.Microsoft.Xna.Framework.Vector2
---@field private draggableIndicatorScale number
---@field private extraStackSize integer
---@field private isSubInventory boolean
---@field private movableFrameRect CS.Microsoft.Xna.Framework.Rectangle
---@field private movableFrameRectColor CS.Microsoft.Xna.Framework.Color
---@field private originalPos CS.Microsoft.Xna.Framework.Point
---@field protected padding CS.Microsoft.Xna.Framework.Vector4
---@field private partialReceivedItemIDs integer[][]
---@field private positionUpdateQueued boolean
---@field protected prevHUDScale number
---@field private prevRect CS.Microsoft.Xna.Framework.Rectangle
---@field protected prevScreenResolution CS.Microsoft.Xna.Framework.Point
---@field protected prevUIScale number
---@field private receivedItemIDs integer[][]
---@field private savedPosition CS.Microsoft.Xna.Framework.Point
---@field protected slots CS.Barotrauma.Inventory.ItemSlot[]
---@field private slotsPerRow integer
---@field private syncItemsCoroutine CS.Barotrauma.CoroutineHandle
---@field protected syncItemsDelay number
---@field visualSlots CS.Barotrauma.VisualSlot[]
---@field DraggableIndicator CS.Barotrauma.Sprite
---@field DraggingInventory CS.Barotrauma.Inventory
---@field DraggingItems CS.Barotrauma.Item[]
---@field DraggingSlot CS.Barotrauma.VisualSlot
---@field EquippedClickedIndicator CS.Barotrauma.Sprite
---@field EquippedHoverIndicator CS.Barotrauma.Sprite
---@field EquippedIndicator CS.Barotrauma.Sprite
---@field MaxItemsPerNetworkEvent integer
---@field MaxPossibleStackSize integer
---@field SlotSpriteSmallScale number
---@field UnequippedClickedIndicator CS.Barotrauma.Sprite
---@field UnequippedHoverIndicator CS.Barotrauma.Sprite
---@field UnequippedIndicator CS.Barotrauma.Sprite
---@field private availableContextualOrder CS.System.ValueTuple<CS.Barotrauma.Item, CS.Barotrauma.Identifier>
---@field doubleClickedItems CS.Barotrauma.Item[]
---@field protected highlightedSubInventorySlots fun(): CS.Barotrauma.Inventory.SlotReference
---@field private movableFrameRectHeight number
---@field protected selectedSlot CS.Barotrauma.Inventory.SlotReference
---@field protected slotHotkeySprite CS.Barotrauma.Sprite
---@field private slotIconTooltip CS.Barotrauma.LocalizedString
---@field private slotSpriteSmall CS.Barotrauma.Sprite
---@field private subInventorySlotsToDraw CS.Barotrauma.Inventory.SlotReference[]
---@overload fun(owner: CS.Barotrauma.Entity, capacity: integer, slotsPerRow?: integer): CS.Barotrauma.Inventory
CS.Barotrauma.Inventory = {}

function CS.Barotrauma.Inventory.ApplyReceivedState() end

---@protected
function CS.Barotrauma.Inventory.CalculateBackgroundFrame() end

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

---@private
---@param selectedSlot CS.Barotrauma.Inventory.SlotReference
---@return boolean
function CS.Barotrauma.Inventory.CanSelectSlot(selectedSlot) end

function CS.Barotrauma.Inventory.ClearInventoryHighlights() end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Inventory.ClientEventRead(msg) end

--- Is the item contained in this inventory. Does not recursively check items inside items.
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Inventory.Contains(item) end

---@protected
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Inventory.ControlInput(cam) end

---@overload fun(slotRange: CS.System.Range)
function CS.Barotrauma.Inventory.CreateNetworkEvent() end

function CS.Barotrauma.Inventory.CreateSlots() end

--- Deletes all items inside the inventory (and also recursively all items inside the items)
function CS.Barotrauma.Inventory.DeleteAllItems() end

--- Is the mouse on any inventory element (slot, equip button, subinventory...)
---@private
---@param ignoreDraggedItem? boolean
---@return boolean
---@return boolean
function CS.Barotrauma.Inventory.DetermineMouseOnInventory(ignoreDraggedItem) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param subInventory? boolean
function CS.Barotrauma.Inventory.Draw(spriteBatch, subInventory) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Inventory.DrawFront(spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param inventory CS.Barotrauma.Inventory
---@param indicatorSprite CS.Barotrauma.Sprite
---@param emptyIndicatorSprite CS.Barotrauma.Sprite
---@param containedIndicatorArea CS.Microsoft.Xna.Framework.Rectangle
---@param containedState number
---@param pulsate? boolean
function CS.Barotrauma.Inventory.DrawItemStateIndicator(spriteBatch, inventory, indicatorSprite, emptyIndicatorSprite, containedIndicatorArea, containedState, pulsate) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param inventory CS.Barotrauma.Inventory
---@param slot CS.Barotrauma.VisualSlot
---@param item CS.Barotrauma.Item
---@param slotIndex integer
---@param drawItem? boolean
---@param type? CS.Barotrauma.InvSlotType
function CS.Barotrauma.Inventory.DrawSlot(spriteBatch, inventory, slot, item, slotIndex, drawItem, type) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param slotIndex integer
function CS.Barotrauma.Inventory.DrawSubInventory(spriteBatch, slotIndex) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param toolTip CS.Barotrauma.RichString
---@param highlightedSlot CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Inventory.DrawToolTip(spriteBatch, toolTip, highlightedSlot) end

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

---@protected
---@param slotIndex integer
---@return CS.Barotrauma.ItemInventory
function CS.Barotrauma.Inventory.GetActiveEquippedSubInventory(slotIndex) end

---@param checkForDuplicates boolean
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Inventory.GetAllItems(checkForDuplicates) end

---@return CS.Barotrauma.CursorState
function CS.Barotrauma.Inventory.GetInventoryMouseCursor() end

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

---@return CS.Barotrauma.Inventory
function CS.Barotrauma.Inventory.GetReplacementOrThis() end

---@protected
---@param slotIndex integer
---@return CS.Barotrauma.Inventory
function CS.Barotrauma.Inventory.GetSubInventory(slotIndex) end

---@protected
---@param subSlot CS.Barotrauma.Inventory.SlotReference
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Inventory.GetSubInventoryHoverArea(subSlot) end

---@param i integer
---@return boolean
function CS.Barotrauma.Inventory.HideSlot(i) end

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

---@param owner CS.Barotrauma.Character
---@param container CS.Barotrauma.Items.Components.ItemContainer
---@return boolean
function CS.Barotrauma.Inventory.IsInventoryHoverAvailable(owner, container) end

--- Returns true if the limb corresponding to the given SlotType is still intact (ie. present, not severed, and not just a prosthesis) on the given character. Returns false for non-prosthetic slots, or if the natural limb is missing, or if no character is given.
---@param slotType CS.Barotrauma.InvSlotType
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Inventory.IsLimbIntactForSlot(slotType, character) end

--- Check if the mouse is hovering on top of the slot
---@param slot CS.Barotrauma.VisualSlot
---@return boolean
function CS.Barotrauma.Inventory.IsMouseOnSlot(slot) end

---@param index integer
---@return boolean
function CS.Barotrauma.Inventory.IsSlotEmpty(index) end

---@private
---@param giver CS.Barotrauma.Character
---@param receiver CS.Barotrauma.Character
---@param draggedItems fun(): CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Inventory.IsValidTargetForDragDropGive(giver, receiver, draggedItems) end

--- Returns true if the item owns any of the parent inventories.
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Inventory.ItemOwnsSelf(item) end

--- Return the last item in the inventory, or null if the inventory is empty.
---@return CS.Barotrauma.Item
function CS.Barotrauma.Inventory.LastOrDefault() end

---@return boolean
function CS.Barotrauma.Inventory.Movable() end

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

--- Refresh the values of IsMouseOnInventory and IsMouseOnSubInventoryHoverArea.
function CS.Barotrauma.Inventory.RefreshMouseOnInventory() end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.Inventory.RemoveItem(item) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param receivedItemIds integer[][]
---@return nil
---@return boolean
function CS.Barotrauma.Inventory.SharedRead(msg, receivedItemIds) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param slotRange CS.System.Range
function CS.Barotrauma.Inventory.SharedWrite(msg, slotRange) end

---@private
---@param lastEventID integer
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Inventory.SyncItemsAfterDelay(lastEventID) end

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

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
---@param subInventory? boolean
function CS.Barotrauma.Inventory.Update(deltaTime, cam, subInventory) end

function CS.Barotrauma.Inventory.UpdateDragging() end

---@protected
---@param slot CS.Barotrauma.VisualSlot
---@param slotIndex integer
---@param item CS.Barotrauma.Item
---@param isSubSlot boolean
function CS.Barotrauma.Inventory.UpdateSlot(slot, slotIndex, item, isSubSlot) end

---@param deltaTime number
---@param slotIndex integer
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Inventory.UpdateSubInventory(deltaTime, slotIndex, cam) end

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

---@class CS.Barotrauma.Inventory.SlotReference
---@field Tooltip CS.Barotrauma.RichString
---@field ForceTooltipRefresh boolean
---@field Inventory CS.Barotrauma.Inventory
---@field IsSubSlot boolean
---@field Item CS.Barotrauma.Item
---@field ParentInventory CS.Barotrauma.Inventory
---@field Slot CS.Barotrauma.VisualSlot
---@field SlotIndex integer
---@field tooltipDisplayedCondition integer
---@field tooltipShowedContextualOptions boolean
---@overload fun(parentInventory: CS.Barotrauma.Inventory, slot: CS.Barotrauma.VisualSlot, slotIndex: integer, isSubSlot: boolean, subInventory: CS.Barotrauma.Inventory): CS.Barotrauma.Inventory.SlotReference
CS.Barotrauma.Inventory.SlotReference = {}

---@private
---@param item CS.Barotrauma.Item
---@param itemsInSlot fun(): CS.Barotrauma.Item
---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.RichString
function CS.Barotrauma.Inventory.SlotReference.GetTooltip(item, itemsInSlot, character) end

function CS.Barotrauma.Inventory.SlotReference.RefreshTooltip() end

---@return boolean
function CS.Barotrauma.Inventory.SlotReference.TooltipNeedsRefresh() end

--- A command that moves items around in inventories
---@class CS.Barotrauma.InventoryMoveCommand: CS.Barotrauma.Command
---@field private newInventory CS.Barotrauma.Inventory
---@field private newSlot integer
---@field private oldInventory CS.Barotrauma.Inventory
---@field private oldSlot integer
---@field private targetItem CS.Barotrauma.Item
---@overload fun(oldInventory: CS.Barotrauma.Inventory, newInventory: CS.Barotrauma.Inventory, item: CS.Barotrauma.Item, oldSlot: integer, newSlot: integer): CS.Barotrauma.InventoryMoveCommand
CS.Barotrauma.InventoryMoveCommand = {}

function CS.Barotrauma.InventoryMoveCommand.Cleanup() end

function CS.Barotrauma.InventoryMoveCommand.Execute() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.InventoryMoveCommand.GetDescription() end

function CS.Barotrauma.InventoryMoveCommand.UnExecute() end

--- A command that places or drops items out of inventories
---@class CS.Barotrauma.InventoryPlaceCommand: CS.Barotrauma.Command
---@field private Inventory CS.Barotrauma.Inventory
---@field private Receivers CS.Barotrauma.InventorySlotItem[]
---@field private wasDropped boolean
---@overload fun(inventory: CS.Barotrauma.Inventory, items: CS.Barotrauma.Item[], dropped: boolean): CS.Barotrauma.InventoryPlaceCommand
CS.Barotrauma.InventoryPlaceCommand = {}

function CS.Barotrauma.InventoryPlaceCommand.Cleanup() end

---@private
---@param drop boolean
function CS.Barotrauma.InventoryPlaceCommand.ContainUncontain(drop) end

function CS.Barotrauma.InventoryPlaceCommand.Execute() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.InventoryPlaceCommand.GetDescription() end

function CS.Barotrauma.InventoryPlaceCommand.UnExecute() end

---@class CS.Barotrauma.InventorySlotItem
---@field Item CS.Barotrauma.Item
---@field Slot integer
---@overload fun(slot: integer, item: CS.Barotrauma.Item): CS.Barotrauma.InventorySlotItem
CS.Barotrauma.InventorySlotItem = {}

---@return nil
---@return integer
---@return CS.Barotrauma.Item
function CS.Barotrauma.InventorySlotItem.Deconstruct() end

---@class CS.Barotrauma.Item: CS.Barotrauma.MapEntity
---@field ActiveHUDs fun(): CS.Barotrauma.Items.Components.ItemComponent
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
---@field Description string
---@field DescriptionTag string
--- Can be used to disallow an item from being sold.
---@field DisallowSelling boolean
---@field DisplaySideBySideWhenLinked boolean
--- Can be set by status effects to prevent bots from cleaning up the item
---@field DontCleanUp boolean
---@field DrawBelowWater boolean
---@field DrawOverWater boolean
---@field DroppedStack fun(): CS.Barotrauma.Item
---@field EditableWhenEquipped boolean
---@field FakeBroken boolean
---@field FireProof boolean
--- Can be used to force the item to render in front of water (in the foreground) rather than behind it, regardless of any of the other conditions in DrawBelowWater/DrawOverWater.
---@field ForceDrawOverWater boolean
--- Has everything in the item been loaded/instantiated/initialized (basically, can be used to check if the whole constructor/Load method has run). Most commonly used to avoid creating network events when some value changes if the item is being initialized.
---@field FullyInitialized boolean
---@field HasBallastFloraInHull boolean
---@field HasBeenInstantiatedOnce boolean
---@field private HasInGameEditableProperties boolean
---@field Health number
---@field HealthMultiplier number
---@field HullOxygenPercentage number
---@field IconStyle CS.Barotrauma.GUIComponentStyle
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
---@field private ItemInUseWarning CS.Barotrauma.GUITextBlock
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
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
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
---@field SelectableInEditor boolean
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
---@field DrawDepthOffset number
--- Which character equipped this item? May not be the same character as the one who it's equipped on (you can e.g. equip diving masks on another character).
---@field Equipper CS.Barotrauma.Character
---@field HighlightColor CS.Microsoft.Xna.Framework.Color | nil
--- Inactive items are not updated. Note that actions such as dropping can reactivate the item, and that the item can go inactive by itself if it no longer needs updating;
---@field IsActive boolean
---@field IsInRemoveQueue boolean
---@field IsSalvageMissionItem boolean
---@field LastImpactSoundTime number
---@field LastSubmarineImpactTime number
---@field OnDeselect fun(obj: CS.Barotrauma.Character)
--- Were the OnInserted effects already been applied when the item first spawned (loaded from a save)? Needed for communicating to the clients whether they should trigger when the item spawns.
---@field OnInsertedEffectsAppliedOnPreviousRound boolean
---@field OnInteract fun()
---@field OnItemReplaced fun(thisEntity: CS.Barotrauma.MapEntity, newEntity: CS.Barotrauma.MapEntity)
---@field OverrideDescription CS.Barotrauma.LocalizedString
---@field OverrideName CS.Barotrauma.LocalizedString
---@field OwnInventories CS.Barotrauma.ItemInventory[]
---@field SpriteEffects CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@field StaticBodyConfig CS.System.Xml.Linq.XElement
--- Fixtures that have been added to the submarine's physics body for this item (e.g. a railgun's collider)
---@field StaticFixtures CS.FarseerPhysics.Dynamics.Fixture[]
--- Was the item stolen during the current round. Note that it's possible for the items to be found in the player's inventory even though they weren't actually stolen. For example, a guard can place handcuffs there. So use Illegitimate for checking if the item is illegitimately held.
---@field StolenDuringRound boolean
--- Should bots automatically unequip the item? Normally always true, but disabled on items that have been configured to be equipped by default in an item set or the character's job items. Note that the value is not saved: if the NPC becomes persistent (e.g. Artie Dolittle hired to the crew) they will no longer keep holding the item.
---@field UnequipAutomatically boolean
---@field Visible boolean
---@field private activeComponents CS.Barotrauma.Items.Components.ItemComponent[]
---@field private activeContainedSprite CS.Barotrauma.ContainedItemSprite
---@field private activeEditors CS.Barotrauma.SerializableEntityEditor[]
---@field private activeHUDs CS.Barotrauma.Items.Components.ItemComponent[]
---@field private activeSprite CS.Barotrauma.Sprite
---@field private allPropertyObjects CS.Barotrauma.ISerializableEntity[]
---@field private allowStealing boolean
---@field private allowedSlots fun(): CS.Barotrauma.InvSlotType
---@field body CS.Barotrauma.PhysicsBody
---@field private cachedVisibleExtents CS.Microsoft.Xna.Framework.Rectangle | nil
---@field private campaignInteractionType CS.Barotrauma.CampaignMode.InteractionType
---@field private components CS.Barotrauma.Items.Components.ItemComponent[]
---@field private componentsByType table<CS.System.Type, CS.Barotrauma.Items.Components.ItemComponent[]>
---@field private condition number
--- Helper variable for handling max condition multipliers from campaign settings
---@field private conditionMultiplierCampaign number
---@field private connections table<string, CS.Barotrauma.Items.Components.Connection>
---@field private container CS.Barotrauma.Item
---@field private currentHull CS.Barotrauma.Hull
---@field private debugInitialHudPositions CS.Microsoft.Xna.Framework.Rectangle[]
---@field private defaultRect CS.Microsoft.Xna.Framework.Rectangle
---@field private delayedSignals fun(): CS.System.ValueTuple<CS.Barotrauma.Items.Components.Signal, CS.Barotrauma.Items.Components.Connection>
---@field private description string
---@field private descriptionTag string
---@field private drawableComponents CS.Barotrauma.Items.Components.IDrawableComponent[]
--- Wires have some special logic for determining their visibility, that's why we cache them separately.
---@field private drawableWireComponent CS.Barotrauma.Items.Components.Wire
---@field private droppedStack CS.Barotrauma.Item[]
---@field private editingHUDRefreshTimer number
---@field private fakeBroken boolean
---@field private hasComponentsToDraw boolean
---@field private hasInGameEditableProperties boolean | nil
---@field private hasInWaterStatusEffects boolean
---@field private hasNotInWaterStatusEffects boolean
---@field private hasStatusEffectsOfType boolean[]
---@field private healthMultiplier number
---@field private iconStyle CS.Barotrauma.GUIComponentStyle
---@field private impactQueue fun(): number
---@field private impactTolerance number
---@field private inWater boolean
---@field private inWaterProofContainer boolean
---@field private indestructible boolean | nil
---@field private isDangerous boolean | nil
---@field private isDroppedStackOwner boolean
---@field private isLogic boolean
---@field private isWire boolean
---@field private itemInUseWarning CS.Barotrauma.GUITextBlock
---@field private lastSentCondition number
---@field private maxPriorityHUDs CS.Barotrauma.Items.Components.ItemComponent[]
---@field private maxRepairConditionMultiplier number
---@field private offsetOnSelectedMultiplier number
---@field private originalLocationSeed string
---@field private originalWaterDragCoefficient number
---@field private overrideWaterDragCoefficient number | nil
---@field private ownInventory CS.Barotrauma.ItemInventory
---@field private parentInventory CS.Barotrauma.Inventory
--- Properties whose loaded value differs from that of a newly created item, waiting to be sent to the clients. See Boolean).
---@field private pendingLoadedPropertyEvents CS.Barotrauma.SerializableProperty[]
---@field private positionBuffer CS.Barotrauma.PosInfo[]
---@field private prevActiveHUDs CS.Barotrauma.Items.Components.ItemComponent[]
---@field private prevCondition number
---@field private qualityComponent CS.Barotrauma.Items.Components.Quality
---@field private repairables CS.Barotrauma.Items.Components.Repairable[]
---@field private rootContainer CS.Barotrauma.Item
---@field private scale number
---@field private sendConditionUpdateTimer number
---@field private spawnedInNonPlayerOutpostOrSubmarine boolean
---@field private spriteAnimState table<CS.Barotrauma.DecorativeSprite, CS.Barotrauma.DecorativeSprite.State>
---@field protected spriteColor CS.Microsoft.Xna.Framework.Color
---@field private statManager CS.Barotrauma.ItemStatManager
---@field private statusEffectLists table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field private statusEffectOverrides table<CS.Barotrauma.Identifier, CS.Barotrauma.StatusEffect>
---@field private tags fun(): CS.Barotrauma.Identifier
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private texts CS.Barotrauma.ColoredText[]
---@field private transformDirty boolean
--- Components that are Active or need to be updated for some other reason (status effects, sounds)
---@field private updateableComponents CS.Barotrauma.Items.Components.ItemComponent[]
---@field private waterProof boolean
---@field ImpactSoundInterval number
--- A list of every item that exists somewhere in the world. Note that there can be a huge number of items in the list, and you probably shouldn't be enumerating it to find some that match some specific criteria (unless that's done very, very sparsely or during initialization).
---@field ItemList CS.Barotrauma.Item[]
---@field ShowItems boolean
---@field ShowWires boolean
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

---@param order? integer
function CS.Barotrauma.Item.AddToGUIUpdateList(order) end

---@param upgrade CS.Barotrauma.Upgrade
---@param createNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.Item.AddUpgrade(upgrade, createNetworkEvent) end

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

--- Calculates the extents of everything the item draws, relative to the item's position. Note that the rectangle is used to store min/max values: X and Y are the minimum extents, Width and Height the maximum extents.
---@param ignoreRangedDrawables? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Item.CalculateVisibleExtents(ignoreRangedDrawables) end

---@param replacement CS.Barotrauma.ItemPrefab
---@param itemReplacementOnUninstall CS.Barotrauma.Identifier | nil
---@return boolean
function CS.Barotrauma.Item.CanBeSwappedTo(replacement, itemReplacementOnUninstall) end

---@param c CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Item.CanClientAccess(c) end

--- Recheck if the item needs to be included in the list of cleanable items
function CS.Barotrauma.Item.CheckCleanable() end

---@protected
function CS.Barotrauma.Item.CheckIsHighlighted() end

---@param ic CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Item.CheckNeedsSoundUpdate(ic) end

function CS.Barotrauma.Item.ClearActiveHUDs() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Item.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Item.ClientEventWrite(msg, extraData) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Item.ClientReadPosition(msg, sendingTime) end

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

---@private
---@param tag CS.Barotrauma.ContainerTagPrefab
---@param location CS.Microsoft.Xna.Framework.Point
---@param popupParent CS.Barotrauma.GUIComponent
---@param prefabAndProbabilities CS.Barotrauma.ContainerTagPrefab.ItemAndProbability[]
function CS.Barotrauma.Item.CreateContainerTagItemListPopup(tag, location, popupParent, prefabAndProbabilities) end

---@param tagTextBox CS.Barotrauma.GUITextBox
function CS.Barotrauma.Item.CreateContainerTagPicker(tagTextBox) end

---@param items fun(): CS.Barotrauma.Item
---@param allowClientExecute boolean
function CS.Barotrauma.Item.CreateDroppedStack(items, allowClientExecute) end

---@param inGame? boolean
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Item.CreateEditingHUD(inGame) end

---@param loadingRound boolean
function CS.Barotrauma.Item.CreateStatusEvent(loadingRound) end

---@private
---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Item.DelaySignal(signal, connection) end

---@param drawable CS.Barotrauma.Items.Components.IDrawableComponent
function CS.Barotrauma.Item.DisableDrawableComponent(drawable) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param back? boolean
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, editing: boolean, back?: boolean, overrideColor: (CS.Microsoft.Xna.Framework.Color | nil), overrideDepth: (number | nil), highlightBlurDistance: (number | nil))
function CS.Barotrauma.Item.Draw(spriteBatch, editing, back) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param flipX boolean
---@param flipY boolean
---@param rotation number
---@param depth number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
---@param highlightBlurDistance number | nil
function CS.Barotrauma.Item.DrawDecorativeSprites(spriteBatch, drawPos, flipX, flipY, rotation, depth, overrideColor, highlightBlurDistance) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Item.DrawHUD(spriteBatch, cam, character) end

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

---@param ignoreLocking? boolean
function CS.Barotrauma.Item.ForceHUDLayoutUpdate(ignoreLocking) end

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

--- Determine, for UI display purposes, the type of interaction visibility for an item component. Example: Visible -> Display cyan "click to interact" type text on item hover. MissingRequirement -> Display gray "need tool" type text on item hover. None -> Hide from item hover texts.
---@private
---@param character CS.Barotrauma.Character
---@param itemComponent CS.Barotrauma.Items.Components.ItemComponent
---@return CS.Barotrauma.Item.InteractionVisibility
function CS.Barotrauma.Item.GetComponentInteractionVisibility(character, itemComponent) end

---@param swappingTo CS.Barotrauma.SwappableItem
---@return table<CS.Barotrauma.Item, CS.Barotrauma.ItemPrefab>
function CS.Barotrauma.Item.GetConnectedItemsToSwap(swappingTo) end

---@return number
function CS.Barotrauma.Item.GetContainedItemConditionPercentage() end

---@return number
function CS.Barotrauma.Item.GetDrawDepth() end

---@param character CS.Barotrauma.Character
---@param recreateHudTexts? boolean
---@return CS.Barotrauma.ColoredText[]
function CS.Barotrauma.Item.GetHUDTexts(character, recreateHudTexts) end

---@private
---@param ignoreConditions? boolean
---@return CS.System.ValueTuple<any, CS.Barotrauma.SerializableProperty>[]
function CS.Barotrauma.Item.GetInGameEditableProperties(ignoreConditions) end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Item.GetInventoryIconColor() end

--- Returns the OffsetOnSelectedMultiplier of the item's components. Multiplicative, i.e. the multipliers of the components are multiplied by each other.
---@return number
function CS.Barotrauma.Item.GetOffsetOnSelectedMultiplierFromComponents() end

---@param statType CS.Barotrauma.Items.Components.Quality.StatType
---@return number
function CS.Barotrauma.Item.GetQualityModifier(statType) end

---@return CS.Barotrauma.Entity
function CS.Barotrauma.Item.GetRootInventoryOwner() end

---@param defaultColor CS.Microsoft.Xna.Framework.Color | nil
---@param withHighlight? boolean
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Item.GetSpriteColor(defaultColor, withHighlight) end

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

---@private
---@param upgrade CS.Barotrauma.Upgrade
---@return CS.Barotrauma.DecorativeSprite[]
function CS.Barotrauma.Item.GetUpgradeSprites(upgrade) end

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
function CS.Barotrauma.Item.HasVisibleInteraction(character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Item.IgnoreByAI(character) end

---@private
function CS.Barotrauma.Item.InitProjSpecific() end

function CS.Barotrauma.Item.InitSpriteStates() end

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

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Item.IsMouseOn(position) end

---@param entity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.Item.IsOwnedBy(entity) end

--- Is the replacement prevented from being installed in the type of submarine this item is in, according to the replacement's BlockedSubmarineTypes?
---@param replacement CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.Item.IsSwapRestrictedBySubmarineType(replacement) end

---@param worldView CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.Item.IsVisible(worldView) end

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

---@private
---@param impact number
function CS.Barotrauma.Item.OnCollisionProjSpecific(impact) end

function CS.Barotrauma.Item.OnMapLoaded() end

function CS.Barotrauma.Item.OnPlayerSkillsChanged() end

---@param sound CS.Barotrauma.RoundSound
---@param volume number | nil
function CS.Barotrauma.Item.PlaySound(sound, volume) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param inGameEditableOnly boolean
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Item.ReadPropertyChange(msg, inGameEditableOnly, sender) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param spawn? boolean
---@return CS.Barotrauma.Item
function CS.Barotrauma.Item.ReadSpawnData(msg, spawn) end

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

---@private
function CS.Barotrauma.Item.RemoveProjSpecific() end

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

function CS.Barotrauma.Item.ResetCachedVisibleSize() end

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

function CS.Barotrauma.Item.SetActiveSprite() end

---@private
function CS.Barotrauma.Item.SetActiveSpriteProjSpecific() end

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

--- Reposition currently active item interfaces to make sure they don't overlap with each other
---@param ignoreLocking? boolean
function CS.Barotrauma.Item.SetHUDLayout(ignoreLocking) end

--- Sets the position and rotation of the item, and its physics body if it has one.
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param findNewHull? boolean
---@param setPrevTransform? boolean
---@param forceSubmarine CS.Barotrauma.Submarine
function CS.Barotrauma.Item.SetTransform(simPosition, rotation, findNewHull, setPrevTransform, forceSubmarine) end

--- Remove the item so that it doesn't appear to exist in the game world (stop sounds, remove bodies etc) but don't reset anything that's required for cloning the item
function CS.Barotrauma.Item.ShallowRemove() end

---@private
---@param ip CS.Barotrauma.ItemPrefab
---@param probability number
---@return boolean
function CS.Barotrauma.Item.ShouldHideItemPrefabInMenus(ip, probability) end

---@private
function CS.Barotrauma.Item.Splash() end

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

---@param cam CS.Barotrauma.Camera
---@param deltaTime number
function CS.Barotrauma.Item.UpdateEditing(cam, deltaTime) end

---@param cam CS.Barotrauma.Camera
---@param character CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.Item.UpdateHUD(cam, character, deltaTime) end

--- goes through every item and re-checks which hull they are in
function CS.Barotrauma.Item.UpdateHulls() end

---@private
---@param deltaTime number
function CS.Barotrauma.Item.UpdateNetPosition(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.Item.UpdatePendingConditionUpdates(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.Item.UpdateSpriteStates(deltaTime) end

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

---@generic T
---@param generic0 userdata
---@param ic T
---@overload fun(generic0: userdata, ic: T, extraData: CS.Barotrauma.Items.Components.ItemComponent.IEventData)
function CS.Barotrauma.Item.CreateClientEvent(generic0, ic) end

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

---@class CS.Barotrauma.Item.CombineEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field CombineTarget CS.Barotrauma.Item
---@overload fun(combineTarget: CS.Barotrauma.Item): CS.Barotrauma.Item.CombineEventData
CS.Barotrauma.Item.CombineEventData = {}

---@class CS.Barotrauma.Item.ComponentStateEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field Component CS.Barotrauma.Items.Components.ItemComponent
---@field ComponentData CS.Barotrauma.Items.Components.ItemComponent.IEventData
---@overload fun(component: CS.Barotrauma.Items.Components.ItemComponent, componentData: CS.Barotrauma.Items.Components.ItemComponent.IEventData): CS.Barotrauma.Item.ComponentStateEventData
CS.Barotrauma.Item.ComponentStateEventData = {}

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

---@enum CS.Barotrauma.Item.InteractionVisibility
CS.Barotrauma.Item.InteractionVisibility = {
    None = 0,
    MissingRequirement = 1,
    Visible = 2,
}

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

---@class CS.Barotrauma.Item.TreatmentEventData
---@field EventType CS.Barotrauma.Item.EventType
---@field LimbIndex integer
---@field TargetCharacter CS.Barotrauma.Character
---@field TargetLimb CS.Barotrauma.Limb
---@overload fun(targetCharacter: CS.Barotrauma.Character, targetLimb: CS.Barotrauma.Limb): CS.Barotrauma.Item.TreatmentEventData
CS.Barotrauma.Item.TreatmentEventData = {}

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

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ItemAssemblyPrefab.Draw(spriteBatch, pos) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param guiComponent CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.ItemAssemblyPrefab.DrawIcon(spriteBatch, guiComponent) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.ItemAssemblyPrefab.DrawPlacing(spriteBatch, cam) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param sub CS.Barotrauma.Submarine
---@param configElement CS.System.Xml.Linq.XElement
---@param filePath string
---@param selectInstance? boolean
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.ItemAssemblyPrefab.PasteEntities(position, sub, configElement, filePath, selectInstance) end

---@param entities CS.Barotrauma.MapEntity[]
---@param name string
---@param description string
---@param hideInMenus? boolean
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.ItemAssemblyPrefab.Save(entities, name, description, hideInMenus) end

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

---@protected
function CS.Barotrauma.ItemInventory.CalculateBackgroundFrame() end

---@param item CS.Barotrauma.Item
---@param i integer
---@param ignoreCondition? boolean
---@param allowReplacingIntactLimb? boolean
---@return boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, i: integer, condition: (number | nil), quality: (integer | nil)): boolean
function CS.Barotrauma.ItemInventory.CanBePutInSlot(item, i, ignoreCondition, allowReplacingIntactLimb) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Item.InventoryStateEventData
function CS.Barotrauma.ItemInventory.ClientEventWrite(msg, extraData) end

---@protected
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.ItemInventory.ControlInput(cam) end

---@protected
---@param slotRange CS.System.Range
function CS.Barotrauma.ItemInventory.CreateNetworkEvent(slotRange) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param subInventory? boolean
function CS.Barotrauma.ItemInventory.Draw(spriteBatch, subInventory) end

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
---@field BrokenSprites CS.Barotrauma.BrokenItemSprite[]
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
---@field ContainedSprites CS.Barotrauma.ContainedItemSprite[]
---@field DamagedByContainedItemExplosions boolean
---@field DamagedByExplosions boolean
---@field DamagedByMeleeWeapons boolean
---@field DamagedByMonsters boolean
---@field DamagedByProjectiles boolean
---@field DamagedByRepairTools boolean
---@field DamagedInfectedSprite CS.Barotrauma.Sprite
---@field DeconstructItems CS.Barotrauma.DeconstructItem[]
---@field DeconstructTime number
---@field DeconstructTimeInOutposts number
---@field DecorativeSpriteGroups table<integer, CS.Barotrauma.DecorativeSprite[]>
---@field DecorativeSprites CS.Barotrauma.DecorativeSprite[]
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
---@field ImpactSoundTag string
---@field Indestructible boolean
---@field InfectedSprite CS.Barotrauma.Sprite
---@field InteractDistance number
---@field InteractPriority number
---@field InteractThroughWalls boolean
---@field InventoryIcon CS.Barotrauma.Sprite
---@field InventoryIconColor CS.Microsoft.Xna.Framework.Color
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
---@field MinimapIcon CS.Barotrauma.Sprite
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
---@field ShowInStatusMonitor boolean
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
---@field UpgradeOverrideSprites table<CS.Barotrauma.Identifier, CS.Barotrauma.DecorativeSprite[]>
---@field UpgradePreviewSprite CS.Barotrauma.Sprite
---@field UseContainedInventoryIconColor boolean
---@field UseContainedSpriteColor boolean
---@field UseInHealthInterface boolean
--- Minimum number of functional hands the user needs in order to use this item through the health interface. Defaults to 1. Only relevant when UseInHealthInterface is true.
---@field UseInHealthInterfaceMinHandsRequired integer
---@field VariantOf CS.Barotrauma.Identifier
---@field UpgradePreviewScale number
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
---@field private wearableDamageModifiers fun(): CS.Barotrauma.DamageModifier
---@field private wearableSkillModifiers fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, number>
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

---@return boolean
function CS.Barotrauma.ItemPrefab.CanCharacterBuy() end

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.ItemPrefab.CreateInstance(rect) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.ItemPrefab.DetermineIdentifier(element) end

function CS.Barotrauma.ItemPrefab.Dispose() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, placeRect: CS.Microsoft.Xna.Framework.Rectangle, scale?: number, rotation?: number, spriteEffects?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects)
function CS.Barotrauma.ItemPrefab.DrawPlacing(spriteBatch, cam) end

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

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ItemPrefab.GetSkillRequirementHints(character) end

---@param subElement CS.Barotrauma.ContentXElement
---@param variantOf CS.Barotrauma.ItemPrefab
---@return string
function CS.Barotrauma.ItemPrefab.GetTexturePath(subElement, variantOf) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ItemPrefab.GetTooltip(character) end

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

---@private
---@param element CS.Barotrauma.ContentXElement
---@param variantOf CS.Barotrauma.ItemPrefab
function CS.Barotrauma.ItemPrefab.ParseSubElementsClient(element, variantOf) end

---@return string
function CS.Barotrauma.ItemPrefab.ToString() end

--- Get the PriceInfo defined for the store identifier, if there is one (doesn't fall back to DefaultPrice).
---@param storeIdentifier CS.Barotrauma.Identifier
---@return boolean
---@return CS.Barotrauma.PriceInfo
function CS.Barotrauma.ItemPrefab.TryGetStorePriceInfo(storeIdentifier) end

---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.ItemPrefab.UpdatePlacing(cam) end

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

---@param isPvP boolean
---@return CS.Barotrauma.GUIButton
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.JobPrefab.CreateInfoFrame(isPvP) end

function CS.Barotrauma.JobPrefab.Dispose() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.JobPrefab
function CS.Barotrauma.JobPrefab.Get(identifier) end

---@param jobVariant integer
---@param predicate fun(arg: CS.Barotrauma.JobPrefab.JobItem): boolean
---@return fun(): CS.Barotrauma.JobPrefab.JobItem
function CS.Barotrauma.JobPrefab.GetJobItems(jobVariant, predicate) end

---@param team CS.Barotrauma.CharacterTeamType
---@param isPvPMode boolean
---@return fun(): CS.Barotrauma.Sprite
function CS.Barotrauma.JobPrefab.GetJobOutfitSprites(team, isPvPMode) end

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
---@field private allowedWireDisconnectionsPerMinute integer
---@field private herpesAffliction CS.Barotrauma.AfflictionPrefab
---@field ConfigFile string
---@overload fun(): CS.Barotrauma.KarmaManager
CS.Barotrauma.KarmaManager = {}

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param min integer
---@param max integer
---@param propertyName string
function CS.Barotrauma.KarmaManager.CreateLabeledNumberInput(parent, min, max, propertyName) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param min number
---@param max number
---@param step number
---@param propertyName string
function CS.Barotrauma.KarmaManager.CreateLabeledSlider(parent, min, max, step, propertyName) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param propertyName string
function CS.Barotrauma.KarmaManager.CreateLabeledTickBox(parent, propertyName) end

---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.KarmaManager.CreateSettingsFrame(parent) end

function CS.Barotrauma.KarmaManager.Save() end

function CS.Barotrauma.KarmaManager.SaveCustomPreset() end

---@param presetName string
function CS.Barotrauma.KarmaManager.SelectPreset(presetName) end

---@class CS.Barotrauma.Key
---@field GetHeldQueue boolean
---@field GetHitQueue boolean
---@field Held boolean
---@field Hit boolean
---@field State CS.Barotrauma.KeyOrMouse
---@field private binding CS.Barotrauma.KeyOrMouse
---@field private held boolean
---@field private heldQueue boolean
---@field private hit boolean
---@field private hitQueue boolean
---@field private inputType CS.Barotrauma.InputType
---@overload fun(inputType: CS.Barotrauma.InputType): CS.Barotrauma.Key
CS.Barotrauma.Key = {}

---@private
---@param input CS.Barotrauma.InputType
---@return boolean
function CS.Barotrauma.Key.AllowOnGUI(input) end

---@return boolean
function CS.Barotrauma.Key.DequeueHeld() end

---@return boolean
function CS.Barotrauma.Key.DequeueHit() end

function CS.Barotrauma.Key.Reset() end

function CS.Barotrauma.Key.ResetHeld() end

function CS.Barotrauma.Key.ResetHit() end

---@overload fun(hit: boolean, held: boolean)
function CS.Barotrauma.Key.SetState() end

---@class CS.Barotrauma.KeyOrMouse
---@field MouseButton CS.Barotrauma.MouseButton
---@field Name CS.Barotrauma.LocalizedString
---@field Key CS.Microsoft.Xna.Framework.Input.Keys
---@field private name CS.Barotrauma.LocalizedString
---@overload fun(keyBinding: CS.Microsoft.Xna.Framework.Input.Keys): CS.Barotrauma.KeyOrMouse
---@overload fun(mouseButton: CS.Barotrauma.MouseButton): CS.Barotrauma.KeyOrMouse
CS.Barotrauma.KeyOrMouse = {}

---@param obj any
---@return boolean
function CS.Barotrauma.KeyOrMouse.Equals(obj) end

---@return integer
function CS.Barotrauma.KeyOrMouse.GetHashCode() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.KeyOrMouse.GetName() end

---@return boolean
function CS.Barotrauma.KeyOrMouse.IsDown() end

---@return boolean
function CS.Barotrauma.KeyOrMouse.IsHit() end

---@return string
function CS.Barotrauma.KeyOrMouse.ToString() end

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

---@class CS.Barotrauma.LeakyBucket
---@field private capacity integer
---@field private cooldownInSeconds number
---@field private queue fun(): fun()
---@field private timer number
---@overload fun(cooldownInSeconds: number, capacity: integer): CS.Barotrauma.LeakyBucket
CS.Barotrauma.LeakyBucket = {}

---@private
function CS.Barotrauma.LeakyBucket.TryDequeue() end

---@param item fun()
---@return boolean
function CS.Barotrauma.LeakyBucket.TryEnqueue(item) end

---@param deltaTime number
function CS.Barotrauma.LeakyBucket.Update(deltaTime) end

---@class CS.Barotrauma.Level: CS.Barotrauma.Entity
---@field AbyssArea CS.Microsoft.Xna.Framework.Rectangle
--- The bottom of the abyss area (the y-coordinate at which the abyss ends, below which there's nothing but the ocean floor)
---@field AbyssEnd integer
---@field AbyssResources CS.Barotrauma.Level.ClusterLocation[]
--- The top of the abyss area (the y-coordinate at which the abyss starts)
---@field AbyssStart integer
---@field BackgroundColor CS.Microsoft.Xna.Framework.Color
---@field BackgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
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
---@field Renderer CS.Barotrauma.LevelRenderer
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
---@field private backgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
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
---@field private renderer CS.Barotrauma.LevelRenderer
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Level.ClientEventRead(msg, sendingTime) end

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

---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Level.DrawBack(graphics, spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Level.DrawDebugOverlay(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Level.DrawFront(spriteBatch, cam) end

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

function CS.Barotrauma.Level.ReloadTextures() end

function CS.Barotrauma.Level.Remove() end

---@private
function CS.Barotrauma.Level.ResetRandomSeed() end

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
