---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.CachedDistance
---@field Distance number
---@field EndWorldPos CS.Microsoft.Xna.Framework.Vector2
---@field Label string
---@field RecalculationTime number
---@field StartWorldPos CS.Microsoft.Xna.Framework.Vector2
---@overload fun(startWorldPos: CS.Microsoft.Xna.Framework.Vector2, endWorldPos: CS.Microsoft.Xna.Framework.Vector2, dist: number, label: string, recalculationTime: number): CS.Barotrauma.CachedDistance
CS.Barotrauma.CachedDistance = {}

---@param currentStartWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param currentEndWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param minDistanceToUpdate? number
---@return boolean
function CS.Barotrauma.CachedDistance.ShouldUpdateDistance(currentStartWorldPos, currentEndWorldPos, minDistanceToUpdate) end

---@class CS.Barotrauma.CachedLocation
---@field Location CS.Microsoft.Xna.Framework.Vector2
---@field RecalculationTime number
---@overload fun(Location: CS.Microsoft.Xna.Framework.Vector2, RecalculationTime: number): CS.Barotrauma.CachedLocation
CS.Barotrauma.CachedLocation = {}

---@class CS.Barotrauma.Camera
---@field AngularVelocity number
---@field DefaultZoom number
--- Resets to false each time the MoveCamera method is called.
---@field Freeze boolean
---@field MaxZoom number
---@field MinZoom number
---@field MoveSmoothness number
---@field OffsetAmount number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Resolution CS.Microsoft.Xna.Framework.Point
---@field Rotation number
---@field ShaderTransform CS.Microsoft.Xna.Framework.Matrix
---@field ShakePosition CS.Microsoft.Xna.Framework.Vector2
---@field TargetPos CS.Microsoft.Xna.Framework.Vector2
---@field Transform CS.Microsoft.Xna.Framework.Matrix
---@field WorldView CS.Microsoft.Xna.Framework.Rectangle
---@field WorldViewCenter CS.Microsoft.Xna.Framework.Vector2
---@field Zoom number
---@field ZoomSmoothness number
--- Should the camera's transform matrices be automatically updated to match the screen resolution?
---@field AutoUpdateToScreenResolution boolean
---@field FreeCamMoveSpeed number
---@field MovementLockTimer number
---@field Shake number
---@field private angularDamping number
---@field private angularSpring number
---@field private angularVelocity number
---@field private defaultZoom number | nil
---@field private globalZoomScale number
---@field private maxZoom number
---@field private minZoom number
---@field private moveSmoothness number
---@field private position CS.Microsoft.Xna.Framework.Vector2
---@field private prevPosition CS.Microsoft.Xna.Framework.Vector2
---@field private prevZoom number
---@field private previousOffset CS.Microsoft.Xna.Framework.Vector2
---@field private rotation number
---@field private shaderTransform CS.Microsoft.Xna.Framework.Matrix
---@field private shakeTimer number
---@field private targetZoom number
---@field private transform CS.Microsoft.Xna.Framework.Matrix
---@field private velocity CS.Microsoft.Xna.Framework.Vector2
---@field private viewMatrix CS.Microsoft.Xna.Framework.Matrix
---@field private zoom number
---@field private zoomSmoothness number
---@field DisableCameraShake boolean
---@field FollowSub boolean
---@overload fun(): CS.Barotrauma.Camera
CS.Barotrauma.Camera = {}

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@return nil
---@return userdata
function CS.Barotrauma.Camera.ClientWrite(msg) end

---@private
function CS.Barotrauma.Camera.CreateMatrices() end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Camera.GetPosition() end

---@private
---@param offset CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.Camera.GetZoomAmount(offset) end

---@return number
function CS.Barotrauma.Camera.GetZoomAmountFromPrevious() end

---@param deltaTime number
---@param allowMove? boolean
---@param allowZoom? boolean
---@param allowInput? boolean
---@param followSub boolean | nil
function CS.Barotrauma.Camera.MoveCamera(deltaTime, allowMove, allowZoom, allowInput, followSub) end

---@param coords CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Camera.ScreenToWorld(coords) end

---@param res CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.Camera.SetResolution(res) end

function CS.Barotrauma.Camera.StopMovement() end

---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Camera.Translate(amount) end

---@param interpolate? boolean
---@param updateListener? boolean
function CS.Barotrauma.Camera.UpdateTransform(interpolate, updateListener) end

---@param coords CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Camera.WorldToScreen(coords) end

---@class CS.Barotrauma.CameraTransition
---@field private DeltaTime number
---@field Running boolean
---@field AllowInterrupt boolean
---@field AssignedCamera CS.Barotrauma.Camera
---@field EndWaitDuration number
---@field FadeOut boolean
---@field LosFadeIn boolean
--- If true, the line of sight is not faded in during the pan and stays disabled during EndWaitDuration, only being enabled once the whole transition is over.
---@field LosOffDuringEndWait boolean
---@field PanDuration number
---@field RemoveControlFromCharacter boolean
---@field RunWhilePaused boolean
---@field WaitDuration number
---@field private cameraEndPos CS.Barotrauma.Alignment | nil
---@field private cameraStartPos CS.Barotrauma.Alignment | nil
---@field private endZoom number | nil
---@field private prevControlled CS.Barotrauma.Character
---@field private startZoom number | nil
---@field private updateCoroutine CS.Barotrauma.CoroutineHandle
---@field private activeTransitions CS.Barotrauma.CameraTransition[]
---@overload fun(targetEntity: CS.Barotrauma.ISpatialEntity, cam: CS.Barotrauma.Camera, cameraStartPos: (CS.Barotrauma.Alignment | nil), cameraEndPos: (CS.Barotrauma.Alignment | nil), fadeOut?: boolean, losFadeIn?: boolean, waitDuration?: number, panDuration?: number, startZoom: (number | nil), endZoom: (number | nil)): CS.Barotrauma.CameraTransition
CS.Barotrauma.CameraTransition = {}

function CS.Barotrauma.CameraTransition.CleanUpStaticReferences() end

function CS.Barotrauma.CameraTransition.Stop() end

---@private
---@param targetEntity CS.Barotrauma.ISpatialEntity
---@param cam CS.Barotrauma.Camera
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.CameraTransition.Update(targetEntity, cam) end

---@class CS.Barotrauma.CampaignDataPath
---@field LoadPath string
---@field SavePath string
--- Empty path used for non-campaign game sessions.
---@field Empty CS.Barotrauma.CampaignDataPath
---@overload fun(loadPath: string, savePath: string): CS.Barotrauma.CampaignDataPath
CS.Barotrauma.CampaignDataPath = {}

--- Creates a CampaignDataPath with the same load and save path.
---@param savePath string
---@return CS.Barotrauma.CampaignDataPath
function CS.Barotrauma.CampaignDataPath.CreateRegular(savePath) end

---@param path string
---@return boolean
---@return integer
function CS.Barotrauma.CampaignDataPath.IsBackupPath(path) end

---@class CS.Barotrauma.CampaignEndScreen: CS.Barotrauma.Screen
---@field OnFinished fun()
---@field private cam CS.Barotrauma.Camera
---@field private creditsPlayer CS.Barotrauma.CreditsPlayer
---@field protected slideshowPlayer CS.Barotrauma.SlideshowPlayer
---@overload fun(): CS.Barotrauma.CampaignEndScreen
CS.Barotrauma.CampaignEndScreen = {}

function CS.Barotrauma.CampaignEndScreen.Deselect() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CampaignEndScreen.Draw(deltaTime, graphics, spriteBatch) end

function CS.Barotrauma.CampaignEndScreen.Select() end

---@param deltaTime number
function CS.Barotrauma.CampaignEndScreen.Update(deltaTime) end

---@class CS.Barotrauma.CampaignMetadata
---@field private data table<CS.Barotrauma.Identifier, any>
---@field private MaxDrawnElements integer
---@overload fun(): CS.Barotrauma.CampaignMetadata
CS.Barotrauma.CampaignMetadata = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param campaign CS.Barotrauma.CampaignMode
---@param debugDrawMetaData CS.Barotrauma.GUI.DebugDrawMetaData
function CS.Barotrauma.CampaignMetadata.DebugDraw(spriteBatch, pos, campaign, debugDrawMetaData) end

---@param identifier CS.Barotrauma.Identifier
---@param defaultValue boolean | nil
---@return boolean
function CS.Barotrauma.CampaignMetadata.GetBoolean(identifier, defaultValue) end

---@param identifier CS.Barotrauma.Identifier
---@param defaultValue number | nil
---@return number
function CS.Barotrauma.CampaignMetadata.GetFloat(identifier, defaultValue) end

---@param identifier CS.Barotrauma.Identifier
---@param defaultValue integer | nil
---@return integer
function CS.Barotrauma.CampaignMetadata.GetInt(identifier, defaultValue) end

---@param identifier CS.Barotrauma.Identifier
---@param defaultValue string
---@return string
function CS.Barotrauma.CampaignMetadata.GetString(identifier, defaultValue) end

---@private
---@param identifier CS.Barotrauma.Identifier
---@param type CS.System.Type
---@param defaultValue any
---@return any
function CS.Barotrauma.CampaignMetadata.GetTypeOrDefault(identifier, type, defaultValue) end

---@param identifier CS.Barotrauma.Identifier
---@return any
function CS.Barotrauma.CampaignMetadata.GetValue(identifier) end

---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CampaignMetadata.HasKey(identifier) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CampaignMetadata.Load(element) end

---@param predicate fun(arg: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.CampaignMetadata.RemoveAll(predicate) end

---@param identifier CS.Barotrauma.Identifier
function CS.Barotrauma.CampaignMetadata.RemoveValue(identifier) end

---@param modeElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.CampaignMetadata.Save(modeElement) end

---@param identifier CS.Barotrauma.Identifier
---@param value any
function CS.Barotrauma.CampaignMetadata.SetValue(identifier, value) end

---@class CS.Barotrauma.CampaignMode: CS.Barotrauma.GameMode
---@field CrewDead boolean
---@field protected CrewWideOrdersElement CS.System.Xml.Linq.XElement
---@field CurrentLocation CS.Barotrauma.Location
---@field CurrentLocationConnection CS.Barotrauma.LocationConnection
---@field DisableEvents boolean
---@field EndRoundButton CS.Barotrauma.GUIButton
---@field Factions fun(): CS.Barotrauma.Faction
---@field ForceMapUI boolean
---@field IsFirstRound boolean
---@field Map CS.Barotrauma.Map
--- Which missions have been selected for the current round?
---@field Missions fun(): CS.Barotrauma.Mission
---@field NextLevel CS.Barotrauma.LevelData
--- Have hull repairs been purchased on the current round?
---@field PurchasedHullRepairs boolean
--- Has repairing damaged items been purchased on the current round?
---@field PurchasedItemRepairs boolean
--- Has recovery of lost shuttles been purchased on the current round?
---@field PurchasedLostShuttles boolean
---@field ShowCampaignUI boolean
---@field SlideshowPlayer CS.Barotrauma.SlideshowPlayer
---@field SwitchedSubsThisRound boolean
---@field TransferItemsOnSubSwitch boolean
--- Gets the current personal wallet In singleplayer this is the campaign bank and in multiplayer this is the personal wallet
---@field Wallet CS.Barotrauma.Wallet
---@field Bank CS.Barotrauma.Wallet
---@field CampaignMetadata CS.Barotrauma.CampaignMetadata
---@field CampaignUI CS.Barotrauma.CampaignUI
---@field CargoManager CS.Barotrauma.CargoManager
---@field CheatsEnabled boolean
---@field DivingSuitWarningShown boolean
---@field ItemsRelocatedToMainSub boolean
---@field MedicalClinic CS.Barotrauma.MedicalClinic
---@field OnMoneyChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.WalletChangedEvent>
---@field PendingSubmarineSwitch CS.Barotrauma.SubmarineInfo
--- Have hull repairs been purchased in the latest save? Determines whether the walls will be repaired when loading into the round.
---@field PurchasedHullRepairsInLatestSave boolean
--- Has repairing damaged items been purchased in the latest save? Determines whether the items will be repaired when loading into the round.
---@field PurchasedItemRepairsInLatestSave boolean
--- Has recovery of lost shuttles been purchased in the latest save? Determines whether the shuttles should be recovered when loading into the round.
---@field PurchasedLostShuttlesInLatestSave boolean
---@field ReadyCheckButton CS.Barotrauma.GUIButton
---@field Settings CS.Barotrauma.CampaignSettings
---@field TotalPassedLevels integer
---@field TotalPlayTime number
--- Not used normally, used by plugin to debug for any unloading errors.
---@field UnloadChecker any
---@field UpgradeManager CS.Barotrauma.UpgradeManager
---@field protected campaignUIContainer CS.Barotrauma.GUIFrame
---@field protected creaturesElement CS.System.Xml.Linq.XElement
---@field private dialogLastSpoken table<string, number>
---@field protected endRoundButton CS.Barotrauma.GUIButton
---@field private extraMissions CS.Barotrauma.Mission[]
---@field private factions table<CS.Barotrauma.Identifier, CS.Barotrauma.Faction>
---@field protected map CS.Barotrauma.Map
---@field protected overlayColor CS.Microsoft.Xna.Framework.Color
---@field protected overlaySprite CS.Barotrauma.Sprite
---@field private prevCampaignUIAutoOpenType CS.Barotrauma.CampaignMode.TransitionType
---@field private showCampaignUI boolean
---@field private startRoundCancellationToken CS.System.Threading.CancellationTokenSource
---@field private wasChatBoxOpen boolean
---@field protected EndTransitionDuration number
---@field private FirstRoundEventDelay number
--- If this fraction of the player sub's volume (excluding wet rooms) is flooded, the player is warned when leaving an outpost
---@field private FloodedSubWarningThreshold number
---@field HullRepairCostPerDamage number
---@field InitialMoney integer
---@field ItemRepairCostPerRepairDuration number
---@field MaxHullRepairCost integer
---@field MaxItemRepairCost integer
---@field MaxMoney integer
---@field MaxWorldStepsPerRound integer
--- Prefixes of the metadata keys that are kept when the campaign ends. Everything else gets cleared.
---@field private MetadataKeptOnCampaignEnd string[]
---@field ShuttleReplaceCost integer
---@field WorldStepLengthMinutes number
--- Automatically cleared after triggering -> no need to unregister
---@field BeforeLevelLoading CS.EventFacade<fun()>
--- Triggers when saving and quitting mid-round (as in, not just transferring to a new level). Automatically cleared after triggering -> no need to unregister
---@field OnSaveAndQuit CS.EventFacade<fun()>
CS.Barotrauma.CampaignMode = {}

---@param levelData CS.Barotrauma.LevelData
function CS.Barotrauma.CampaignMode.AddExtraMissions(levelData) end

---@protected
function CS.Barotrauma.CampaignMode.AddToGUIUpdateListGameModeSpecific() end

---@return boolean
function CS.Barotrauma.CampaignMode.AllowImmediateItemDelivery() end

--- There is a server-side implementation of the method in MultiPlayerCampaign
---@param permissions CS.Barotrauma.Networking.ClientPermissions
---@return boolean
function CS.Barotrauma.CampaignMode.AllowedToManageCampaign(permissions) end

---@return boolean
function CS.Barotrauma.CampaignMode.AllowedToManageWallets() end

---@private
---@param permissions CS.Barotrauma.Networking.ClientPermissions
---@return boolean
function CS.Barotrauma.CampaignMode.AnyOneAllowedToManageCampaign(permissions) end

---@param character CS.Barotrauma.Character
---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@param merchantIdentifier CS.Barotrauma.Identifier | nil
function CS.Barotrauma.CampaignMode.AssignNPCMenuInteraction(character, interactionType, merchantIdentifier) end

---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@return boolean
function CS.Barotrauma.CampaignMode.BlocksInteraction(interactionType) end

---@param cost integer
---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.CampaignMode.CanAfford(cost, client) end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.CampaignMode.CanAffordNewCharacter(characterInfo) end

function CS.Barotrauma.CampaignMode.CancelStartRound() end

---@param currentLocation CS.Barotrauma.Location
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.CampaignMode.CheckTooManyMissions(currentLocation, sender) end

---@protected
---@return CS.Barotrauma.GUIButton
function CS.Barotrauma.CampaignMode.CreateEndRoundButton() end

---@private
---@param npc CS.Barotrauma.Character
---@param interactor CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.CampaignMode.DoCharacterWait(npc, interactor) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@param newLevel CS.Barotrauma.LevelData
---@param leavingSub CS.Barotrauma.Submarine
---@param mirror boolean
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.CampaignMode.DoLevelTransition(transitionType, newLevel, leavingSub, mirror) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CampaignMode.DrawGameModeSpecific(spriteBatch) end

---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
function CS.Barotrauma.CampaignMode.End(transitionType) end

function CS.Barotrauma.CampaignMode.EndCampaign() end

---@protected
function CS.Barotrauma.CampaignMode.EndCampaignProjSpecific() end

--- Which type of transition between levels is currently possible (if any)
---@return CS.Barotrauma.CampaignMode.TransitionType
---@overload fun(): CS.Barotrauma.CampaignMode.TransitionType, CS.Barotrauma.LevelData, CS.Barotrauma.Submarine
function CS.Barotrauma.CampaignMode.GetAvailableTransition() end

---@param client CS.Barotrauma.Networking.Client
---@return integer
function CS.Barotrauma.CampaignMode.GetBalance(client) end

--- The location that's displayed as the "current one" in the map screen. Normally the current outpost or the location at the start of the level, but when selecting the next destination at the end of the level at an uninhabited location we use the location at the end
---@return CS.Barotrauma.Location
function CS.Barotrauma.CampaignMode.GetCurrentDisplayLocation() end

--- How many whole world steps have elapsed during the current round?
---@return integer
function CS.Barotrauma.CampaignMode.GetElapsedWholeWorldStepsInCurrentRound() end

---@param roundDuration number
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return number
function CS.Barotrauma.CampaignMode.GetElapsedWorldSteps(roundDuration, transitionType) end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Faction
function CS.Barotrauma.CampaignMode.GetFaction(identifier) end

---@param factionIdentifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.FactionAffiliation
function CS.Barotrauma.CampaignMode.GetFactionAffiliation(factionIdentifier) end

---@return integer
function CS.Barotrauma.CampaignMode.GetHullRepairCost() end

---@return integer
function CS.Barotrauma.CampaignMode.GetItemRepairCost() end

--- Which submarine is at a position where it can leave the level and enter another one (if any).
---@private
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.CampaignMode.GetLeavingSub() end

--- Otherwise the same as Identifier), but if factionIdentifier equals "location", returns the faction of the current location.
---@param factionIdentifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Faction
function CS.Barotrauma.CampaignMode.GetMatchingFaction(factionIdentifier) end

---@param randSync CS.Barotrauma.Rand.RandSync
---@param allowEmpty? boolean
---@return CS.Barotrauma.Faction
---@overload fun(factions: (fun(): CS.Barotrauma.Faction), randSync: CS.Barotrauma.Rand.RandSync, secondary?: boolean, allowEmpty?: boolean): CS.Barotrauma.Faction
---@overload fun(factions: (fun(): CS.Barotrauma.Faction), random: CS.System.Random, secondary?: boolean, allowEmpty?: boolean): CS.Barotrauma.Faction
function CS.Barotrauma.CampaignMode.GetRandomFaction(randSync, allowEmpty) end

---@param randSync CS.Barotrauma.Rand.RandSync
---@param allowEmpty? boolean
---@return CS.Barotrauma.Faction
function CS.Barotrauma.CampaignMode.GetRandomSecondaryFaction(randSync, allowEmpty) end

---@param faction CS.Barotrauma.Faction
---@return number
---@overload fun(factionIdentifier: CS.Barotrauma.Identifier): number
function CS.Barotrauma.CampaignMode.GetReputation(faction) end

---@param leavingSub CS.Barotrauma.Submarine
---@return CS.Barotrauma.Submarine[]
function CS.Barotrauma.CampaignMode.GetSubsToLeaveBehind(leavingSub) end

---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.Wallet
function CS.Barotrauma.CampaignMode.GetWallet(client) end

--- Handles updating store stock, registering event history and relocating items (i.e. things that need to be done when saving and quitting mid-round)
function CS.Barotrauma.CampaignMode.HandleSaveAndQuit() end

---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@return boolean
function CS.Barotrauma.CampaignMode.HostileFactionDisablesInteraction(interactionType) end

function CS.Barotrauma.CampaignMode.InitFactions() end

---@param faction CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CampaignMode.IsFactionHostile(faction) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.CampaignMode.IsOwner(client) end

--- Can be used to abandon the main submarine and leave the level on some other submarine instead. Not currently used, because switching the main sub like this causes issues, see #4610
---@protected
---@deprecated
---@param leavingSub CS.Barotrauma.Submarine
function CS.Barotrauma.CampaignMode.LeaveUnconnectedSubs(leavingSub) end

function CS.Barotrauma.CampaignMode.LoadCreatures() end

function CS.Barotrauma.CampaignMode.LoadCrewWideOrders() end

--- Load the first level and start the round after loading a save file
---@protected
function CS.Barotrauma.CampaignMode.LoadInitialLevel() end

function CS.Barotrauma.CampaignMode.LoadNewLevel() end

--- Loads the parts of a campaign save that are the same between single player and multiplayer saves.
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CampaignMode.LoadSaveSharedSingleAndMultiplayer(element) end

---@protected
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CampaignMode.LoadStats(element) end

function CS.Barotrauma.CampaignMode.LogState() end

---@private
---@param npc CS.Barotrauma.Character
---@param interactor CS.Barotrauma.Character
function CS.Barotrauma.CampaignMode.NPCInteract(npc, interactor) end

---@private
---@param npc CS.Barotrauma.Character
---@param interactor CS.Barotrauma.Character
function CS.Barotrauma.CampaignMode.NPCInteractProjSpecific(npc, interactor) end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@return integer
function CS.Barotrauma.CampaignMode.NewCharacterCost(characterInfo) end

---@param location CS.Barotrauma.Location
---@return integer
function CS.Barotrauma.CampaignMode.NumberOfSelectableMissionsAtLocation(location) end

---@param npc CS.Barotrauma.Character
---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.CampaignMode.OutpostNPCAttacked(npc, attacker, attackResult) end

---@protected
function CS.Barotrauma.CampaignMode.RefreshOwnedSubmarines() end

function CS.Barotrauma.CampaignMode.Remove() end

---@param element CS.System.Xml.Linq.XElement
---@param isSavingOnLoading boolean
function CS.Barotrauma.CampaignMode.Save(element, isSavingOnLoading) end

function CS.Barotrauma.CampaignMode.SaveAndReloadLevel() end

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.CampaignMode.SaveCreatures(parentElement) end

---@protected
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CampaignMode.SaveStats() end

---@async
---@param roundSummary CS.Barotrauma.RoundSummary
---@param newLevel CS.Barotrauma.LevelData
---@param mirror boolean
---@param action fun()
---@return CS.System.Threading.Tasks.Task
function CS.Barotrauma.CampaignMode.SelectSummaryScreen(roundSummary, newLevel, mirror, action) end

---@param subToCheck CS.Barotrauma.Submarine
---@param leavingSub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.CampaignMode.ShouldLeaveSubBehind(subToCheck, leavingSub) end

---@protected
---@param availableTransition CS.Barotrauma.CampaignMode.TransitionType
---@param leavingSub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.CampaignMode.ShouldLoadNextLocation(availableTransition, leavingSub) end

---@protected
---@param availableTransition CS.Barotrauma.CampaignMode.TransitionType
---@param leavingSub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.CampaignMode.ShouldLoadPreviousLocation(availableTransition, leavingSub) end

---@param npc CS.Barotrauma.Character
---@param interactor CS.Barotrauma.Character
---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
function CS.Barotrauma.CampaignMode.ShowNPCMenuInteraction(npc, interactor, interactionType) end

---@private
---@param npc CS.Barotrauma.Character
---@param interactor CS.Barotrauma.Character
---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
function CS.Barotrauma.CampaignMode.ShowNPCMenuInteractionProjSpecific(npc, interactor, interactionType) end

function CS.Barotrauma.CampaignMode.ShowStartMessage() end

function CS.Barotrauma.CampaignMode.Start() end

function CS.Barotrauma.CampaignMode.SwitchSubs() end

function CS.Barotrauma.CampaignMode.ThrowIfStartRoundCancellationRequested() end

--- Also serializes the current sub.
---@protected
function CS.Barotrauma.CampaignMode.TransferItemsBetweenSubs() end

--- Handles the actual fund deduction for a purchase. Overridden for custom wallet routing logic (ie. client specific wallets in MP). Don't call directly but use Int32) to make a purchase, it should then call this and fire the necessary plugin hooks.
---@protected
---@param client CS.Barotrauma.Networking.Client
---@param price integer
---@return boolean
function CS.Barotrauma.CampaignMode.TryDeductFunds(client, price) end

---@protected
---@param onConfirm fun()
---@param onReturnToMapScreen fun()
function CS.Barotrauma.CampaignMode.TryEndRoundWithFuelCheck(onConfirm, onReturnToMapScreen) end

---@param location CS.Barotrauma.Location
---@param characterInfo CS.Barotrauma.CharacterInfo
---@param takeMoney? boolean
---@param client CS.Barotrauma.Networking.Client
---@param buyingNewCharacter? boolean
---@return boolean
function CS.Barotrauma.CampaignMode.TryHireCharacter(location, characterInfo, takeMoney, client, buyingNewCharacter) end

--- Shows a confirmation prompt if the player sub is flooded or has monsters inside, otherwise calls onConfirm immediately.
---@param onConfirm fun()
function CS.Barotrauma.CampaignMode.TryLeaveOutpostWithSubmarineSafetyCheck(onConfirm) end

---@param client CS.Barotrauma.Networking.Client
---@param price integer
---@return boolean
function CS.Barotrauma.CampaignMode.TryPurchase(client, price) end

---@protected
---@param deltaTime number
function CS.Barotrauma.CampaignMode.UpdateGameModeSpecific(deltaTime) end

--- Updates store stock before saving the game
function CS.Barotrauma.CampaignMode.UpdateStoreStock() end

---@enum CS.Barotrauma.CampaignMode.InteractionType
CS.Barotrauma.CampaignMode.InteractionType = {
    None = 0,
    Talk = 1,
    Examine = 2,
    Map = 3,
    Crew = 4,
    Store = 5,
    Upgrade = 6,
    PurchaseSub = 7,
    MedicalClinic = 8,
    Cargo = 9,
}

---@class CS.Barotrauma.CampaignMode.SaveInfo
---@field AccentColor CS.Microsoft.Xna.Framework.Color | nil
---@field EnabledContentPackageNames string[]
---@field FilePath string
---@field RespawnMode CS.Barotrauma.Networking.RespawnMode
---@field SaveTime CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
---@field SubmarineName string
---@overload fun(FilePath: string, SaveTime: CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>, SubmarineName: string, RespawnMode: CS.Barotrauma.Networking.RespawnMode, EnabledContentPackageNames: string[], AccentColor: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.CampaignMode.SaveInfo
CS.Barotrauma.CampaignMode.SaveInfo = {}

---@enum CS.Barotrauma.CampaignMode.TransitionType
CS.Barotrauma.CampaignMode.TransitionType = {
    None = 0,
    LeaveLocation = 1,
    ProgressToNextLocation = 2,
    ReturnToPreviousLocation = 3,
    ReturnToPreviousEmptyLocation = 4,
    ProgressToNextEmptyLocation = 5,
    TeleportToLocation = 6,
    SaveAndReturnToSameLocation = 7,
    End = 8,
    EndCustom = 9,
}

---@class CS.Barotrauma.CampaignSettings
---@field CrewVitalityMultiplier number
---@field Empty CS.Barotrauma.CampaignSettings
---@field ExperienceRewardMultiplier number
---@field ExtraEventManagerDifficulty number
---@field FuelMultiplier number
---@field InitialMoney integer
---@field LevelDifficultyMultiplier number
---@field MaxMissionCount integer
---@field MissionRewardMultiplier number
---@field Name string
---@field NonCrewVitalityMultiplier number
---@field OxygenMultiplier number
---@field PatdownProbability CS.Barotrauma.PatdownProbabilityOption
---@field PatdownProbabilityMax number
---@field PatdownProbabilityMin number
---@field PresetName string
---@field RadiationEnabled boolean
---@field RepairFailMultiplier number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field ShipyardPriceMultiplier number
---@field ShopPriceMultiplier number
---@field ShowHuskWarning boolean
---@field StartItemSet CS.Barotrauma.Identifier
---@field StartingBalanceAmount CS.Barotrauma.StartingBalanceAmountOption
---@field TotalMaxMissionCount integer
---@field TutorialEnabled boolean
---@field WorldHostility CS.Barotrauma.WorldHostilityOption
---@field private _extraEventManagerDifficulty number | nil
---@field private _initialMoney integer | nil
---@field private _levelDifficultyMultiplier number | nil
---@field private _maxPatdownProbability number | nil
---@field private _minPatdownProbability number | nil
---@field private maxMissionCount integer
---@field CurrentSettings CS.Barotrauma.CampaignSettings
---@field DefaultInitialMoney integer
---@field DefaultMaxMissionCount integer
---@field DefaultMaxPatdownProbability number
---@field DefaultMinPatdownProbability number
---@field LowerCaseSaveElementName string
---@field MaxMissionCountLimit integer
---@field MinMissionCountLimit integer
---@field private _multiplierSettings table<string, CS.Barotrauma.CampaignSettings.MultiplierSettings>
---@field private defaultExtraEventManagerDifficulty number
---@field private defaultLevelDifficultyMultiplier number
---@overload fun(): CS.Barotrauma.CampaignSettings
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.CampaignSettings
CS.Barotrauma.CampaignSettings = {}

---@private
---@return integer
function CS.Barotrauma.CampaignSettings.GetAddedMissionCount() end

---@param multiplierName string
---@return CS.Barotrauma.CampaignSettings.MultiplierSettings
function CS.Barotrauma.CampaignSettings.GetMultiplierSettings(multiplierName) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CampaignSettings.Save() end

---@class CS.Barotrauma.CampaignSettings.MultiplierSettings
---@field Max number
---@field Min number
---@field Step number
---@overload fun(): CS.Barotrauma.CampaignSettings.MultiplierSettings
CS.Barotrauma.CampaignSettings.MultiplierSettings = {}

---@class CS.Barotrauma.CampaignSetupUI
---@field CampaignCustomizeButton CS.Barotrauma.GUIButton
---@field CampaignCustomizeSettings CS.Barotrauma.GUIMessageBox
---@field InitialMoneyText CS.Barotrauma.GUITextBlock
---@field StartButton CS.Barotrauma.GUIButton
---@field LoadGame fun(loadPath: string, backupIndex: CS.Barotrauma.Option<integer>)
---@field StartNewGame fun(arg1: CS.Barotrauma.SubmarineInfo, arg2: string, arg3: string, arg4: CS.Barotrauma.CampaignSettings)
---@field protected loadGameButton CS.Barotrauma.GUIButton
---@field protected loadGameContainer CS.Barotrauma.GUIComponent
---@field protected newGameContainer CS.Barotrauma.GUIComponent
---@field protected prevSaveFiles CS.Barotrauma.CampaignMode.SaveInfo[]
---@field protected saveList CS.Barotrauma.GUIListBox
---@field protected saveNameBox CS.Barotrauma.GUITextBox
---@field protected seedBox CS.Barotrauma.GUITextBox
---@field protected subFilter CS.Barotrauma.CampaignSetupUI.CategoryFilter
---@field private DefaultSaveSortingType CS.Barotrauma.CampaignSetupUI.SaveSortingType
CS.Barotrauma.CampaignSetupUI = {}

---@protected
---@param saveInfo CS.Barotrauma.CampaignMode.SaveInfo
---@param load fun()
function CS.Barotrauma.CampaignSetupUI.ConfirmLoadIfMissingFreshSavePackages(saveInfo, load) end

---@protected
---@param indexData fun(): CS.Barotrauma.SaveUtil.BackupIndexData
---@param loadBackup fun(obj: CS.Barotrauma.SaveUtil.BackupIndexData)
function CS.Barotrauma.CampaignSetupUI.CreateBackupMenu(indexData, loadBackup) end

---@protected
---@param parent CS.Barotrauma.GUIComponent
---@param prevSettings CS.Barotrauma.CampaignSettings
---@param isSinglePlayer boolean
---@return CS.Barotrauma.CampaignSetupUI.CampaignSettingElements
function CS.Barotrauma.CampaignSetupUI.CreateCampaignSettingList(parent, prevSettings, isSinglePlayer) end

---@param saveFiles fun(): CS.Barotrauma.CampaignMode.SaveInfo
function CS.Barotrauma.CampaignSetupUI.CreateLoadMenu(saveFiles) end

---@protected
---@param saveInfo CS.Barotrauma.CampaignMode.SaveInfo
---@param docRoot CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.GUIFrame
function CS.Barotrauma.CampaignSetupUI.CreateSaveElement(saveInfo, docRoot) end

---@protected
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CampaignSetupUI.CreateSaveFilteringHeader(parent) end

---@protected
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.CampaignSetupUI.DeleteSave(button, obj) end

---@protected
---@param saveFilePath string
---@param missingPackages fun(): CS.Barotrauma.ContentPackage
---@param onConfirmLoad fun()
function CS.Barotrauma.CampaignSetupUI.PromptMissingFreshSavePackages(saveFilePath, missingPackages, onConfirmLoad) end

---@protected
---@param sortingType? CS.Barotrauma.CampaignSetupUI.SaveSortingType
function CS.Barotrauma.CampaignSetupUI.SortSaveList(sortingType) end

---@protected
---@param saveInfo CS.Barotrauma.CampaignMode.SaveInfo
---@return boolean
---@return fun(): CS.Barotrauma.ContentPackage
function CS.Barotrauma.CampaignSetupUI.TryGetMissingFreshSavePackages(saveInfo) end

---@class CS.Barotrauma.CampaignSetupUI.CampaignSettingElements
---@field CrewVitalityMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field ExperienceRewardMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field FuelMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field MaxMissionCount CS.Barotrauma.CampaignSetupUI.SettingValue<integer>
---@field MissionRewardMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field NonCrewVitalityMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field OxygenMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field PatdownProbability CS.Barotrauma.CampaignSetupUI.SettingValue<CS.Barotrauma.PatdownProbabilityOption>
---@field RadiationEnabled CS.Barotrauma.CampaignSetupUI.SettingValue<boolean>
---@field RepairFailMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field SelectedPreset CS.Barotrauma.CampaignSetupUI.SettingValue<string>
---@field ShipyardPriceMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field ShopPriceMultiplier CS.Barotrauma.CampaignSetupUI.SettingValue<number>
---@field ShowHuskWarning CS.Barotrauma.CampaignSetupUI.SettingValue<boolean>
---@field StartItemSet CS.Barotrauma.CampaignSetupUI.SettingValue<CS.Barotrauma.Identifier>
---@field StartingFunds CS.Barotrauma.CampaignSetupUI.SettingValue<CS.Barotrauma.StartingBalanceAmountOption>
---@field TutorialEnabled CS.Barotrauma.CampaignSetupUI.SettingValue<boolean>
---@field WorldHostility CS.Barotrauma.CampaignSetupUI.SettingValue<CS.Barotrauma.WorldHostilityOption>
---@overload fun(): CS.Barotrauma.CampaignSetupUI.CampaignSettingElements
CS.Barotrauma.CampaignSetupUI.CampaignSettingElements = {}

---@return CS.Barotrauma.CampaignSettings
function CS.Barotrauma.CampaignSetupUI.CampaignSettingElements.CreateSettings() end

---@enum CS.Barotrauma.CampaignSetupUI.CategoryFilter
CS.Barotrauma.CampaignSetupUI.CategoryFilter = {
    All = 0,
    Vanilla = 1,
    Custom = 2,
}

---@enum CS.Barotrauma.CampaignSetupUI.SaveSortingType
CS.Barotrauma.CampaignSetupUI.SaveSortingType = {
    LastPlayedDescending = 0,
    LastPlayedAscending = 1,
    NameDescending = 2,
    NameAscending = 3,
}

---@class CS.Barotrauma.CampaignSetupUI.SettingValue<T>
---@field private getter fun(): T
---@field private setter fun(obj: T)
---@overload fun(get: (fun(): T), set: (fun(obj: T))): CS.Barotrauma.CampaignSetupUI.SettingValue<T>
CS.Barotrauma.CampaignSetupUI.SettingValue = {}

---@class CS.Barotrauma.CampaignUI
---@field Campaign CS.Barotrauma.CampaignMode
---@field HRManagerUI CS.Barotrauma.HRManagerUI
---@field LocationInfoPanel CS.Barotrauma.GUIComponent
---@field MedicalClinic CS.Barotrauma.MedicalClinicUI
---@field SelectedLevel CS.Barotrauma.LevelData
---@field SelectedTab CS.Barotrauma.CampaignMode.InteractionType
---@field private StartButton CS.Barotrauma.GUIButton
---@field Store CS.Barotrauma.Store
---@field UpgradeStore CS.Barotrauma.UpgradeStore
---@field LocationShortcutsPanel CS.Barotrauma.GUIComponent
---@field StartRound fun()
---@field private hasMaxMissions boolean
---@field private locationInfoPanel CS.Barotrauma.GUIComponent
---@field private missionList CS.Barotrauma.GUIListBox
---@field private missionRewardTexts CS.Barotrauma.GUITextBlock[]
---@field private missionTickBoxes CS.Barotrauma.GUITickBox[]
---@field private prevResolution CS.Microsoft.Xna.Framework.Point
---@field private selectedLocation CS.Barotrauma.Location
---@field private selectedTab CS.Barotrauma.CampaignMode.InteractionType
---@field private submarineSelection CS.Barotrauma.SubmarineSelection
---@field private tabs CS.Barotrauma.GUIFrame[]
---@overload fun(campaign: CS.Barotrauma.CampaignMode, container: CS.Barotrauma.GUIComponent): CS.Barotrauma.CampaignUI
CS.Barotrauma.CampaignUI = {}

---@param elementParent CS.Barotrauma.GUIComponent
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.CampaignUI.PlayerBalanceElement | nil
function CS.Barotrauma.CampaignUI.AddBalanceElement(elementParent, relativeSize) end

---@private
---@param container CS.Barotrauma.GUIComponent
---@param frameSize CS.Microsoft.Xna.Framework.Vector2
---@param visible? boolean
---@return CS.Barotrauma.GUIFrame
function CS.Barotrauma.CampaignUI.CreateDefaultTabContainer(container, frameSize, visible) end

---@private
---@param container CS.Barotrauma.GUIComponent
function CS.Barotrauma.CampaignUI.CreateUI(container) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param mapContainer CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.CampaignUI.DrawMap(spriteBatch, mapContainer) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param notificationContainer CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.CampaignUI.DrawMapNotifications(spriteBatch, notificationContainer) end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CampaignUI.GetBankBalance() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CampaignUI.GetMoney() end

---@param tab CS.Barotrauma.CampaignMode.InteractionType
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.CampaignUI.GetTabContainer(tab) end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CampaignUI.GetTotalBalance() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CampaignUI.GetWalletBalance() end

function CS.Barotrauma.CampaignUI.HideLocationInfoPanel() end

function CS.Barotrauma.CampaignUI.RefreshLocationInfo() end

---@param location CS.Barotrauma.Location
---@param connection CS.Barotrauma.LocationConnection
function CS.Barotrauma.CampaignUI.SelectLocation(location, connection) end

---@param tab CS.Barotrauma.CampaignMode.InteractionType
---@param npc CS.Barotrauma.Character
function CS.Barotrauma.CampaignUI.SelectTab(tab, npc) end

---@param deltaTime number
function CS.Barotrauma.CampaignUI.Update(deltaTime) end

---@param playerBalanceElement CS.Barotrauma.CampaignUI.PlayerBalanceElement | nil
---@return CS.Barotrauma.CampaignUI.PlayerBalanceElement | nil
function CS.Barotrauma.CampaignUI.UpdateBalanceElement(playerBalanceElement) end

---@private
---@param deltaTime number
---@param mapContainer CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.CampaignUI.UpdateMap(deltaTime, mapContainer) end

---@private
---@param location CS.Barotrauma.Location
function CS.Barotrauma.CampaignUI.UpdateMaxMissions(location) end

---@class CS.Barotrauma.CampaignUI.PlayerBalanceElement
---@field BankBalanceContainer CS.Barotrauma.GUILayoutGroup
---@field BankBalanceText CS.Barotrauma.GUITextBlock
---@field DisplaySeparateBalances boolean
---@field ParentComponent CS.Barotrauma.GUILayoutGroup
---@field TotalBalanceContainer CS.Barotrauma.GUILayoutGroup
---@field TotalBalanceText CS.Barotrauma.GUITextBlock
---@field WalletBalanceText CS.Barotrauma.GUITextBlock
---@overload fun(element: CS.Barotrauma.CampaignUI.PlayerBalanceElement, displaySeparateBalances: boolean): CS.Barotrauma.CampaignUI.PlayerBalanceElement
---@overload fun(displaySeparateBalances: boolean, parentComponent: CS.Barotrauma.GUILayoutGroup, totalBalanceContainer: CS.Barotrauma.GUILayoutGroup, bankBalanceContainer: CS.Barotrauma.GUILayoutGroup, totalBalanceText: CS.Barotrauma.GUITextBlock, bankBalanceText: CS.Barotrauma.GUITextBlock, walletBalanceText: CS.Barotrauma.GUITextBlock): CS.Barotrauma.CampaignUI.PlayerBalanceElement
CS.Barotrauma.CampaignUI.PlayerBalanceElement = {}

---@enum CS.Barotrauma.CanEnterSubmarine
CS.Barotrauma.CanEnterSubmarine = {
    False = 0,
    True = 1,
    Partial = 2,
}

--- Cancels a currently active event.
---@class CS.Barotrauma.CancelEventAction: CS.Barotrauma.EventAction
---@field Identifier CS.Barotrauma.Identifier
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.CancelEventAction
CS.Barotrauma.CancelEventAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.CancelEventAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.CancelEventAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.CancelEventAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.CancelEventAction.Update(deltaTime) end

---@class CS.Barotrauma.CapitalizeLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@operator len: integer
---@overload fun(nStr: CS.Barotrauma.LocalizedString): CS.Barotrauma.CapitalizeLString
CS.Barotrauma.CapitalizeLString = {}

function CS.Barotrauma.CapitalizeLString.RetrieveValue() end

---@class CS.Barotrauma.CargoManager
---@field ItemsInBuyCrate table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
---@field ItemsInSellCrate table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
---@field ItemsInSellFromSubCrate table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
---@field private Location CS.Barotrauma.Location
---@field PurchasedItems table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
---@field private SoldEntities CS.Barotrauma.CargoManager.SoldEntity[]
---@field SoldItems table<CS.Barotrauma.Identifier, CS.Barotrauma.SoldItem[]>
---@field private UndeterminedSoldEntities table<CS.Barotrauma.ItemPrefab, integer>
---@field OnItemsInBuyCrateChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.CargoManager>
---@field OnItemsInSellCrateChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.CargoManager>
---@field OnItemsInSellFromSubCrateChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.CargoManager>
---@field OnPurchasedItemsChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.CargoManager>
---@field OnSoldItemsChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.CargoManager>
---@field private campaign CS.Barotrauma.CampaignMode
---@field private purchasedIDCards CS.System.ValueTuple<CS.Barotrauma.PurchasedItem, CS.Barotrauma.Items.Components.IdCard>[]
---@field MaxQuantity integer
---@field private equipmentSlots fun(): CS.Barotrauma.InvSlotType
---@overload fun(campaign: CS.Barotrauma.CampaignMode): CS.Barotrauma.CargoManager
CS.Barotrauma.CargoManager = {}

function CS.Barotrauma.CargoManager.ClearItemsInBuyCrate() end

function CS.Barotrauma.CargoManager.ClearItemsInSellCrate() end

function CS.Barotrauma.CargoManager.ClearItemsInSellFromSubCrate() end

function CS.Barotrauma.CargoManager.ClearSoldItemsProjSpecific() end

function CS.Barotrauma.CargoManager.CreatePurchasedItems() end

---@param itemsToSpawn fun(): CS.Barotrauma.PurchasedItem
---@param character CS.Barotrauma.Character
---@param cargoManager CS.Barotrauma.CargoManager
function CS.Barotrauma.CargoManager.DeliverItemsToCharacter(itemsToSpawn, character, cargoManager) end

---@param itemsToSpawn fun(): CS.Barotrauma.PurchasedItem
---@param sub CS.Barotrauma.Submarine
---@param cargoManager CS.Barotrauma.CargoManager
---@param showNotification? boolean
---@param showCargoIcon? boolean
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.CargoManager.DeliverItemsToSub(itemsToSpawn, sub, cargoManager, showNotification, showCargoIcon) end

---@param items fun(): CS.Barotrauma.Item
---@param conditional fun(arg: CS.Barotrauma.Item): boolean
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.CargoManager.FilterCargoCrates(items, conditional) end

---@param character CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.CargoManager.FindAllItemsOnPlayerAndAllowedSubs(character) end

---@param sub CS.Barotrauma.Submarine
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.CargoManager.FindAllSellableItems(sub) end

---@param subs fun(): CS.Barotrauma.Submarine
---@return fun(): CS.Barotrauma.Hull
---@overload fun(sub: CS.Barotrauma.Submarine): fun(): CS.Barotrauma.Hull
function CS.Barotrauma.CargoManager.FindCargoRooms(subs) end

---@param subs fun(): CS.Barotrauma.Submarine
---@param cargoRooms fun(): CS.Barotrauma.Hull
---@return fun(): CS.Barotrauma.Items.Components.ItemContainer
function CS.Barotrauma.CargoManager.FindReusableCargoContainers(subs, cargoRooms) end

---@param identifier CS.Barotrauma.Identifier
---@param prefab CS.Barotrauma.ItemPrefab
---@return CS.Barotrauma.PurchasedItem
---@overload fun(store: CS.Barotrauma.Location.StoreInfo, prefab: CS.Barotrauma.ItemPrefab): CS.Barotrauma.PurchasedItem
function CS.Barotrauma.CargoManager.GetBuyCrateItem(identifier, prefab) end

---@param identifier CS.Barotrauma.Identifier
---@param create? boolean
---@return CS.Barotrauma.PurchasedItem[]
---@overload fun(store: CS.Barotrauma.Location.StoreInfo, create?: boolean): CS.Barotrauma.PurchasedItem[]
function CS.Barotrauma.CargoManager.GetBuyCrateItems(identifier, create) end

---@param storeIdentifier CS.Barotrauma.Identifier
---@param items fun(): CS.Barotrauma.ItemPrefab
---@return table<CS.Barotrauma.ItemPrefab, integer>
function CS.Barotrauma.CargoManager.GetBuyValuesAtCurrentLocation(storeIdentifier, items) end

---@param hull CS.Barotrauma.Hull
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CargoManager.GetCargoPos(hull, itemPrefab) end

---@private
---@return fun(): CS.Barotrauma.CargoManager.SoldEntity
function CS.Barotrauma.CargoManager.GetConfirmedSoldEntities() end

---@param item CS.Barotrauma.ItemPrefab
---@param cargoRoomOrSpawnPoint CS.Barotrauma.ISpatialEntity
---@param availableContainers CS.Barotrauma.Items.Components.ItemContainer[]
---@return CS.Barotrauma.Items.Components.ItemContainer
---@return CS.Barotrauma.Items.Components.ItemContainer[]
---@return boolean
function CS.Barotrauma.CargoManager.GetOrCreateCargoContainerFor(item, cargoRoomOrSpawnPoint, availableContainers) end

---@param store CS.Barotrauma.Location.StoreInfo
---@param prefab CS.Barotrauma.ItemPrefab
---@return integer
---@overload fun(identifier: CS.Barotrauma.Identifier, prefab: CS.Barotrauma.ItemPrefab): integer
function CS.Barotrauma.CargoManager.GetPurchasedItemCount(store, prefab) end

---@param identifier CS.Barotrauma.Identifier
---@param create? boolean
---@return CS.Barotrauma.PurchasedItem[]
---@overload fun(store: CS.Barotrauma.Location.StoreInfo, create?: boolean): CS.Barotrauma.PurchasedItem[]
function CS.Barotrauma.CargoManager.GetPurchasedItems(identifier, create) end

---@param identifier CS.Barotrauma.Identifier
---@param prefab CS.Barotrauma.ItemPrefab
---@return CS.Barotrauma.PurchasedItem
---@overload fun(store: CS.Barotrauma.Location.StoreInfo, prefab: CS.Barotrauma.ItemPrefab): CS.Barotrauma.PurchasedItem
function CS.Barotrauma.CargoManager.GetSellCrateItem(identifier, prefab) end

---@param identifier CS.Barotrauma.Identifier
---@param create? boolean
---@return CS.Barotrauma.PurchasedItem[]
---@overload fun(store: CS.Barotrauma.Location.StoreInfo, create?: boolean): CS.Barotrauma.PurchasedItem[]
function CS.Barotrauma.CargoManager.GetSellCrateItems(identifier, create) end

---@param storeIdentifier CS.Barotrauma.Identifier
---@param items fun(): CS.Barotrauma.ItemPrefab
---@return table<CS.Barotrauma.ItemPrefab, integer>
function CS.Barotrauma.CargoManager.GetSellValuesAtCurrentLocation(storeIdentifier, items) end

---@param character CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.CargoManager.GetSellableItems(character) end

---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.CargoManager.GetSellableItemsFromSub() end

---@param identifier CS.Barotrauma.Identifier
---@param create? boolean
---@return CS.Barotrauma.SoldItem[]
---@overload fun(store: CS.Barotrauma.Location.StoreInfo, create?: boolean): CS.Barotrauma.SoldItem[]
function CS.Barotrauma.CargoManager.GetSoldItems(identifier, create) end

---@param identifier CS.Barotrauma.Identifier
---@param prefab CS.Barotrauma.ItemPrefab
---@return CS.Barotrauma.PurchasedItem
---@overload fun(store: CS.Barotrauma.Location.StoreInfo, prefab: CS.Barotrauma.ItemPrefab): CS.Barotrauma.PurchasedItem
function CS.Barotrauma.CargoManager.GetSubCrateItem(identifier, prefab) end

---@param identifier CS.Barotrauma.Identifier
---@param create? boolean
---@return CS.Barotrauma.PurchasedItem[]
---@overload fun(store: CS.Barotrauma.Location.StoreInfo, create?: boolean): CS.Barotrauma.PurchasedItem[]
function CS.Barotrauma.CargoManager.GetSubCrateItems(identifier, create) end

---@param prefab CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.CargoManager.HasUnlockedStoreItem(prefab) end

---@private
---@param purchased CS.Barotrauma.PurchasedItem
---@param idCard CS.Barotrauma.Items.Components.IdCard
function CS.Barotrauma.CargoManager.InitPurchasedIDCard(purchased, idCard) end

function CS.Barotrauma.CargoManager.InitPurchasedIDCards() end

---@private
---@param item CS.Barotrauma.Item
---@param confirmedItems fun(): CS.Barotrauma.CargoManager.SoldEntity
---@return boolean
function CS.Barotrauma.CargoManager.IsItemSellable(item, confirmedItems) end

---@param item CS.Barotrauma.Item
---@overload fun(purchased: CS.Barotrauma.PurchasedItem, item: CS.Barotrauma.Item, cargoManager: CS.Barotrauma.CargoManager)
function CS.Barotrauma.CargoManager.ItemSpawned(item) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CargoManager.LoadPurchasedItems(element) end

---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param changeInQuantity integer
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.CargoManager.ModifyItemQuantityInBuyCrate(storeIdentifier, itemPrefab, changeInQuantity, client) end

---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param changeInQuantity integer
function CS.Barotrauma.CargoManager.ModifyItemQuantityInSellCrate(storeIdentifier, itemPrefab, changeInQuantity) end

---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param changeInQuantity integer
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.CargoManager.ModifyItemQuantityInSubSellCrate(storeIdentifier, itemPrefab, changeInQuantity, client) end

---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemsToPurchase CS.Barotrauma.PurchasedItem[]
---@param removeFromCrate boolean
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.CargoManager.PurchaseItems(storeIdentifier, itemsToPurchase, removeFromCrate, client) end

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.CargoManager.SavePurchasedItems(parentElement) end

---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemsToSell CS.Barotrauma.PurchasedItem[]
---@param sellingMode CS.Barotrauma.Store.StoreTab
function CS.Barotrauma.CargoManager.SellItems(storeIdentifier, itemsToSell, sellingMode) end

---@param items table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
function CS.Barotrauma.CargoManager.SetItemsInBuyCrate(items) end

---@param items table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
function CS.Barotrauma.CargoManager.SetItemsInSubSellCrate(items) end

---@param purchasedItems table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
function CS.Barotrauma.CargoManager.SetPurchasedItems(purchasedItems) end

---@param items table<CS.Barotrauma.Identifier, CS.Barotrauma.SoldItem[]>
function CS.Barotrauma.CargoManager.SetSoldItems(items) end

---@private
---@generic T
---@param generic0 userdata
---@param identifier CS.Barotrauma.Identifier
---@param items table<CS.Barotrauma.Identifier, T[]>
---@param create? boolean
---@return T[]
function CS.Barotrauma.CargoManager.GetItems(generic0, identifier, items, create) end

---@class CS.Barotrauma.CargoManager.SoldEntity
---@field Item CS.Barotrauma.Item
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field Status CS.Barotrauma.CargoManager.SoldEntity.SellStatus
---@overload fun(item: CS.Barotrauma.Item, status: CS.Barotrauma.CargoManager.SoldEntity.SellStatus): CS.Barotrauma.CargoManager.SoldEntity
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, status: CS.Barotrauma.CargoManager.SoldEntity.SellStatus): CS.Barotrauma.CargoManager.SoldEntity
CS.Barotrauma.CargoManager.SoldEntity = {}

---@param item CS.Barotrauma.Item
function CS.Barotrauma.CargoManager.SoldEntity.SetItem(item) end

---@enum CS.Barotrauma.CargoManager.SoldEntity.SellStatus
CS.Barotrauma.CargoManager.SoldEntity.SellStatus = {
    Confirmed = 0,
    Unconfirmed = 1,
    Local = 2,
}

---@class CS.Barotrauma.CargoMission: CS.Barotrauma.Mission
---@field Description CS.Barotrauma.LocalizedString
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field private calculatedReward integer
---@field private currentSub CS.Barotrauma.Submarine
---@field private inventorySlotIndices table<CS.Barotrauma.Item, integer>
---@field private itemConfig CS.Barotrauma.ContentXElement
---@field private items CS.Barotrauma.Item[]
---@field private itemsToSpawn CS.System.ValueTuple<CS.Barotrauma.ContentXElement, CS.Barotrauma.Items.Components.ItemContainer>[]
---@field private maxItemCount integer
---@field private nextRoundSubInfo CS.Barotrauma.SubmarineInfo
---@field private parentInventoryIDs table<CS.Barotrauma.Item, integer>
---@field private parentItemContainerIndices table<CS.Barotrauma.Item, integer>
---@field private previouslySelectedMissions CS.Barotrauma.CargoMission[]
--- Percentage of items (0.0 - 1.0) needed to be delivered to complete the mission.
---@field private requiredDeliveryAmount number
---@field private rewardPerCrate integer | nil
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.CargoMission
CS.Barotrauma.CargoMission = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.CargoMission.ClientReadInitial(msg) end

---@private
function CS.Barotrauma.CargoMission.DetermineCargo() end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.CargoMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.CargoMission.EndMissionSpecific(completed) end

---@param sub CS.Barotrauma.Submarine
---@return number
function CS.Barotrauma.CargoMission.GetBaseReward(sub) end

---@param sub CS.Barotrauma.Submarine
---@return CS.Barotrauma.RichString
function CS.Barotrauma.CargoMission.GetMissionRewardText(sub) end

---@private
function CS.Barotrauma.CargoMission.InitItems() end

---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.CargoMission.IsItemDelivered(item) end

--- Only cargo missions to the same destination can be active during the same round, so missions on other routes don't take up cargo space from this one.
---@private
---@param otherMission CS.Barotrauma.CargoMission
---@return boolean
function CS.Barotrauma.CargoMission.IsOnSameRoute(otherMission) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parent CS.Barotrauma.Item
function CS.Barotrauma.CargoMission.LoadItemAsChild(element, parent) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.CargoMission.StartMissionSpecific(level) end

---@class CS.Barotrauma.CauseOfDeath
---@field Affliction CS.Barotrauma.AfflictionPrefab
---@field DamageSource CS.Barotrauma.Entity
---@field Killer CS.Barotrauma.Character
---@field Type CS.Barotrauma.CauseOfDeathType
---@overload fun(type: CS.Barotrauma.CauseOfDeathType, affliction: CS.Barotrauma.AfflictionPrefab, killer: CS.Barotrauma.Character, damageSource: CS.Barotrauma.Entity): CS.Barotrauma.CauseOfDeath
CS.Barotrauma.CauseOfDeath = {}

---@enum CS.Barotrauma.CauseOfDeathType
CS.Barotrauma.CauseOfDeathType = {
    Unknown = 0,
    Pressure = 1,
    Suffocation = 2,
    Drowning = 3,
    Affliction = 4,
    Disconnected = 5,
    None = 6,
}

---@class CS.Barotrauma.CaveGenerationParametersFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.CaveGenerationParams>
---@field protected Prefabs fun(): CS.Barotrauma.CaveGenerationParams
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.CaveGenerationParametersFile
CS.Barotrauma.CaveGenerationParametersFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.CaveGenerationParams
function CS.Barotrauma.CaveGenerationParametersFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CaveGenerationParametersFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CaveGenerationParametersFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.CaveGenerationParams: CS.Barotrauma.PrefabWithUintIdentifier
---@field Commonness number
---@field DestructibleWallRatio number
---@field LevelObjectAmount integer
---@field MaxBranchCount integer
---@field MaxHeight integer
---@field MaxWidth integer
---@field MinBranchCount integer
---@field MinHeight integer
---@field MinWidth integer
---@field Name string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
--- Overrides the commonness of the object in a specific level type. Key = name of the level type, value = commonness in that level type.
---@field OverrideCommonness table<CS.Barotrauma.Identifier, number>
---@field WallEdgeSprite CS.Barotrauma.Sprite
---@field WallSprite CS.Barotrauma.Sprite
---@field private maxBranchCount integer
---@field private maxHeight integer
---@field private maxWidth integer
---@field private minBranchCount integer
---@field private minHeight integer
---@field private minWidth integer
---@field CaveParams fun(): CS.Barotrauma.CaveGenerationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.CaveGenerationParametersFile): CS.Barotrauma.CaveGenerationParams
CS.Barotrauma.CaveGenerationParams = {}

function CS.Barotrauma.CaveGenerationParams.Dispose() end

---@param levelData CS.Barotrauma.LevelData
---@param abyss boolean
---@return number
function CS.Barotrauma.CaveGenerationParams.GetCommonness(levelData, abyss) end

---@param level CS.Barotrauma.Level
---@param abyss boolean
---@param rand CS.Barotrauma.Rand.RandSync
---@return CS.Barotrauma.CaveGenerationParams
function CS.Barotrauma.CaveGenerationParams.GetRandom(level, abyss, rand) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CaveGenerationParams.Save(element) end

---@class CS.Barotrauma.Character: CS.Barotrauma.Entity
---@field AIController CS.Barotrauma.AIController
---@field AIState CS.Barotrauma.AIState
---@field AITurretPriority number
---@field ActiveObjectiveEntities fun(): CS.Barotrauma.Character.ObjectiveEntity
---@field AimRefPosition CS.Microsoft.Xna.Framework.Vector2
---@field AllowCustomInteract boolean
---@field AllowInput boolean
---@field AllowPlayDead boolean
--- Can be used to temporarily allow running while dragging an incapacitated character or while DisableRunning is set (e.g. when carrying a heavy item) using StatusEffects. Used by e.g. propulsion prosthetics. Doesn't override other restrictions such as crouching. Resets in 0.1 seconds if not set.
---@field AllowRunningWhileEncumbered boolean
--- Can be used by status effects
---@field Anim CS.Barotrauma.AnimController.Animation
---@field Bleeding number
---@field BloodDecalName CS.Barotrauma.Identifier
---@field BloodEmitters fun(): CS.Barotrauma.Particles.ParticleEmitter
---@field Bloodloss number
---@field BlurStrength number
---@field BothHandsDisabled boolean
--- Can be used to set camera shake from status effects
---@field CameraShake number
---@field CanAim boolean
---@field CanBeSelected boolean
---@field CanClimb boolean
---@field CanEat boolean
---@field CanInteract boolean
---@field CanMove boolean
---@field CanRun boolean
--- Can the AI spawn items it needs for its objectives (fuel, medicine, oxygen, etc) if it can't find any? Not allowed for player teams, nor in player-owned outposts, because the spawned items could be duplicated endlessly.
---@field CanSpawnMissingItems boolean
---@field CanSpeak boolean
---@field CauseOfDeath CS.Barotrauma.CauseOfDeath
--- Can be used by mods to check the cause of death of the character using conditionals (e.g. if some OnDeath effects should or should not be triggered by certain causes of death).
---@field CauseOfDeathType CS.Barotrauma.CauseOfDeathType
---@field CharacterHealth CS.Barotrauma.CharacterHealth
---@field CharacterTalents fun(): CS.Barotrauma.CharacterTalent
---@field ChromaticAberrationStrength number
--- Can be used by status effects
---@field CollapseEffectStrength number
---@field ConfigPath string
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field Controlled CS.Barotrauma.Character
--- Current movement speed of the character. Can be used by status effects to check if the character is moving.
---@field CurrentMovementSpeed number
---@field CurrentOrders CS.Barotrauma.Order[]
--- Current speed of the character's collider. Can be used by status effects to check if the character is moving. Note that this doesn't take into account WHY the character is moving, e.g. a character pushed by water flow would be considered moving. If you want to check if the player is actively moving, use CurrentMovementSpeed instead.
---@field CurrentSpeed number
---@field CursorPosition CS.Microsoft.Xna.Framework.Vector2
---@field CursorWorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field CustomInteractHUDText CS.Barotrauma.LocalizedString
---@field DamageEmitters fun(): CS.Barotrauma.Particles.ParticleEmitter
--- Should creature saving in the campaign file be disabled for this character?
---@field DisableCreatureSaving boolean
--- Prevents the character from highlighting items or characters with the cursor, meaning it can't interact with anything but the things it has currently selected/equipped
---@field DisableFocusingOnEntities boolean
---@field DisableImpactDamageTimer number
--- Prevents the character from interacting with items or characters
---@field DisableInteract boolean
--- Can be used to temporarily disable running using StatusEffects. Resets in 0.1 seconds if not set.
---@field DisableRunning boolean
--- MonsterEvents disable monsters (which includes removing them from the character list, so they essentially "don't exist") until they're ready to spawn
---@field DisabledByEvent boolean
--- Localized display name of the character (e.g. "Mudraptor Veteran", "John Smith") - this should generally be used in any the player sees.
---@field DisplayName string
---@field DistortStrength number
---@field DoesBleed boolean
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field EmpVulnerability number
---@field EnableDespawn boolean
---@field Enabled boolean
---@field Faction CS.Barotrauma.Identifier
---@field FocusedCharacter CS.Barotrauma.Character
---@field FocusedItem CS.Barotrauma.Item
--- Temporarily stops the character AI from automatically doing targeting, useful if you want to manually control what the character should target. Only works for characters with an EnemyAIController.
---@field ForceDisableTargetingTimer number
--- Can be used by status effects and events to forcefully set a species group that this character should be friendly with.
---@field ForceFriendlyWithGroup CS.Barotrauma.Identifier
---@field ForceOffensiveCombatBehavior boolean
---@field ForceRun boolean
---@field ForceSaveInOutpost boolean
---@field GibEmitters fun(): CS.Barotrauma.Particles.ParticleEmitter
--- Godmoded characters cannot receive any afflictions whatsoever
---@field GodMode boolean
---@field GrainColor CS.Microsoft.Xna.Framework.Color
---@field GrainStrength number
--- If true, characters on a friendly team are treated like members of this character's own team when determining whether they can access this character's inventory or drag them around or heal them, in addition to the defaultsame-team/pet rules, and without changing team membership.
---@field GrantsFriendlyAccess boolean
---@field Group CS.Barotrauma.Identifier
---@field HUDProgressBars table<any, CS.Barotrauma.HUDProgressBar>
--- Does the character currently have both a left hand and a right hand?
---@field HasBothHands boolean
--- Does the character normally have both a left and a right hand? They may currently be severed - if you want to check whether the character currently has functional hands, use HasBothHands.
---@field HasHandsOriginally boolean
--- Has the character lost both/all of the hands they originally had? Returns false if the character didn't have hands in the first place.
---@field HasLostAllHands boolean
--- Has the characters selected a primary or a secondary item?
---@field HasSelectedAnyItem boolean
---@field Health number
--- Can be used to modify the character's health via StatusEffects
---@field HealthMultiplier number
---@field HealthPercentage number
---@field HealthUpdateInterval number
--- Items the character has in their hand slots. Doesn't return nulls and only returns items held in both hands once.
---@field HeldItems fun(): CS.Barotrauma.Item
---@field HideFace boolean
---@field HullOxygenPercentage number
---@field HumanPrefab CS.Barotrauma.HumanPrefab
--- Health multiplier of the human prefab this character is an instance of (if any)
---@field HumanPrefabHealthMultiplier number
---@field IgnoreMeleeWeapons boolean
--- Alias for IsInPlayerSub, so the same property name works on both items and characters.
---@field InPlayerSubmarine boolean
--- Can be used by status effects to check whether the characters is in a high-pressure environment
---@field InPressure boolean
---@field InWater boolean
---@field Info CS.Barotrauma.CharacterInfo
---@field Inventory CS.Barotrauma.CharacterInventory
---@field InvisibleTimer number
--- Is the character actively controlled by an AI?
---@field IsAIControlled boolean
---@field IsAssistant boolean
--- Is the character actively controlled by a human AI?
---@field IsBot boolean
---@field IsCaptain boolean
---@field IsClimbing boolean
--- Is the character player or does it have an active ship command manager (an AI controlled sub)? Bots in the player team are not treated as commanders.
---@field IsCommanding boolean
--- Can this character be contained inside a controller?
---@field IsContainable boolean
--- Can be used to check whether a character is currently attacking a player.
---@field IsCurrentlyAttackingPlayer boolean
---@field IsDead boolean
---@field IsDisguisedAsHusk boolean
---@field IsDismissed boolean
---@field IsDraggable boolean
---@field IsEngineer boolean
---@field IsEscorted boolean
---@field IsFemale boolean
---@field IsFlipped boolean
--- Is the character currently using an item that should make them fly? Can be set by status effects to allow flying with e.g. propulsion components. Disables the parts of the character's normal movement animations that aim keep its torso at a fixed height from the floor.
---@field IsFlyingWithItem boolean
---@field IsFriendlyNPCTurnedHostile boolean
---@field IsHandcuffed boolean
--- Can be used by events to check whether a character is hostile (for whatever reason, e.g. low rep or the player attacking their sub)
---@field IsHostileToPlayerTeam boolean
---@field IsHuman boolean
---@field IsHumanoid boolean
---@field IsHusk boolean
---@field IsHuskInfected boolean
---@field IsImmuneToPressure boolean
--- Can be used to check whether the character is in an aggressive state (i.e. attacking something). Only works on EnemyAIs.
---@field IsInAggressiveState boolean
---@field IsInPlayerSub boolean
---@field IsInSameTeamSub boolean
--- Is the character currently dead, unconscious or paralyzed?
---@field IsIncapacitated boolean
---@field IsInstigator boolean
--- Is the character knocked down regardless whether the technical state is dead, unconcious, paralyzed, or stunned. With stunning, the parameter uses a one-second delay before the character is treated as knocked down. The purpose of this is to ignore minor stunning. If you don't want to to ignore any stun, use the Stun property.
---@field IsKnockedDown boolean
---@field IsKnockedDownOrRagdolled boolean
---@field IsLatched boolean
---@field IsLocalPlayer boolean
---@field IsLowInOxygen boolean
---@field IsMachine boolean
---@field IsMale boolean
---@field IsMechanic boolean
--- Checks if the job identifier contains "medicaldoctor", to also include variants like "dweller_medicaldoctor".
---@field IsMedic boolean
---@field IsMouseOnUI boolean
--- Is the character currently running or swimming fast?
---@field IsMovingFast boolean
--- Is the character currently running or swimming fast? Unlike IsMovingFast, this excludes speed multipliers: i.e. a player who's not holding shift would not be considered "moving fast" even if they have some buff that makes them move fast regardless of whether they're holding shift or not.
---@field IsMovingFastWithoutSpeedMultiplier boolean
---@field IsOnPlayerTeam boolean
---@field IsOriginallyOnPlayerTeam boolean
---@field IsPet boolean
---@field IsPlayer boolean
---@field IsPrisoner boolean
--- Is the character currently protected from the pressure by immunity/ability or a status effect (e.g. from a diving suit).
---@field IsProtectedFromPressure boolean
--- Is the character controlled by another human player (should always be false in single player)
---@field IsRemotePlayer boolean
--- Is the character controlled remotely (either by another player, or a server-side AIController)
---@field IsRemotelyControlled boolean
---@field IsSecurity boolean
--- Alias for InWater
---@field IsSwimming boolean
---@field IsTraitor boolean
--- Is the character dead or below 0 vitality and not able to stay conscious?
---@field IsUnconscious boolean
---@field IsVip boolean
--- Is the character currently visible on the camera. Refresh the value by calling DoVisibilityCheck.
---@field IsVisible boolean
---@field IsWatchman boolean
---@field IsWeak boolean
---@field ItemSelectedDurations table<CS.Barotrauma.ItemPrefab, number>
---@field JobIdentifier CS.Barotrauma.Identifier
---@field Keys CS.Barotrauma.Key[]
---@field LastAttacker CS.Barotrauma.Character
---@field LastAttackers fun(): CS.Barotrauma.Character.Attacker
---@field LastOrderedCharacter CS.Barotrauma.Character
---@field LockHands boolean
---@field LogName string
---@field LowPassMultiplier number
---@field Mass number
---@field MaxHealth number
---@field MaxPerceptionDistance number
---@field MaxVitality number
---@field MemLocalState CS.Barotrauma.CharacterStateInfo[]
---@field MemState CS.Barotrauma.CharacterStateInfo[]
--- Non-localized name of the character (for characters with info, their name, for monsters, their species). E.g. "Mudraptor_veteran", "John Smith".
---@field Name string
---@field NeedsAir boolean
---@field NeedsOxygen boolean
---@field NeedsWater boolean
---@field Noise number
--- Provided for backwards compatibility: use ObstructVisionAmount instead.
---@field ObstructVision boolean
---@field ObstructVisionAmount number
---@field OriginalTeamID CS.Barotrauma.CharacterTeamType
---@field OverrideMovement CS.Microsoft.Xna.Framework.Vector2 | nil
---@field Oxygen number
---@field OxygenAvailable number
---@field PickingItem CS.Barotrauma.Item
---@field PoisonVulnerability number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PressureProtection number
---@field PressureTimer number
--- Can be used to modify the speed at which Propulsion ItemComponents move the character via StatusEffects (e.g. heavy suit can slow down underwater scooters)
---@field PropulsionSpeedMultiplier number
---@field RadialDistortStrength number
---@field SecondLastOrderedCharacter CS.Barotrauma.Character
---@field SelectedBy CS.Barotrauma.Character
---@field SelectedCharacter CS.Barotrauma.Character
--- The primary selected item. It can be any device that character interacts with. This excludes items like ladders and chairs which are assigned to SelectedSecondaryItem.
---@field SelectedItem CS.Barotrauma.Item
--- The secondary selected item. It's an item other than a device (see SelectedItem), e.g. a ladder or a chair.
---@field SelectedSecondaryItem CS.Barotrauma.Item
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field ShouldShowCustomInteractText boolean
---@field ShowInteractionLabels boolean
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SmoothedCursorPosition CS.Microsoft.Xna.Framework.Vector2
---@field SpeciesName CS.Barotrauma.Identifier
---@field SpeechImpediment number
--- Can be used to modify the character's speed via StatusEffects
---@field SpeedMultiplier number
---@field private StopWatch CS.System.Diagnostics.Stopwatch
---@field Stun number
---@field TeamID CS.Barotrauma.CharacterTeamType
--- How "loud" the player is when they use text chat. When the user speaks in text chat this gets set to 1 and then slowly decreases back to 0 over 5 seconds.
---@field TextChatVolume number
---@field UniqueNameColor CS.Microsoft.Xna.Framework.Color | nil
---@field Unkillable boolean
--- Is the health interface available on this character? Can be used by status effects
---@field UseHealthWindow boolean
---@field UseHullOxygen boolean
---@field VariantOf CS.Barotrauma.Identifier
---@field ViewTarget CS.Barotrauma.Entity
---@field Visibility number
---@field Vitality number
---@field Wallet CS.Barotrauma.Wallet
--- Was the character in full health at the beginning of the frame?
---@field WasFullHealth boolean
---@field ActiveConversation CS.Barotrauma.ConversationAction
---@field AnimController CS.Barotrauma.AnimController
---@field AttachedProjectiles fun(): CS.Barotrauma.Items.Components.Projectile
---@field CampaignInteractionType CS.Barotrauma.CampaignMode.InteractionType
---@field CombatAction CS.Barotrauma.CombatAction
---@field CurrentHull CS.Barotrauma.Hull
---@field DisableHealthWindow boolean
---@field ExternalHighlight boolean
---@field FollowCursor boolean
--- A flag for the guards to remember that the character has used weapons or tools offensively, so that they know to confiscate those. Intentionally not set from stealing or fleeing.
---@field IsActingOffensively boolean
--- Do the outpost security officers treat the character as a criminal? Triggers when the character has either committed a major crime or resisted being arrested (or fled). Only affects the reactions of friendly NPCs in the outposts. The NPCs still don't react immediately to "criminals", but take this into account when the character next time does something wrong. The consequences are that the guards will not hold fire and will not give more warnings before attacking.
---@field IsCriminal boolean
---@field IsForceRagdolled boolean
--- Set true only, if the character is turned hostile from an escort mission (See EscortMission).
---@field IsHostileEscortee boolean
---@field IsRagdolled boolean
---@field KnockbackCooldownTimer number
---@field LastDamage CS.Barotrauma.AttackResult
---@field LastDamageSource CS.Barotrauma.Entity
---@field LastDamageTime number
---@field LastNetworkUpdateID integer
--- ID of the last inputs the server has processed
---@field LastProcessedID integer
---@field Latchers fun(): CS.Barotrauma.LatchOntoAI
---@field MarkedAsLooted fun(): CS.Barotrauma.Identifier
---@field MerchantIdentifier CS.Barotrauma.Identifier
---@field OnAttacked fun(attacker: CS.Barotrauma.Character, attackResult: CS.Barotrauma.AttackResult)
---@field OnDeath fun(character: CS.Barotrauma.Character, causeOfDeath: CS.Barotrauma.CauseOfDeath)
---@field Params CS.Barotrauma.CharacterParams
---@field Prefab CS.Barotrauma.CharacterPrefab
---@field PreviousHull CS.Barotrauma.Hull
---@field Properties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field RequireConsciousnessForCustomInteract boolean
---@field Seed string
--- Was this NPC spawned by the outpost generator, i.e. is it one of the "generic" outpost NPCs as opposed to something spawned by an event or a mission?
---@field SpawnedByOutpostGenerator boolean
---@field ToggleRun boolean
---@field TraitorCurrentObjective CS.Barotrauma.LocalizedString
---@field WasSpawnedByMission boolean
---@field private _foundItem CS.Barotrauma.Item
---@field private _selectedItem CS.Barotrauma.Item
---@field private _selectedItemPriority number
---@field private abilityFlags CS.Barotrauma.AbilityFlags
---@field private abilityResistances table<CS.Barotrauma.TalentResistanceIdentifier, number>
---@field private accessRemovedCharacterErrorShown boolean
---@field private activeObjectiveEntities CS.Barotrauma.Character.ObjectiveEntity[]
---@field protected activeTeamChanges table<string, CS.Barotrauma.ActiveTeamChange>
---@field private aiChatMessageQueue CS.Barotrauma.AIChatMessage[]
---@field private aiTargetChangeSpeed number
---@field private allowRunningWhileEncumberedLastSet number
---@field private attackCoolDown number
---@field private bloodEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private blurStrength number
---@field private characterTalents CS.Barotrauma.CharacterTalent[]
---@field private chromaticAberrationStrength number
---@field private currentAttackTarget CS.Barotrauma.Character.AttackTargetData
---@field private currentContexts fun(): CS.Barotrauma.AttackContext
---@field protected currentTeamChange CS.Barotrauma.ActiveTeamChange
---@field private cursorPosition CS.Microsoft.Xna.Framework.Vector2
---@field private damageEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private debugInteractablesAtCursor CS.Barotrauma.Item[]
---@field private debugInteractablesInRange CS.Barotrauma.Item[]
---@field private debugInteractablesNearCursor CS.System.ValueTuple<CS.Barotrauma.Item, number>[]
---@field private dequeuedInput CS.Barotrauma.Character.InputNetFlags
---@field private despawnTimer number
---@field private disableRunningLastSet number
---@field private disabledByEvent boolean
---@field private distortStrength number
---@field private enabled boolean
---@field private faction CS.Barotrauma.Identifier | nil
---@field private findFocusedTimer number
---@field protected focusedItem CS.Barotrauma.Item
---@field private forceOffensiveCombatBehavior boolean
---@field private gibEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private grainStrength number
---@field private greatestNegativeHealthMultiplier number
---@field private greatestNegativeSpeedMultiplier number
---@field private greatestPositiveHealthMultiplier number
---@field private greatestPositiveSpeedMultiplier number
---@field private guiMessages CS.Barotrauma.Character.GUIMessage[]
---@field private healthUpdateInterval number
---@field healthUpdateTimer number
---@field private hideFaceTimer number
---@field private hudInfoHeight number
---@field protected hudInfoTimer number
---@field protected hudInfoVisible boolean
---@field private hudProgressBars table<any, CS.Barotrauma.HUDProgressBar>
---@field private humanPrefab CS.Barotrauma.HumanPrefab
---@field private info CS.Barotrauma.CharacterInfo
---@field private initialized boolean
---@field private interactablesInRange CS.Barotrauma.Item[]
---@field private invisibleTimer number
---@field private isDead boolean
---@field isSynced boolean
---@field private itemSelectedDurations table<CS.Barotrauma.ItemPrefab, number>
---@field private itemSelectedTime number
---@field protected keys CS.Barotrauma.Key[]
---@field private lastAttackers CS.Barotrauma.Character.Attacker[]
--- The position the character was at when we previously set the transforms of the items in the character's inventory.
---@field private lastInventoryItemSetTransformPosition CS.Microsoft.Xna.Framework.Vector2
---@field protected lastRecvPositionUpdateTime number
---@field private lockHandsTimer number
---@field private lowPassMultiplier number
---@field private matchingSounds CS.Barotrauma.CharacterSound[]
---@field private maxAIRange number
---@field private memInput CS.Barotrauma.Character.NetInputMem[]
---@field private memLocalState CS.Barotrauma.CharacterStateInfo[]
---@field private memState CS.Barotrauma.CharacterStateInfo[]
---@field private obstructVisionAmount number
---@field private onCustomInteract fun(arg1: CS.Barotrauma.Character, arg2: CS.Barotrauma.Character)
---@field private originalTeamID CS.Barotrauma.CharacterTeamType | nil
---@field protected oxygenAvailable number
---@field private pressureEffectTimer number
---@field private pressureProtection number
---@field private pressureProtectionLastSet number
---@field private prevAiChatMessages table<CS.Barotrauma.Identifier, number>
---@field private prevDequeuedInput CS.Barotrauma.Character.InputNetFlags
---@field private previousInteractablesInRange CS.Barotrauma.Item[]
---@field private progressBarRemovals CS.System.Collections.Generic.KeyValuePair<any, CS.Barotrauma.HUDProgressBar>[]
---@field private propulsionSpeedMultiplier number
---@field private propulsionSpeedMultiplierLastSet number
---@field private radialDistortStrength number
---@field private ragdollingLockTimer number
---@field private sameRoomHulls fun(): CS.Barotrauma.Hull
---@field private selectedBy CS.Barotrauma.Character
---@field private selectedCharacter CS.Barotrauma.Character
---@field private severedJointIndices integer[]
---@field private severedLimbIndices integer[]
---@field private soundChannel CS.Barotrauma.Sounds.SoundChannel
---@field protected soundTimer number
---@field private sounds CS.Barotrauma.CharacterSound[]
---@field private speechImpediment number
---@field private speechImpedimentSet boolean
--- This dictionary is used for stats that are required very frequently. Not very performant, but easier to develop with for now. If necessary, the approach of using a dictionary could be replaced by an encapsulated class that contains the stats as attributes.
---@field private statValues table<CS.Barotrauma.StatTypes, number>
---@field private statusEffects table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field private sw CS.System.Diagnostics.Stopwatch
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private teamID CS.Barotrauma.CharacterTeamType
---@field private tempList fun(): CS.Barotrauma.Hull
---@field private textChatVolume number
---@field private textlessSpeechBubble CS.Barotrauma.SpeechBubble
---@field private visibilityCache table<CS.Barotrauma.ISpatialEntity, CS.Barotrauma.Character.CachedVisibility>
---@field private visibleHulls CS.Barotrauma.Hull[]
---@field private wallet CS.Barotrauma.Wallet
---@field private wasFiring boolean
--- A dictionary with temporary values, updated when the character equips/unequips wearables. Used to reduce unnecessary inventory checking.
---@field private wearableSkillModifiers table<CS.Barotrauma.Identifier, number>
--- A dictionary with temporary values, updated when the character equips/unequips wearables. Used to reduce unnecessary inventory checking.
---@field private wearableStatValues table<CS.Barotrauma.StatTypes, number>
---@field CharacterList CS.Barotrauma.Character[]
---@field DebugDrawInteract boolean
---@field private DefaultHudInfoHeight number
---@field DisableControls boolean
---@field KnockbackCooldown number
---@field MaxCharacterInteractionDistance number
---@field MaxDragDistance number
---@field MaxHighlightDistance number
---@field private OriginalChangeTeamIdentifier string
---@field private VisibilityCacheDuration number
---@field private controlled CS.Barotrauma.Character
--- Values lower than this seem to cause constantious flipping when the mouse is near the player and the player is running, because the root collider moves after flipping.
---@field private cursorFollowMargin number
---@field private maxLastAttackerCount integer
---@field private overrideStatTypes table<CS.Barotrauma.Identifier, CS.Barotrauma.StatTypes>
---@overload fun(prefab: CS.Barotrauma.CharacterPrefab, position: CS.Microsoft.Xna.Framework.Vector2, seed: string, characterInfo: CS.Barotrauma.CharacterInfo, id?: integer, isRemotePlayer?: boolean, ragdollParams: CS.Barotrauma.RagdollParams, spawnInitialItems?: boolean): CS.Barotrauma.Character
CS.Barotrauma.Character = {}

---@param abilityFlag CS.Barotrauma.AbilityFlags
function CS.Barotrauma.Character.AddAbilityFlag(abilityFlag) end

---@param entity CS.Barotrauma.Entity
---@param sprite CS.Barotrauma.Sprite
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Character.AddActiveObjectiveEntity(entity, sprite, color) end

function CS.Barotrauma.Character.AddAllToGUIUpdateList() end

---@param character CS.Barotrauma.Character
---@param damage number
function CS.Barotrauma.Character.AddAttacker(character, damage) end

---@private
---@param newOrder CS.Barotrauma.Order
function CS.Barotrauma.Character.AddCurrentOrder(newOrder) end

---@param attacker CS.Barotrauma.Character
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param attack CS.Barotrauma.Attack
---@param impulseDirection CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param playSound? boolean
---@return CS.Barotrauma.AttackResult
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, afflictions: (fun(): CS.Barotrauma.Affliction), stun: number, playSound: boolean, attackImpulse: (CS.Microsoft.Xna.Framework.Vector2 | nil), attacker: CS.Barotrauma.Character, damageMultiplier?: number): CS.Barotrauma.AttackResult
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, afflictions: (fun(): CS.Barotrauma.Affliction), stun: number, playSound: boolean, attackImpulse: CS.Microsoft.Xna.Framework.Vector2, attacker: CS.Barotrauma.Character, damageMultiplier?: number): CS.Barotrauma.AttackResult, CS.Barotrauma.Limb
function CS.Barotrauma.Character.AddDamage(attacker, worldPosition, attack, impulseDirection, deltaTime, playSound) end

---@param rawText string
---@param color CS.Microsoft.Xna.Framework.Color
---@param playSound boolean
---@param identifier CS.Barotrauma.Identifier
---@param value integer | nil
---@param lifetime? number
function CS.Barotrauma.Character.AddMessage(rawText, color, playSound, identifier, value, lifetime) end

function CS.Barotrauma.Character.AddToGUIUpdateList() end

--- Apply the specified attack to this character. If the targetLimb is not specified, the limb closest to worldPosition will receive the damage.
---@param attacker CS.Barotrauma.Character
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param attack CS.Barotrauma.Attack
---@param deltaTime number
---@param impulseDirection CS.Microsoft.Xna.Framework.Vector2
---@param playSound? boolean
---@param targetLimb CS.Barotrauma.Limb
---@param penetration? number
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Character.ApplyAttack(attacker, worldPosition, attack, deltaTime, impulseDirection, playSound, targetLimb, penetration) end

--- Changes the karma of source as if they had affected this character, without doing any actual damage or healing. If the change is negative (= a penalty), the character is treated as having been attacked by the source: AI characters react to it based on the "virtual" damage. Used for afflictions that become harmful (or beneficial) only after they've been applied (see FlatKarmaChangeThreshold).
---@param source CS.Barotrauma.Character
---@param karmaChange number
function CS.Barotrauma.Character.ApplyKarmaChangeFromSource(source, karmaChange) end

---@param targetMovement CS.Microsoft.Xna.Framework.Vector2
---@param currentSpeed number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Character.ApplyMovementLimits(targetMovement, currentSpeed) end

---@param actionType CS.Barotrauma.ActionType
---@param deltaTime number
---@param targetLimb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.ISerializableEntity
function CS.Barotrauma.Character.ApplyStatusEffects(actionType, deltaTime, targetLimb, useTarget) end

---@param speed number
---@return number
function CS.Barotrauma.Character.ApplyTemporarySpeedLimits(speed) end

function CS.Barotrauma.Character.BreakJoints() end

---@private
function CS.Barotrauma.Character.CalculateHealthMultiplier() end

---@private
---@param limb CS.Barotrauma.Limb
---@param sum number
---@param max? number
---@return number
function CS.Barotrauma.Character.CalculateMovementPenalty(limb, sum, max) end

function CS.Barotrauma.Character.CalculateSpeedMultiplier() end

---@param inventory CS.Barotrauma.Inventory
---@param accessLevel? CS.Barotrauma.CharacterInventory.AccessLevel
---@return boolean
function CS.Barotrauma.Character.CanAccessInventory(inventory, accessLevel) end

--- Can the character be dragged, as in forcibly pulled around by another character? Note that this is not the same as grabbing them to heal or inspect them for stolen items.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Character.CanBeDraggedBy(character) end

---@param character CS.Barotrauma.Character
---@param checkFriendlyTeam? boolean
---@return boolean
function CS.Barotrauma.Character.CanBeHealedBy(character, checkFriendlyTeam) end

---@param speaker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Character.CanHearCharacter(speaker) end

---@param item CS.Barotrauma.Item
---@param checkLinked? boolean
---@return boolean
---@overload fun(c: CS.Barotrauma.Character, maxDist?: number, checkVisibility?: boolean, skipDistanceCheck?: boolean): boolean
---@overload fun(item: CS.Barotrauma.Item, checkLinked: boolean, allowHiddenItems?: boolean): boolean, number
function CS.Barotrauma.Character.CanInteractWith(item, checkLinked) end

---@return boolean
function CS.Barotrauma.Character.CanRunWhileDragging() end

---@param target CS.Barotrauma.ISpatialEntity
---@param seeingEntity CS.Barotrauma.ISpatialEntity
---@param seeThroughWindows? boolean
---@param checkFacing? boolean
---@return boolean
function CS.Barotrauma.Character.CanSeeTarget(target, seeingEntity, seeThroughWindows, checkFacing) end

---@param identifier CS.Barotrauma.TalentResistanceIdentifier
---@param value number
function CS.Barotrauma.Character.ChangeAbilityResistance(identifier, value) end

---@param statType CS.Barotrauma.StatTypes
---@param value number
function CS.Barotrauma.Character.ChangeStat(statType, value) end

---@private
---@param newTeam CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.Character.ChangeTeam(newTeam) end

---@param abilityEffectType CS.Barotrauma.AbilityEffectType
---@overload fun(abilityEffectType: CS.Barotrauma.AbilityEffectType, abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Character.CheckTalents(abilityEffectType) end

---@param inputType CS.Barotrauma.InputType
function CS.Barotrauma.Character.ClearInput(inputType) end

function CS.Barotrauma.Character.ClearInputs() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Character.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Character.ClientEventWrite(msg, extraData) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Character.ClientReadPosition(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@return nil
---@return userdata
function CS.Barotrauma.Character.ClientWriteInput(msg) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.Control(deltaTime, cam) end

--- Control the Character according to player input
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
---@param moveCam? boolean
function CS.Barotrauma.Character.ControlLocalPlayer(deltaTime, cam, moveCam) end

--- Create a new character
---@param characterInfo CS.Barotrauma.CharacterInfo
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param seed string
---@param id? integer
---@param isRemotePlayer? boolean
---@param hasAi? boolean
---@param ragdoll CS.Barotrauma.RagdollParams
---@param spawnInitialItems? boolean
---@return CS.Barotrauma.Character
---@overload fun(prefab: CS.Barotrauma.CharacterPrefab, position: CS.Microsoft.Xna.Framework.Vector2, seed: string, characterInfo: CS.Barotrauma.CharacterInfo, id?: integer, isRemotePlayer?: boolean, hasAi?: boolean, createNetworkEvent?: boolean, ragdoll: CS.Barotrauma.RagdollParams, spawnInitialItems?: boolean): CS.Barotrauma.Character
---@overload fun(speciesName: string, position: CS.Microsoft.Xna.Framework.Vector2, seed: string, characterInfo: CS.Barotrauma.CharacterInfo, id?: integer, isRemotePlayer?: boolean, hasAi?: boolean, createNetworkEvent?: boolean, ragdoll: CS.Barotrauma.RagdollParams, throwErrorIfNotFound?: boolean, spawnInitialItems?: boolean): CS.Barotrauma.Character
---@overload fun(speciesName: CS.Barotrauma.Identifier, position: CS.Microsoft.Xna.Framework.Vector2, seed: string, characterInfo: CS.Barotrauma.CharacterInfo, id?: integer, isRemotePlayer?: boolean, hasAi?: boolean, createNetworkEvent?: boolean, ragdoll: CS.Barotrauma.RagdollParams, throwErrorIfNotFound?: boolean, spawnInitialItems?: boolean): CS.Barotrauma.Character
function CS.Barotrauma.Character.Create(characterInfo, position, seed, id, isRemotePlayer, hasAi, ragdoll, spawnInitialItems) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param hitLimb CS.Barotrauma.Limb
---@param afflictions fun(): CS.Barotrauma.Affliction
---@param stun number
---@param playSound boolean
---@param attackImpulse CS.Microsoft.Xna.Framework.Vector2
---@param attacker CS.Barotrauma.Character
---@param damageMultiplier? number
---@param allowStacking? boolean
---@param penetration? number
---@param shouldImplode? boolean
---@param ignoreDamageOverlay? boolean
---@param recalculateVitality? boolean
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Character.DamageLimb(worldPosition, hitLimb, afflictions, stun, playSound, attackImpulse, attacker, damageMultiplier, allowStacking, penetration, shouldImplode, ignoreDamageOverlay, recalculateVitality) end

function CS.Barotrauma.Character.DeselectCharacter() end

---@private
---@param createNetworkEvents? boolean
---@param force? boolean
function CS.Barotrauma.Character.Despawn(createNetworkEvents, force) end

---@param createNetworkEvents? boolean
---@param force? boolean
function CS.Barotrauma.Character.DespawnNow(createNetworkEvents, force) end

---@param identifier CS.Barotrauma.Identifier
---@overload fun(identifier: string)
function CS.Barotrauma.Character.DisableLine(identifier) end

---@private
function CS.Barotrauma.Character.DisposeProjSpecific() end

---@param deltaTime number
---@param mouseSimPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Character.DoInteractionUpdate(deltaTime, mouseSimPos) end

---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.DoVisibilityCheck(cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.Draw(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.DrawFront(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.DrawGUIMessages(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param drawHealth? boolean
function CS.Barotrauma.Character.DrawHUD(spriteBatch, cam, drawHealth) end

---@param input CS.Barotrauma.InputType
function CS.Barotrauma.Character.EmulateInput(input) end

---@param probability number | nil
function CS.Barotrauma.Character.EvaluatePlayDeadProbability(probability) end

---@private
---@param mouseSimPos CS.Microsoft.Xna.Framework.Vector2
---@param maxDist? number
---@return CS.Barotrauma.Character
function CS.Barotrauma.Character.FindCharacterAtPosition(mouseSimPos, maxDist) end

---@param itemCollection CS.Barotrauma.Item[]
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param aimAssistModifier? number
---@return CS.Barotrauma.Item
function CS.Barotrauma.Character.FindClosestItem(itemCollection, simPosition, aimAssistModifier) end

---@param itemIndex integer
---@param identifiers fun(): CS.Barotrauma.Identifier
---@param ignoreBroken? boolean
---@param ignoredItems fun(): CS.Barotrauma.Item
---@param ignoredContainerIdentifiers fun(): CS.Barotrauma.Identifier
---@param customPredicate fun(arg: CS.Barotrauma.Item): boolean
---@param customPriorityFunction fun(arg: CS.Barotrauma.Item): number
---@param maxItemDistance? number
---@param positionalReference CS.Barotrauma.ISpatialEntity
---@param itemsToSearch fun(): CS.Barotrauma.Item
---@param searchSubmarine CS.Barotrauma.Submarine
---@return boolean
---@return integer
---@return CS.Barotrauma.Item
function CS.Barotrauma.Character.FindItem(itemIndex, identifiers, ignoreBroken, ignoredItems, ignoredContainerIdentifiers, customPredicate, customPriorityFunction, maxItemDistance, positionalReference, itemsToSearch, searchSubmarine) end

---@param messageToSay CS.Barotrauma.LocalizedString
---@param sayInRadio boolean
---@param options? CS.Barotrauma.ForceSayOptions
---@param ignoreSpeechImpediments? boolean
---@param delay? number
---@param ignoredClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Character.ForceSay(messageToSay, sayInRadio, options, ignoreSpeechImpediments, delay, ignoredClient) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Character.ForgiveAttacker(character) end

---@param resistanceId CS.Barotrauma.Identifier
---@return number
---@overload fun(affliction: CS.Barotrauma.AfflictionPrefab): number
function CS.Barotrauma.Character.GetAbilityResistance(resistanceId) end

---@return fun(): CS.Barotrauma.AttackContext
function CS.Barotrauma.Character.GetAttackContexts() end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Character.GetBaseCharacterSpeciesName() end

---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.Order
---@overload fun(predicate: (fun(arg: CS.Barotrauma.Order): boolean)): CS.Barotrauma.Order
function CS.Barotrauma.Character.GetCurrentOrder(order) end

---@return CS.Barotrauma.Order
function CS.Barotrauma.Character.GetCurrentOrderWithTopPriority() end

---@param otherCharacter CS.Barotrauma.Character
---@return number
function CS.Barotrauma.Character.GetDamageDoneByAttacker(otherCharacter) end

--- How far the character is from the closest human player (including spectators)
---@protected
---@return number
function CS.Barotrauma.Character.GetDistanceSqrToClosestPlayer() end

---@param simPos CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.Character.GetDistanceToClosestLimb(simPos) end

--- How far the character is from the closest human player (including spectators)
---@protected
---@return number
function CS.Barotrauma.Character.GetDistanceToClosestPlayer() end

---@param tagOrIdentifier CS.Barotrauma.Identifier
---@param slotType CS.Barotrauma.InvSlotType | nil
---@return CS.Barotrauma.Item
function CS.Barotrauma.Character.GetEquippedItem(tagOrIdentifier, slotType) end

--- Returns all friendly crew members that are alive. Filters out pets and characters that don't have CharacterInfo.
---@param character CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.Character.GetFriendlyCrew(character) end

---@return number
function CS.Barotrauma.Character.GetLeftHandPenalty() end

---@param startSum? number
---@return number
function CS.Barotrauma.Character.GetLegPenalty(startSum) end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Character.GetNameColor() end

---@param target CS.Barotrauma.ISpatialEntity
---@param worldPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Character.GetRelativeSimPosition(target, worldPos) end

---@return number
function CS.Barotrauma.Character.GetRightHandPenalty() end

---@private
---@return CS.Barotrauma.Limb
function CS.Barotrauma.Character.GetSeeingLimb() end

--- Get the character's current skill level, taking into account any temporary boosts from wearables and afflictions
---@param skillIdentifier CS.Barotrauma.Identifier
---@return number
function CS.Barotrauma.Character.GetSkillLevel(skillIdentifier) end

---@private
---@param skillIdentifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.StatTypes
function CS.Barotrauma.Character.GetSkillStatType(skillIdentifier) end

---@param predicate fun(arg: CS.Barotrauma.CharacterSound): boolean
---@param random? boolean
---@return CS.Barotrauma.CharacterSound
function CS.Barotrauma.Character.GetSound(predicate, random) end

---@param statType CS.Barotrauma.StatTypes
---@param includeSaved? boolean
---@return number
function CS.Barotrauma.Character.GetStatValue(statType, includeSaved) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Character.GetTargetMovement() end

--- Speed reduction from the current limb specific damage. Min 0, max 1.
---@return number
function CS.Barotrauma.Character.GetTemporarySpeedReduction() end

--- Returns hulls that are visible to the character, including the current hull. Note that this is not an accurate visibility check, it only checks for open gaps between the adjacent and linked hulls. Can be heavy if used every frame.
---@return CS.Barotrauma.Hull[]
function CS.Barotrauma.Character.GetVisibleHulls() end

---@param spawnPoint CS.Barotrauma.WayPoint
---@param createNetworkEvent? boolean
function CS.Barotrauma.Character.GiveIdCardTags(spawnPoint, createNetworkEvent) end

---@param isPvPMode boolean
---@param spawnPoint CS.Barotrauma.WayPoint
---@param randSync? CS.Barotrauma.Rand.RandSync
---@param createNetworkEvent? boolean
function CS.Barotrauma.Character.GiveJobItems(isPvPMode, spawnPoint, randSync, createNetworkEvent) end

--- Shows visual notification of money gained by the specific player. Useful for mid-mission monetary gains.
---@param amount integer
function CS.Barotrauma.Character.GiveMoney(amount) end

---@param talentIdentifier CS.Barotrauma.Identifier
---@param addingFirstTime? boolean
---@return boolean
---@overload fun(talentIdentifier: integer, addingFirstTime?: boolean): boolean
---@overload fun(talentPrefab: CS.Barotrauma.TalentPrefab, addingFirstTime?: boolean): boolean
function CS.Barotrauma.Character.GiveTalent(talentIdentifier, addingFirstTime) end

---@param abilityFlag CS.Barotrauma.AbilityFlags
---@return boolean
function CS.Barotrauma.Character.HasAbilityFlag(abilityFlag) end

---@param item CS.Barotrauma.Item
---@param slotType CS.Barotrauma.InvSlotType | nil
---@param predicate fun(arg: CS.Barotrauma.InvSlotType): boolean
---@return boolean
---@overload fun(tagOrIdentifier: CS.Barotrauma.Identifier, allowBroken?: boolean, slotType: (CS.Barotrauma.InvSlotType | nil)): boolean
function CS.Barotrauma.Character.HasEquippedItem(item, slotType, predicate) end

---@return boolean
---@return CS.System.ValueTuple<CS.Barotrauma.Item, CS.Barotrauma.Item>
function CS.Barotrauma.Character.HasHandsFull() end

---@param item CS.Barotrauma.Item
---@param requireEquipped? boolean
---@param slotType CS.Barotrauma.InvSlotType | nil
---@return boolean
function CS.Barotrauma.Character.HasItem(item, requireEquipped, slotType) end

---@param identifier string
---@return boolean
---@overload fun(identifier: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.Character.HasJob(identifier) end

---@param recipeIdentifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Character.HasRecipeForItem(recipeIdentifier) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Character.HasSelectedAnotherSecondaryItem(item) end

---@param prefab CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.Character.HasStoreAccessForItem(prefab) end

---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Character.HasTalent(identifier) end

---@return boolean
function CS.Barotrauma.Character.HasTalents() end

---@param identifier string
---@return boolean
function CS.Barotrauma.Character.HasTeamChange(identifier) end

---@return boolean
function CS.Barotrauma.Character.HasUnlockedAllTalents() end

---@private
---@param isNetworkMessage? boolean
function CS.Barotrauma.Character.Implode(isNetworkMessage) end

---@private
function CS.Barotrauma.Character.ImplodeFX() end

---@private
---@param mainElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.Character.InitProjSpecific(mainElement) end

--- Can this character interact with items on the given sub for purposes such as cleanup, refueling, and finding items to use?
---@param sub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Character.IsAllowedToInteractWithItemsOnSub(sub) end

--- Is the item either the primary or the secondary selected item?
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Character.IsAnySelectedItem(item) end

---@return boolean
function CS.Barotrauma.Character.IsAttachedToController() end

---@return boolean
function CS.Barotrauma.Character.IsDualWieldingRangedWeapons() end

--- A simple check if the character Dir is towards the target or not. Uses the world coordinates.
---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Character.IsFacing(targetWorldPos) end

---@param other CS.Barotrauma.Character
---@return boolean
---@overload fun(me: CS.Barotrauma.Character, other: CS.Barotrauma.Character): boolean
function CS.Barotrauma.Character.IsFriendly(other) end

---@param sub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Character.IsHomeSubmarine(sub) end

--- Check if the character is in the same room Room and hull differ in that a room can consist of multiple linked hulls
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Character.IsInSameRoomAs(character) end

---@param character CS.Barotrauma.Character
---@param accessLevel? CS.Barotrauma.CharacterInventory.AccessLevel
---@return boolean
function CS.Barotrauma.Character.IsInventoryAccessibleTo(character, accessLevel) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Character.IsItemTakenBySomeoneElse(item) end

---@param inputType CS.Barotrauma.InputType
---@return boolean
function CS.Barotrauma.Character.IsKeyDown(inputType) end

---@param inputType CS.Barotrauma.InputType
---@return boolean
function CS.Barotrauma.Character.IsKeyHit(inputType) end

---@param other CS.Barotrauma.Character
---@return boolean
---@overload fun(otherTeam: CS.Barotrauma.CharacterTeamType): boolean
---@overload fun(myTeam: CS.Barotrauma.CharacterTeamType, otherTeam: CS.Barotrauma.CharacterTeamType): boolean
---@overload fun(me: CS.Barotrauma.Character, other: CS.Barotrauma.Character): boolean
function CS.Barotrauma.Character.IsOnFriendlyTeam(other) end

--- Has this character opted in to being treated like a member of the team by the given character, despite not being on the same team? Only applies to characters on a friendly team, never to e.g. hostile characters.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Character.IsOptedInForFriendlyAccess(character) end

---@param other CS.Barotrauma.Character
---@return boolean
---@overload fun(me: CS.Barotrauma.Character, other: CS.Barotrauma.Character): boolean
function CS.Barotrauma.Character.IsSameSpeciesOrGroup(other) end

---@param talentIdentifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Character.IsTalentLocked(talentIdentifier) end

---@param other CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.Character.IsTryingToAttack(other) end

---@param causeOfDeath CS.Barotrauma.CauseOfDeathType
---@param causeOfDeathAffliction CS.Barotrauma.Affliction
---@param isNetworkMessage? boolean
---@param log? boolean
function CS.Barotrauma.Character.Kill(causeOfDeath, causeOfDeathAffliction, isNetworkMessage, log) end

---@private
---@param causeOfDeath CS.Barotrauma.CauseOfDeathType
---@param causeOfDeathAffliction CS.Barotrauma.Affliction
---@param log boolean
function CS.Barotrauma.Character.KillProjSpecific(causeOfDeath, causeOfDeathAffliction, log) end

--- Loads a character from a XElement.
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Character
---@return CS.Microsoft.Xna.Framework.Vector2
---@return string
---@return integer
function CS.Barotrauma.Character.LoadFromElement(element) end

function CS.Barotrauma.Character.LoadHeadAttachments() end

function CS.Barotrauma.Character.LoadTalents() end

---@param speciesNameOrGroup CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Character.MatchesSpeciesNameOrGroup(speciesNameOrGroup) end

---@private
---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
---@param stun number
function CS.Barotrauma.Character.OnAttackedProjSpecific(attacker, attackResult, stun) end

---@private
---@param prevAmount integer
---@param newAmount integer
function CS.Barotrauma.Character.OnMoneyChanged(prevAmount, newAmount) end

---@private
---@param talentPrefab CS.Barotrauma.TalentPrefab
function CS.Barotrauma.Character.OnTalentGiven(talentPrefab) end

function CS.Barotrauma.Character.OnWearablesChanged() end

---@param soundType CS.Barotrauma.CharacterSound.SoundType
---@param soundIntervalFactor? number
---@param maxInterval? number
function CS.Barotrauma.Character.PlaySound(soundType, soundIntervalFactor, maxInterval) end

--- Same as AbilityObject), but without side effects, so it's safe to use for things like showing the effect of the talents in the UI. Only the abilities that just modify the ability object are applied.
---@param abilityEffectType CS.Barotrauma.AbilityEffectType
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Character.PreviewTalentEffects(abilityEffectType, abilityObject) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@return CS.Barotrauma.Character
function CS.Barotrauma.Character.ReadSpawnData(inc) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Character.ReadStatus(msg) end

---@param target CS.Barotrauma.Character
function CS.Barotrauma.Character.RecordKill(target) end

function CS.Barotrauma.Character.ReleaseSecondaryItem() end

---@param headId integer | nil
---@param hairIndex? integer
---@param beardIndex? integer
---@param moustacheIndex? integer
---@param faceAttachmentIndex? integer
function CS.Barotrauma.Character.ReloadHead(headId, hairIndex, beardIndex, moustacheIndex, faceAttachmentIndex) end

function CS.Barotrauma.Character.Remove() end

---@param abilityFlag CS.Barotrauma.AbilityFlags
function CS.Barotrauma.Character.RemoveAbilityFlag(abilityFlag) end

---@param identifier CS.Barotrauma.TalentResistanceIdentifier
function CS.Barotrauma.Character.RemoveAbilityResistance(identifier) end

---@param entity CS.Barotrauma.Entity
function CS.Barotrauma.Character.RemoveActiveObjectiveEntity(entity) end

---@param prefab CS.Barotrauma.CharacterPrefab
function CS.Barotrauma.Character.RemoveByPrefab(prefab) end

---@private
---@param order CS.Barotrauma.Order
function CS.Barotrauma.Character.RemoveDuplicateOrders(order) end

function CS.Barotrauma.Character.ResetNetState() end

function CS.Barotrauma.Character.ResetSpeedMultiplier() end

--- Removes the talents the character has unlocked in their talent tree.
---@param talentPointReduction integer
function CS.Barotrauma.Character.ResetTalents(talentPointReduction) end

---@param removeAfflictions? boolean
---@param createNetworkEvent? boolean
function CS.Barotrauma.Character.Revive(removeAfflictions, createNetworkEvent) end

---@param removeStolenItemsOnOutpost? boolean
---@overload fun(inventory: CS.Barotrauma.Inventory, parentElement: CS.System.Xml.Linq.XElement, dropItemsStolenFromOutpost?: boolean)
function CS.Barotrauma.Character.SaveInventory(removeStolenItemsOnOutpost) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Character.SaveToElement(element) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Character.SelectCharacter(character) end

---@param message CS.Barotrauma.AIChatMessage
---@param canUseRadio boolean
---@param radio CS.Barotrauma.Items.Components.WifiComponent
function CS.Barotrauma.Character.SendSinglePlayerMessage(message, canUseRadio, radio) end

---@param damageAmount number
---@param bleedingDamageAmount number
---@param burnDamageAmount number
function CS.Barotrauma.Character.SetAllDamage(damageAmount, bleedingDamageAmount, burnDamageAmount) end

---@param attackLimb CS.Barotrauma.Limb
---@param damageTarget CS.Barotrauma.IDamageable
---@param attackPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Character.SetAttackTarget(attackLimb, damageTarget, attackPos) end

---@param onCustomInteract fun(arg1: CS.Barotrauma.Character, arg2: CS.Barotrauma.Character)
---@param hudText CS.Barotrauma.LocalizedString
function CS.Barotrauma.Character.SetCustomInteract(onCustomInteract, hudText) end

---@param inputType CS.Barotrauma.InputType
---@param hit boolean
---@param held boolean
function CS.Barotrauma.Character.SetInput(inputType, hit, held) end

---@param amount integer
function CS.Barotrauma.Character.SetMoney(amount) end

---@param order CS.Barotrauma.Order
---@param isNewOrder boolean
---@param speak? boolean
---@param force? boolean
function CS.Barotrauma.Character.SetOrder(order, isNewOrder, speak, force) end

---@private
---@param order CS.Barotrauma.Order
function CS.Barotrauma.Character.SetOrderProjSpecific(order) end

--- Saves the character's original team (which affects e.g. whether the character considers the sub/outpost they're in to be their own or a "foreign" one), and adds a new team change to be processed on the next update.
---@param newTeam CS.Barotrauma.CharacterTeamType
---@param processImmediately? boolean
function CS.Barotrauma.Character.SetOriginalTeamAndChangeTeam(newTeam, processImmediately) end

---@param newStun number
---@param allowStunDecrease? boolean
---@param isNetworkMessage? boolean
function CS.Barotrauma.Character.SetStun(newStun, allowStunDecrease, isNetworkMessage) end

---@return boolean
function CS.Barotrauma.Character.ShouldAvoidStayingAttachedToController() end

---@return boolean
function CS.Barotrauma.Character.ShouldLockHud() end

---@param color CS.Microsoft.Xna.Framework.Color
---@param text string
function CS.Barotrauma.Character.ShowSpeechBubble(color, text) end

---@param duration number
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Character.ShowTextlessSpeechBubble(duration, color) end

---@param inventory CS.Barotrauma.Inventory
---@param itemData CS.Barotrauma.ContentXElement
---@param createNetworkEvent? boolean
function CS.Barotrauma.Character.SpawnInventoryItems(inventory, itemData, createNetworkEvent) end

---@private
---@param inventory CS.Barotrauma.Inventory
---@param element CS.Barotrauma.ContentXElement
---@param extraDuffelBags CS.Barotrauma.Item[]
---@param createNetworkEvent? boolean
function CS.Barotrauma.Character.SpawnInventoryItemsRecursive(inventory, element, extraDuffelBags, createNetworkEvent) end

---@param message string
---@param messageType CS.Barotrauma.Networking.ChatMessageType | nil
---@param delay? number
---@param identifier CS.Barotrauma.Identifier
---@param minDurationBetweenSimilar? number
function CS.Barotrauma.Character.Speak(message, messageType, delay, identifier, minDurationBetweenSimilar) end

---@param val number
function CS.Barotrauma.Character.StackHealthMultiplier(val) end

---@param val number
function CS.Barotrauma.Character.StackSpeedMultiplier(val) end

function CS.Barotrauma.Character.StopClimbing() end

---@param worldPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Character.TeleportTo(worldPos) end

---@private
function CS.Barotrauma.Character.ThrowIfAccessingWalletsInSingleplayer() end

---@return string
function CS.Barotrauma.Character.ToString() end

---@param identifier string
---@param newTeamChange CS.Barotrauma.ActiveTeamChange
---@return boolean
function CS.Barotrauma.Character.TryAddNewTeamChange(identifier, newTeamChange) end

---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.Character.TryAdjustAttackerSkill(attacker, attackResult) end

---@param healer CS.Barotrauma.Character
---@param healthChange? number
---@param affliction CS.Barotrauma.Affliction
function CS.Barotrauma.Character.TryAdjustHealerSkill(healer, healthChange, affliction) end

---@param item CS.Barotrauma.Item
---@param allowedSlots fun(): CS.Barotrauma.InvSlotType
---@return boolean
function CS.Barotrauma.Character.TryPutItem(item, allowedSlots) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Character.TryPutItemInAnySlot(item) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Character.TryPutItemInBag(item) end

---@param identifier string
---@return boolean
function CS.Barotrauma.Character.TryRemoveTeamChange(identifier) end

--- Attempts to find a controller using it's PermanentSaveId and puts the character into the controller if found.
---@param submarine CS.Barotrauma.Submarine
---@param controllerId integer
function CS.Barotrauma.Character.TrySelectControllerBySaveId(submarine, controllerId) end

---@param targetLimb CS.Barotrauma.Limb
---@param severLimbsProbability number
---@param damage number
---@param allowBeheading boolean
---@param causedByDamage? boolean
---@param attacker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Character.TrySeverLimbJoints(targetLimb, severLimbsProbability, damage, allowBeheading, causedByDamage, attacker) end

---@param huskInfection CS.Barotrauma.AfflictionPrefabHusk
---@param playDead boolean | nil
function CS.Barotrauma.Character.TurnIntoHusk(huskInfection, playDead) end

--- Attempts to unequip an item. First tries to put the item in any slot. If that fails, tries to put in the bag slot. If that too fails, drops the item.
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Character.Unequip(item) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.Update(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Character.UpdateAIChatMessages(deltaTime) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.UpdateAll(deltaTime, cam) end

--- Single) on all enabled, non-frozen characters.
---@param deltaTime number
function CS.Barotrauma.Character.UpdateAnimAll(deltaTime) end

--- UpdateAnimationsAfterPhysicsStep(float) on all enabled, non-frozen characters.
function CS.Barotrauma.Character.UpdateAnimAllAfterPhysicsStep() end

---@private
---@param deltaTime number
function CS.Barotrauma.Character.UpdateAttackers(deltaTime) end

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.UpdateControlled(deltaTime, cam) end

---@private
---@param deltaTime number
---@param createNetworkEvents? boolean
function CS.Barotrauma.Character.UpdateDespawn(deltaTime, createNetworkEvents) end

--- Creates a progress bar that's "linked" to the specified object (or updates an existing one if there's one already linked to the object) The progress bar will automatically fade out after 1 sec if the method hasn't been called during that time
---@param linkedObject any
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param progress number
---@param emptyColor CS.Microsoft.Xna.Framework.Color
---@param fullColor CS.Microsoft.Xna.Framework.Color
---@param textTag? string
---@return CS.Barotrauma.HUDProgressBar
function CS.Barotrauma.Character.UpdateHUDProgressBar(linkedObject, worldPosition, progress, emptyColor, fullColor, textTag) end

---@private
function CS.Barotrauma.Character.UpdateInteractablesInRange() end

---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.UpdateLocalCursor(cam) end

---@private
function CS.Barotrauma.Character.UpdateNetInput() end

---@private
---@param deltaTime number
function CS.Barotrauma.Character.UpdateOxygen(deltaTime) end

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Character.UpdateProjSpecific(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Character.UpdateSightRange(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.Character.UpdateSoundRange(deltaTime) end

function CS.Barotrauma.Character.UpdateTeam() end

---@class CS.Barotrauma.Character.AddToCrewEventData
---@field EventType CS.Barotrauma.Character.EventType
---@field ItemTeamChange CS.Barotrauma.Character.ItemTeamChange
---@overload fun(teamType: CS.Barotrauma.CharacterTeamType, inventoryItems: (fun(): CS.Barotrauma.Item)): CS.Barotrauma.Character.AddToCrewEventData
CS.Barotrauma.Character.AddToCrewEventData = {}

---@class CS.Barotrauma.Character.AssignCampaignInteractionEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.AssignCampaignInteractionEventData
CS.Barotrauma.Character.AssignCampaignInteractionEventData = {}

---@class CS.Barotrauma.Character.AttackTargetData
---@field AttackLimb CS.Barotrauma.Limb
---@field AttackPos CS.Microsoft.Xna.Framework.Vector2
---@field DamageTarget CS.Barotrauma.IDamageable
---@overload fun(): CS.Barotrauma.Character.AttackTargetData
CS.Barotrauma.Character.AttackTargetData = {}

---@class CS.Barotrauma.Character.Attacker
---@field Character CS.Barotrauma.Character
---@field Damage number
---@overload fun(): CS.Barotrauma.Character.Attacker
CS.Barotrauma.Character.Attacker = {}

---@class CS.Barotrauma.Character.CachedVisibility
---@field LastVisibilityCheckTime number
---@field SeeingEntity CS.Barotrauma.ISpatialEntity
---@field WasVisible boolean
---@overload fun(LastVisibilityCheckTime: number, WasVisible: boolean, SeeingEntity: CS.Barotrauma.ISpatialEntity): CS.Barotrauma.Character.CachedVisibility
CS.Barotrauma.Character.CachedVisibility = {}

---@class CS.Barotrauma.Character.CharacterStatusEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.CharacterStatusEventData
CS.Barotrauma.Character.CharacterStatusEventData = {}

---@class CS.Barotrauma.Character.ConfirmRefundEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.ConfirmRefundEventData
CS.Barotrauma.Character.ConfirmRefundEventData = {}

---@class CS.Barotrauma.Character.ControlEventData
---@field EventType CS.Barotrauma.Character.EventType
---@field Owner CS.Barotrauma.Networking.Client
---@field PreviousCharacter CS.Barotrauma.Character
---@overload fun(owner: CS.Barotrauma.Networking.Client, previousCharacter: CS.Barotrauma.Character): CS.Barotrauma.Character.ControlEventData
CS.Barotrauma.Character.ControlEventData = {}

---@enum CS.Barotrauma.Character.EventType
CS.Barotrauma.Character.EventType = {
    InventoryState = 0,
    MinValue = 0,
    Control = 1,
    Status = 2,
    Treatment = 3,
    SetAttackTarget = 4,
    ExecuteAttack = 5,
    AssignCampaignInteraction = 6,
    ObjectiveManagerState = 7,
    TeamChange = 8,
    AddToCrew = 9,
    UpdateExperience = 10,
    UpdateTalents = 11,
    UpdateSkills = 12,
    UpdateMoney = 13,
    UpdatePermanentStats = 14,
    RemoveFromCrew = 15,
    LatchOntoTarget = 16,
    UpdateTalentRefundPoints = 17,
    ConfirmTalentRefund = 18,
    MaxValue = 18,
}

---@class CS.Barotrauma.Character.ExecuteAttackEventData
---@field AttackLimb CS.Barotrauma.Limb
---@field EventType CS.Barotrauma.Character.EventType
---@field TargetEntity CS.Barotrauma.IDamageable
---@field TargetLimb CS.Barotrauma.Limb
---@field TargetSimPos CS.Microsoft.Xna.Framework.Vector2
---@overload fun(attackLimb: CS.Barotrauma.Limb, targetEntity: CS.Barotrauma.IDamageable, targetLimb: CS.Barotrauma.Limb, targetSimPos: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Character.ExecuteAttackEventData
CS.Barotrauma.Character.ExecuteAttackEventData = {}

---@class CS.Barotrauma.Character.GUIMessage
---@field Value integer
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Identifier CS.Barotrauma.Identifier
---@field Lifetime number
---@field PlaySound boolean
---@field RawText string
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Text string
---@field Timer number
---@field private _value integer
---@overload fun(rawText: string, color: CS.Microsoft.Xna.Framework.Color, delay: number, identifier: CS.Barotrauma.Identifier, value: (integer | nil), lifeTime?: number): CS.Barotrauma.Character.GUIMessage
CS.Barotrauma.Character.GUIMessage = {}

---@class CS.Barotrauma.Character.IAttackEventData: CS.Barotrauma.Character.IEventData
---@field AttackLimb CS.Barotrauma.Limb
---@field TargetEntity CS.Barotrauma.IDamageable
---@field TargetLimb CS.Barotrauma.Limb
---@field TargetSimPos CS.Microsoft.Xna.Framework.Vector2
CS.Barotrauma.Character.IAttackEventData = {}

---@class CS.Barotrauma.Character.IEventData: CS.Barotrauma.Networking.NetEntityEvent.IData
---@field EventType CS.Barotrauma.Character.EventType
CS.Barotrauma.Character.IEventData = {}

---@enum CS.Barotrauma.Character.InputNetFlags
CS.Barotrauma.Character.InputNetFlags = {
    None = 0,
    Left = 1,
    Right = 2,
    Up = 4,
    Down = 8,
    FacingLeft = 16,
    Run = 32,
    Crouch = 64,
    Select = 128,
    Use = 256,
    Aim = 512,
    Attack = 1024,
    Ragdoll = 2048,
    Health = 4096,
    Grab = 8192,
    Deselect = 16384,
    Shoot = 32768,
    MaxVal = 65535,
}

---@class CS.Barotrauma.Character.InventoryStateEventData
---@field EventType CS.Barotrauma.Character.EventType
---@field SlotRange CS.System.Range
---@overload fun(slotRange: CS.System.Range): CS.Barotrauma.Character.InventoryStateEventData
CS.Barotrauma.Character.InventoryStateEventData = {}

---@class CS.Barotrauma.Character.ItemTeamChange
---@field ItemIds integer[]
---@field TeamId CS.Barotrauma.CharacterTeamType
---@overload fun(TeamId: CS.Barotrauma.CharacterTeamType, ItemIds: integer[]): CS.Barotrauma.Character.ItemTeamChange
CS.Barotrauma.Character.ItemTeamChange = {}

---@class CS.Barotrauma.Character.LatchedOntoTargetEventData
---@field EventType CS.Barotrauma.Character.EventType
---@field AttachPos CS.Microsoft.Xna.Framework.Vector2
---@field AttachSurfaceNormal CS.Microsoft.Xna.Framework.Vector2
---@field CharacterSimPos CS.Microsoft.Xna.Framework.Vector2
---@field IsLatched boolean
---@field TargetCharacterID integer
---@field TargetLevelWallIndex integer
---@field TargetStructureID integer
---@overload fun(): CS.Barotrauma.Character.LatchedOntoTargetEventData
---@overload fun(character: CS.Barotrauma.Character, attachSurfaceNormal: CS.Microsoft.Xna.Framework.Vector2, attachPos: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Character.LatchedOntoTargetEventData
---@overload fun(character: CS.Barotrauma.Character, targetCharacter: CS.Barotrauma.Character, attachSurfaceNormal: CS.Microsoft.Xna.Framework.Vector2, attachPos: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Character.LatchedOntoTargetEventData
---@overload fun(character: CS.Barotrauma.Character, targetStructure: CS.Barotrauma.Structure, attachSurfaceNormal: CS.Microsoft.Xna.Framework.Vector2, attachPos: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Character.LatchedOntoTargetEventData
---@overload fun(character: CS.Barotrauma.Character, levelWall: CS.Voronoi2.VoronoiCell, attachSurfaceNormal: CS.Microsoft.Xna.Framework.Vector2, attachPos: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Character.LatchedOntoTargetEventData
CS.Barotrauma.Character.LatchedOntoTargetEventData = {}

---@class CS.Barotrauma.Character.NetInputMem
---@field intAim integer
---@field interact integer
---@field networkUpdateID integer
---@field states CS.Barotrauma.Character.InputNetFlags
---@overload fun(): CS.Barotrauma.Character.NetInputMem
CS.Barotrauma.Character.NetInputMem = {}

---@class CS.Barotrauma.Character.ObjectiveEntity
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Entity CS.Barotrauma.Entity
---@field Sprite CS.Barotrauma.Sprite
---@overload fun(entity: CS.Barotrauma.Entity, sprite: CS.Barotrauma.Sprite, color: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.Character.ObjectiveEntity
CS.Barotrauma.Character.ObjectiveEntity = {}

---@class CS.Barotrauma.Character.ObjectiveManagerStateEventData
---@field EventType CS.Barotrauma.Character.EventType
---@field ObjectiveType CS.Barotrauma.AIObjectiveManager.ObjectiveType
---@overload fun(objectiveType: CS.Barotrauma.AIObjectiveManager.ObjectiveType): CS.Barotrauma.Character.ObjectiveManagerStateEventData
CS.Barotrauma.Character.ObjectiveManagerStateEventData = {}

---@alias CS.Barotrauma.Character.OnAttackedHandler fun(attacker: CS.Barotrauma.Character, attackResult: CS.Barotrauma.AttackResult)

---@alias CS.Barotrauma.Character.OnDeathHandler fun(character: CS.Barotrauma.Character, causeOfDeath: CS.Barotrauma.CauseOfDeath)

---@class CS.Barotrauma.Character.RemoveFromCrewEventData
---@field EventType CS.Barotrauma.Character.EventType
---@field ItemTeamChange CS.Barotrauma.Character.ItemTeamChange
---@overload fun(teamType: CS.Barotrauma.CharacterTeamType, inventoryItems: (fun(): CS.Barotrauma.Item)): CS.Barotrauma.Character.RemoveFromCrewEventData
CS.Barotrauma.Character.RemoveFromCrewEventData = {}

---@class CS.Barotrauma.Character.SetAttackTargetEventData
---@field AttackLimb CS.Barotrauma.Limb
---@field EventType CS.Barotrauma.Character.EventType
---@field TargetEntity CS.Barotrauma.IDamageable
---@field TargetLimb CS.Barotrauma.Limb
---@field TargetSimPos CS.Microsoft.Xna.Framework.Vector2
---@overload fun(attackLimb: CS.Barotrauma.Limb, targetEntity: CS.Barotrauma.IDamageable, targetLimb: CS.Barotrauma.Limb, targetSimPos: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Character.SetAttackTargetEventData
CS.Barotrauma.Character.SetAttackTargetEventData = {}

---@class CS.Barotrauma.Character.TeamChangeEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.TeamChangeEventData
CS.Barotrauma.Character.TeamChangeEventData = {}

---@class CS.Barotrauma.Character.TreatmentEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.TreatmentEventData
CS.Barotrauma.Character.TreatmentEventData = {}

---@class CS.Barotrauma.Character.UpdateExperienceEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.UpdateExperienceEventData
CS.Barotrauma.Character.UpdateExperienceEventData = {}

---@class CS.Barotrauma.Character.UpdateMoneyEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.UpdateMoneyEventData
CS.Barotrauma.Character.UpdateMoneyEventData = {}

---@class CS.Barotrauma.Character.UpdatePermanentStatsEventData
---@field EventType CS.Barotrauma.Character.EventType
---@field StatType CS.Barotrauma.StatTypes
---@overload fun(statType: CS.Barotrauma.StatTypes): CS.Barotrauma.Character.UpdatePermanentStatsEventData
CS.Barotrauma.Character.UpdatePermanentStatsEventData = {}

---@class CS.Barotrauma.Character.UpdateRefundPointsEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.UpdateRefundPointsEventData
CS.Barotrauma.Character.UpdateRefundPointsEventData = {}

---@class CS.Barotrauma.Character.UpdateSkillsEventData
---@field EventType CS.Barotrauma.Character.EventType
---@field ForceNotification boolean
---@field SkillIdentifier CS.Barotrauma.Identifier
---@overload fun(skillIdentifier: CS.Barotrauma.Identifier, forceNotification: boolean): CS.Barotrauma.Character.UpdateSkillsEventData
CS.Barotrauma.Character.UpdateSkillsEventData = {}

---@class CS.Barotrauma.Character.UpdateTalentsEventData
---@field EventType CS.Barotrauma.Character.EventType
---@overload fun(): CS.Barotrauma.Character.UpdateTalentsEventData
CS.Barotrauma.Character.UpdateTalentsEventData = {}

---@class CS.Barotrauma.CharacterCampaignData
---@field OrderData CS.System.Xml.Linq.XElement
---@field AccountId CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
---@field CharacterInfo CS.Barotrauma.CharacterInfo
---@field ClientAddress CS.Barotrauma.Networking.Address
---@field Name string
---@field WalletData CS.System.Xml.Linq.XElement
---@field private healthData CS.System.Xml.Linq.XElement
---@field private itemData CS.System.Xml.Linq.XElement
---@overload fun(): CS.Barotrauma.CharacterCampaignData
CS.Barotrauma.CharacterCampaignData = {}

---@class CS.Barotrauma.CharacterFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.CharacterFile
CS.Barotrauma.CharacterFile = {}

---@private
function CS.Barotrauma.CharacterFile.ClearCaches() end

function CS.Barotrauma.CharacterFile.LoadFile() end

---@param addPreloadedSprite fun(obj: CS.Barotrauma.Sprite)
function CS.Barotrauma.CharacterFile.Preload(addPreloadedSprite) end

function CS.Barotrauma.CharacterFile.Sort() end

function CS.Barotrauma.CharacterFile.UnloadFile() end

---@class CS.Barotrauma.CharacterHUD
---@field HUDFrame CS.Barotrauma.GUIFrame
--- Temporarily hides the HUD. Must be called continuously to keep the HUD closed (the HUD automatically reopens after 0.1s)
---@field HideHUD boolean
---@field IsCampaignInterfaceOpen boolean
---@field RecreateHudTexts boolean
---@field private ItemOverlayDelay number
---@field private bossHealthContainer CS.Barotrauma.GUILayoutGroup
---@field private bossProgressBars CS.Barotrauma.CharacterHUD.ProgressBar[]
---@field private brokenItems CS.Barotrauma.Item[]
---@field private brokenItemsCheckTimer number
---@field private cachedHudTextLanguage CS.Barotrauma.LanguageIdentifier
---@field private cachedHudTexts table<CS.Barotrauma.Identifier, CS.Barotrauma.LocalizedString>
---@field private focusedItem CS.Barotrauma.Item
---@field private focusedItemOverlayTimer number
---@field private hideHUDUntil number
---@field private hudFrame CS.Barotrauma.GUIFrame
---@field private lastHudTextsContextual boolean
---@field private orderIndicatorCount table<CS.Barotrauma.ISpatialEntity, integer>
---@field private timeHealthWindowClosed number
---@overload fun(): CS.Barotrauma.CharacterHUD
CS.Barotrauma.CharacterHUD = {}

---@private
---@param progressBar CS.Barotrauma.CharacterHUD.ProgressBar
function CS.Barotrauma.CharacterHUD.AddBossProgressBar(progressBar) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.CharacterHUD.AddToGUIUpdateList(character) end

function CS.Barotrauma.CharacterHUD.CleanUpStaticReferences() end

function CS.Barotrauma.CharacterHUD.ClearBossProgressBars() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.CharacterHUD.Draw(spriteBatch, character, cam) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param character CS.Barotrauma.Character
function CS.Barotrauma.CharacterHUD.DrawCharacterHoverTexts(spriteBatch, cam, character) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param character CS.Barotrauma.Character
---@param objectiveEntity CS.Barotrauma.Character.ObjectiveEntity
---@param iconAlpha? number
function CS.Barotrauma.CharacterHUD.DrawObjectiveIndicator(spriteBatch, cam, character, objectiveEntity, iconAlpha) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param character CS.Barotrauma.Character
---@param order CS.Barotrauma.Order
---@param iconAlpha? number
---@param createOffset? boolean
---@param scaleMultiplier? number
---@param overrideAlpha? boolean
function CS.Barotrauma.CharacterHUD.DrawOrderIndicator(spriteBatch, cam, character, order, iconAlpha, createOffset, scaleMultiplier, overrideAlpha) end

---@param textTag string
---@param keyBind CS.Barotrauma.InputType
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CharacterHUD.GetCachedHudText(textTag, keyBind) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.CharacterHUD.LockInventory(character) end

---@return boolean
function CS.Barotrauma.CharacterHUD.MouseOnCharacterPortrait() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.CharacterHUD.RecreateHudTextsIfControlling(character) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.CharacterHUD.RecreateHudTextsIfControllingProjSpecific(character) end

---@param ... CS.Barotrauma.Item
function CS.Barotrauma.CharacterHUD.RecreateHudTextsIfFocused(...) end

---@private
---@param ... CS.Barotrauma.Item
function CS.Barotrauma.CharacterHUD.RecreateHudTextsIfFocusedProjSpecific(...) end

---@private
---@param progressBar CS.Barotrauma.CharacterHUD.ProgressBar
function CS.Barotrauma.CharacterHUD.RemoveBossProgressBar(progressBar) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.CharacterHUD.ShouldDrawInventory(character) end

---@param character CS.Barotrauma.Character
---@param damage number
function CS.Barotrauma.CharacterHUD.ShowBossHealthBar(character, damage) end

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.CharacterHUD.ShowMissionProgressBar(mission) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.CharacterHUD.Update(deltaTime, character, cam) end

---@param deltaTime number
function CS.Barotrauma.CharacterHUD.UpdateBossProgressBars(deltaTime) end

---@class CS.Barotrauma.CharacterHUD.HealthBar: CS.Barotrauma.CharacterHUD.ProgressBar
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Completed boolean
---@field Interrupted boolean
---@field NumberToDisplay string
---@field State number
---@field Character CS.Barotrauma.Character
---@overload fun(character: CS.Barotrauma.Character): CS.Barotrauma.CharacterHUD.HealthBar
CS.Barotrauma.CharacterHUD.HealthBar = {}

---@param targetObject any
---@return boolean
function CS.Barotrauma.CharacterHUD.HealthBar.IsDuplicate(targetObject) end

---@class CS.Barotrauma.CharacterHUD.MissionProgressBar: CS.Barotrauma.CharacterHUD.ProgressBar
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Completed boolean
---@field Interrupted boolean
---@field NumberToDisplay string
---@field State number
---@field Mission CS.Barotrauma.Mission
---@overload fun(mission: CS.Barotrauma.Mission): CS.Barotrauma.CharacterHUD.MissionProgressBar
CS.Barotrauma.CharacterHUD.MissionProgressBar = {}

---@param targetObject any
---@return boolean
function CS.Barotrauma.CharacterHUD.MissionProgressBar.IsDuplicate(targetObject) end

---@class CS.Barotrauma.CharacterHUD.ProgressBar
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Completed boolean
---@field Interrupted boolean
---@field NumberToDisplay string
---@field State number
---@field FadeTimer number
---@field SideBar CS.Barotrauma.GUIProgressBar
---@field SideContainer CS.Barotrauma.GUIComponent
---@field TopBar CS.Barotrauma.GUIProgressBar
---@field TopContainer CS.Barotrauma.GUIComponent
CS.Barotrauma.CharacterHUD.ProgressBar = {}

---@param targetObject any
---@return boolean
function CS.Barotrauma.CharacterHUD.ProgressBar.IsDuplicate(targetObject) end

---@class CS.Barotrauma.CharacterHealth
---@field Alignment CS.Barotrauma.Alignment
---@field BloodlossAffliction CS.Barotrauma.Affliction
---@field BloodlossAmount number
---@field BodyTint CS.Microsoft.Xna.Framework.Color
---@field CPRButton CS.Barotrauma.GUIButton
---@field CrushDepth number
---@field DamageOverlay CS.Barotrauma.Sprite
---@field DamageOverlayTimer number
---@field DoesBleed boolean
---@field FaceTint CS.Microsoft.Xna.Framework.Color
---@field HealthBarPulsateTimer number
---@field HealthPercentage number
---@field InventorySlotContainer CS.Barotrauma.GUIComponent
---@field IsParalyzed boolean
--- Is the character dead or below 0 vitality and not able to stay conscious?
---@field IsUnconscious boolean
---@field MaxVitality number
---@field MinVitality number
---@field MouseOnElement boolean
---@field OpenHealthWindow CS.Barotrauma.CharacterHealth
---@field OxygenAmount number
--- 0-1.
---@field OxygenLowResistance number
---@field PressureAffliction CS.Barotrauma.Affliction
---@field PressureKillDelay number
---@field ProsthesisOverlayEnabled boolean
---@field Stun number
---@field StunTimer number
---@field SuicideButton CS.Barotrauma.GUIButton
--- Maximum vitality without talent- or job-based modifiers
---@field protected UnmodifiedMaxVitality number
---@field UseHealthWindow boolean
---@field Vitality number
--- How much vitality the character would have if it was alive? E.g. a character killed by disconnection or with console commands may not have any vitality-reducing afflictions despite being dead
---@field VitalityDisregardingDeath number
--- Was the character in full health at the beginning of the frame?
---@field WasInFullHealth boolean
---@field Character CS.Barotrauma.Character
---@field DisplayVitalityDelay number
---@field DisplayedVitality number
--- Show the blood overlay screen space effect when the character takes damage. Enabled normally, but can be disabled for some special cases.
---@field ShowDamageOverlay boolean
---@field Unkillable boolean
---@field private activeAfflictions CS.Barotrauma.Affliction[]
--- Container for the icons above the health bar
---@field private afflictionIconContainer CS.Barotrauma.GUIComponent
---@field private afflictionIconList CS.Barotrauma.GUIListBox
---@field private afflictionIconRefreshTimer number
---@field private afflictionTags fun(): CS.Barotrauma.Identifier
---@field private afflictionTooltip CS.Barotrauma.GUIListBox
---@field private afflictions table<CS.Barotrauma.Affliction, CS.Barotrauma.CharacterHealth.LimbHealth>
---@field private afflictionsCopy CS.Barotrauma.Affliction[]
---@field private alignment CS.Barotrauma.Alignment
---@field private allAfflictions CS.Barotrauma.Affliction[]
---@field private bloodParticleTimer number
---@field private bloodlossAffliction CS.Barotrauma.Affliction
---@field private characterName CS.Barotrauma.GUITextBlock
---@field private cprButton CS.Barotrauma.GUIButton
---@field private currentDisplayedAfflictions CS.Barotrauma.Affliction[]
---@field private currentDisplayedLimb CS.Barotrauma.CharacterHealth.LimbHealth
---@field private damageIntensity number
---@field private damageIntensityDropdownRate number
---@field private deadIndicator CS.Barotrauma.GUITextBlock
---@field private displayedAfflictionStrengths table<CS.Barotrauma.Affliction, CS.System.ValueTuple<number, number>>
---@field private displayedAfflictions CS.System.ValueTuple<CS.Barotrauma.Affliction, number>[]
---@field private distortTimer number
---@field private healthBar CS.Barotrauma.GUIProgressBar
---@field private healthBarHolder CS.Barotrauma.GUIFrame
---@field private healthBarPulsatePhase number
---@field private healthBarPulsateTimer number
---@field private healthBarShadow CS.Barotrauma.GUIProgressBar
---@field private healthShadowDelay number
---@field private healthShadowSize number
---@field private healthWindow CS.Barotrauma.GUIFrame
---@field private healthWindowHealthBar CS.Barotrauma.GUIProgressBar
---@field private healthWindowHealthBarShadow CS.Barotrauma.GUIProgressBar
--- Container for passive afflictions that have been hidden from afflictionIconContainer
---@field private hiddenAfflictionIconContainer CS.Barotrauma.GUIComponent
---@field private highlightedLimbIndex integer
---@field private inventoryScale number
---@field private irremovableAfflictions fun(): CS.Barotrauma.Affliction
---@field private isApplyingAfflictionStatusEffects boolean
---@field private limbAfflictions CS.System.ValueTuple<CS.Barotrauma.CharacterHealth.LimbHealth, CS.Barotrauma.Affliction>[]
---@field private limbHealths CS.Barotrauma.CharacterHealth.LimbHealth[]
---@field private limbIndicatorOverlay CS.Barotrauma.SpriteSheet
---@field private limbIndicatorOverlayAnimState number
---@field private limbSelection CS.Barotrauma.GUIComponent
---@field private matchingAfflictions CS.Barotrauma.Affliction[]
---@field private medUIExtra CS.Barotrauma.SpriteSheet
---@field private medUIExtraAnimState number
---@field protected minVitality number
---@field private newAfflictions CS.System.ValueTuple<CS.Barotrauma.CharacterHealth.LimbHealth, CS.Barotrauma.AfflictionPrefab, number>[]
---@field private newPeriodicEffects CS.System.ValueTuple<CS.Barotrauma.AfflictionPrefab.PeriodicEffect, number>[]
---@field private nextHeartbeatSoundIsSystole boolean
---@field private oxygenLowAffliction CS.Barotrauma.Affliction
---@field private pressureAffliction CS.Barotrauma.Affliction
---@field private prevHighlightedAfflictionDescription CS.Barotrauma.LocalizedString
---@field private prosthesesTickBox CS.Barotrauma.GUITickBox
---@field private recommendedTreatmentContainer CS.Barotrauma.GUIListBox
---@field private screenResolution CS.Microsoft.Xna.Framework.Point
---@field private selectedLimbIndex integer
---@field private showHiddenAfflictionsButton CS.Barotrauma.GUIButton
---@field private statusIconVisibleTime table<CS.Barotrauma.AfflictionPrefab, number>
---@field private statusIcons CS.Barotrauma.Affliction[]
---@field private stunAffliction CS.Barotrauma.Affliction
---@field private timeUntilNextHeartbeatSound number
---@field private treatmentLayout CS.Barotrauma.GUILayoutGroup
---@field private uiScale number
---@field private updateDisplayedAfflictionsTimer number
--- Timer for updating visuals (limb tints and overlays) caused by the affliction
---@field private updateVisualsTimer number
---@field private vitality number
---@field private AfflictionIconRefreshInterval number
---@field private AfflictionStrengthBarSmoothTime number
---@field DefaultFaceTint CS.Microsoft.Xna.Framework.Color
---@field private HideStatusIconDelay number
---@field InsufficientOxygenThreshold number
---@field LowOxygenThreshold number
---@field private UpdateDisplayedAfflictionsInterval number
---@field private UpdateVisualsInterval number
---@field private afflictionsDisplayedOnLimb CS.Barotrauma.Affliction[]
---@field private afflictionsToRemove CS.Barotrauma.Affliction[]
---@field private afflictionsToUpdate CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Affliction, CS.Barotrauma.CharacterHealth.LimbHealth>[]
---@field private diastoleSoundTag string
---@field private openHealthWindow CS.Barotrauma.CharacterHealth
---@field private oxygenLowGrainColor CS.Microsoft.Xna.Framework.Color
---@field private systoleSoundTag string
---@field private toggledThisFrame boolean
---@overload fun(character: CS.Barotrauma.Character): CS.Barotrauma.CharacterHealth
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.Character, limbHealthElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.CharacterHealth
CS.Barotrauma.CharacterHealth = {}

---@private
---@param newAffliction CS.Barotrauma.Affliction
---@param allowStacking? boolean
function CS.Barotrauma.CharacterHealth.AddAffliction(newAffliction, allowStacking) end

---@private
---@param limb CS.Barotrauma.Limb
---@param newAffliction CS.Barotrauma.Affliction
---@param allowStacking? boolean
---@param recalculateVitality? boolean
---@overload fun(limbHealth: CS.Barotrauma.CharacterHealth.LimbHealth, limb: CS.Barotrauma.Limb, newAffliction: CS.Barotrauma.Affliction, allowStacking?: boolean, recalculateVitality?: boolean)
function CS.Barotrauma.CharacterHealth.AddLimbAffliction(limb, newAffliction, allowStacking, recalculateVitality) end

function CS.Barotrauma.CharacterHealth.AddToGUIUpdateList() end

---@param targetLimb CS.Barotrauma.Limb
---@param affliction CS.Barotrauma.Affliction
---@param allowStacking? boolean
---@param ignoreUnkillability? boolean
---@param recalculateVitality? boolean
function CS.Barotrauma.CharacterHealth.ApplyAffliction(targetLimb, affliction, allowStacking, ignoreUnkillability, recalculateVitality) end

---@param type CS.Barotrauma.ActionType
function CS.Barotrauma.CharacterHealth.ApplyAfflictionStatusEffects(type) end

---@param hitLimb CS.Barotrauma.Limb
---@param attackResult CS.Barotrauma.AttackResult
---@param allowStacking? boolean
---@param recalculateVitality? boolean
function CS.Barotrauma.CharacterHealth.ApplyDamage(hitLimb, attackResult, allowStacking, recalculateVitality) end

function CS.Barotrauma.CharacterHealth.CalculateMaxVitality() end

---@private
function CS.Barotrauma.CharacterHealth.CalculateVitality() end

--- Can the given character access this character's augment/prosthesis slots in the health interface?
---@param accessor CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.CharacterHealth.CanAccessProsthesisInterface(accessor) end

function CS.Barotrauma.CharacterHealth.CheckForErrors() end

--- Applies the one-time karma change to the source of the affliction when its strength reaches FlatKarmaChangeThreshold. Handles afflictions that grow by themselves after being applied (e.g. husk infection), which KarmaChangeOnApplied can't account for.
---@private
---@param affliction CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.CheckKarmaThreshold(affliction) end

---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.CharacterHealth.ClientRead(inc) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param affliction CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.CreateAfflictionInfoElements(parent, affliction) end

---@private
---@param afflictions fun(): CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.CreateAfflictionInfos(afflictions) end

---@private
function CS.Barotrauma.CharacterHealth.CreateRecommendedTreatments() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterHealth.DrawHUD(spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawArea CS.Microsoft.Xna.Framework.Rectangle
---@param allowHighlight boolean
function CS.Barotrauma.CharacterHealth.DrawHealthWindow(spriteBatch, drawArea, allowHighlight) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param affliction CS.Barotrauma.Affliction
---@param iconScale number
---@param iconPos CS.Microsoft.Xna.Framework.Vector2
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterHealth.DrawLimbAfflictionIcon(spriteBatch, affliction, iconScale, iconPos) end

function CS.Barotrauma.CharacterHealth.ForceUpdateVisuals() end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterHealth.GetActiveAfflictionTags() end

---@param identifier string
---@param allowLimbAfflictions? boolean
---@return CS.Barotrauma.Affliction
---@overload fun(identifier: CS.Barotrauma.Identifier, allowLimbAfflictions?: boolean): CS.Barotrauma.Affliction
---@overload fun(predicate: (fun(arg: CS.Barotrauma.Affliction): boolean), allowLimbAfflictions?: boolean): CS.Barotrauma.Affliction
---@overload fun(identifier: CS.Barotrauma.Identifier, limb: CS.Barotrauma.Limb): CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.GetAffliction(identifier, allowLimbAfflictions) end

---@param affliction CS.Barotrauma.Affliction
---@return CS.Microsoft.Xna.Framework.Color
---@overload fun(prefab: CS.Barotrauma.AfflictionPrefab, affliction: CS.Barotrauma.Affliction): CS.Microsoft.Xna.Framework.Color
---@overload fun(prefab: CS.Barotrauma.AfflictionPrefab, afflictionStrength: number): CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CharacterHealth.GetAfflictionIconColor(affliction) end

---@param affliction CS.Barotrauma.Affliction
---@return CS.Barotrauma.Limb
function CS.Barotrauma.CharacterHealth.GetAfflictionLimb(affliction) end

---@param afflictionType CS.Barotrauma.Identifier
---@param allowLimbAfflictions? boolean
---@return CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.GetAfflictionOfType(afflictionType, allowLimbAfflictions) end

--- Get the total strength of the afflictions of a specific type attached to a specific limb
---@param afflictionType CS.Barotrauma.Identifier
---@param limb CS.Barotrauma.Limb
---@param requireLimbSpecific boolean
---@return number
---@overload fun(afflictionType: CS.Barotrauma.Identifier, afflictionidentifier: CS.Barotrauma.Identifier, allowLimbAfflictions?: boolean): number
function CS.Barotrauma.CharacterHealth.GetAfflictionStrength(afflictionType, limb, requireLimbSpecific) end

---@param afflictionIdentifier CS.Barotrauma.Identifier
---@param allowLimbAfflictions? boolean
---@return number
function CS.Barotrauma.CharacterHealth.GetAfflictionStrengthByIdentifier(afflictionIdentifier, allowLimbAfflictions) end

---@param afflictionType CS.Barotrauma.Identifier
---@param allowLimbAfflictions? boolean
---@return number
function CS.Barotrauma.CharacterHealth.GetAfflictionStrengthByType(afflictionType, allowLimbAfflictions) end

---@private
---@param item CS.Barotrauma.Item
---@param affliction CS.Barotrauma.Affliction
---@return number
function CS.Barotrauma.CharacterHealth.GetAfflictionStrengthPrediction(item, affliction) end

---@private
---@param targetLimb CS.Barotrauma.Limb
---@return fun(): CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.GetAfflictionsForLimb(targetLimb) end

---@return fun(): CS.Barotrauma.Affliction
---@overload fun(limbHealthFilter: (fun(arg: CS.Barotrauma.Affliction): boolean)): fun(): CS.Barotrauma.Affliction
---@overload fun(mergeSameAfflictions: boolean, predicate: (fun(arg: CS.Barotrauma.Affliction): boolean)): fun(): CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.GetAllAfflictions() end

---@return CS.System.ValueTuple<CS.Barotrauma.CauseOfDeathType, CS.Barotrauma.Affliction>
function CS.Barotrauma.CharacterHealth.GetCauseOfDeath() end

--- Returns the [0..1] value for the affliction's strength bar in the health interface, smoothed to account for jitter and jumpiness caused by the client locally projecting the strength between syncs. Only relevant in MP.
---@private
---@param affliction CS.Barotrauma.Affliction
---@param target number
---@param deltaTime number
---@return number
function CS.Barotrauma.CharacterHealth.GetDisplayedAfflictionStrengthSmoothed(affliction, target, deltaTime) end

---@param slotType CS.Barotrauma.InvSlotType
---@param slotSize CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.CharacterHealth.GetInventorySlotPosition(slotType, slotSize) end

---@param limb CS.Barotrauma.Limb
---@param afflictionType CS.Barotrauma.Identifier
---@return number
function CS.Barotrauma.CharacterHealth.GetLimbDamage(limb, afflictionType) end

---@private
---@param limbHealth CS.Barotrauma.CharacterHealth.LimbHealth
---@param drawArea CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterHealth.GetLimbHighlightArea(limbHealth, drawArea) end

---@private
---@param limb CS.Barotrauma.Limb
---@return CS.Barotrauma.CharacterHealth.LimbHealth
---@overload fun(affliction: CS.Barotrauma.Affliction): CS.Barotrauma.CharacterHealth.LimbHealth
function CS.Barotrauma.CharacterHealth.GetMatchingLimbHealth(limb) end

---@param affliction CS.Barotrauma.Affliction
---@param predictFutureDuration number
---@param limb CS.Barotrauma.Limb
---@return number
function CS.Barotrauma.CharacterHealth.GetPredictedStrength(affliction, predictFutureDuration, limb) end

--- How much resistance all the afflictions the character has give to the specified affliction?
---@param afflictionPrefab CS.Barotrauma.AfflictionPrefab
---@param limbType CS.Barotrauma.LimbType
---@return number
function CS.Barotrauma.CharacterHealth.GetResistance(afflictionPrefab, limbType) end

---@param statType CS.Barotrauma.StatTypes
---@return number
function CS.Barotrauma.CharacterHealth.GetStatValue(statType) end

---@param treatmentSuitability table<CS.Barotrauma.Identifier, number>
---@param user CS.Barotrauma.Character
---@param limb CS.Barotrauma.Limb
---@param ignoreHiddenAfflictions? boolean
---@param checkTreatmentThreshold? boolean
---@param checkTreatmentSuggestionThreshold? boolean
---@param predictFutureDuration? number
function CS.Barotrauma.CharacterHealth.GetSuitableTreatments(treatmentSuitability, user, limb, ignoreHiddenAfflictions, checkTreatmentThreshold, checkTreatmentSuggestionThreshold, predictFutureDuration) end

--- Returns the total strength of instances of the same affliction on all the characters limbs, with a smaller weight given to the other afflictions on other limbs
---@param affliction CS.Barotrauma.Affliction
---@param otherAfflictionMultiplier? number
---@param includeSameAffliction? boolean
---@return number
function CS.Barotrauma.CharacterHealth.GetTotalAdjustedAfflictionStrength(affliction, otherAfflictionMultiplier, includeSameAffliction) end

---@private
---@param limbHealth CS.Barotrauma.CharacterHealth.LimbHealth
---@return number
function CS.Barotrauma.CharacterHealth.GetTotalDamage(limbHealth) end

--- How much vitality the affliction reduces, taking into account the effects of vitality modifiers on the limb the affliction is on (if limb-based)
---@private
---@param affliction CS.Barotrauma.Affliction
---@return number
---@overload fun(affliction: CS.Barotrauma.Affliction, strength: number): number
function CS.Barotrauma.CharacterHealth.GetVitalityDecreaseWithVitalityMultipliers(affliction) end

---@private
---@param affliction CS.Barotrauma.Affliction
---@param limbHealth CS.Barotrauma.CharacterHealth.LimbHealth
---@return number
function CS.Barotrauma.CharacterHealth.GetVitalityMultiplier(affliction, limbHealth) end

---@param flagType CS.Barotrauma.AbilityFlags
---@return boolean
function CS.Barotrauma.CharacterHealth.HasFlag(flagType) end

---@private
function CS.Barotrauma.CharacterHealth.InitIrremovableAfflictions() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param character CS.Barotrauma.Character
function CS.Barotrauma.CharacterHealth.InitProjSpecific(element, character) end

---@return boolean
function CS.Barotrauma.CharacterHealth.IsMouseOnHealthBar() end

---@private
function CS.Barotrauma.CharacterHealth.Kill() end

---@private
function CS.Barotrauma.CharacterHealth.KillIfOutOfVitality() end

---@param element CS.System.Xml.Linq.XElement
---@param afflictionPredicate fun(arg: CS.Barotrauma.AfflictionPrefab): boolean
function CS.Barotrauma.CharacterHealth.Load(element, afflictionPredicate) end

---@private
---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.CharacterHealth.OnAttacked(attacker, attackResult) end

---@param item CS.Barotrauma.Item
---@param ignoreMousePos boolean
---@return boolean
function CS.Barotrauma.CharacterHealth.OnItemDropped(item, ignoreMousePos) end

function CS.Barotrauma.CharacterHealth.RecalculateVitality() end

---@param afflictionIdOrType CS.Barotrauma.Identifier
---@param amount number
---@param treatmentAction CS.Barotrauma.ActionType | nil
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.CharacterHealth.ReduceAfflictionOnAllLimbs(afflictionIdOrType, amount, treatmentAction, attacker) end

---@param targetLimb CS.Barotrauma.Limb
---@param afflictionIdOrType CS.Barotrauma.Identifier
---@param amount number
---@param treatmentAction CS.Barotrauma.ActionType | nil
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.CharacterHealth.ReduceAfflictionOnLimb(targetLimb, afflictionIdOrType, amount, treatmentAction, attacker) end

---@param amount number
---@param treatmentAction CS.Barotrauma.ActionType | nil
function CS.Barotrauma.CharacterHealth.ReduceAllAfflictionsOnAllLimbs(amount, treatmentAction) end

---@param targetLimb CS.Barotrauma.Limb
---@param amount number
---@param treatmentAction CS.Barotrauma.ActionType | nil
function CS.Barotrauma.CharacterHealth.ReduceAllAfflictionsOnLimb(targetLimb, amount, treatmentAction) end

---@private
---@param amount number
---@param treatmentAction CS.Barotrauma.ActionType | nil
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.CharacterHealth.ReduceMatchingAfflictions(amount, treatmentAction, attacker) end

function CS.Barotrauma.CharacterHealth.Remove() end

---@param predicate fun(arg: CS.Barotrauma.Affliction): boolean
function CS.Barotrauma.CharacterHealth.RemoveAfflictions(predicate) end

function CS.Barotrauma.CharacterHealth.RemoveAllAfflictions() end

function CS.Barotrauma.CharacterHealth.RemoveNegativeAfflictions() end

---@private
function CS.Barotrauma.CharacterHealth.RemoveProjSpecific() end

---@param healthElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.CharacterHealth.Save(healthElement) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.CharacterHealth.SelectAffliction(button, userData) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.CharacterHealth.ServerWrite(msg) end

---@param damageAmount number
---@param bleedingDamageAmount number
---@param burnDamageAmount number
function CS.Barotrauma.CharacterHealth.SetAllDamage(damageAmount, bleedingDamageAmount, burnDamageAmount) end

---@param value boolean
function CS.Barotrauma.CharacterHealth.SetHealthBarVisibility(value) end

---@param isOpen boolean
---@param flashTickBox boolean
function CS.Barotrauma.CharacterHealth.SetProsthesisInterfaceOpen(isOpen, flashTickBox) end

---@param newVitality number
function CS.Barotrauma.CharacterHealth.SetVitality(newVitality) end

---@private
---@param kvp CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Affliction, CS.Barotrauma.CharacterHealth.LimbHealth>
---@param limbHealth CS.Barotrauma.CharacterHealth.LimbHealth
---@return boolean
function CS.Barotrauma.CharacterHealth.ShouldDisplayAfflictionOnLimb(kvp, limbHealth) end

---@param afflictions fun(): CS.Barotrauma.Affliction
---@param excludeBuffs? boolean
---@return fun(): CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.SortAfflictionsBySeverity(afflictions, excludeBuffs) end

---@param flashTickBox boolean
function CS.Barotrauma.CharacterHealth.ToggleProsthesisInterface(flashTickBox) end

---@param deltaTime number
function CS.Barotrauma.CharacterHealth.Update(deltaTime) end

---@private
---@param selectedLimb CS.Barotrauma.CharacterHealth.LimbHealth
function CS.Barotrauma.CharacterHealth.UpdateAfflictionContainer(selectedLimb) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param affliction CS.Barotrauma.Affliction
function CS.Barotrauma.CharacterHealth.UpdateAfflictionInfo(parent, affliction) end

---@private
---@param afflictions fun(): CS.Barotrauma.Affliction
---@param deltaTime number
function CS.Barotrauma.CharacterHealth.UpdateAfflictionInfos(afflictions, deltaTime) end

---@private
function CS.Barotrauma.CharacterHealth.UpdateAlignment() end

---@private
---@param affliction CS.Barotrauma.AfflictionBleeding
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.CharacterHealth.UpdateBleedingProjSpecific(affliction, targetLimb, deltaTime) end

---@param deltaTime number
function CS.Barotrauma.CharacterHealth.UpdateClientSpecific(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.CharacterHealth.UpdateDamageReductions(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.CharacterHealth.UpdateHUD(deltaTime) end

---@private
function CS.Barotrauma.CharacterHealth.UpdateLimbAfflictionOverlays() end

---@private
---@param deltaTime number
---@param drawArea CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterHealth.UpdateLimbIndicators(deltaTime, drawArea) end

---@private
---@param deltaTime number
function CS.Barotrauma.CharacterHealth.UpdateOxygen(deltaTime) end

---@private
---@param prevOxygen number
---@param deltaTime number
function CS.Barotrauma.CharacterHealth.UpdateOxygenProjSpecific(prevOxygen, deltaTime) end

---@private
function CS.Barotrauma.CharacterHealth.UpdateSkinTint() end

---@param deltaTime number
function CS.Barotrauma.CharacterHealth.UpdateStatusHUD(deltaTime) end

---@class CS.Barotrauma.CharacterHealth.DamageOverlayPrefab: CS.Barotrauma.Prefab
---@field DamageOverlay CS.Barotrauma.Sprite
---@field Prefabs fun(): CS.Barotrauma.CharacterHealth.DamageOverlayPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.AfflictionsFile): CS.Barotrauma.CharacterHealth.DamageOverlayPrefab
CS.Barotrauma.CharacterHealth.DamageOverlayPrefab = {}

function CS.Barotrauma.CharacterHealth.DamageOverlayPrefab.Dispose() end

---@class CS.Barotrauma.CharacterHealth.LimbHealth
---@field HighlightArea CS.Microsoft.Xna.Framework.Rectangle
---@field HighlightSprite CS.Barotrauma.Sprite
---@field IndicatorSprite CS.Barotrauma.Sprite
---@field Name CS.Barotrauma.LocalizedString
---@field VitalityMultipliers table<CS.Barotrauma.Identifier, number>
---@field VitalityTypeMultipliers table<CS.Barotrauma.Identifier, number>
---@overload fun(): CS.Barotrauma.CharacterHealth.LimbHealth
---@overload fun(element: CS.Barotrauma.ContentXElement, characterHealth: CS.Barotrauma.CharacterHealth): CS.Barotrauma.CharacterHealth.LimbHealth
CS.Barotrauma.CharacterHealth.LimbHealth = {}

--- Stores information about the Character that is needed between rounds in the menu etc., whereas Character itself is the object actually spawned in-game.
---@class CS.Barotrauma.CharacterInfo
--- The character's actual job, not affected by overrides.
---@field ActualJob CS.Barotrauma.Job
---@field AdditionalTalentPoints integer
---@field AttachmentSprites CS.Barotrauma.WearableSprite[]
---@field Beards fun(): CS.Barotrauma.ContentXElement
---@field BotStatus CS.Barotrauma.BotStatus
--- Note: Can be null.
---@field Character CS.Barotrauma.Character
---@field CharacterConfigElement CS.Barotrauma.ContentXElement
---@field CrewListIndex integer
---@field CurrentOrders CS.Barotrauma.Order[]
---@field DisplayName string
---@field ExperiencePoints integer
---@field FaceAttachments fun(): CS.Barotrauma.ContentXElement
---@field Hairs fun(): CS.Barotrauma.ContentXElement
---@field HasNickname boolean
---@field Head CS.Barotrauma.CharacterInfo.HeadInfo
---@field HeadSprite CS.Barotrauma.Sprite
---@field HighestManualOrderPriority integer
---@field HumanPrefab CS.Barotrauma.HumanPrefab
---@field IsAttachmentsLoaded boolean
---@field IsFemale boolean
---@field IsMale boolean
---@field IsOnReserveBench boolean
--- The character's current job, taking into account any overrides.
---@field Job CS.Barotrauma.Job
--- Temporary non-destructive override of the character's actual Job. Only applies to currently applying job behavior and display; will retain skills, talents and inventory.
---@field JobOverride CS.Barotrauma.Job
---@field Moustaches fun(): CS.Barotrauma.ContentXElement
---@field OriginalName string
---@field PersonalityTrait CS.Barotrauma.NPCPersonalityTrait
---@field Portrait CS.Barotrauma.Sprite
---@field Prefab CS.Barotrauma.CharacterInfoPrefab
---@field Ragdoll CS.Barotrauma.RagdollParams
--- Which of the character's extra talents (talents unlocked from outside their own talent tree) are reset when the talents are resetted using e.g. Mindwipe?
---@field ResettableExtraTalents fun(): CS.Barotrauma.Identifier
---@field SpeciesName CS.Barotrauma.Identifier
---@field SpriteTags CS.Barotrauma.Identifier[]
--- How many times the player is eligible to refund talents
---@field TalentRefundPoints integer
--- How many times have the characters' talents been reset?
---@field TalentResetCount integer
---@field UnlockedTalents fun(): CS.Barotrauma.Identifier
---@field Wearables fun(): CS.Barotrauma.ContentXElement
---@field CauseOfDeath CS.Barotrauma.CauseOfDeath
---@field FacialHairColors CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Color, number>[]
---@field HairColors CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Color, number>[]
---@field HasSpecifierTags boolean
---@field HealthData CS.System.Xml.Linq.XElement
--- Setting this will automatically make the HumanPrefab getter find the appropriate prefab.
---@field HumanPrefabIds CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>
--- Unique ID given to character infos in MP. Non-persistent. Used by clients to identify which infos are the same to prevent duplicate characters in round summary.
---@field ID integer
---@field InventoryData CS.System.Xml.Linq.XElement
---@field IsDisguised boolean
---@field IsDisguisedAsAnother boolean
--- Newly hired bot that hasn't spawned yet
---@field IsNewHire boolean
---@field LastControlled boolean
--- Used to store the last known resistance against skill loss on death when the character dies, so it can be correctly applied before reinstantiating the Character object (if respawning). NOTE: The resistances are handled as multipliers here, so 1.0 == 0% resistance
---@field LastResistanceMultiplierSkillLossDeath number
--- Used to store the last known resistance against skill loss on respawn when the character dies, so it can be correctly applied before reinstantiating the Character object (if respawning). NOTE: The resistances are handled as multipliers here, so 1.0 == 0% resistance
---@field LastResistanceMultiplierSkillLossRespawn number
--- Keeps track of the last reward distribution that was set on the character's wallet. Is used to keep salary when the character respawns since CharacterInfo is preserved between deaths.
---@field LastRewardDistribution CS.Barotrauma.Option<integer>
---@field MinReputationToHire CS.System.ValueTuple<CS.Barotrauma.Identifier, number>
---@field MissionsCompletedSinceDeath integer
---@field Name string
--- Can be used to disable displaying the job in any info panels
---@field OmitJobInMenus boolean
---@field OrderData CS.System.Xml.Linq.XElement
---@field PendingSpawnToActiveService boolean
---@field PermanentlyDead boolean
---@field RenamingEnabled boolean
---@field Salary integer
---@field SavedStatValues table<CS.Barotrauma.StatTypes, CS.Barotrauma.SavedStatValue[]>
---@field ShowTalentResetPopupOnOpen boolean
---@field SkinColors CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Color, number>[]
---@field StartItemsGiven boolean
---@field TeamID CS.Barotrauma.CharacterTeamType
---@field Title CS.Barotrauma.LocalizedString
---@field private _headSprite CS.Barotrauma.Sprite
---@field private _humanPrefab CS.Barotrauma.HumanPrefab
---@field private additionalTalentPoints integer
---@field private attachmentEffectParameters table<CS.Barotrauma.WearableType, CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams>
---@field private attachmentSprites CS.Barotrauma.WearableSprite[]
---@field private beards CS.Barotrauma.ContentXElement[]
---@field private botStatus CS.Barotrauma.BotStatus
---@field private character CS.Barotrauma.Character
---@field private disguisedAttachmentSprites CS.Barotrauma.WearableSprite[]
---@field private disguisedFacialHairColor CS.Microsoft.Xna.Framework.Color
---@field private disguisedHairColor CS.Microsoft.Xna.Framework.Color
---@field private disguisedJobColor CS.Microsoft.Xna.Framework.Color
---@field private disguisedJobIcon CS.Barotrauma.Sprite
---@field private disguisedPortrait CS.Barotrauma.Sprite
---@field private disguisedSheetIndex CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private disguisedSkinColor CS.Microsoft.Xna.Framework.Color
---@field private faceAttachments CS.Barotrauma.ContentXElement[]
---@field private femaleIdentifier CS.Barotrauma.Identifier
---@field private hairs CS.Barotrauma.ContentXElement[]
---@field private head CS.Barotrauma.CharacterInfo.HeadInfo
---@field private headEffectParameters CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams
---@field private jobOverride CS.Barotrauma.Job
---@field private maleIdentifier CS.Barotrauma.Identifier
---@field private moustaches CS.Barotrauma.ContentXElement[]
---@field private portrait CS.Barotrauma.Sprite
---@field private ragdoll CS.Barotrauma.RagdollParams
---@field private spriteTagsLoaded boolean
---@field private talentRefundPoints integer
---@field private talentResetCount integer
---@field private tintHighlightMultiplier number
---@field private tintHighlightThreshold number
---@field private tintMask CS.Barotrauma.Sprite
---@field private wearables fun(): CS.Barotrauma.ContentXElement
---@field private AddedExperienceRequiredPerLevel integer
---@field private BaseExperienceRequired integer
---@field MaxAdditionalTalentPoints integer
---@field MaxCurrentOrders integer
---@field private MaxTalentRefundPoints integer
---@field private MaxTalentResetCount integer
---@field private disguiseName string
---@field private idCounter integer
---@field private infoAreaPortraitBG CS.Barotrauma.Sprite
---@field private skillGainStatValues table<CS.Barotrauma.Identifier, CS.Barotrauma.StatTypes>
---@overload fun(infoElement: CS.Barotrauma.ContentXElement, humanPrefabIds: CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>): CS.Barotrauma.CharacterInfo
---@overload fun(speciesName: CS.Barotrauma.Identifier, name?: string, originalName?: string, jobOrJobPrefab: CS.Barotrauma.Either<CS.Barotrauma.Job, CS.Barotrauma.JobPrefab>, variant?: integer, randSync?: CS.Barotrauma.Rand.RandSync, humanPrefabIds: CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>): CS.Barotrauma.CharacterInfo
CS.Barotrauma.CharacterInfo = {}

---@param elements fun(): CS.Barotrauma.ContentXElement
---@param type CS.Barotrauma.WearableType
---@param commonness? number
---@return CS.Barotrauma.ContentXElement[]
function CS.Barotrauma.CharacterInfo.AddEmpty(elements, type, commonness) end

---@param newRefundPoints integer
function CS.Barotrauma.CharacterInfo.AddRefundPoints(newRefundPoints) end

---@param character CS.Barotrauma.Character
---@param healthData CS.System.Xml.Linq.XElement
---@param afflictionPredicate fun(arg: CS.Barotrauma.AfflictionPrefab): boolean
function CS.Barotrauma.CharacterInfo.ApplyHealthData(character, healthData, afflictionPredicate) end

---@overload fun(character: CS.Barotrauma.Character, orderData: CS.System.Xml.Linq.XElement)
function CS.Barotrauma.CharacterInfo.ApplyOrderData() end

--- Increases the characters skill at a rate proportional to their current skill. If you want to increase the skill level by a specific amount instead, use Boolean)
---@param skillIdentifier CS.Barotrauma.Identifier
---@param baseGain number
---@param gainedFromAbility? boolean
---@param maxGain? number
---@param forceNotification? boolean
function CS.Barotrauma.CharacterInfo.ApplySkillGain(skillIdentifier, baseGain, gainedFromAbility, maxGain, forceNotification) end

---@param sprite CS.Barotrauma.Sprite
function CS.Barotrauma.CharacterInfo.CalculateHeadPosition(sprite) end

---@param sprite CS.Barotrauma.Sprite
---@param offset CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.CharacterInfo.CalculateOffset(sprite, offset) end

---@param baseSalary? integer
---@param salaryMultiplier? number
---@return integer
function CS.Barotrauma.CharacterInfo.CalculateSalary(baseSalary, salaryMultiplier) end

---@param statType CS.Barotrauma.StatTypes
---@param value number
---@param statIdentifier CS.Barotrauma.Identifier
---@param removeOnDeath boolean
---@param maxValue? number
---@param setValue? boolean
function CS.Barotrauma.CharacterInfo.ChangeSavedStatValue(statType, value, statIdentifier, removeOnDeath, maxValue, setValue) end

function CS.Barotrauma.CharacterInfo.CheckColors() end

---@param handleBuff boolean
---@param idCard CS.Barotrauma.Items.Components.IdCard
function CS.Barotrauma.CharacterInfo.CheckDisguiseStatus(handleBuff, idCard) end

function CS.Barotrauma.CharacterInfo.ClearCurrentOrders() end

---@overload fun(statType: CS.Barotrauma.StatTypes)
function CS.Barotrauma.CharacterInfo.ClearSavedStatValues() end

---@param speciesName CS.Barotrauma.Identifier
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param requireJobPrefabFound? boolean
---@return CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CharacterInfo.ClientRead(speciesName, inc, requireJobPrefabFound) end

---@param wearableType CS.Barotrauma.WearableType
---@return integer
function CS.Barotrauma.CharacterInfo.CountValidAttachmentsOfType(wearableType) end

---@param parent CS.Barotrauma.GUIComponent
---@param text string
---@param userData any
---@return CS.Barotrauma.GUIFrame
function CS.Barotrauma.CharacterInfo.CreateCharacterFrame(parent, text, userData) end

---@param rectT CS.Barotrauma.RectTransform
function CS.Barotrauma.CharacterInfo.CreateIcon(rectT) end

---@param frame CS.Barotrauma.GUIFrame
---@param returnParent boolean
---@param permissionIcon CS.Barotrauma.Sprite
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.CharacterInfo.CreateInfoFrame(frame, returnParent, permissionIcon) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param attachment CS.Barotrauma.WearableSprite
---@param head CS.Barotrauma.Sprite
---@param sheetIndex CS.Microsoft.Xna.Framework.Vector2 | nil
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param scale number
---@param depthStep number
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param spriteEffects? CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
function CS.Barotrauma.CharacterInfo.DrawAttachmentSprite(spriteBatch, attachment, head, sheetIndex, drawPos, scale, depthStep, color, spriteEffects) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterInfo.DrawBackground(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterInfo.DrawForeground(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param screenPos CS.Microsoft.Xna.Framework.Vector2
---@param targetAreaSize CS.Microsoft.Xna.Framework.Vector2
---@param flip? boolean
function CS.Barotrauma.CharacterInfo.DrawIcon(spriteBatch, screenPos, targetAreaSize, flip) end

---@private
---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param componentRect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterInfo.DrawInfoFrameCharacterIcon(sb, componentRect) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param area CS.Microsoft.Xna.Framework.Rectangle
---@param evaluateDisguise? boolean
function CS.Barotrauma.CharacterInfo.DrawJobIcon(spriteBatch, area, evaluateDisguise) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.CharacterInfo.ElementHasSpecifierTags(element) end

---@param level integer
---@return integer
function CS.Barotrauma.CharacterInfo.ExperienceRequiredPerLevel(level) end

---@param elements fun(): CS.Barotrauma.ContentXElement
---@param tags fun(): CS.Barotrauma.Identifier
---@param targetType CS.Barotrauma.WearableType | nil
---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterInfo.FilterElements(elements, tags, targetType) end

---@private
---@param attachment CS.Barotrauma.WearableSprite
---@param hairColor CS.Microsoft.Xna.Framework.Color
---@param facialHairColor CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CharacterInfo.GetAttachmentColor(attachment, hairColor, facialHairColor) end

---@return integer
function CS.Barotrauma.CharacterInfo.GetAvailableTalentPoints() end

---@return integer
---@overload fun(): integer, integer
function CS.Barotrauma.CharacterInfo.GetCurrentLevel() end

---@private
---@param idCard CS.Barotrauma.Items.Components.IdCard
function CS.Barotrauma.CharacterInfo.GetDisguisedSprites(idCard) end

---@return integer
function CS.Barotrauma.CharacterInfo.GetExperienceRequiredForCurrentLevel() end

--- How much more experience does the character need to reach the specified level?
---@param level integer
---@return integer
function CS.Barotrauma.CharacterInfo.GetExperienceRequiredForLevel(level) end

---@return integer
function CS.Barotrauma.CharacterInfo.GetExperienceRequiredToLevelUp() end

--- Reads the HumanPrefabIds stored in a saved character element. Also for callers that need the ids before the CharacterInfo has been constructed, eg. to pass them to the constructor.
---@param element CS.System.Xml.Linq.XElement
---@return CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>
function CS.Barotrauma.CharacterInfo.GetHumanPrefabIds(element) end

--- Returns a presumably (not guaranteed) unique and persistent hash using the (current) Name, appearence, and job. So unless there's another character with the exactly same name, job, and appearance, the hash should be unique.
---@return integer
function CS.Barotrauma.CharacterInfo.GetIdentifier() end

---@private
---@param name string
---@return integer
function CS.Barotrauma.CharacterInfo.GetIdentifierHash(name) end

--- Returns a presumably (not guaranteed) unique hash and persistent using the OriginalName, appearence, and job. So unless there's another character with the exactly same name, job, and appearance, the hash should be unique.
---@return integer
function CS.Barotrauma.CharacterInfo.GetIdentifierUsingOriginalName() end

---@private
---@return CS.Barotrauma.LinkedSubmarine[]
function CS.Barotrauma.CharacterInfo.GetLinkedSubmarines() end

---@param order CS.Barotrauma.Order
---@return integer
function CS.Barotrauma.CharacterInfo.GetManualOrderPriority(order) end

---@private
---@param randSync CS.Barotrauma.Rand.RandSync
---@return nil
---@return string
function CS.Barotrauma.CharacterInfo.GetName(randSync) end

---@private
---@param parentSub CS.Barotrauma.Submarine
---@param id integer
---@return integer
function CS.Barotrauma.CharacterInfo.GetOffsetId(parentSub, id) end

---@return number
function CS.Barotrauma.CharacterInfo.GetProgressTowardsNextLevel() end

---@param elements fun(): CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterInfo.GetRandomElement(elements) end

---@param randSync CS.Barotrauma.Rand.RandSync
---@return string
function CS.Barotrauma.CharacterInfo.GetRandomName(randSync) end

---@param statType CS.Barotrauma.StatTypes
---@return number
---@overload fun(statType: CS.Barotrauma.StatTypes, statIdentifier: CS.Barotrauma.Identifier): number
function CS.Barotrauma.CharacterInfo.GetSavedStatValue(statType) end

--- Get the combined stat value of the identifier "all" and the specified identifier.
---@param statType CS.Barotrauma.StatTypes
---@param statIdentifier CS.Barotrauma.Identifier
---@return number
function CS.Barotrauma.CharacterInfo.GetSavedStatValueWithAll(statType, statIdentifier) end

---@param statType CS.Barotrauma.StatTypes
---@param statIdentifier CS.Barotrauma.Identifier
---@return number
---@overload fun(statType: CS.Barotrauma.StatTypes, statIdentifier: CS.Barotrauma.Identifier, bots: (fun(): CS.Barotrauma.Character)): number
function CS.Barotrauma.CharacterInfo.GetSavedStatValueWithBotsInMp(statType, statIdentifier) end

---@private
---@param increase number
---@param skillIdentifier CS.Barotrauma.Identifier
---@return number
function CS.Barotrauma.CharacterInfo.GetSkillSpecificGain(increase, skillIdentifier) end

--- Gets the title tags of the storeidentifier pools a merchant NPC draws from (see StoreIdentifiers), for use with the title fallback mechanism. Note: Here the NPC's own identifier is left out, because if this is reached, its title has already been found empty.
---@private
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.CharacterInfo.GetStoreIdentifierTitleTags() end

---@return integer
function CS.Barotrauma.CharacterInfo.GetTotalTalentPoints() end

--- Endocrine boosters can unlock talents outside the user's talent tree. This method is used to cull them from the selection
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterInfo.GetUnlockedTalentsInTree() end

--- Returns unlocked talents that aren't part of the character's talent tree (which can be unlocked e.g. with an endocrine booster)
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterInfo.GetUnlockedTalentsOutsideTree() end

---@param elements fun(): CS.Barotrauma.ContentXElement
---@param headPreset CS.Barotrauma.CharacterInfo.HeadPreset
---@param wearableType CS.Barotrauma.WearableType | nil
---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterInfo.GetValidAttachmentElements(elements, headPreset, wearableType) end

---@private
---@param elements fun(): CS.Barotrauma.ContentXElement
---@return fun(): number
function CS.Barotrauma.CharacterInfo.GetWeights(elements) end

---@param amount integer
function CS.Barotrauma.CharacterInfo.GiveExperience(amount) end

--- Increase the skill by a specific amount. Talents may affect the actual, final skill increase. Can be called without a Character, in which case talent-based multipliers and level-up callbacks are skipped, so should only be used for NPCs that way.
---@param skillIdentifier CS.Barotrauma.Identifier
---@param increase number
---@param gainedFromAbility? boolean
---@param forceNotification? boolean
function CS.Barotrauma.CharacterInfo.IncreaseSkillLevel(skillIdentifier, increase, gainedFromAbility, forceNotification) end

function CS.Barotrauma.CharacterInfo.Init() end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param spriteName string
---@return boolean
function CS.Barotrauma.CharacterInfo.IsAllowed(element, spriteName) end

---@private
---@param clr CS.Microsoft.Xna.Framework.Color
---@return boolean
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CharacterInfo.IsColorValid(clr) end

---@param index integer
---@param list CS.Barotrauma.ContentXElement[]
---@return boolean
function CS.Barotrauma.CharacterInfo.IsValidIndex(index, list) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return boolean
function CS.Barotrauma.CharacterInfo.IsWearableAllowed(element) end

---@private
function CS.Barotrauma.CharacterInfo.LoadAttachmentSprites() end

function CS.Barotrauma.CharacterInfo.LoadHeadAttachments() end

---@private
---@param loadHeadSprite boolean
---@param loadHeadSpriteTags boolean
function CS.Barotrauma.CharacterInfo.LoadHeadElement(loadHeadSprite, loadHeadSpriteTags) end

---@private
function CS.Barotrauma.CharacterInfo.LoadHeadSprite() end

---@private
---@param limbElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterInfo.LoadHeadSpriteProjectSpecific(limbElement) end

---@param ordersElement CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Order[]
function CS.Barotrauma.CharacterInfo.LoadOrders(ordersElement) end

---@private
function CS.Barotrauma.CharacterInfo.LoadSpriteTags() end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param tags fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterInfo.LoadTagsBackwardsCompatibility(element, tags) end

---@private
---@param prevAmount integer
---@param newAmount integer
function CS.Barotrauma.CharacterInfo.OnExperienceChanged(prevAmount, newAmount) end

---@private
---@param skillIdentifier CS.Barotrauma.Identifier
---@param prevLevel number
---@param newLevel number
---@param forceNotification boolean
function CS.Barotrauma.CharacterInfo.OnSkillChanged(skillIdentifier, prevLevel, newLevel, forceNotification) end

---@param characterSettings CS.Barotrauma.MultiplayerPreferences
---@overload fun(headInfo: CS.Barotrauma.CharacterInfo.HeadInfo)
---@overload fun(tags: (fun(): CS.Barotrauma.Identifier), hairIndex: integer, beardIndex: integer, moustacheIndex: integer, faceAttachmentIndex: integer)
function CS.Barotrauma.CharacterInfo.RecreateHead(characterSettings) end

--- Reloads the head sprite and the attachment sprites.
function CS.Barotrauma.CharacterInfo.RefreshHead() end

---@private
function CS.Barotrauma.CharacterInfo.RefreshHeadSprites() end

function CS.Barotrauma.CharacterInfo.RefundTalents() end

--- Reloads the attachment xml elements according to the indices. Doesn't reload the sprites.
function CS.Barotrauma.CharacterInfo.ReloadHeadAttachments() end

function CS.Barotrauma.CharacterInfo.Remove() end

function CS.Barotrauma.CharacterInfo.RemoveSavedStatValuesOnDeath() end

---@param newName string
function CS.Barotrauma.CharacterInfo.Rename(newName) end

---@param str string
---@return string
function CS.Barotrauma.CharacterInfo.ReplaceVars(str) end

---@private
function CS.Barotrauma.CharacterInfo.ResetAttachmentIndices() end

---@private
function CS.Barotrauma.CharacterInfo.ResetLoadedAttachments() end

function CS.Barotrauma.CharacterInfo.ResetName() end

---@param statIdentifier CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterInfo.ResetSavedStatValue(statIdentifier) end

---@param parentElement CS.System.Xml.Linq.XElement
---@param includeInventoryData? boolean
---@param includeHealthData? boolean
---@param includeOrderData? boolean
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CharacterInfo.Save(parentElement, includeInventoryData, includeHealthData, includeOrderData) end

--- Save current orders to the parameter element
---@overload fun(characterInfo: CS.Barotrauma.CharacterInfo, parentElement: CS.System.Xml.Linq.XElement)
function CS.Barotrauma.CharacterInfo.SaveOrderData() end

---@param parentElement CS.System.Xml.Linq.XElement
---@param ... CS.Barotrauma.Order
function CS.Barotrauma.CharacterInfo.SaveOrders(parentElement, ...) end

---@param array CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Color, number>[]
---@param randSync CS.Barotrauma.Rand.RandSync
---@return CS.Microsoft.Xna.Framework.Color
---@return CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Color, number>[]
function CS.Barotrauma.CharacterInfo.SelectRandomColor(array, randSync) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param attachment CS.Barotrauma.WearableSprite
function CS.Barotrauma.CharacterInfo.SetAttachmentEffect(spriteBatch, attachment) end

---@private
---@param randSync CS.Barotrauma.Rand.RandSync
function CS.Barotrauma.CharacterInfo.SetAttachments(randSync) end

---@private
---@param randSync CS.Barotrauma.Rand.RandSync
function CS.Barotrauma.CharacterInfo.SetColors(randSync) end

---@param newExperience integer
function CS.Barotrauma.CharacterInfo.SetExperience(newExperience) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterInfo.SetHeadEffect(spriteBatch) end

function CS.Barotrauma.CharacterInfo.SetNameBasedOnJob() end

---@private
function CS.Barotrauma.CharacterInfo.SetPersonalityTrait() end

---@param skillIdentifier CS.Barotrauma.Identifier
---@param level number
---@param forceNotification? boolean
function CS.Barotrauma.CharacterInfo.SetSkillLevel(skillIdentifier, level, forceNotification) end

--- Copies the up to date skills from the job override (if any) to the actual job.
---@private
function CS.Barotrauma.CharacterInfo.SyncSkillsFromJobOverride() end

--- Try load the name and title of the character based on HumanPrefabIds, which must be set before calling this. If the title is missing and StoreIdentifiers is used, we look up the first one that has one defined, left to right, so specialized merchant NPCs don't need to have a title defined and just fall back to the "base" merchant in their storeidentifier pool.
---@private
function CS.Barotrauma.CharacterInfo.TryLoadNameAndTitle() end

function CS.Barotrauma.CharacterInfo.VerifySpriteTagsLoaded() end

---@class CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu
---@field CharacterInfo CS.Barotrauma.CharacterInfo
---@field HasIcon boolean
---@field HeadSelectionList CS.Barotrauma.GUIListBox
---@field OnHeadSwitch fun(obj: CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu)
---@field OnSliderMoved fun(scrollBar: CS.Barotrauma.GUIScrollBar, barScroll: number): boolean
---@field OnSliderReleased fun(scrollBar: CS.Barotrauma.GUIScrollBar, barScroll: number): boolean
---@field RandomizeButton CS.Barotrauma.GUIButton
---@field private characterSprites CS.Barotrauma.Sprite[]
---@field private headBeforePreview CS.Barotrauma.CharacterInfo.HeadInfo
---@field private parentComponent CS.Barotrauma.GUIComponent
---@field private previewHead CS.Barotrauma.CharacterInfo.HeadInfo
---@overload fun(info: CS.Barotrauma.CharacterInfo, parent: CS.Barotrauma.GUIComponent, hasIcon?: boolean): CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu
CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu = {}

function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.AddToGUIUpdateList() end

---@private
function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.ClearSprites() end

---@private
---@param headPreset CS.Barotrauma.CharacterInfo.HeadPreset
---@return CS.Barotrauma.CharacterInfo.HeadInfo
function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.CreateHeadKeepingCustomization(headPreset) end

function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.Dispose() end

function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.EndHeadPreview() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.OpenHeadSelection(button, userData) end

function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.RecreateFrameContents() end

---@private
---@param scrollBar CS.Barotrauma.GUIScrollBar
---@param type CS.Barotrauma.WearableType
---@return boolean
function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.SwitchAttachment(scrollBar, type) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.SwitchHead(button, obj) end

function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.Update() end

---@private
function CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu.UpdateHeadPreview() end

---@class CS.Barotrauma.CharacterInfo.HeadInfo
---@field BeardElement CS.Barotrauma.ContentXElement
---@field FaceAttachment CS.Barotrauma.ContentXElement
---@field HairElement CS.Barotrauma.ContentXElement
---@field HairIndex integer
---@field HairWithHatElement CS.Barotrauma.ContentXElement
---@field MoustacheElement CS.Barotrauma.ContentXElement
---@field SheetIndex CS.Microsoft.Xna.Framework.Vector2
---@field BeardIndex integer
---@field CharacterInfo CS.Barotrauma.CharacterInfo
---@field FaceAttachmentIndex integer
---@field FacialHairColor CS.Microsoft.Xna.Framework.Color
---@field HairColor CS.Microsoft.Xna.Framework.Color
---@field MoustacheIndex integer
---@field Preset CS.Barotrauma.CharacterInfo.HeadPreset
---@field SkinColor CS.Microsoft.Xna.Framework.Color
---@field private hairWithHatIndex integer | nil
---@overload fun(characterInfo: CS.Barotrauma.CharacterInfo, headPreset: CS.Barotrauma.CharacterInfo.HeadPreset, hairIndex?: integer, beardIndex?: integer, moustacheIndex?: integer, faceAttachmentIndex?: integer): CS.Barotrauma.CharacterInfo.HeadInfo
CS.Barotrauma.CharacterInfo.HeadInfo = {}

function CS.Barotrauma.CharacterInfo.HeadInfo.ResetAttachmentIndices() end

function CS.Barotrauma.CharacterInfo.HeadInfo.SetHairWithHatIndex() end

---@class CS.Barotrauma.CharacterInfo.HeadPreset
---@field MenuCategory CS.Barotrauma.Identifier
---@field Name string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SheetIndex CS.Microsoft.Xna.Framework.Vector2
---@field TagSet fun(): CS.Barotrauma.Identifier
---@field Tags string
---@field private characterInfoPrefab CS.Barotrauma.CharacterInfoPrefab
---@overload fun(charInfoPrefab: CS.Barotrauma.CharacterInfoPrefab, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.CharacterInfo.HeadPreset
CS.Barotrauma.CharacterInfo.HeadPreset = {}

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CharacterInfo.HeadPreset.DetermineTagsFromLegacyFormat(element) end

---@class CS.Barotrauma.CharacterInfoPrefab
---@field Heads CS.Barotrauma.CharacterInfo.HeadPreset[]
---@field MenuCategoryVar CS.Barotrauma.Identifier
---@field Pronouns CS.Barotrauma.Identifier
---@field VarTags table<CS.Barotrauma.Identifier, fun(): CS.Barotrauma.Identifier>
---@overload fun(characterPrefab: CS.Barotrauma.CharacterPrefab, headsElement: CS.Barotrauma.ContentXElement, varsElement: CS.System.Xml.Linq.XElement, menuCategoryElement: CS.System.Xml.Linq.XElement, pronounsElement: CS.System.Xml.Linq.XElement): CS.Barotrauma.CharacterInfoPrefab
CS.Barotrauma.CharacterInfoPrefab = {}

---@param str string
---@param headPreset CS.Barotrauma.CharacterInfo.HeadPreset
---@return string
---@overload fun(str: string, tagSet: (fun(): CS.Barotrauma.Identifier)): string
function CS.Barotrauma.CharacterInfoPrefab.ReplaceVars(str, headPreset) end

---@class CS.Barotrauma.CharacterInventory: CS.Barotrauma.Inventory
--- Can the inventory be accessed by the character itself when the character is still alive (only has an effect if AccessibleWhenAlive false)
---@field AccessibleByOwner boolean
--- Can the inventory be accessed when the character is still alive
---@field AccessibleWhenAlive boolean
---@field CurrentLayout CS.Barotrauma.CharacterInventory.Layout
---@field LimbSlotIcons table<CS.Barotrauma.InvSlotType, CS.Barotrauma.Sprite>
--- Slot type for each inventory slot. Vanilla package has one type for each slot, although it is technically possible to have multiple types for a single slot.
---@field SlotTypes CS.Barotrauma.InvSlotType[]
---@field protected IsEquipped boolean[]
---@field SlotPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field private character CS.Barotrauma.Character
---@field private layout CS.Barotrauma.CharacterInventory.Layout
---@field private personalSlotArea CS.Microsoft.Xna.Framework.Rectangle
---@field private screenResolution CS.Microsoft.Xna.Framework.Point
--- Optimization for fast access of slots by SlotTypes.
---@field private slotsByType table<CS.Barotrauma.InvSlotType, CS.Barotrauma.Inventory.ItemSlot[]>
---@field AnySlot CS.Barotrauma.InvSlotType[]
---@field BagSlot CS.Barotrauma.InvSlotType[]
---@field HandSlots CS.Barotrauma.InvSlotType
---@field HealthInterfaceSlots CS.Barotrauma.InvSlotType
---@field PersonalSlots CS.Barotrauma.InvSlotType
---@field ProstheticSlots CS.Barotrauma.InvSlotType
---@field SlotSize CS.Microsoft.Xna.Framework.Point
---@field private hideSubInventories CS.Barotrauma.Inventory.SlotReference[]
---@field private limbSlotIcons table<CS.Barotrauma.InvSlotType, CS.Barotrauma.Sprite>
---@field private tempHighlightedSubInventorySlots CS.Barotrauma.Inventory.SlotReference[]
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.Character, spawnInitialItems: boolean): CS.Barotrauma.CharacterInventory
CS.Barotrauma.CharacterInventory = {}

function CS.Barotrauma.CharacterInventory.AssignQuickUseNumKeys() end

--- Gives the items in the inventory a chance to release the items they're "forcibly" keeping in the hand slots (see Boolean)), to make room for the item being equipped. A swappable prosthetic for example only ever agrees to stow its equipped tool to make room for handcuffs and nothing else.
---@param itemToEquip CS.Barotrauma.Item
---@param force? boolean
function CS.Barotrauma.CharacterInventory.AttemptToFreeHandsFor(itemToEquip, force) end

---@protected
function CS.Barotrauma.CharacterInventory.CalculateBackgroundFrame() end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.CharacterInventory.CanBeAutoMovedToCorrectSlots(item) end

--- Can the item be put in the inventory in a slot of the specified type (i.e. is there a suitable free slot or a stack the item can be put in).
---@param item CS.Barotrauma.Item
---@param slotType CS.Barotrauma.InvSlotType
---@return boolean
function CS.Barotrauma.CharacterInventory.CanBePut(item, slotType) end

---@param item CS.Barotrauma.Item
---@param i integer
---@param ignoreCondition? boolean
---@param allowReplacingIntactLimb? boolean
---@return boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, i: integer, condition: (number | nil), quality: (integer | nil)): boolean
function CS.Barotrauma.CharacterInventory.CanBePutInSlot(item, i, ignoreCondition, allowReplacingIntactLimb) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Character.InventoryStateEventData
function CS.Barotrauma.CharacterInventory.ClientEventWrite(msg, extraData) end

---@protected
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.CharacterInventory.ControlInput(cam) end

---@protected
---@param slotRange CS.System.Range
function CS.Barotrauma.CharacterInventory.CreateNetworkEvent(slotRange) end

function CS.Barotrauma.CharacterInventory.CreateSlots() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterInventory.DrawOwn(spriteBatch) end

---@param tag CS.Barotrauma.Identifier
---@return CS.Barotrauma.Item
function CS.Barotrauma.CharacterInventory.FindEquippedItemByTag(tag) end

---@param limbSlot CS.Barotrauma.InvSlotType
---@return integer
function CS.Barotrauma.CharacterInventory.FindLimbSlot(limbSlot) end

--- Flash the slots the item is allowed to go in (not taking into account whether there's already something in those slots)
---@param item CS.Barotrauma.Item
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CharacterInventory.FlashAllowedSlots(item, color) end

---@protected
---@param slotIndex integer
---@return CS.Barotrauma.ItemInventory
function CS.Barotrauma.CharacterInventory.GetActiveEquippedSubInventory(slotIndex) end

---@private
---@param item CS.Barotrauma.Item
---@param inWrongSlot boolean
---@return integer
function CS.Barotrauma.CharacterInventory.GetFreeAnySlot(item, inWrongSlot) end

---@param limbSlot CS.Barotrauma.InvSlotType
---@return CS.Barotrauma.Item
function CS.Barotrauma.CharacterInventory.GetItemInLimbSlot(limbSlot) end

---@param limbSlot CS.Barotrauma.InvSlotType
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.CharacterInventory.GetItemsInLimbSlot(limbSlot) end

---@private
---@param item CS.Barotrauma.Item
---@param allowEquip boolean
---@param allowInventorySwap boolean
---@param allowApplyTreatment boolean
---@return CS.Barotrauma.CharacterInventory.QuickUseAction
function CS.Barotrauma.CharacterInventory.GetQuickUseAction(item, allowEquip, allowInventorySwap, allowApplyTreatment) end

---@private
---@param item CS.Barotrauma.Item
---@param slot CS.Barotrauma.VisualSlot
---@param deltaTime number
function CS.Barotrauma.CharacterInventory.HandleButtonEquipStates(item, slot, deltaTime) end

---@param i integer
---@return boolean
function CS.Barotrauma.CharacterInventory.HideSlot(i) end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CharacterInventory.InitProjSpecific(element) end

--- True if the item currently occupies a prosthetic slot and its Wearable has an OnEquippedAsProsthetic sound configured.
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.CharacterInventory.InstalledAsProstheticWithSound(item) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.CharacterInventory.IsAnySlotAvailable(item) end

---@param slotIndex integer
---@return boolean
function CS.Barotrauma.CharacterInventory.IsHandSlot(slotIndex) end

---@param s CS.Barotrauma.InvSlotType
---@return boolean
function CS.Barotrauma.CharacterInventory.IsHandSlotType(s) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.CharacterInventory.IsInHealthInterfaceSlot(item) end

---@param item CS.Barotrauma.Item
---@param limbSlot CS.Barotrauma.InvSlotType
---@return boolean
function CS.Barotrauma.CharacterInventory.IsInLimbSlot(item, limbSlot) end

---@param limbSlot CS.Barotrauma.InvSlotType
---@return boolean
function CS.Barotrauma.CharacterInventory.IsSlotEmpty(limbSlot) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return string[]
function CS.Barotrauma.CharacterInventory.ParseSlotTypes(element) end

---@param items fun(): CS.Barotrauma.Item
---@param success? boolean
function CS.Barotrauma.CharacterInventory.PlayInventorySound(items, success) end

---@protected
---@param item CS.Barotrauma.Item
---@param i integer
---@param user CS.Barotrauma.Character
---@param removeItem? boolean
---@param createNetworkEvent? boolean
---@param triggerOnInsertedEffects? boolean
function CS.Barotrauma.CharacterInventory.PutItem(item, i, user, removeItem, createNetworkEvent, triggerOnInsertedEffects) end

---@private
---@param item CS.Barotrauma.Item
---@param allowEquip boolean
---@param allowInventorySwap boolean
---@param allowApplyTreatment boolean
---@param action CS.Barotrauma.CharacterInventory.QuickUseAction | nil
---@param playSound? boolean
function CS.Barotrauma.CharacterInventory.QuickUseItem(item, allowEquip, allowInventorySwap, allowApplyTreatment, action, playSound) end

function CS.Barotrauma.CharacterInventory.RefreshSlotPositions() end

---@param item CS.Barotrauma.Item
---@overload fun(item: CS.Barotrauma.Item, tryEquipFromSameStack: boolean)
function CS.Barotrauma.CharacterInventory.RemoveItem(item) end

---@private
---@param layout CS.Barotrauma.CharacterInventory.Layout
function CS.Barotrauma.CharacterInventory.SetSlotPositions(layout) end

---@private
---@param slotRef CS.Barotrauma.Inventory.SlotReference
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
---@param hideSubInventories CS.Barotrauma.Inventory.SlotReference[]
---@param isEquippedSubInventory boolean
function CS.Barotrauma.CharacterInventory.ShowSubInventory(slotRef, deltaTime, cam, hideSubInventories, isEquippedSubInventory) end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param allowedSlots fun(): CS.Barotrauma.InvSlotType
---@param createNetworkEvent? boolean
---@param ignoreCondition? boolean
---@param triggerOnInsertedEffects? boolean
---@param ignoreStuckInHand? boolean
---@param allowReplacingIntactLimb? boolean
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, index: integer, allowSwapping: boolean, allowCombine: boolean, user: CS.Barotrauma.Character, createNetworkEvent?: boolean, ignoreCondition?: boolean, triggerOnInsertedEffects?: boolean, ignoreStuckInHand?: boolean, allowReplacingIntactLimb?: boolean): boolean
function CS.Barotrauma.CharacterInventory.TryPutItem(item, user, allowedSlots, createNetworkEvent, ignoreCondition, triggerOnInsertedEffects, ignoreStuckInHand, allowReplacingIntactLimb) end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param allowedSlots fun(): CS.Barotrauma.InvSlotType
---@param createNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.CharacterInventory.TryPutItemWithAutoEquipCheck(item, user, allowedSlots, createNetworkEvent) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
---@param isSubInventory? boolean
function CS.Barotrauma.CharacterInventory.Update(deltaTime, cam, isSubInventory) end

function CS.Barotrauma.CharacterInventory.UpdateSlotInput() end

---@enum CS.Barotrauma.CharacterInventory.AccessLevel
CS.Barotrauma.CharacterInventory.AccessLevel = {
    OnlyIfIncapacitated = 0,
    AllowBotsAndPets = 1,
    AllowFriendly = 2,
}

---@enum CS.Barotrauma.CharacterInventory.Layout
CS.Barotrauma.CharacterInventory.Layout = {
    Default = 0,
    Left = 1,
    Right = 2,
    Center = 3,
}

---@enum CS.Barotrauma.CharacterInventory.QuickUseAction
CS.Barotrauma.CharacterInventory.QuickUseAction = {
    None = 0,
    Equip = 1,
    Unequip = 2,
    Drop = 3,
    TakeFromContainer = 4,
    TakeFromCharacter = 5,
    PutToContainer = 6,
    PutToCharacter = 7,
    PutToEquippedItem = 8,
    UseTreatment = 9,
    OpenProstheticInterface = 10,
}

--- Contains character data that should be editable in the character editor.
---@class CS.Barotrauma.CharacterParams: CS.Barotrauma.EditableParams
--- Parameters for EnemyAIController. Not used by HumanAIController.
---@field AI CS.Barotrauma.CharacterParams.AIParams
---@field AISlowTurretPriority number
---@field AITurretPriority number
---@field BleedParticleAir string
---@field BleedParticleMultiplier number
---@field BleedParticleWater string
---@field BloodDecal CS.Barotrauma.Identifier
---@field CanClimb boolean
---@field CanEat boolean
---@field CanInteract boolean
---@field CanSpeak boolean
---@field DeadBuoyancyMultiplier number
---@field DeconstructTimeMultiplier number
---@field DespawnContainer CS.Barotrauma.Identifier
---@field DisableDistance number
---@field DisplayName string
---@field DistantSonarRange number
---@field DrawLast boolean
---@field EatingSpeed number
---@field ForceOffensiveCombatBehavior boolean
---@field ForceSlowClimbing boolean
---@field Group CS.Barotrauma.Identifier
---@field HasInfo boolean
---@field Health CS.Barotrauma.CharacterParams.HealthParams
---@field HideInSonar boolean
---@field HideInThermalGoggles boolean
---@field HumanAIIdleBehavior CS.Barotrauma.AIObjectiveIdle.BehaviorType
---@field Humanoid boolean
---@field Husk boolean
---@field HuskedSpecies CS.Barotrauma.Identifier
---@field IsMachine boolean
---@field IsPet boolean
---@field MainElement CS.Barotrauma.ContentXElement
---@field MusicCommonness number
---@field MusicRangeMultiplier number
---@field MusicType CS.Barotrauma.Identifier
---@field NeedsAir boolean
---@field NeedsWater boolean
---@field Noise number
---@field NonHuskedSpecies CS.Barotrauma.Identifier
---@field PathFinderPriority number
---@field ShowHealthBar boolean
---@field SimplePhysicsDistanceIndoors number
---@field SimplePhysicsDistanceOffscreen number
---@field SimplePhysicsDistanceOutdoors number
---@field SonarDisruption number
---@field SoundInterval number
---@field SpeciesName CS.Barotrauma.Identifier
---@field SpeciesTranslationOverride CS.Barotrauma.Identifier
---@field Tags string
---@field UnlockKillAchievementForWholeCrew boolean
---@field UseBossHealthBar boolean
---@field UseHumanAI boolean
---@field UseHuskAppendage boolean
---@field UsePathFinding boolean
---@field VariantFile CS.System.Xml.Linq.XDocument
---@field Visibility number
---@field BloodEmitters CS.Barotrauma.CharacterParams.ParticleParams[]
---@field DamageEmitters CS.Barotrauma.CharacterParams.ParticleParams[]
---@field File CS.Barotrauma.CharacterFile
---@field GibEmitters CS.Barotrauma.CharacterParams.ParticleParams[]
---@field Inventories CS.Barotrauma.CharacterParams.InventoryParams[]
---@field Sounds CS.Barotrauma.CharacterParams.SoundParams[]
---@field SubParams CS.Barotrauma.CharacterParams.SubParam[]
---@field private tags fun(): CS.Barotrauma.Identifier
---@overload fun(file: CS.Barotrauma.CharacterFile): CS.Barotrauma.CharacterParams
CS.Barotrauma.CharacterParams = {}

function CS.Barotrauma.CharacterParams.AddBloodEmitter() end

function CS.Barotrauma.CharacterParams.AddDamageEmitter() end

---@private
---@param type string
function CS.Barotrauma.CharacterParams.AddEmitter(type) end

function CS.Barotrauma.CharacterParams.AddGibEmitter() end

function CS.Barotrauma.CharacterParams.AddInventory() end

---@return boolean
function CS.Barotrauma.CharacterParams.AddSound() end

---@param editor CS.Barotrauma.ParamsEditor
---@param alsoChildren? boolean
---@param recursive? boolean
---@param space? integer
function CS.Barotrauma.CharacterParams.AddToEditor(editor, alsoChildren, recursive, space) end

---@param group1 CS.Barotrauma.Identifier
---@param group2 CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CharacterParams.CompareGroup(group1, group2) end

---@protected
function CS.Barotrauma.CharacterParams.CreateSubParams() end

---@param variantXML CS.Barotrauma.ContentXElement
---@param baseXML CS.Barotrauma.ContentXElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CharacterParams.CreateVariantXml(variantXML, baseXML) end

---@param element CS.System.Xml.Linq.XElement
---@param alsoChildren? boolean
---@param recursive? boolean
---@param loadDefaultValues? boolean
---@return boolean
function CS.Barotrauma.CharacterParams.Deserialize(element, alsoChildren, recursive, loadDefaultValues) end

---@protected
---@return string
function CS.Barotrauma.CharacterParams.GetName() end

---@param tag CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CharacterParams.HasTag(tag) end

---@return boolean
function CS.Barotrauma.CharacterParams.Load() end

---@param emitter CS.Barotrauma.CharacterParams.ParticleParams
---@return boolean
function CS.Barotrauma.CharacterParams.RemoveBloodEmitter(emitter) end

---@param emitter CS.Barotrauma.CharacterParams.ParticleParams
---@return boolean
function CS.Barotrauma.CharacterParams.RemoveDamageEmitter(emitter) end

---@param emitter CS.Barotrauma.CharacterParams.ParticleParams
---@return boolean
function CS.Barotrauma.CharacterParams.RemoveGibEmitter(emitter) end

---@param inventory CS.Barotrauma.CharacterParams.InventoryParams
---@return boolean
function CS.Barotrauma.CharacterParams.RemoveInventory(inventory) end

---@param soundParams CS.Barotrauma.CharacterParams.SoundParams
---@return boolean
function CS.Barotrauma.CharacterParams.RemoveSound(soundParams) end

---@param forceReload? boolean
---@return boolean
function CS.Barotrauma.CharacterParams.Reset(forceReload) end

---@param fileNameWithoutExtension string
---@return boolean
function CS.Barotrauma.CharacterParams.Save(fileNameWithoutExtension) end

---@param element CS.System.Xml.Linq.XElement
---@param alsoChildren? boolean
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.CharacterParams.Serialize(element, alsoChildren, recursive) end

---@protected
---@generic T
---@param generic0 userdata
---@param subParam T
---@param collection T[]
---@return boolean
function CS.Barotrauma.CharacterParams.RemoveSubParam(generic0, subParam, collection) end

---@protected
---@generic T
---@param generic0 userdata
---@param element CS.Barotrauma.ContentXElement
---@param constructor fun(arg1: CS.Barotrauma.ContentXElement, arg2: CS.Barotrauma.CharacterParams): T
---@param collection T[]
---@param filter fun(arg: T[]): boolean
---@return boolean
---@return T
function CS.Barotrauma.CharacterParams.TryAddSubParam(generic0, element, constructor, collection, filter) end

---@class CS.Barotrauma.CharacterParams.AIParams: CS.Barotrauma.CharacterParams.SubParam
---@field AggressionCumulation number
---@field AggressionGreed number
---@field AggressionHurt number
---@field AggressiveBoarding boolean
---@field AttackWhenProvoked boolean
---@field AvoidAbyss boolean
---@field AvoidGunfire boolean
---@field AvoidTime number
---@field CanOpenDoors boolean
---@field CombatStrength number
---@field DamageThreshold number
---@field EnforceAggressiveBehaviorForMissions boolean
---@field FleeHealthThreshold number
---@field Hearing number
---@field IdleStandStillDuration CS.Microsoft.Xna.Framework.Vector2
---@field IdleStandStillInterval CS.Microsoft.Xna.Framework.Vector2
---@field KeepDoorsClosed boolean
---@field MaxAggression number
---@field MaxPerceptionDistance number
---@field MinFleeTime number
---@field Name string
---@field PatrolDry boolean
---@field PatrolFlooded boolean
---@field PlayDeadProbability number
---@field RandomAttack boolean
---@field Sight number
---@field StartAggression number
---@field StayInAbyss boolean
---@field TargetOuterWalls boolean
---@field Targets fun(): CS.Barotrauma.CharacterParams.TargetParams
---@field UsePathFindingToGetInside boolean
---@field WallTargetingMethod CS.Barotrauma.WallTargetingMethod
---@field IsPet boolean
---@field private targets CS.Barotrauma.CharacterParams.TargetParams[]
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.CharacterParams): CS.Barotrauma.CharacterParams.AIParams
CS.Barotrauma.CharacterParams.AIParams = {}

---@private
---@param targetElement CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.AddTarget(targetElement) end

---@param target CS.Barotrauma.Identifier
---@return CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(target: CS.Barotrauma.Character): CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(targetParams: (fun(): CS.Barotrauma.CharacterParams.TargetParams)): CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.GetHighestPriorityTarget(target) end

---@param predicate fun(arg: CS.Barotrauma.CharacterParams.TargetParams): boolean
---@return fun(): CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.GetMatchingTargets(predicate) end

---@param target CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(target: CS.Barotrauma.Character): fun(): CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.GetTargets(target) end

---@param tag string
---@return boolean
---@overload fun(tag: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.CharacterParams.AIParams.HasTag(tag) end

---@param target CS.Barotrauma.CharacterParams.TargetParams
---@return boolean
function CS.Barotrauma.CharacterParams.AIParams.RemoveTarget(target) end

---@return boolean
---@return CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.TryAddEmptyTarget() end

---@param tag string
---@param state CS.Barotrauma.AIState
---@param priority number
---@return boolean
---@return CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(tag: CS.Barotrauma.Identifier, state: CS.Barotrauma.AIState, priority: number): boolean, CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.TryAddNewTarget(tag, state, priority) end

---@private
---@param targetElement CS.Barotrauma.ContentXElement
---@return boolean
---@return CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.TryAddTarget(targetElement) end

---@param target CS.Barotrauma.Identifier
---@return boolean
---@return CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(target: CS.Barotrauma.Character): boolean, CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(tags: (fun(): CS.Barotrauma.Identifier)): boolean, CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.TryGetHighestPriorityTarget(target) end

---@param target CS.Barotrauma.Identifier
---@return boolean
---@return fun(): CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(target: CS.Barotrauma.Character): boolean, fun(): CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.CharacterParams.AIParams.TryGetTargets(target) end

---@class CS.Barotrauma.CharacterParams.HealthParams: CS.Barotrauma.CharacterParams.SubParam
---@field AllowSeveringLegs boolean
---@field ApplyAfflictionColors boolean
---@field ApplyMovementPenalties boolean
---@field BleedingReduction number
---@field BurnReduction number
---@field ConstantHealthRegeneration number
---@field CrushDepth number
---@field DieFromBeheading boolean
---@field DoesBleed boolean
---@field EmpVulnerability number
---@field HealthRegenerationWhenEating number
---@field Immunities string
---@field ImmunityIdentifiers fun(): CS.Barotrauma.Identifier
---@field Name string
---@field PoisonImmunity boolean
---@field PoisonVulnerability number
---@field StunImmunity boolean
---@field UseHealthWindow boolean
---@field Vitality number
---@field private _immunityIdentifiers fun(): CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.CharacterParams): CS.Barotrauma.CharacterParams.HealthParams
CS.Barotrauma.CharacterParams.HealthParams = {}

---@class CS.Barotrauma.CharacterParams.InventoryParams: CS.Barotrauma.CharacterParams.SubParam
---@field AccessibleWhenAlive boolean
---@field Commonness number
---@field Items CS.Barotrauma.CharacterParams.InventoryParams.InventoryItem[]
---@field Name string
---@field Slots string
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.CharacterParams): CS.Barotrauma.CharacterParams.InventoryParams
CS.Barotrauma.CharacterParams.InventoryParams = {}

---@param identifier string
function CS.Barotrauma.CharacterParams.InventoryParams.AddItem(identifier) end

---@param item CS.Barotrauma.CharacterParams.InventoryParams.InventoryItem
---@return boolean
function CS.Barotrauma.CharacterParams.InventoryParams.RemoveItem(item) end

---@class CS.Barotrauma.CharacterParams.InventoryParams.InventoryItem: CS.Barotrauma.CharacterParams.SubParam
---@field Identifier string
---@field Name string
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.CharacterParams): CS.Barotrauma.CharacterParams.InventoryParams.InventoryItem
CS.Barotrauma.CharacterParams.InventoryParams.InventoryItem = {}

---@class CS.Barotrauma.CharacterParams.ParticleParams: CS.Barotrauma.CharacterParams.SubParam
---@field AngleMax number
---@field AngleMin number
---@field CopyEntityAngle boolean
---@field EmitInterval number
---@field HighQualityCollisionDetection boolean
---@field Name string
---@field Particle string
---@field ParticleAmount integer
---@field ParticlesPerSecond integer
---@field ScaleMax number
---@field ScaleMin number
---@field VelocityMax number
---@field VelocityMin number
---@field private name string
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.CharacterParams): CS.Barotrauma.CharacterParams.ParticleParams
CS.Barotrauma.CharacterParams.ParticleParams = {}

---@class CS.Barotrauma.CharacterParams.SoundParams: CS.Barotrauma.CharacterParams.SubParam
---@field File string
---@field Name string
---@field Range number
---@field State CS.Barotrauma.CharacterSound.SoundType
---@field TagSet fun(): CS.Barotrauma.Identifier
---@field Tags string
---@field Volume number
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.CharacterParams): CS.Barotrauma.CharacterParams.SoundParams
CS.Barotrauma.CharacterParams.SoundParams = {}

---@class CS.Barotrauma.CharacterParams.SubParam
---@field Character CS.Barotrauma.CharacterParams
---@field Element CS.Barotrauma.ContentXElement
---@field Name string
---@field SerializableEntityEditor CS.Barotrauma.SerializableEntityEditor
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SubParams CS.Barotrauma.CharacterParams.SubParam[]
CS.Barotrauma.CharacterParams.SubParam = {}

---@param editor CS.Barotrauma.ParamsEditor
---@param recursive? boolean
---@param space? integer
---@param titleFont CS.Barotrauma.GUIFont
function CS.Barotrauma.CharacterParams.SubParam.AddToEditor(editor, recursive, space, titleFont) end

---@protected
---@param name string
---@param ... any
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterParams.SubParam.CreateElement(name, ...) end

---@param recursive? boolean
---@return boolean
function CS.Barotrauma.CharacterParams.SubParam.Deserialize(recursive) end

function CS.Barotrauma.CharacterParams.SubParam.Reset() end

---@param recursive? boolean
---@return boolean
function CS.Barotrauma.CharacterParams.SubParam.Serialize(recursive) end

---@protected
---@generic T
---@param generic0 userdata
---@param subParam T
---@param collection T[]
---@return boolean
function CS.Barotrauma.CharacterParams.SubParam.RemoveSubParam(generic0, subParam, collection) end

---@class CS.Barotrauma.CharacterParams.TargetParams: CS.Barotrauma.CharacterParams.SubParam
---@field AttackDistance number
---@field AttackPattern CS.Barotrauma.AttackPattern
---@field CircleMaxRandomOffset number
---@field CircleRandomRotationFactor number
---@field CircleRotationSpeed number
---@field CircleStartDistance number
---@field CircleStrikeDistanceMultiplier number
---@field Conditionals CS.Barotrauma.PropertyConditional[]
---@field DynamicCircleRotationSpeed boolean
---@field GroupRadius number
---@field IgnoreContained boolean
---@field IgnoreIfNotInSameSub boolean
---@field IgnoreIncapacitated boolean
---@field IgnoreInside boolean
---@field IgnoreOutside boolean
---@field IgnoreTargetInside boolean
---@field IgnoreTargetOutside boolean
---@field IgnoreTargetSize boolean
---@field MaxGroupSize integer
---@field MaxPerceptionDistance number
---@field MinGroupSize integer
---@field Name string
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field PerceptionDistanceMultiplier number
---@field PrioritizeSubCenter boolean
---@field Priority number
---@field ReactDistance number
---@field State CS.Barotrauma.AIState
---@field SweepDistance number
---@field SweepSpeed number
---@field SweepStrength number
---@field Tag CS.Barotrauma.Identifier
---@field Threshold number
---@field ThresholdMax number
---@field ThresholdMin number
---@field Timer number
---@overload fun(element: CS.Barotrauma.ContentXElement, character: CS.Barotrauma.CharacterParams): CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(tag: string, state: CS.Barotrauma.AIState, priority: number, character: CS.Barotrauma.CharacterParams): CS.Barotrauma.CharacterParams.TargetParams
CS.Barotrauma.CharacterParams.TargetParams = {}

---@param character CS.Barotrauma.CharacterParams
---@param tag CS.Barotrauma.Identifier
---@param state CS.Barotrauma.AIState
---@param priority number
---@return CS.Barotrauma.ContentXElement
---@overload fun(character: CS.Barotrauma.CharacterParams, tag: string, state: CS.Barotrauma.AIState, priority: number): CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterParams.TargetParams.CreateNewElement(character, tag, state, priority) end

---@class CS.Barotrauma.CharacterPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field CharacterInfoPrefab CS.Barotrauma.CharacterInfoPrefab
---@field ConfigElement CS.Barotrauma.ContentXElement
---@field ConfigElements fun(): CS.Barotrauma.ContentXElement
---@field Group CS.Barotrauma.Identifier
---@field HasCharacterInfo boolean
---@field HumanConfigFile CS.Barotrauma.CharacterFile
---@field HumanPrefab CS.Barotrauma.CharacterPrefab
---@field Name string
---@field ParentPrefab CS.Barotrauma.CharacterPrefab
---@field VariantOf CS.Barotrauma.Identifier
---@field private originalElement CS.Barotrauma.ContentXElement
---@field HumanGroup CS.Barotrauma.Identifier
---@field HumanSpeciesName CS.Barotrauma.Identifier
---@field Prefabs fun(): CS.Barotrauma.CharacterPrefab
---@overload fun(mainElement: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.CharacterFile): CS.Barotrauma.CharacterPrefab
CS.Barotrauma.CharacterPrefab = {}

---@param mainElement CS.System.Xml.Linq.XElement
---@param file CS.Barotrauma.CharacterFile
---@return boolean
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterPrefab.CheckSpeciesName(mainElement, file) end

function CS.Barotrauma.CharacterPrefab.Dispose() end

---@param predicate fun(obj: CS.Barotrauma.CharacterPrefab): boolean
---@return CS.Barotrauma.CharacterPrefab
function CS.Barotrauma.CharacterPrefab.Find(predicate) end

---@param filePath string
---@return CS.Barotrauma.CharacterPrefab
function CS.Barotrauma.CharacterPrefab.FindByFilePath(filePath) end

---@param speciesName CS.Barotrauma.Identifier
---@return CS.Barotrauma.CharacterPrefab
function CS.Barotrauma.CharacterPrefab.FindBySpeciesName(speciesName) end

---@param speciesName CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterPrefab.GetBaseCharacterSpeciesName(speciesName) end

---@param parent CS.Barotrauma.CharacterPrefab
function CS.Barotrauma.CharacterPrefab.InheritFrom(parent) end

---@param speciesNameOrGroup CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CharacterPrefab.MatchesSpeciesNameOrGroup(speciesNameOrGroup) end

---@private
function CS.Barotrauma.CharacterPrefab.ParseConfigElement() end

---@param element CS.System.Xml.Linq.XElement
---@param file CS.Barotrauma.CharacterFile
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterPrefab.ParseName(element, file) end

---@class CS.Barotrauma.CharacterSound
---@field IgnoreMuffling boolean
---@field Range number
---@field Sound CS.Barotrauma.Sounds.Sound
---@field TagSet fun(): CS.Barotrauma.Identifier
---@field Type CS.Barotrauma.CharacterSound.SoundType
---@field Volume number
---@field Params CS.Barotrauma.CharacterParams.SoundParams
---@field private roundSound CS.Barotrauma.RoundSound
---@overload fun(soundParams: CS.Barotrauma.CharacterParams.SoundParams): CS.Barotrauma.CharacterSound
CS.Barotrauma.CharacterSound = {}

---@enum CS.Barotrauma.CharacterSound.SoundType
CS.Barotrauma.CharacterSound.SoundType = {
    Idle = 0,
    Attack = 1,
    Die = 2,
    Damage = 3,
    Happy = 4,
    Unhappy = 5,
}

---@class CS.Barotrauma.CharacterStateInfo: CS.Barotrauma.PosInfo
---@field Animation CS.Barotrauma.AnimController.Animation
---@field Direction CS.Barotrauma.Direction
---@field IgnorePlatforms boolean
---@field SelectedCharacter CS.Barotrauma.Character
---@field SelectedItem CS.Barotrauma.Item
---@field SelectedSecondaryItem CS.Barotrauma.Item
---@field TargetMovement CS.Microsoft.Xna.Framework.Vector2
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, rotation: (number | nil), ID: integer, dir: CS.Barotrauma.Direction, selectedCharacter: CS.Barotrauma.Character, selectedItem: CS.Barotrauma.Item, selectedSecondaryItem: CS.Barotrauma.Item, targetMovement: CS.Microsoft.Xna.Framework.Vector2, animation?: CS.Barotrauma.AnimController.Animation, ignorePlatforms?: boolean): CS.Barotrauma.CharacterStateInfo
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, rotation: (number | nil), velocity: CS.Microsoft.Xna.Framework.Vector2, angularVelocity: (number | nil), time: number, dir: CS.Barotrauma.Direction, selectedCharacter: CS.Barotrauma.Character, selectedItem: CS.Barotrauma.Item, selectedSecondaryItem: CS.Barotrauma.Item, targetMovement: CS.Microsoft.Xna.Framework.Vector2, animation?: CS.Barotrauma.AnimController.Animation, ignorePlatforms?: boolean): CS.Barotrauma.CharacterStateInfo
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, rotation: (number | nil), velocity: CS.Microsoft.Xna.Framework.Vector2, angularVelocity: (number | nil), ID: integer, time: number, dir: CS.Barotrauma.Direction, selectedCharacter: CS.Barotrauma.Character, selectedItem: CS.Barotrauma.Item, selectedSecondaryItem: CS.Barotrauma.Item, targetMovement: CS.Microsoft.Xna.Framework.Vector2, animation?: CS.Barotrauma.AnimController.Animation, ignorePlatforms?: boolean): CS.Barotrauma.CharacterStateInfo
CS.Barotrauma.CharacterStateInfo = {}

---@class CS.Barotrauma.CharacterTalent
---@field Character CS.Barotrauma.Character
---@field DebugIdentifier string
---@field UnlockedRecipes CS.Barotrauma.Identifier[]
---@field UnlockedStoreItems CS.Barotrauma.Identifier[]
---@field AddedThisRound boolean
---@field Prefab CS.Barotrauma.TalentPrefab
---@field private characterAbilityGroupEffectDictionary table<CS.Barotrauma.AbilityEffectType, CS.Barotrauma.Abilities.CharacterAbilityGroupEffect[]>
---@field private characterAbilityGroupIntervals CS.Barotrauma.Abilities.CharacterAbilityGroupInterval[]
---@field private checkedNonStackableTalents fun(): CS.Barotrauma.Identifier
---@overload fun(talentPrefab: CS.Barotrauma.TalentPrefab, character: CS.Barotrauma.Character): CS.Barotrauma.CharacterTalent
CS.Barotrauma.CharacterTalent = {}

---@param addingFirstTime boolean
function CS.Barotrauma.CharacterTalent.ActivateTalent(addingFirstTime) end

---@param characterAbilityGroup CS.Barotrauma.Abilities.CharacterAbilityGroupEffect
---@param abilityEffectType? CS.Barotrauma.AbilityEffectType
function CS.Barotrauma.CharacterTalent.AddAbilityGroupEffect(characterAbilityGroup, abilityEffectType) end

---@param abilityEffectType CS.Barotrauma.AbilityEffectType
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.CharacterTalent.CheckTalent(abilityEffectType, abilityObject) end

---@param crew fun(): CS.Barotrauma.Character
---@param type CS.Barotrauma.AbilityEffectType
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.CharacterTalent.CheckTalentsForCrew(crew, type, abilityObject) end

---@private
---@param abilityGroup CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterTalent.LoadAbilityGroupEffect(abilityGroup) end

---@private
---@param abilityGroup CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterTalent.LoadAbilityGroupInterval(abilityGroup) end

---@param characterTalent CS.Barotrauma.CharacterTalent
---@param abilityEffectTypeString string
---@return CS.Barotrauma.AbilityEffectType
function CS.Barotrauma.CharacterTalent.ParseAbilityEffectType(characterTalent, abilityEffectTypeString) end

--- Same as AbilityObject), but without side effects, see AbilityObject).
---@param abilityEffectType CS.Barotrauma.AbilityEffectType
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.CharacterTalent.PreviewTalentEffects(abilityEffectType, abilityObject) end

---@param deltaTime number
function CS.Barotrauma.CharacterTalent.UpdateTalent(deltaTime) end

---@enum CS.Barotrauma.CharacterTeamType
CS.Barotrauma.CharacterTeamType = {
    None = 0,
    Team1 = 1,
    Team2 = 2,
    FriendlyNPC = 3,
}

---@enum CS.Barotrauma.CharacterType
CS.Barotrauma.CharacterType = {
    Bot = 1,
    Player = 2,
    Both = 3,
}

---@class CS.Barotrauma.ChatBox
---@field private ChatModeDropDown CS.Barotrauma.GUIDropDown
---@field GUIFrame CS.Barotrauma.GUIFrame
---@field InputBox CS.Barotrauma.GUITextBox
---@field IsSinglePlayer boolean
---@field OnEnterMessage fun(textBox: CS.Barotrauma.GUITextBox, text: string): boolean
---@field ToggleButton CS.Barotrauma.GUIButton
---@field ToggleOpen boolean
---@field ChatManager CS.Barotrauma.ChatManager
---@field CloseAfterMessageSent boolean
---@field private _toggleOpen boolean
---@field private channelMemPending boolean
---@field private channelPickerContent CS.Barotrauma.GUILayoutGroup
---@field private channelSettingsFrame CS.Barotrauma.GUIFrame
---@field private channelText CS.Barotrauma.GUITextBox
---@field private chatBox CS.Barotrauma.GUIListBox
---@field private hideableElements CS.Barotrauma.GUIFrame
---@field private memButton CS.Barotrauma.GUIButton
---@field private openState number
---@field private popupMessageOffset integer
---@field private popupMessages CS.Barotrauma.GUIComponent[]
---@field private prevRadio CS.Barotrauma.Items.Components.WifiComponent
---@field private prevUIScale number
---@field private radioJammedWarning CS.Barotrauma.GUITextBlock
---@field private screenResolution CS.Microsoft.Xna.Framework.Point
---@field private showNewMessagesButton CS.Barotrauma.GUIButton
---@field private toggleButton CS.Barotrauma.GUIButton
---@field private PopupMessageDuration number
---@field PreferChatBoxOpen boolean
---@field RadioChatString string
---@field ToggleButtonWidthRaw integer
---@overload fun(parent: CS.Barotrauma.GUIComponent, isSinglePlayer: boolean): CS.Barotrauma.ChatBox
CS.Barotrauma.ChatBox = {}

---@param message CS.Barotrauma.Networking.ChatMessage
function CS.Barotrauma.ChatBox.AddMessage(message) end

---@overload fun(inputBox: CS.Barotrauma.GUITextBox, selectInputBox: boolean, chatKeyStates: CS.Barotrauma.ChatBox.ChatKeyStates)
function CS.Barotrauma.ChatBox.ApplySelectionInputs() end

function CS.Barotrauma.ChatBox.AutoHideChatBox() end

---@return CS.Barotrauma.ChatBox
function CS.Barotrauma.ChatBox.GetChatBox() end

function CS.Barotrauma.ChatBox.ResetChatBoxOpenState() end

function CS.Barotrauma.ChatBox.ResetOpenState() end

---@private
---@param channel integer
---@param setText boolean
function CS.Barotrauma.ChatBox.SetChannel(channel, setText) end

---@private
---@param index integer
---@param channel integer
function CS.Barotrauma.ChatBox.SetChannelMemory(index, channel) end

---@private
---@param isOpen boolean
function CS.Barotrauma.ChatBox.SetChatBoxOpen(isOpen) end

---@private
---@param value boolean
function CS.Barotrauma.ChatBox.SetOpen(value) end

---@private
---@param value boolean
---@param setPreference? boolean
function CS.Barotrauma.ChatBox.SetToggleOpenState(value, setPreference) end

---@private
function CS.Barotrauma.ChatBox.SetUILayout() end

---@param visible boolean
function CS.Barotrauma.ChatBox.SetVisibility(visible) end

function CS.Barotrauma.ChatBox.Toggle() end

---@param textBox CS.Barotrauma.GUITextBox
---@param text string
---@return boolean
function CS.Barotrauma.ChatBox.TypingChatMessage(textBox, text) end

---@param deltaTime number
function CS.Barotrauma.ChatBox.Update(deltaTime) end

---@private
---@param message CS.Barotrauma.GUIComponent
---@param animDuration number
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.ChatBox.UpdateMessageAnimation(message, animDuration) end

---@class CS.Barotrauma.ChatBox.ChatKeyStates
---@field ActiveChatKeyHit boolean
---@field AnyHit boolean
---@field LocalChatKeyHit boolean
---@field RadioChatKeyHit boolean
---@overload fun(active: boolean, local: boolean, radio: boolean): CS.Barotrauma.ChatBox.ChatKeyStates
CS.Barotrauma.ChatBox.ChatKeyStates = {}

---@return CS.System.ValueTuple<boolean, boolean, boolean>
function CS.Barotrauma.ChatBox.ChatKeyStates.Deconstruct() end

---@return CS.Barotrauma.ChatBox.ChatKeyStates
function CS.Barotrauma.ChatBox.ChatKeyStates.GetChatKeyStates() end

--- A class used for handling special key actions in chat boxes. For example tab completion or up/down arrow key history.
---@class CS.Barotrauma.ChatManager
---@field private index integer
---@field private localChanges string[]
---@field private loop boolean
---@field private maxCount integer
---@field private messageList string[]
---@field private registers CS.Barotrauma.GUITextBox[]
---@overload fun(): CS.Barotrauma.ChatManager
---@overload fun(loop: boolean, maxCount: integer): CS.Barotrauma.ChatManager
CS.Barotrauma.ChatManager = {}

--- Call this function whenever we should stop doing special stuff and return normal behavior. For example when you deselect the chat box.
function CS.Barotrauma.ChatManager.Clear() end

--- Registers special input actions to the selected input field
---@param element CS.Barotrauma.GUITextBox
---@param manager CS.Barotrauma.ChatManager
function CS.Barotrauma.ChatManager.RegisterKeys(element, manager) end

---@private
---@param direction CS.Barotrauma.ChatManager.Direction
---@param original string
---@return string
function CS.Barotrauma.ChatManager.SelectMessage(direction, original) end

---@param message string
function CS.Barotrauma.ChatManager.Store(message) end

---@enum CS.Barotrauma.ChatManager.Direction
CS.Barotrauma.ChatManager.Direction = {
    Other = 0,
    Up = 1,
    Down = -1,
}

---@enum CS.Barotrauma.ChatMode
CS.Barotrauma.ChatMode = {
    None = 0,
    Local = 1,
    Radio = 2,
}
