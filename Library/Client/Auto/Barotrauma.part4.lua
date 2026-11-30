---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.EventEditorScreen: CS.Barotrauma.EditorScreen
---@field Cam CS.Barotrauma.Camera
---@field ConversationMode boolean
---@field DrawnTooltip string
---@field private GuiFrame CS.Barotrauma.GUIFrame
---@field private conversationModeBox CS.Barotrauma.GUITickBox
---@field private dragOffset CS.Microsoft.Xna.Framework.Vector2
---@field private draggedNode CS.Barotrauma.EditorNode
---@field private isTraitorEventBox CS.Barotrauma.GUITickBox
---@field private languageDropdown CS.Barotrauma.GUIDropDown
---@field private lastTestParam CS.Barotrauma.OutpostGenerationParams
---@field private lastTestType CS.Barotrauma.LocationType
---@field private markedNodes table<CS.Barotrauma.EditorNode, CS.Microsoft.Xna.Framework.Vector2>
---@field private originalLanguage CS.Barotrauma.LanguageIdentifier
---@field private screenResolution CS.Microsoft.Xna.Framework.Point
---@field private selectedNodes CS.Barotrauma.EditorNode[]
---@field DraggedConnection CS.Barotrauma.EventEditorNodeConnection
---@field DraggingPosition CS.Microsoft.Xna.Framework.Vector2
---@field private hiddenNodesInConversationMode fun(): CS.Barotrauma.EditorNode
---@field nodeList CS.Barotrauma.EditorNode[]
---@field private projectName string
---@overload fun(): CS.Barotrauma.EventEditorScreen
CS.Barotrauma.EventEditorScreen = {}

---@private
---@param type CS.System.Type
---@return boolean
function CS.Barotrauma.EventEditorScreen.AddAction(type) end

---@private
---@param type CS.System.Type
---@return boolean
function CS.Barotrauma.EventEditorScreen.AddSpecial(type) end

function CS.Barotrauma.EventEditorScreen.AddToGUIUpdateList() end

---@private
---@param type CS.System.Type
---@return boolean
function CS.Barotrauma.EventEditorScreen.AddValue(type) end

---@param header CS.Barotrauma.LocalizedString
---@param body CS.Barotrauma.LocalizedString
---@param onConfirm fun(): boolean
---@param overrideConfirmButtonSound CS.Barotrauma.GUISoundType | nil
---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.EventEditorScreen.AskForConfirmation(header, body, onConfirm, overrideConfirmButtonSound) end

---@param value string
---@param type CS.System.Type
---@return any
function CS.Barotrauma.EventEditorScreen.ChangeType(value, type) end

---@private
---@param node CS.Barotrauma.EditorNode
---@param connection CS.Barotrauma.EventEditorNodeConnection
function CS.Barotrauma.EventEditorScreen.CreateContextMenu(node, connection) end

---@private
---@param node CS.Barotrauma.ValueNode
---@param connection CS.Barotrauma.EventEditorNodeConnection
function CS.Barotrauma.EventEditorScreen.CreateEditMenu(node, connection) end

---@private
function CS.Barotrauma.EventEditorScreen.CreateGUI() end

---@private
---@return integer
function CS.Barotrauma.EventEditorScreen.CreateID() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param hadNodes boolean
---@param parent CS.Barotrauma.EditorNode
---@param ident? integer
---@return nil
---@return boolean
function CS.Barotrauma.EventEditorScreen.CreateNodes(element, hadNodes, parent, ident) end

---@private
---@return boolean
function CS.Barotrauma.EventEditorScreen.CreateTestSetupMenu() end

---@protected
function CS.Barotrauma.EventEditorScreen.DeselectEditorSpecific() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EventEditorScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
---@param startNode CS.Barotrauma.EditorNode
---@param parent CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventEditorScreen.ExportChildNodes(startNode, parent) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param o any
---@return boolean
function CS.Barotrauma.EventEditorScreen.ExportEventToFile(button, o) end

---@private
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventEditorScreen.ExportXML() end

---@private
---@param node CS.Barotrauma.EditorNode
---@return boolean
function CS.Barotrauma.EventEditorScreen.IsEventTextDisplayNode(node) end

---@private
---@param prefab CS.Barotrauma.EventPrefab
---@return boolean
---@overload fun(saveElement: CS.System.Xml.Linq.XElement)
function CS.Barotrauma.EventEditorScreen.Load(prefab) end

---@private
---@param node CS.Barotrauma.EditorNode
function CS.Barotrauma.EventEditorScreen.MarkNodeAndDescendantsAsHidden(node) end

---@private
---@param x number
---@param y number
---@param parent CS.Barotrauma.GUIComponent
---@param anchor? CS.Barotrauma.Anchor
---@return CS.Barotrauma.RectTransform
function CS.Barotrauma.EventEditorScreen.RectTransform(x, y, parent, anchor) end

---@private
---@param name string
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventEditorScreen.SaveEvent(name) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param o any
---@return boolean
function CS.Barotrauma.EventEditorScreen.SaveProjectToFile(button, o) end

function CS.Barotrauma.EventEditorScreen.Select() end

---@private
---@param node CS.Barotrauma.EditorNode
---@return boolean
function CS.Barotrauma.EventEditorScreen.ShouldHideNodeInConversationMode(node) end

---@private
---@param param CS.Barotrauma.OutpostGenerationParams
---@param type CS.Barotrauma.LocationType
---@return boolean
function CS.Barotrauma.EventEditorScreen.TestEvent(param, type) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param o any
---@return boolean
function CS.Barotrauma.EventEditorScreen.TryCreateNewProject(button, o) end

---@param deltaTime number
function CS.Barotrauma.EventEditorScreen.Update(deltaTime) end

---@private
function CS.Barotrauma.EventEditorScreen.UpdateHiddenNodesInConversationMode() end

---@private
function CS.Barotrauma.EventEditorScreen.UpdateLanguageDropdownSelection() end

--- Used to store logs of scripted events (a sort of "quest log")
---@class CS.Barotrauma.EventLog
---@field UnreadEntries boolean
---@field private events table<CS.Barotrauma.Identifier, CS.Barotrauma.EventLog.Event>
---@overload fun(): CS.Barotrauma.EventLog
CS.Barotrauma.EventLog = {}

---@param eventPrefabId CS.Barotrauma.Identifier
---@param entryId CS.Barotrauma.Identifier
---@param text string
---@param sendMessage boolean
---@param isPersistent? boolean
function CS.Barotrauma.EventLog.AddEntry(eventPrefabId, entryId, text, sendMessage, isPersistent) end

--- Clears the log, keeping only the entries marked as persistent (see IsPersistent). Called when a new round starts: non-persistent entries only apply to the current round, while persistent ones (e.g. main quest progress) are meant to remain visible for the rest of the campaign.
---@param includePersistent? boolean
function CS.Barotrauma.EventLog.Clear(includePersistent) end

---@param parent CS.Barotrauma.GUIComponent
---@param traitorResults CS.Barotrauma.TraitorManager.TraitorResults | nil
---@param showPersistentLogs? boolean
function CS.Barotrauma.EventLog.CreateEventLogUI(parent, traitorResults, showPersistentLogs) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventLog.Load(element) end

--- Removes all the log entries associated with the given event.
---@param eventPrefabId CS.Barotrauma.Identifier
function CS.Barotrauma.EventLog.RemoveEvent(eventPrefabId) end

--- Removes all the log entries associated with the given event.
---@private
---@param eventPrefabId CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.EventLog.RemoveEventInternal(eventPrefabId) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventLog.Save() end

---@param eventPrefabId CS.Barotrauma.Identifier
---@param state CS.Barotrauma.ScriptedEvent.State
function CS.Barotrauma.EventLog.SetEventLogState(eventPrefabId, state) end

---@private
---@param eventPrefabId CS.Barotrauma.Identifier
---@param state CS.Barotrauma.ScriptedEvent.State
function CS.Barotrauma.EventLog.SetEventLogStateInternal(eventPrefabId, state) end

---@private
---@param eventPrefabId CS.Barotrauma.Identifier
---@param entryId CS.Barotrauma.Identifier
---@param text string
---@param isPersistent? boolean
---@return boolean
function CS.Barotrauma.EventLog.TryAddEntryInternal(eventPrefabId, entryId, text, isPersistent) end

---@class CS.Barotrauma.EventLog.Entry
---@field Identifier CS.Barotrauma.Identifier
---@field IsPersistent boolean
---@field Text string
---@overload fun(identifier: CS.Barotrauma.Identifier, text: string, isPersistent?: boolean): CS.Barotrauma.EventLog.Entry
CS.Barotrauma.EventLog.Entry = {}

---@class CS.Barotrauma.EventLog.Event
---@field Entries CS.Barotrauma.EventLog.Entry[]
---@field EventIdentifier CS.Barotrauma.Identifier
---@field State CS.Barotrauma.ScriptedEvent.State
---@overload fun(eventPrefabId: CS.Barotrauma.Identifier): CS.Barotrauma.EventLog.Event
CS.Barotrauma.EventLog.Event = {}

--- Adds an entry to the "event log" displayed in the mission tab of the tab menu. Can also be used to remove all the entries associated with a given EventIdentifier (see the Remove property).
---@class CS.Barotrauma.EventLogAction: CS.Barotrauma.EventAction
---@field EventIdentifier CS.Barotrauma.Identifier
---@field Id CS.Barotrauma.Identifier
---@field Persistent boolean
---@field Remove boolean
---@field private ResolvedEventIdentifier CS.Barotrauma.Identifier
--- Id with the variables (e.g. [location2]) replaced.
---@field private ResolvedId CS.Barotrauma.Identifier
---@field SendMessage boolean
---@field ShowInServerLog boolean
---@field TargetTag CS.Barotrauma.Identifier
---@field Text string
---@field private isFinished boolean
---@field private textElement CS.System.Xml.Linq.XElement
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.EventLogAction
CS.Barotrauma.EventLogAction = {}

---@private
---@param eventLog CS.Barotrauma.EventLog
---@param eventIdentifier CS.Barotrauma.Identifier
---@param displayText string
function CS.Barotrauma.EventLogAction.AddEntryProjSpecific(eventLog, eventIdentifier, displayText) end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.EventLogAction.GetDisplayText() end

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.EventLogAction.IsFinished(goTo) end

---@private
---@param eventLog CS.Barotrauma.EventLog
---@param eventIdentifier CS.Barotrauma.Identifier
function CS.Barotrauma.EventLogAction.RemoveEntriesProjSpecific(eventLog, eventIdentifier) end

---@private
---@param text CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.EventLogAction.ReplaceVariables(text) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.EventLogAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.EventLogAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.EventLogAction.Update(deltaTime) end

---@class CS.Barotrauma.EventLogNode: CS.Barotrauma.EventTextDisplayNode
---@field protected ShowOptions boolean
---@overload fun(type: CS.System.Type, name: string): CS.Barotrauma.EventLogNode
CS.Barotrauma.EventLogNode = {}

---@class CS.Barotrauma.EventManager
---@field ActiveEvents fun(): CS.Barotrauma.Event
---@field CurrentIntensity number
---@field FinishedEvents fun(): CS.Barotrauma.Event
---@field MusicIntensity number
---@field PinnedEvent CS.Barotrauma.Event
---@field RandomSeed integer
---@field CumulativeMonsterStrengthCaves number
---@field CumulativeMonsterStrengthMain number
---@field CumulativeMonsterStrengthRuins number
---@field CumulativeMonsterStrengthWrecks number
---@field Enabled boolean
---@field EventLog CS.Barotrauma.EventLog
---@field QueuedEvents fun(): CS.Barotrauma.Event
---@field QueuedEventsForNextRound fun(): CS.Barotrauma.Identifier
---@field private activeEvents CS.Barotrauma.Event[]
---@field private avgCrewHealth number
---@field private avgHullIntegrity number
---@field private calculateDistanceTraveledTimer number
---@field private crewAwayDuration number
---@field private crewAwayResetTimer number
---@field private currentIntensity number
---@field private debugPositions CS.Barotrauma.EventManager.DebugLine[]
---@field private distanceTraveled number
---@field private enemyDanger number
---@field private eventCoolDown number
---@field private eventThreshold number
---@field private eventsInitialized boolean
---@field private finishedEvents fun(): CS.Barotrauma.Event
---@field private fireAmount number
---@field private floodingAmount number
---@field private intensityGraph CS.Barotrauma.Graph
---@field private intensityUpdateTimer number
---@field private isClient boolean
---@field private isCrewAway boolean
---@field private isDragging boolean
---@field private isGraphSelected boolean
---@field private lastIntensityUpdate number
---@field private level CS.Barotrauma.Level
---@field private monsterStrength number
---@field private monsterStrengthGraph CS.Barotrauma.Graph
---@field private musicIntensity number
---@field private nonRepeatableEvents fun(): CS.Barotrauma.Identifier
---@field private pathFinder CS.Barotrauma.PathFinder
---@field private pendingEventSets CS.Barotrauma.EventSet[]
---@field private pinnedPosition CS.Microsoft.Xna.Framework.Vector2
---@field private preloadedSprites CS.Barotrauma.Sprite[]
---@field private random CS.Barotrauma.MTRandom
---@field private roundDuration number
---@field private selectedEvents table<CS.Barotrauma.EventSet, CS.Barotrauma.Event[]>
---@field private settings CS.Barotrauma.EventManagerSettings
---@field private targetIntensity number
---@field private targetIntensityGraph CS.Barotrauma.Graph
---@field private timeStamps CS.Barotrauma.EventManager.TimeStamp[]
---@field private totalPathLength number
---@field private CalculateDistanceTraveledInterval number
---@field private CrewAwayResetDelay number
---@field private IntensityUpdateInterval number
---@field private MaxEventHistory integer
---@field private intensityGraphUpdateInterval number
---@overload fun(): CS.Barotrauma.EventManager
CS.Barotrauma.EventManager = {}

---@param newEvent CS.Barotrauma.Event
function CS.Barotrauma.EventManager.ActivateEvent(newEvent) end

---@param e CS.Barotrauma.Event
function CS.Barotrauma.EventManager.AddTimeStamp(e) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.EventManager.ApplyNetworkMessageWhenRoundLoaded(msg) end

---@private
---@param eventPrefab CS.Barotrauma.EventPrefab
---@param baseCommonness number
---@return number
function CS.Barotrauma.EventManager.CalculateCommonness(eventPrefab, baseCommonness) end

---@private
---@param deltaTime number
function CS.Barotrauma.EventManager.CalculateCurrentIntensity(deltaTime) end

---@private
---@return number
function CS.Barotrauma.EventManager.CalculateDistanceTraveled() end

---@private
---@param eventSet CS.Barotrauma.EventSet
---@return boolean
function CS.Barotrauma.EventManager.CanStartEventSet(eventSet) end

function CS.Barotrauma.EventManager.ClearEvents() end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EventManager.ClientApplyNetworkMessage(msg) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EventManager.ClientRead(msg) end

---@private
---@param client CS.Barotrauma.Networking.GameClient
---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EventManager.ClientReadEventLog(client, msg) end

---@private
---@param client CS.Barotrauma.Networking.GameClient
---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EventManager.ClientReadEventLogRemoval(client, msg) end

---@private
---@param client CS.Barotrauma.Networking.GameClient
---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EventManager.ClientReadEventObjective(client, msg) end

---@private
---@param client CS.Barotrauma.Networking.GameClient
---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EventManager.ClientReadEventState(client, msg) end

---@private
---@param eventSet CS.Barotrauma.EventSet
function CS.Barotrauma.EventManager.CreateEvents(eventSet) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EventManager.DebugDraw(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param y number
function CS.Barotrauma.EventManager.DebugDrawHUD(spriteBatch, y) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param artifactEvent CS.Barotrauma.ArtifactEvent
---@param parentRect CS.Microsoft.Xna.Framework.Rectangle | nil
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventManager.DrawArtifactEvent(spriteBatch, artifactEvent, parentRect) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param ev CS.Barotrauma.Event
---@param parentRect CS.Microsoft.Xna.Framework.Rectangle | nil
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventManager.DrawEvent(spriteBatch, ev, parentRect) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param scriptedEvent CS.Barotrauma.ScriptedEvent
function CS.Barotrauma.EventManager.DrawEventTargetTags(spriteBatch, scriptedEvent) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param event CS.Barotrauma.Event
---@param text string
---@param parentRect CS.Microsoft.Xna.Framework.Rectangle | nil
---@param drawPoints CS.Barotrauma.EventManager.DebugLine[]
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventManager.DrawInfoRectangle(spriteBatch, event, text, parentRect, drawPoints) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param monsterEvent CS.Barotrauma.MonsterEvent
---@param parentRect CS.Microsoft.Xna.Framework.Rectangle | nil
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventManager.DrawMonsterEvent(spriteBatch, monsterEvent, parentRect) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EventManager.DrawPinnedEvent(spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param scriptedEvent CS.Barotrauma.ScriptedEvent
---@param parentRect CS.Microsoft.Xna.Framework.Rectangle | nil
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventManager.DrawScriptedEvent(spriteBatch, scriptedEvent, parentRect) end

function CS.Barotrauma.EventManager.EndRound() end

---@param entity CS.Barotrauma.Entity
function CS.Barotrauma.EventManager.EntitySpawned(entity) end

---@param predicate fun(arg: CS.Barotrauma.Event): boolean
---@return CS.Barotrauma.Event
function CS.Barotrauma.EventManager.FindTriggeredEvent(predicate) end

---@private
---@param eventSets fun(): CS.Barotrauma.EventSet
---@param requireCampaignSet boolean | nil
---@return fun(): CS.Barotrauma.EventSet
function CS.Barotrauma.EventManager.GetAllowedEventSets(eventSets, requireCampaignSet) end

---@private
---@return CS.Barotrauma.Location
function CS.Barotrauma.EventManager.GetEventLocation() end

---@return fun(): CS.Barotrauma.ContentFile
function CS.Barotrauma.EventManager.GetFilesToPreload() end

--- Get the entity that should be used in determining how far the player has progressed in the level. = The submarine or player character that has progressed the furthest.
---@param acceptRemoteControlledSubs? boolean
---@return CS.Barotrauma.ISpatialEntity
function CS.Barotrauma.EventManager.GetRefEntity(acceptRemoteControlledSubs) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EventManager.IsCharacterAway(character) end

---@private
---@return boolean
function CS.Barotrauma.EventManager.IsCrewAway() end

---@private
---@param factionId CS.Barotrauma.Identifier
---@param level CS.Barotrauma.Level
---@return boolean
function CS.Barotrauma.EventManager.IsFactionSuitable(factionId, level) end

---@param e CS.Barotrauma.EventPrefab
---@param level CS.Barotrauma.Level
---@return boolean
function CS.Barotrauma.EventManager.IsLevelSuitable(e, level) end

---@param e CS.Barotrauma.EventPrefab
---@param level CS.Barotrauma.Level
---@return boolean
function CS.Barotrauma.EventManager.IsSuitable(e, level) end

---@private
---@param eventSet CS.Barotrauma.EventSet
---@param level CS.Barotrauma.Level
---@return boolean
function CS.Barotrauma.EventManager.IsValidForLevel(eventSet, level) end

---@private
---@param eventSet CS.Barotrauma.EventSet
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.EventManager.IsValidForLocation(eventSet, location) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventManager.Load(element) end

---@param contentFiles fun(): CS.Barotrauma.ContentFile
function CS.Barotrauma.EventManager.PreloadContent(contentFiles) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventManager.Save() end

---@private
---@param eventSets fun(): CS.Barotrauma.EventSet
---@param requireCampaignSet boolean | nil
---@param random CS.System.Random
---@return CS.Barotrauma.EventSet
function CS.Barotrauma.EventManager.SelectRandomEvents(eventSets, requireCampaignSet, random) end

---@private
function CS.Barotrauma.EventManager.SelectSettings() end

function CS.Barotrauma.EventManager.SkipEventCooldown() end

---@param level CS.Barotrauma.Level
function CS.Barotrauma.EventManager.StartRound(level) end

--- Registers the exhaustible events in the level as exhausted, and adds the current events to the event history.
---@param onlyRegisterFinishedEvents? boolean
function CS.Barotrauma.EventManager.StoreEventDataAtRoundEnd(onlyRegisterFinishedEvents) end

function CS.Barotrauma.EventManager.TriggerOnEndRoundActions() end

--- Triggers an event prefab with the specified identifier, or if it isn't defined, a random event prefab with the specified tag.
---@param eventIdentifier CS.Barotrauma.Identifier
---@param eventTag CS.Barotrauma.Identifier
---@param callingContentPackage CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.EventManager.TryTriggerEvent(eventIdentifier, eventTag, callingContentPackage) end

---@param deltaTime number
function CS.Barotrauma.EventManager.Update(deltaTime) end

---@class CS.Barotrauma.EventManager.DebugLine
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color): CS.Barotrauma.EventManager.DebugLine
CS.Barotrauma.EventManager.DebugLine = {}

---@class CS.Barotrauma.EventManager.NetEventLogEntry
---@field EventPrefabId CS.Barotrauma.Identifier
---@field IsPersistent boolean
---@field LogEntryId CS.Barotrauma.Identifier
---@field SendMessage boolean
---@field Text string
---@overload fun(EventPrefabId: CS.Barotrauma.Identifier, LogEntryId: CS.Barotrauma.Identifier, Text: string, SendMessage: boolean, IsPersistent: boolean): CS.Barotrauma.EventManager.NetEventLogEntry
CS.Barotrauma.EventManager.NetEventLogEntry = {}

---@class CS.Barotrauma.EventManager.NetEventLogRemoval
---@field EventPrefabId CS.Barotrauma.Identifier
---@overload fun(EventPrefabId: CS.Barotrauma.Identifier): CS.Barotrauma.EventManager.NetEventLogRemoval
CS.Barotrauma.EventManager.NetEventLogRemoval = {}

---@class CS.Barotrauma.EventManager.NetEventLogState
---@field EventPrefabId CS.Barotrauma.Identifier
---@field State CS.Barotrauma.ScriptedEvent.State
---@overload fun(EventPrefabId: CS.Barotrauma.Identifier, State: CS.Barotrauma.ScriptedEvent.State): CS.Barotrauma.EventManager.NetEventLogState
CS.Barotrauma.EventManager.NetEventLogState = {}

---@class CS.Barotrauma.EventManager.NetEventObjective
---@field CanBeCompleted boolean
---@field Identifier CS.Barotrauma.Identifier
---@field ObjectiveTag CS.Barotrauma.Identifier
---@field ParentObjectiveId CS.Barotrauma.Identifier
---@field TextTag CS.Barotrauma.Identifier
---@field Type CS.Barotrauma.EventObjectiveAction.SegmentActionType
---@overload fun(Type: CS.Barotrauma.EventObjectiveAction.SegmentActionType, Identifier: CS.Barotrauma.Identifier, ObjectiveTag: CS.Barotrauma.Identifier, TextTag: CS.Barotrauma.Identifier, ParentObjectiveId: CS.Barotrauma.Identifier, CanBeCompleted: boolean): CS.Barotrauma.EventManager.NetEventObjective
CS.Barotrauma.EventManager.NetEventObjective = {}

---@enum CS.Barotrauma.EventManager.NetworkEventType
CS.Barotrauma.EventManager.NetworkEventType = {
    CONVERSATION = 0,
    CONVERSATION_SELECTED_OPTION = 1,
    STATUSEFFECT = 2,
    MISSION = 3,
    UNLOCKPATH = 4,
    EVENTLOG = 5,
    EVENTOBJECTIVE = 6,
    MODIFYLOCATION = 7,
    EVENTLOGSTATE = 8,
    MESSAGEBOXACTION = 9,
    SETCAMPAIGNMETADATA = 10,
    EVENTLOGREMOVE = 11,
}

---@class CS.Barotrauma.EventManager.TimeStamp
---@field Event CS.Barotrauma.Event
---@field Time number
---@overload fun(e: CS.Barotrauma.Event): CS.Barotrauma.EventManager.TimeStamp
CS.Barotrauma.EventManager.TimeStamp = {}

---@class CS.Barotrauma.EventManagerSettings: CS.Barotrauma.PrefabWithUintIdentifier
---@field OrderedByDifficulty fun(): CS.Barotrauma.EventManagerSettings
---@field DefaultEventThreshold number
---@field EventCooldown number
---@field EventThresholdIncrease number
---@field FreezeDurationWhenCrewAway number
---@field MaxLevelDifficulty number
---@field MinLevelDifficulty number
---@field Name CS.Barotrauma.LocalizedString
---@field Prefabs fun(): CS.Barotrauma.EventManagerSettings
---@overload fun(element: CS.System.Xml.Linq.XElement, file: CS.Barotrauma.EventManagerSettingsFile): CS.Barotrauma.EventManagerSettings
CS.Barotrauma.EventManagerSettings = {}

function CS.Barotrauma.EventManagerSettings.Dispose() end

---@param p number
---@return CS.Barotrauma.EventManagerSettings
function CS.Barotrauma.EventManagerSettings.GetByDifficultyPercentile(p) end

---@class CS.Barotrauma.EventManagerSettingsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.EventManagerSettings>
---@field protected Prefabs fun(): CS.Barotrauma.EventManagerSettings
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.EventManagerSettingsFile
CS.Barotrauma.EventManagerSettingsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.EventManagerSettings
function CS.Barotrauma.EventManagerSettingsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.EventManagerSettingsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.EventManagerSettingsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.EventNode: CS.Barotrauma.EditorNode
---@field protected BackgroundColor CS.Microsoft.Xna.Framework.Color
---@field private type CS.System.Type
---@overload fun(type: CS.System.Type, name: string): CS.Barotrauma.EventNode
CS.Barotrauma.EventNode = {}

---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventNode.GetDrawRectangle() end

---@return CS.System.Tuple<CS.Barotrauma.EditorNode, string, boolean>[]
function CS.Barotrauma.EventNode.GetOptions() end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.EditorNode
function CS.Barotrauma.EventNode.LoadEventNode(element) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventNode.Save() end

---@param connections CS.Barotrauma.EventEditorNodeConnection[]
---@param baseRect CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventNode.ScaleRectFromConnections(connections, baseRect) end

--- Displays an objective in the top-right corner of the screen, or modifies an existing objective in some way.
---@class CS.Barotrauma.EventObjectiveAction: CS.Barotrauma.EventAction
---@field AutoPlayVideo boolean
---@field CanBeCompleted boolean
---@field Height integer
---@field Identifier CS.Barotrauma.Identifier
---@field ObjectiveTag CS.Barotrauma.Identifier
---@field ParentObjectiveId CS.Barotrauma.Identifier
---@field TargetTag CS.Barotrauma.Identifier
---@field TextTag CS.Barotrauma.Identifier
---@field Type CS.Barotrauma.EventObjectiveAction.SegmentActionType
---@field VideoFile string
---@field Width integer
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.EventObjectiveAction
CS.Barotrauma.EventObjectiveAction = {}

---@param goToLabel string
---@return boolean
---@return string
function CS.Barotrauma.EventObjectiveAction.IsFinished(goToLabel) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.EventObjectiveAction.Reset(shouldEndConversations) end

---@param Type CS.Barotrauma.EventObjectiveAction.SegmentActionType
---@param Identifier CS.Barotrauma.Identifier
---@param ObjectiveTag CS.Barotrauma.Identifier
---@param ParentObjectiveId CS.Barotrauma.Identifier
---@param TextTag CS.Barotrauma.Identifier
---@param CanBeCompleted boolean
---@param autoPlayVideo? boolean
---@param videoFile? string
---@param width? integer
---@param height? integer
function CS.Barotrauma.EventObjectiveAction.Trigger(Type, Identifier, ObjectiveTag, ParentObjectiveId, TextTag, CanBeCompleted, autoPlayVideo, videoFile, width, height) end

---@param deltaTime number
function CS.Barotrauma.EventObjectiveAction.Update(deltaTime) end

---@private
function CS.Barotrauma.EventObjectiveAction.UpdateProjSpecific() end

---@enum CS.Barotrauma.EventObjectiveAction.SegmentActionType
CS.Barotrauma.EventObjectiveAction.SegmentActionType = {
    Trigger = 0,
    Add = 1,
    AddIfNotFound = 2,
    Complete = 3,
    CompleteAndRemove = 4,
    Remove = 5,
    Fail = 6,
    FailAndRemove = 7,
}

---@class CS.Barotrauma.EventPrefab: CS.Barotrauma.Prefab
---@field Tags fun(): CS.Barotrauma.Identifier
--- If set, the event set can only be chosen in this biome.
---@field BiomeIdentifier CS.Barotrauma.Identifier
--- The commonness of the event (i.e. how likely it is for this specific event to be chosen from the event set it's configured in). Only valid if the event set is configured to choose a random event (as opposed to just executing all the events in the set).
---@field Commonness number
---@field ConfigElement CS.Barotrauma.ContentXElement
--- Only used in the context of EventLogAction, determines the amount of skulls to show in the mission event log
---@field DifficultyIconCount integer
---@field EventType CS.System.Type
--- If set, the event set can only be chosen in locations that belong to this faction.
---@field Faction CS.Barotrauma.Identifier
--- Only used in the context of EventLogAction, determines the icon in the mission event log
---@field Icon CS.Barotrauma.Sprite
--- Only used in the context of EventLogAction, determines the color of the icon in the mission event log
---@field IconColor CS.Microsoft.Xna.Framework.Color
---@field Name CS.Barotrauma.LocalizedString
--- The probability for the event to do something if it gets selected. For example, the probability for a MonsterEvent to spawn the monster(s).
---@field Probability number
--- If set, this layer must be present somewhere in the level.
---@field RequiredLayer CS.Barotrauma.Identifier
--- If set, this spawn point tag must be present somewhere in the level.
---@field RequiredSpawnPointTag CS.Barotrauma.Identifier
--- When this event occurs, should it trigger the event cooldown during which no new events are triggered?
---@field TriggerEventCooldown boolean
--- If set, this event is used as an event that can unlock a path to the next biome.
---@field UnlockPathEvent boolean
--- Only valid if UnlockPathEvent is set to true. The reputation requirement displayed on the pathway this event is blocking.
---@field UnlockPathReputation integer
--- Only valid if UnlockPathEvent is set to true. The tooltip displayed on the pathway this event is blocking.
---@field UnlockPathTooltip string
---@field private tags fun(): CS.Barotrauma.Identifier
---@field Prefabs fun(): CS.Barotrauma.EventPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.RandomEventsFile, fallbackIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.EventPrefab
CS.Barotrauma.EventPrefab = {}

---@param element CS.Barotrauma.ContentXElement
---@param file CS.Barotrauma.RandomEventsFile
---@param fallbackIdentifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.EventPrefab
function CS.Barotrauma.EventPrefab.Create(element, file, fallbackIdentifier) end

---@param seed integer
---@return CS.Barotrauma.Event
function CS.Barotrauma.EventPrefab.CreateInstance(seed) end

function CS.Barotrauma.EventPrefab.Dispose() end

--- Finds an event prefab with the specified identifier, or if it isn't defined or a matching event isn't found, a random event prefab with the specified tag.
---@param identifier CS.Barotrauma.Identifier
---@param tag CS.Barotrauma.Identifier
---@param callingContentPackage CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.EventPrefab
function CS.Barotrauma.EventPrefab.FindEventPrefab(identifier, tag, callingContentPackage) end

---@param biomeIdentifier CS.Barotrauma.Identifier
---@param faction CS.Barotrauma.Faction
---@return CS.Barotrauma.EventPrefab
function CS.Barotrauma.EventPrefab.GetUnlockPathEvent(biomeIdentifier, faction) end

---@return string
function CS.Barotrauma.EventPrefab.ToString() end

---@generic T
---@param generic0 userdata
---@param seed integer
---@return boolean
---@return T
function CS.Barotrauma.EventPrefab.TryCreateInstance(generic0, seed) end

--- Event sets are sets of random events that occur within a level (most commonly, monster spawns and scripted events). Event sets can also be nested: a "parent set" can choose from several "subsets", either randomly or by some kind of criteria.
---@class CS.Barotrauma.EventSet: CS.Barotrauma.Prefab
--- Additive sets are important to be aware of when creating custom event sets! If an additive set gets chosen for a level, the game will also select a non-additive one. This means you can for example configure an additive set that spawns custom monsters (and make it very common if you want the monsters to spawn frequently), which will spawn those custom monsters in addition to the vanilla monsters spawned by vanilla sets, without you having to add your custom monsters to every single vanilla set.
---@field Additive boolean
--- If the event is not allowed at start, it won't become active until the submarine has moved at least 50 meters away from the beginning of the level. Only valid in LocationConnections (levels between locations).
---@field AllowAtStart boolean
--- If set, the event set can only be chosen in this biome.
---@field BiomeIdentifier CS.Barotrauma.Identifier
--- If enabled, this set can only occur when the campaign tutorial is enabled (generally used for the tutorial events).
---@field CampaignTutorialOnly boolean
---@field ChildSets CS.Barotrauma.EventSet[]
--- If set, one event, or a sub event set, is chosen randomly from this set.
---@field ChooseRandom boolean
--- The commonness of the event set (i.e. how likely it is for this specific set to be chosen).
---@field DefaultCommonness number
--- Should the event set be delayed if at least half of the crew is away from the submarine? The maximum amount of time the events can get delayed is defined in event manager settings (FreezeDurationWhenCrewAway)
---@field DelayWhenCrewAway boolean
--- If enabled, this event will not be applied if the level contains hunting grounds.
---@field DisableInHuntingGrounds boolean
---@field EventPrefabs CS.Barotrauma.EventSet.SubEventPrefab[]
--- 'Exhaustible' sets won't appear in the same level until after one world step (~10 min, see Map.ProgressWorld) has passed.
---@field Exhaustible boolean
--- If set, the event set can only be chosen in locations that belong to this faction.
---@field Faction CS.Barotrauma.Identifier
--- Used to force an event set based on how many other locations have been discovered before this (used for campaign tutorial event sets).
---@field ForceAtDiscoveredNr integer
--- Used to force an event set based on how many other outposts have been visited before this (used for campaign tutorial event sets).
---@field ForceAtVisitedNr integer
--- Normally an event (such as a monster spawn) triggers a cooldown during which no new events are created. This can be used to ignore the cooldown.
---@field IgnoreCoolDown boolean
--- Normally events can only trigger if the intensity of the situation is low enough (e.g. you won't get new monster spawns if the submarine is already facing a disaster). This can be used to ignore the intensity.
---@field IgnoreIntensity boolean
--- If enabled, this set can only be chosen in the campaign mode.
---@field IsCampaignSet boolean
--- If set, the event set can only be chosen in this type of level (outpost level or a connection between outpost levels).
---@field LevelType CS.Barotrauma.LevelData.LevelType
--- If set, the event set can only be chosen in locations of this type.
---@field LocationTypeIdentifiers CS.Barotrauma.Identifier[]
---@field MaxIntensity number
--- The difficulty of the current level must be equal to or less than this for this set to be chosen.
---@field MaxLevelDifficulty number
--- The current level must be located at most this far into the campaign map, as a percentage of the width of the map. 0.16 would mean it must take place somewhere in the cold caverns (there's 6 biomes, so 1/6 = 0.16...).
---@field MaxMapPosition number
--- The event set won't become active until the submarine has travelled at least this far. A value between 0-1, where 0 is the beginning of the level and 1 the end of the level (e.g. 0.5 would mean the sub needs to be half-way through the level).
---@field MinDistanceTraveled number
---@field MinIntensity number
--- The difficulty of the current level must be equal to or higher than this for this set to be chosen.
---@field MinLevelDifficulty number
--- The current level must be located at least this far into the campaign map, as a percentage of the width of the map. 0.16 would mean it can take place at the end of cold caverns at the earliest (there's 6 biomes, so 1/6 = 0.16...).
---@field MinMapPosition number
--- The event set won't become active until the round has lasted at least this many seconds.
---@field MinMissionTime number
--- Minimum required population (number of NPCs) in the outpost for the event to trigger. Only relevant for events triggering in outpost levels.
---@field MinPopulation integer
--- If enabled, events from this set can only occur once in the level.
---@field OncePerLevel boolean
---@field OverrideCommonness table<CS.Barotrauma.Identifier, number>
---@field ParentSet CS.Barotrauma.EventSet
--- The set is applied once per each cave in the level. Can be used to ensure there's a consistent amount of monster spawns in the cave in the level regardless of how many there are (and that no cave monsters spawn if there are no caves).
---@field PerCave boolean
--- The set is applied once per each ruin in the level. Can be used to ensure there's a consistent amount of monster spawns in the ruins in the level regardless of how many there are (and that no ruin monsters spawn if there are no ruins).
---@field PerRuin boolean
--- The set is applied once per each wreck in the level. Can be used to ensure there's a consistent amount of monster spawns in the wreck in the level regardless of how many there are (and that no wreck monsters spawn if there are no wreck).
---@field PerWreck boolean
--- If set, this layer must be present somewhere in the level.
---@field RequiredLayer CS.Barotrauma.Identifier
--- If set, this spawn point tag must be present somewhere in the level.
---@field RequiredSpawnPointTag CS.Barotrauma.Identifier
--- If set, the event set can trigger again after this amount of seconds has passed since it last triggered.
---@field ResetTime number
--- This will force the game to always choose this event set if it's suitable for the current level. If the set is additive, it is guaranteed to get chosen regardless of what other sets get selected. If the set is NOT additive, the game will choose the first available non-additive set that is configured to be always selected.
---@field SelectAlways boolean
---@field SubSetCount integer
--- Should this event set trigger the event cooldown (during which no new events are created) when it becomes active?
---@field TriggerEventCooldown boolean
--- Only valid if ChooseRandom is enabled. How many random events to choose from the set?
---@field private eventCount integer
---@field private overrideEventCount table<CS.Barotrauma.Identifier, integer>
---@field private AllEventPrefabs table<CS.Barotrauma.Identifier, CS.Barotrauma.EventPrefab>
---@field Prefabs fun(): CS.Barotrauma.EventSet
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.RandomEventsFile, parentSet: CS.Barotrauma.EventSet): CS.Barotrauma.EventSet
CS.Barotrauma.EventSet = {}

---@private
---@param set CS.Barotrauma.EventSet
function CS.Barotrauma.EventSet.AddChildEventPrefabs(set) end

function CS.Barotrauma.EventSet.CheckLocationTypeErrors() end

---@private
---@param parent CS.Barotrauma.EventSet
---@param element CS.System.Xml.Linq.XElement
---@param file CS.Barotrauma.RandomEventsFile
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.EventSet.DetermineIdentifier(parent, element, file) end

function CS.Barotrauma.EventSet.Dispose() end

---@return fun(): CS.Barotrauma.EventPrefab
function CS.Barotrauma.EventSet.GetAllEventPrefabs() end

---@param level CS.Barotrauma.Level
---@return number
function CS.Barotrauma.EventSet.GetCommonness(level) end

---@param simulatedRoundCount? integer
---@param filter fun(arg: CS.Barotrauma.MonsterEvent): boolean
---@param fullLog? boolean
---@return string[]
function CS.Barotrauma.EventSet.GetDebugStatistics(simulatedRoundCount, filter, fullLog) end

---@param level CS.Barotrauma.Level
---@return integer
function CS.Barotrauma.EventSet.GetEventCount(level) end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.EventPrefab
function CS.Barotrauma.EventSet.GetEventPrefab(identifier) end

---@param identifier string
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.EventSet.GetEventSprite(identifier) end

--- Finds all the event prefabs (both "normal prefabs" that exists by themselves, present in Prefabs, and the ones that exists only inside child event sets), and adds them to AllEventPrefabs.
function CS.Barotrauma.EventSet.RefreshAllEventPrefabs() end

---@return string
function CS.Barotrauma.EventSet.ToString() end

---@class CS.Barotrauma.EventSet.EventDebugStats
---@field MonsterCounts table<CS.Barotrauma.Identifier, integer>
---@field MonsterStrength number
---@field RootSet CS.Barotrauma.EventSet
---@overload fun(rootSet: CS.Barotrauma.EventSet): CS.Barotrauma.EventSet.EventDebugStats
CS.Barotrauma.EventSet.EventDebugStats = {}

---@class CS.Barotrauma.EventSet.SubEventPrefab
---@field Commonness number
---@field EventPrefabs fun(): CS.Barotrauma.EventPrefab
---@field Probability number
---@field Faction CS.Barotrauma.Identifier
---@field PrefabOrIdentifier CS.Barotrauma.Either<CS.Barotrauma.Identifier[], CS.Barotrauma.EventPrefab>
---@field SelfCommonness number | nil
---@field SelfProbability number | nil
---@overload fun(prefabOrIdentifiers: CS.Barotrauma.Either<CS.Barotrauma.Identifier[], CS.Barotrauma.EventPrefab>, commonness: (number | nil), probability: (number | nil), factionId: CS.Barotrauma.Identifier): CS.Barotrauma.EventSet.SubEventPrefab
CS.Barotrauma.EventSet.SubEventPrefab = {}

---@return nil
---@return fun(): CS.Barotrauma.EventPrefab
---@return number
---@return number
function CS.Barotrauma.EventSet.SubEventPrefab.Deconstruct() end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.EventSet.SubEventPrefab.GetMissingIdentifiers() end

---@class CS.Barotrauma.EventSprite: CS.Barotrauma.Prefab
---@field Sprite CS.Barotrauma.Sprite
---@field Prefabs fun(): CS.Barotrauma.EventSprite
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.RandomEventsFile): CS.Barotrauma.EventSprite
CS.Barotrauma.EventSprite = {}

function CS.Barotrauma.EventSprite.Dispose() end

--- Base class for event nodes that display text content and can have inner Text nodes
---@class CS.Barotrauma.EventTextDisplayNode: CS.Barotrauma.EventNode
---@field private HeaderRectangle CS.Microsoft.Xna.Framework.Rectangle
---@field protected ShowOptions boolean
CS.Barotrauma.EventTextDisplayNode = {}

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EventTextDisplayNode.DrawBack(spriteBatch) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EventTextDisplayNode.DrawConnections(spriteBatch) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param bodyRect CS.Microsoft.Xna.Framework.Rectangle
---@param optionConnections fun(): CS.Barotrauma.EventEditorNodeConnection
---@param startY integer
function CS.Barotrauma.EventTextDisplayNode.DrawOptions(spriteBatch, bodyRect, optionConnections, startY) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param bodyRect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventTextDisplayNode.DrawTextContent(spriteBatch, bodyRect) end

---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EventTextDisplayNode.GetDrawRectangle() end

---@private
---@param option CS.Barotrauma.EventEditorNodeConnection
---@param optionIndex integer
---@return string
function CS.Barotrauma.EventTextDisplayNode.GetOptionText(option, optionIndex) end

---@private
---@param textConnection CS.Barotrauma.EventEditorNodeConnection
---@return string
function CS.Barotrauma.EventTextDisplayNode.GetRawTextKey(textConnection) end

---@private
---@param textConnection CS.Barotrauma.EventEditorNodeConnection
---@return string
function CS.Barotrauma.EventTextDisplayNode.GetTextContent(textConnection) end

---@protected
---@param connection CS.Barotrauma.EventEditorNodeConnection
---@return boolean
function CS.Barotrauma.EventTextDisplayNode.ShouldDrawConnection(connection) end

--- Explosions are area of effect attacks that can damage characters, items and structures.
---@class CS.Barotrauma.Explosion
--- How much damage the explosion does to ballast flora.
---@field BallastFloraDamage number
--- Intensity of the screen shake effect.
---@field CameraShake number
--- How far away does the camera shake effect reach.
---@field CameraShakeRange number
--- Does the damage from the explosion decrease with distance from the origin of the explosion?
---@field DistanceFalloff boolean
--- Strength of the EMP effect created by the explosion.
---@field EmpStrength number
--- When set to true, the explosion don't deal less damage when the target is behind a solid object.
---@field IgnoreCover boolean
---@field Attack CS.Barotrauma.Attack
--- If enabled, the character that caused the explosion (e.g. the user of the item) is not damaged by it.
---@field IgnoreUser boolean
---@field IgnoredCharacters fun(): CS.Barotrauma.Character
--- Structures that don't count as "cover" that reduces damage from the explosion. Only relevant if IgnoreCover is set to false.
---@field IgnoredCover fun(): CS.Barotrauma.Structure
---@field IgnoredSubmarines fun(): CS.Barotrauma.Submarine
--- Whether the explosion only affects characters inside a submarine.
---@field OnlyInside boolean
--- Whether the explosion only affects characters outside a submarine.
---@field OnlyOutside boolean
--- Should the normal damage sounds be played when the explosion damages something. Usually disabled.
---@field PlayDamageSounds boolean
--- Whether the explosion executes 'OnFire' status effects on the items it hits.
---@field private applyFireEffects boolean
--- Whether a debris particle effect is created when the explosion happens.
---@field private debris boolean
--- Identifier of the decal the explosion creates on the background structure it explodes over. Set to empty string to disable.
---@field private decal CS.Barotrauma.Identifier
--- Relative size of the decal created by the explosion.
---@field private decalSize number
--- Whether a flame particle effect is created when the explosion happens.
---@field private flames boolean
--- Whether a flash effect is created when the explosion happens.
---@field private flash boolean
--- Color of the light source created by the explosion.
---@field private flashColor CS.Microsoft.Xna.Framework.Color
--- How long the light source created by the explosion lasts.
---@field private flashDuration number
--- How large the light source created by the explosion is.
---@field private flashRange number | nil
--- How much force the explosion applies to the characters.
---@field private force number
--- List of item tags that the explosion ignores when applying fire effects.
---@field private ignoreFireEffectsForTags CS.Barotrauma.Identifier[]
--- How much the explosion repairs items.
---@field private itemRepairStrength number
--- Whether the explosion plays a tinnitus sound to players who get hit by it.
---@field private playTinnitus boolean
--- Color tint to apply to the player's screen when in range of the explosion.
---@field private screenColor CS.Microsoft.Xna.Framework.Color
--- How long the screen color effect lasts.
---@field private screenColorDuration number
--- How far away can the screen color effect be seen.
---@field private screenColorRange number
--- Whether a shockwave particle effect is created when the explosion happens.
---@field private shockwave boolean
--- Whether a smoke particle effect is created when the explosion happens.
---@field private smoke boolean
--- Whether a spark particle effect is created when the explosion happens.
---@field private sparks boolean
--- Whether a underwater bubble particle effect is created when the explosion happens.
---@field private underwaterBubble boolean
---@field private currentlyProcessingExplosionCount integer
---@field private damagedStructures table<CS.Barotrauma.Structure, number>
---@field private damages table<CS.Barotrauma.Limb, number>
---@field private distFactors table<CS.Barotrauma.Limb, number>
---@field private modifiedAfflictions CS.Barotrauma.Affliction[]
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.Explosion
---@overload fun(range: number, force: number, damage: number, structureDamage: number, itemDamage: number, empStrength?: number, ballastFloraStrength?: number): CS.Barotrauma.Explosion
CS.Barotrauma.Explosion = {}

---@private
---@param particlePos CS.Microsoft.Xna.Framework.Vector2
---@param hull CS.Barotrauma.Hull
---@param particlePrefab CS.Barotrauma.Particles.ParticlePrefab
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Explosion.ClampParticlePos(particlePos, hull, particlePrefab) end

function CS.Barotrauma.Explosion.CleanUpStaticReferences() end

---@private
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param attack CS.Barotrauma.Attack
---@param force number
---@param damageSource CS.Barotrauma.Entity
---@param attacker CS.Barotrauma.Character
---@param range number
function CS.Barotrauma.Explosion.DamageCharacters(worldPosition, attack, force, damageSource, attacker, range) end

---@private
---@param light CS.Barotrauma.Lights.LightSource
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Explosion.DimLight(light) end

function CS.Barotrauma.Explosion.DisableParticles() end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param damageSource CS.Barotrauma.Entity
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.Explosion.Explode(worldPosition, damageSource, attacker) end

---@private
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param hull CS.Barotrauma.Hull
function CS.Barotrauma.Explosion.ExplodeProjSpecific(worldPosition, hull) end

---@private
---@param explosionSimPos CS.Microsoft.Xna.Framework.Vector2
---@param explosionWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param targetSimPos CS.Microsoft.Xna.Framework.Vector2
---@param ignoredCover fun(): CS.Barotrauma.Structure
---@return number
function CS.Barotrauma.Explosion.GetObstacleDamageMultiplier(explosionSimPos, explosionWorldPos, targetSimPos, ignoredCover) end

---@private
---@param volume number
function CS.Barotrauma.Explosion.PlayTinnitusProjSpecific(volume) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param worldRange number
---@param damage number
---@param attacker CS.Barotrauma.Character
---@param distanceFalloff? boolean
function CS.Barotrauma.Explosion.RangedBallastFloraDamage(worldPosition, worldRange, damage, attacker, distanceFalloff) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param worldRange number
---@param damage number
---@param levelWallDamage number
---@param attacker CS.Barotrauma.Character
---@param ignoredSubmarines fun(): CS.Barotrauma.Submarine
---@param emitWallDamageParticles? boolean
---@param createWallDamageProjectiles? boolean
---@param distanceFalloff? boolean
---@return table<CS.Barotrauma.Structure, number>
function CS.Barotrauma.Explosion.RangedStructureDamage(worldPosition, worldRange, damage, levelWallDamage, attacker, ignoredSubmarines, emitWallDamageParticles, createWallDamageProjectiles, distanceFalloff) end

---@class CS.Barotrauma.ExtraSubmarineInfo
---@field MaxLevelDifficulty number
---@field MinLevelDifficulty number
---@field MissionTags fun(): CS.Barotrauma.Identifier
---@field Name string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
CS.Barotrauma.ExtraSubmarineInfo = {}

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.ExtraSubmarineInfo.Save(element) end

---@class CS.Barotrauma.FabricationRecipe
---@field DisplayName CS.Barotrauma.LocalizedString
---@field TargetItem CS.Barotrauma.ItemPrefab
---@field Amount integer
---@field FabricationLimitMax integer
---@field FabricationLimitMin integer
---@field HideForNonTraitors boolean
---@field HideIfNoRecipe boolean
---@field MoveToSlot CS.Barotrauma.InvSlotType
---@field OutCondition number
---@field Quality integer | nil
---@field RecipeHash integer
---@field RequiredItems CS.Barotrauma.FabricationRecipe.RequiredItem[]
---@field RequiredMoney integer
---@field RequiredSkills CS.Barotrauma.Skill[]
---@field RequiredTime number
---@field RequiresRecipe boolean
---@field SuitableFabricatorIdentifiers CS.Barotrauma.Identifier[]
---@field TargetItemPrefabIdentifier CS.Barotrauma.Identifier
---@field private displayName CS.System.Lazy<CS.Barotrauma.LocalizedString>
---@overload fun(element: CS.Barotrauma.ContentXElement, itemPrefab: CS.Barotrauma.Identifier): CS.Barotrauma.FabricationRecipe
CS.Barotrauma.FabricationRecipe = {}

---@private
---@return integer
function CS.Barotrauma.FabricationRecipe.GenerateHash() end

---@class CS.Barotrauma.FabricationRecipe.RequiredItem
---@field FirstMatchingPrefab CS.Barotrauma.ItemPrefab
---@field ItemPrefabs fun(): CS.Barotrauma.ItemPrefab
---@field OverrideDescription CS.Barotrauma.LocalizedString
---@field OverrideHeader CS.Barotrauma.LocalizedString
---@field UintIdentifier integer
---@field Amount integer
---@field DefaultItem CS.Barotrauma.Identifier
---@field MaxCondition number
---@field MinCondition number
---@field UseCondition boolean
CS.Barotrauma.FabricationRecipe.RequiredItem = {}

---@param conditionPercentage number
---@return boolean
function CS.Barotrauma.FabricationRecipe.RequiredItem.IsConditionSuitable(conditionPercentage) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.FabricationRecipe.RequiredItem.MatchesItem(item) end

---@class CS.Barotrauma.FabricationRecipe.RequiredItemByIdentifier: CS.Barotrauma.FabricationRecipe.RequiredItem
---@field FirstMatchingPrefab CS.Barotrauma.ItemPrefab
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field ItemPrefabs fun(): CS.Barotrauma.ItemPrefab
---@field UintIdentifier integer
---@field ItemPrefabIdentifier CS.Barotrauma.Identifier
---@field cachedItemPrefab CS.Barotrauma.ItemPrefab
---@field private prevContentPackagesHash CS.Barotrauma.Md5Hash
---@overload fun(itemPrefab: CS.Barotrauma.Identifier, amount: integer, minCondition: number, maxCondition: number, useCondition: boolean, overrideDescription: CS.Barotrauma.LocalizedString, overrideHeader: CS.Barotrauma.LocalizedString): CS.Barotrauma.FabricationRecipe.RequiredItemByIdentifier
CS.Barotrauma.FabricationRecipe.RequiredItemByIdentifier = {}

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.FabricationRecipe.RequiredItemByIdentifier.MatchesItem(item) end

---@return string
function CS.Barotrauma.FabricationRecipe.RequiredItemByIdentifier.ToString() end

---@class CS.Barotrauma.FabricationRecipe.RequiredItemByTag: CS.Barotrauma.FabricationRecipe.RequiredItem
---@field FirstMatchingPrefab CS.Barotrauma.ItemPrefab
---@field ItemPrefabs fun(): CS.Barotrauma.ItemPrefab
---@field UintIdentifier integer
---@field Tag CS.Barotrauma.Identifier
---@field private cachedPrefabs CS.Barotrauma.ItemPrefab[]
---@field private prevContentPackagesHash CS.Barotrauma.Md5Hash
---@overload fun(tag: CS.Barotrauma.Identifier, amount: integer, minCondition: number, maxCondition: number, useCondition: boolean, overrideDescription: CS.Barotrauma.LocalizedString, overrideHeader: CS.Barotrauma.LocalizedString, defaultItem: CS.Barotrauma.Identifier): CS.Barotrauma.FabricationRecipe.RequiredItemByTag
CS.Barotrauma.FabricationRecipe.RequiredItemByTag = {}

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.FabricationRecipe.RequiredItemByTag.MatchesItem(item) end

---@return string
function CS.Barotrauma.FabricationRecipe.RequiredItemByTag.ToString() end

---@class CS.Barotrauma.Faction
---@field IsFactionHostile boolean
---@field Prefab CS.Barotrauma.FactionPrefab
---@field Reputation CS.Barotrauma.Reputation
---@overload fun(metadata: CS.Barotrauma.CampaignMetadata, prefab: CS.Barotrauma.FactionPrefab): CS.Barotrauma.Faction
CS.Barotrauma.Faction = {}

--- Get what kind of affiliation this faction has towards the player depending on who they chose to side with via talents
---@param faction CS.Barotrauma.Faction
---@return CS.Barotrauma.FactionAffiliation
function CS.Barotrauma.Faction.GetPlayerAffiliationStatus(faction) end

--- Recovers the reputation towards ReputationRecoveryThreshold if it's below it.
function CS.Barotrauma.Faction.ProgressWorld() end

---@return string
function CS.Barotrauma.Faction.ToString() end

---@enum CS.Barotrauma.FactionAffiliation
CS.Barotrauma.FactionAffiliation = {
    Positive = 0,
    Neutral = 1,
    Negative = 2,
}

---@class CS.Barotrauma.FactionPrefab: CS.Barotrauma.Prefab
---@field BackgroundPortrait CS.Barotrauma.Sprite
---@field ControlledOutpostPercentage number
---@field Description CS.Barotrauma.LocalizedString
---@field Icon CS.Barotrauma.Sprite
---@field IconColor CS.Microsoft.Xna.Framework.Color
---@field IconSmall CS.Barotrauma.Sprite
--- What reputation does this faction start with
---@field InitialReputation integer
--- Maximum reputation level you can gain on this faction
---@field MaxReputation integer
---@field MenuOrder integer
--- How low the reputation can drop on this faction
---@field MinReputation integer
---@field Name CS.Barotrauma.LocalizedString
---@field OpposingFaction CS.Barotrauma.Identifier
--- How much the reputation recovers per world step when below ReputationRecoveryThreshold. 0 = no recovery.
---@field ReputationRecoveryPerWorldStep number
--- If the reputation is below this value, it slowly recovers towards it by ReputationRecoveryPerWorldStep each world step.
---@field ReputationRecoveryThreshold number
---@field SecondaryControlledOutpostPercentage number
---@field ShortDescription CS.Barotrauma.LocalizedString
---@field StartOutpost boolean
---@field AutomaticMissions CS.Barotrauma.AutomaticMission[]
---@field HireableCharacters CS.Barotrauma.FactionPrefab.HireableCharacter[]
---@field Prefabs fun(): CS.Barotrauma.FactionPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.FactionsFile): CS.Barotrauma.FactionPrefab
CS.Barotrauma.FactionPrefab = {}

function CS.Barotrauma.FactionPrefab.Dispose() end

---@return string
function CS.Barotrauma.FactionPrefab.ToString() end

---@class CS.Barotrauma.FactionPrefab.HireableCharacter
---@field MinReputation number
---@field NPCIdentifier CS.Barotrauma.Identifier
---@field NPCSetIdentifier CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.FactionPrefab.HireableCharacter
CS.Barotrauma.FactionPrefab.HireableCharacter = {}

---@class CS.Barotrauma.FactionsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.FactionPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.FactionPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.FactionsFile
CS.Barotrauma.FactionsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.FactionPrefab
function CS.Barotrauma.FactionsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.FactionsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.FactionsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.Failure<TSuccess, TFailure>: CS.Barotrauma.Result<TSuccess, TFailure>
---@field IsSuccess boolean
---@field Error TFailure
---@overload fun(error: TFailure): CS.Barotrauma.Failure<TSuccess, TFailure>
CS.Barotrauma.Failure = {}

---@class CS.Barotrauma.FallbackLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
--- Is the primary text loaded, or are we using the fallback text instead?
---@field PrimaryIsLoaded boolean
---@field UsingDefaultLanguageAsFallback boolean
--- Should we use the primary text even though it didn't load, because it's available in the default language (English)?
---@field private UsingPrimaryInDefaultLanguage boolean
---@field private fallback CS.Barotrauma.LocalizedString
---@field private primary CS.Barotrauma.LocalizedString
---@field private useDefaultLanguageIfFound boolean
---@operator len: integer
---@overload fun(primary: CS.Barotrauma.LocalizedString, fallback: CS.Barotrauma.LocalizedString, useDefaultLanguageIfFound?: boolean): CS.Barotrauma.FallbackLString
CS.Barotrauma.FallbackLString = {}

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.FallbackLString.GetLastFallback() end

---@protected
---@return boolean
function CS.Barotrauma.FallbackLString.MustRetrieveValue() end

function CS.Barotrauma.FallbackLString.RetrieveValue() end

---@class CS.Barotrauma.FileSelection
---@field CurrentDirectory string
---@field OnFileSelected fun(obj: string)
---@field Open boolean
---@field private backgroundFrame CS.Barotrauma.GUIFrame
---@field private currentDirectory string
---@field private currentFileTypePattern string
---@field private directoryBox CS.Barotrauma.GUITextBox
---@field private fileBox CS.Barotrauma.GUITextBox
---@field private fileList CS.Barotrauma.GUIListBox
---@field private fileSystemWatcher CS.System.IO.FileSystemWatcher
---@field private fileTypeDropdown CS.Barotrauma.GUIDropDown
---@field private filterBox CS.Barotrauma.GUITextBox
---@field private ignoredDrivePrefixes string[]
---@field private open boolean
---@field private openButton CS.Barotrauma.GUIButton
---@field private sidebar CS.Barotrauma.GUIListBox
---@field private window CS.Barotrauma.GUIFrame
CS.Barotrauma.FileSelection = {}

---@param name string
---@param pattern string
function CS.Barotrauma.FileSelection.AddFileTypeFilter(name, pattern) end

function CS.Barotrauma.FileSelection.AddToGUIUpdateList() end

function CS.Barotrauma.FileSelection.ClearFileTypeFilters() end

function CS.Barotrauma.FileSelection.Init() end

---@private
function CS.Barotrauma.FileSelection.InitIfNecessary() end

---@param button CS.Barotrauma.GUIButton
---@param userdata any
---@return boolean
function CS.Barotrauma.FileSelection.MoveToParentDirectory(button, userdata) end

---@private
---@param sender any
---@param e CS.System.IO.FileSystemEventArgs
function CS.Barotrauma.FileSelection.OnFileSystemChanges(sender, e) end

function CS.Barotrauma.FileSelection.RefreshFileList() end

---@param pattern string
function CS.Barotrauma.FileSelection.SelectFileTypeFilter(pattern) end

---@private
---@param r1 CS.Barotrauma.RectTransform
---@param r2 CS.Barotrauma.RectTransform
---@return integer
function CS.Barotrauma.FileSelection.SortFiles(r1, r2) end

---@class CS.Barotrauma.FireSource
---@field DamageRange number
---@field DamagesCharacters boolean
---@field DamagesItems boolean
--- Affects how far above the fire source things can get damaged and how far above a gap can be for the fire to spread through it. An arbitrary value chosen roughly based on how high the flame particles seem to extend.
---@field FlameHeight number
---@field Hull CS.Barotrauma.Hull
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Removed boolean
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
--- The probability of the fire spreading to a nearby hull when the TrySpreadToNearbyHulls check is made.
---@field protected SpreadToOtherHullsProbability number
---@field Submarine CS.Barotrauma.Submarine
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
--- Which character caused this fire (if any)?
---@field SourceCharacter CS.Barotrauma.Character
---@field private burnDecals CS.Barotrauma.Decal[]
---@field private decalIdentifier CS.Barotrauma.Identifier
---@field protected hull CS.Barotrauma.Hull
---@field private lightSource CS.Barotrauma.Lights.LightSource
---@field private particleTimer number
---@field protected position CS.Microsoft.Xna.Framework.Vector2
---@field protected removed boolean
---@field protected size CS.Microsoft.Xna.Framework.Vector2
---@field private spreadToOtherHullsTimer number
---@field private submarine CS.Barotrauma.Submarine
---@field private GrowSpeed number
---@field private MaxDamageRange number
---@field private OxygenConsumption number
--- How often the FireSource checks whether it can spread to nearby hulls.
---@field private SpreadToOtherHullsInterval number
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, spawningHull: CS.Barotrauma.Hull, sourceCharacter: CS.Barotrauma.Character, isNetworkMessage?: boolean): CS.Barotrauma.FireSource
CS.Barotrauma.FireSource = {}

---@protected
---@param growModifier number
---@param deltaTime number
function CS.Barotrauma.FireSource.AdjustXPos(growModifier, deltaTime) end

---@private
---@param fireSource CS.Barotrauma.FireSource
---@return boolean
function CS.Barotrauma.FireSource.CheckOverLap(fireSource) end

---@private
---@param deltaTime number
function CS.Barotrauma.FireSource.DamageCharacters(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.FireSource.DamageItems(deltaTime) end

---@param size CS.Microsoft.Xna.Framework.Vector2
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param hull CS.Barotrauma.Hull
---@param growModifier number
function CS.Barotrauma.FireSource.EmitParticles(size, worldPosition, deltaTime, hull, growModifier) end

---@param deltaTime number
---@param amount number
---@overload fun(deltaTime: number, amount: number, worldPosition: CS.Microsoft.Xna.Framework.Vector2)
function CS.Barotrauma.FireSource.Extinguish(deltaTime, amount) end

---@private
---@param deltaTime number
function CS.Barotrauma.FireSource.HullWaterExtinguish(deltaTime) end

---@param c CS.Barotrauma.Character
---@param damageRange number
---@return boolean
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, damageRange: number): boolean
function CS.Barotrauma.FireSource.IsInDamageRange(c, damageRange) end

---@protected
function CS.Barotrauma.FireSource.LimitSize() end

---@protected
---@param deltaTime number
function CS.Barotrauma.FireSource.ReduceOxygen(deltaTime) end

function CS.Barotrauma.FireSource.Remove() end

--- Makes the fire source attempt to spread to nearby hulls through gaps the firesource is in contact with. The probability of spreading is affected by SpreadToOtherHullsProbability.
---@private
function CS.Barotrauma.FireSource.TrySpreadToNearbyHulls() end

---@param deltaTime number
function CS.Barotrauma.FireSource.Update(deltaTime) end

---@param fireSources CS.Barotrauma.FireSource[]
---@param deltaTime number
---@overload fun(fireSources: CS.Barotrauma.DummyFireSource[], deltaTime: number)
function CS.Barotrauma.FireSource.UpdateAll(fireSources, deltaTime) end

---@private
---@param growModifier number
---@param deltaTime number
function CS.Barotrauma.FireSource.UpdateProjSpecific(growModifier, deltaTime) end

---@class CS.Barotrauma.FishAnimController: CS.Barotrauma.AnimController
---@field CurrentFishAnimation CS.Barotrauma.IFishAnimation
---@field CurrentGroundedParams CS.Barotrauma.FishGroundedParams
---@field CurrentSwimParams CS.Barotrauma.FishSwimParams
---@field FishRagdollParams CS.Barotrauma.FishRagdollParams
---@field FishRunParams CS.Barotrauma.FishRunParams
---@field FishSwimFastParams CS.Barotrauma.FishSwimFastParams
---@field FishSwimSlowParams CS.Barotrauma.FishSwimSlowParams
---@field FishWalkParams CS.Barotrauma.FishWalkParams
---@field FootMoveForce number
---@field FootTorque number
---@field HeadMoveForce number
---@field HeadTorque number
---@field RagdollParams CS.Barotrauma.RagdollParams
---@field RunParams CS.Barotrauma.GroundedMovementParams
---@field SwimFastParams CS.Barotrauma.SwimParams
---@field SwimSlowParams CS.Barotrauma.SwimParams
---@field TailAngle number | nil
---@field TailTorque number
---@field TorsoMoveForce number
---@field TorsoTorque number
---@field WalkParams CS.Barotrauma.GroundedMovementParams
---@field Reverse boolean
---@field private _fishRunParams CS.Barotrauma.FishRunParams
---@field private _fishSwimFastParams CS.Barotrauma.FishSwimFastParams
---@field private _fishSwimSlowParams CS.Barotrauma.FishSwimSlowParams
---@field private _fishWalkParams CS.Barotrauma.FishWalkParams
---@field private _ragdollParams CS.Barotrauma.FishRagdollParams
---@field private eatTimer number
---@field private flipCooldown number
---@field private flipTimer number
---@overload fun(character: CS.Barotrauma.Character, seed: string, ragdollParams: CS.Barotrauma.FishRagdollParams): CS.Barotrauma.FishAnimController
CS.Barotrauma.FishAnimController = {}

---@private
---@param target CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.FishAnimController.CanDrag(target) end

---@param target CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.FishAnimController.DragCharacter(target, deltaTime) end

function CS.Barotrauma.FishAnimController.Flip() end

---@param lerp? boolean
function CS.Barotrauma.FishAnimController.Mirror(lerp) end

---@private
---@param limb CS.Barotrauma.Limb
---@param angle number
---@param referenceLimb CS.Barotrauma.Limb
---@param torque number
function CS.Barotrauma.FishAnimController.SmoothRotateWithoutWrapping(limb, angle, referenceLimb, torque) end

---@protected
---@param deltaTime number
function CS.Barotrauma.FishAnimController.UpdateAnim(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.FishAnimController.UpdateDying(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.FishAnimController.UpdateSineAnim(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.FishAnimController.UpdateWalkAnim(deltaTime) end

---@class CS.Barotrauma.FishGroundedParams: CS.Barotrauma.GroundedMovementParams
--- The angle of the collider when standing (i.e. out of water). In degrees.
---@field ColliderStandAngle number
---@field ColliderStandAngleInRadians number
---@field Flip boolean
---@field FlipCooldown number
---@field FlipDelay number
---@field FootAngles string
--- Key = limb id, value = angle in radians
---@field FootAnglesInRadians table<integer, number>
---@field FootMoveForce number
---@field HeadMoveForce number
---@field LegTorque number
--- In degrees.
---@field TailAngle number
---@field TailAngleInRadians number
---@field TailTorque number
---@field TorsoMoveForce number
CS.Barotrauma.FishGroundedParams = {}

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.FishGroundedParams.Check(character) end

---@class CS.Barotrauma.FishRagdollParams: CS.Barotrauma.RagdollParams
---@overload fun(): CS.Barotrauma.FishRagdollParams
CS.Barotrauma.FishRagdollParams = {}

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.FishRagdollParams
function CS.Barotrauma.FishRagdollParams.GetDefaultRagdollParams(character) end

---@class CS.Barotrauma.FishRunParams: CS.Barotrauma.FishGroundedParams
---@field protected Empty CS.Barotrauma.FishRunParams
---@overload fun(): CS.Barotrauma.FishRunParams
CS.Barotrauma.FishRunParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.FishRunParams
function CS.Barotrauma.FishRunParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.FishRunParams
function CS.Barotrauma.FishRunParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.FishRunParams.StoreSnapshot() end

---@class CS.Barotrauma.FishSwimFastParams: CS.Barotrauma.FishSwimParams
---@overload fun(): CS.Barotrauma.FishSwimFastParams
CS.Barotrauma.FishSwimFastParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.FishSwimFastParams
function CS.Barotrauma.FishSwimFastParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.FishSwimFastParams
function CS.Barotrauma.FishSwimFastParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.FishSwimFastParams.StoreSnapshot() end

---@class CS.Barotrauma.FishSwimParams: CS.Barotrauma.SwimParams
---@field Flip boolean
---@field FlipCooldown number
---@field FlipDelay number
---@field FootAngles string
--- Key = limb id, value = angle in radians
---@field FootAnglesInRadians table<integer, number>
---@field Mirror boolean
---@field MirrorLerp boolean
---@field RotateTowardsMovement boolean
--- In degrees.
---@field TailAngle number
---@field TailAngleInRadians number
---@field TailTorque number
---@field TailTorqueMultiplier number
---@field UpdateAnimationWhenNotMoving boolean
---@field UseSineMovement boolean
---@field WaveAmplitude number
---@field WaveLength number
CS.Barotrauma.FishSwimParams = {}

---@class CS.Barotrauma.FishSwimSlowParams: CS.Barotrauma.FishSwimParams
---@overload fun(): CS.Barotrauma.FishSwimSlowParams
CS.Barotrauma.FishSwimSlowParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.FishSwimSlowParams
function CS.Barotrauma.FishSwimSlowParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.FishSwimSlowParams
function CS.Barotrauma.FishSwimSlowParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.FishSwimSlowParams.StoreSnapshot() end

---@class CS.Barotrauma.FishWalkParams: CS.Barotrauma.FishGroundedParams
---@field protected Empty CS.Barotrauma.FishWalkParams
---@overload fun(): CS.Barotrauma.FishWalkParams
CS.Barotrauma.FishWalkParams = {}

---@param character CS.Barotrauma.Character
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param throwErrors? boolean
---@return CS.Barotrauma.FishWalkParams
function CS.Barotrauma.FishWalkParams.GetAnimParams(character, file, throwErrors) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.FishWalkParams
function CS.Barotrauma.FishWalkParams.GetDefaultAnimParams(character) end

function CS.Barotrauma.FishWalkParams.StoreSnapshot() end

---@enum CS.Barotrauma.ForceSayOptions
CS.Barotrauma.ForceSayOptions = {
    None = 0,
    RemoveQuotes = 1,
    RemoveSquaresBrackets = 2,
}

---@enum CS.Barotrauma.ForceUpperCase
CS.Barotrauma.ForceUpperCase = {
    Inherit = 0,
    No = 1,
    Yes = 2,
}

---@enum CS.Barotrauma.FormatCapitals
CS.Barotrauma.FormatCapitals = {
    Yes = 0,
    No = 1,
}

---@class CS.Barotrauma.FormattedLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private str CS.Barotrauma.LocalizedString
---@field private subStrs CS.Barotrauma.LocalizedString[]
---@operator len: integer
---@overload fun(str: CS.Barotrauma.LocalizedString, ...: CS.Barotrauma.LocalizedString): CS.Barotrauma.FormattedLString
CS.Barotrauma.FormattedLString = {}

function CS.Barotrauma.FormattedLString.RetrieveValue() end

---@class CS.Barotrauma.GUI
---@field Arrow CS.Barotrauma.Sprite
--- A horizontal scaling factor for low aspect ratios (small width relative to height)
---@field AspectRatioAdjustment number
--- Returns the difference of the current aspect ratio to the reference aspect ratio (16:9). E.g. if the aspect ratio is 16:9, returns 0; if it's 4:3, returns 0.444; if the aspect ratio is 12:5, returns -0.623.
---@field AspectRatioDifference number
---@field Canvas CS.Barotrauma.GUICanvas
---@field GraphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@field HorizontalAspectRatio number
---@field InputBlockingMenuOpen boolean
---@field IsHUDScaled boolean
---@field private IsSavingIndicatorVisible boolean
---@field IsUltrawide boolean
---@field KeyboardDispatcher CS.EventInput.KeyboardDispatcher
---@field private MouseCursorSprites CS.Barotrauma.GUICursor
---@field MouseOn CS.Barotrauma.GUIComponent
---@field PauseMenu CS.Barotrauma.GUIFrame
---@field PauseMenuOpen boolean
---@field RelativeHorizontalAspectRatio number
---@field RelativeVerticalAspectRatio number
---@field Scale number
---@field ScreenOverlayColor CS.Microsoft.Xna.Framework.Color
---@field SettingsMenuContainer CS.Barotrauma.GUIFrame
---@field SettingsMenuOpen boolean
---@field SlicedSpriteScale number
---@field UIWidth integer
---@field VerticalAspectRatio number
---@field WhiteTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field xScale number
---@field yScale number
---@field ColorComponentLabels string[]
---@field DisableCharacterNames boolean
---@field DisableHUD boolean
---@field DisableItemHighlights boolean
---@field DisableUpperHUD boolean
---@field private DonutSegments integer
---@field HideCursor boolean
---@field MouseCursor CS.Barotrauma.CursorState
---@field PreventPauseMenuToggle boolean
---@field RectComponentLabels string[]
---@field ReferenceResolution CS.Microsoft.Xna.Framework.Vector2
---@field SamplerState CS.Microsoft.Xna.Framework.Graphics.SamplerState
---@field SamplerStateClamp CS.Microsoft.Xna.Framework.Graphics.SamplerState
--- Has the selected Screen changed since the last time the GUI was drawn.
---@field ScreenChanged boolean
---@field VectorComponentLabels string[]
---@field private additions fun(): CS.Barotrauma.GUIComponent
---@field private canonicalCircle CS.Microsoft.Xna.Framework.Vector2[]
---@field private debugDrawEvents boolean
---@field private debugDrawMetaData CS.Barotrauma.GUI.DebugDrawMetaData
---@field private debugDrawSounds boolean
---@field private donutVerts CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@field private firstAdditions CS.Barotrauma.GUIComponent[]
---@field private isSavingIndicatorEnabled boolean
---@field private lastAdditions CS.Barotrauma.GUIComponent[]
---@field private loadedSpritesText string
---@field private loadedSpritesUpdateTime CS.System.DateTime
---@field private messages CS.Barotrauma.GUIMessage[]
---@field private mutex any
---@field private removals fun(): CS.Barotrauma.GUIComponent
---@field private savingIndicatorColor CS.Microsoft.Xna.Framework.Color
---@field private savingIndicatorColorLerpAmount number
---@field private savingIndicatorSpriteIndex number
---@field private savingIndicatorState CS.Barotrauma.GUI.SavingIndicatorState
---@field private settingsMenuOpen boolean
---@field private solidWhiteTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
--- The keyboard subscriber at the previous ClearUpdateList call.
---@field private subscriberAtLastClear CS.EventInput.IKeyboardSubscriber
---@field private timeUntilSavingIndicatorDisabled number | nil
---@field private updateList CS.Barotrauma.GUIComponent[]
---@field private updateListSet fun(): CS.Barotrauma.GUIComponent
---@field private usedIndicatorAngles number[]
CS.Barotrauma.GUI = {}

---@param message CS.Barotrauma.LocalizedString
---@param color CS.Microsoft.Xna.Framework.Color
---@param lifeTime number | nil
---@param playSound? boolean
---@param font CS.Barotrauma.GUIFont
---@overload fun(message: string, color: CS.Microsoft.Xna.Framework.Color, lifeTime: (number | nil), playSound?: boolean, font: CS.Barotrauma.GUIFont)
---@overload fun(message: CS.Barotrauma.LocalizedString, color: CS.Microsoft.Xna.Framework.Color, pos: CS.Microsoft.Xna.Framework.Vector2, velocity: CS.Microsoft.Xna.Framework.Vector2, lifeTime?: number, playSound?: boolean, soundType?: CS.Barotrauma.GUISoundType, subId?: integer)
---@overload fun(message: string, color: CS.Microsoft.Xna.Framework.Color, pos: CS.Microsoft.Xna.Framework.Vector2, velocity: CS.Microsoft.Xna.Framework.Vector2, lifeTime?: number, playSound?: boolean, soundType?: CS.Barotrauma.GUISoundType, subId?: integer)
function CS.Barotrauma.GUI.AddMessage(message, color, lifeTime, playSound, font) end

--- Adds the component on the addition queue. Note: does not automatically add children, because we might want to enforce a custom order for them.
---@param component CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUI.AddToUpdateList(component) end

---@param f number
---@return number
function CS.Barotrauma.GUI.AdjustForTextScale(f) end

---@param header CS.Barotrauma.LocalizedString
---@param body CS.Barotrauma.LocalizedString
---@param onConfirm fun()
---@param onDeny fun()
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2 | nil
---@param minSize CS.Microsoft.Xna.Framework.Point | nil
---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.GUI.AskForConfirmation(header, body, onConfirm, onDeny, relativeSize, minSize) end

---@private
---@param startOffset integer
---@param spacing integer
---@param counter integer
---@param extra integer
---@return integer
---@overload fun(startOffset: integer, spacing: integer, size: integer, counter: integer, extra: integer): integer
function CS.Barotrauma.GUI.CalculateAbsoluteOffset(startOffset, spacing, counter, extra) end

---@private
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2
---@param startOffsetRelative number
---@param startOffsetAbsolute integer
---@param relativeSpacing number
---@param absoluteSpacing integer
---@param counter integer
---@param extra integer
---@param isHorizontal boolean
---@return CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Point>
---@overload fun(absoluteSize: CS.Microsoft.Xna.Framework.Point, startOffsetRelative: number, startOffsetAbsolute: integer, relativeSpacing: number, absoluteSpacing: integer, counter: integer, extra: integer, isHorizontal: boolean): CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Point>
function CS.Barotrauma.GUI.CalculateOffsets(relativeSize, startOffsetRelative, startOffsetAbsolute, relativeSpacing, absoluteSpacing, counter, extra, isHorizontal) end

---@private
---@param startOffset number
---@param spacing number
---@param counter integer
---@return number
---@overload fun(startOffset: number, spacing: number, size: number, counter: integer): number
function CS.Barotrauma.GUI.CalculateRelativeOffset(startOffset, spacing, counter) end

---@private
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param clampTo CS.Microsoft.Xna.Framework.Rectangle
---@param moveAmount CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUI.ClampMoveAmount(rect, clampTo, moveAmount) end

function CS.Barotrauma.GUI.ClearCursorWait() end

function CS.Barotrauma.GUI.ClearMessages() end

function CS.Barotrauma.GUI.ClearUpdateList() end

---@param count integer
---@param absoluteSize CS.Microsoft.Xna.Framework.Point
---@param parent CS.Barotrauma.RectTransform
---@param anchor? CS.Barotrauma.Anchor
---@param pivot CS.Barotrauma.Pivot | nil
---@param absoluteSpacing? integer
---@param relativeSpacing? number
---@param extraSpacing fun(arg: integer): integer
---@param startOffsetAbsolute? integer
---@param startOffsetRelative? number
---@param isHorizontal? boolean
---@param textAlignment? CS.Barotrauma.Alignment
---@param style? string
---@return CS.Barotrauma.GUIButton[]
---@overload fun(count: integer, relativeSize: CS.Microsoft.Xna.Framework.Vector2, parent: CS.Barotrauma.RectTransform, anchor?: CS.Barotrauma.Anchor, pivot: (CS.Barotrauma.Pivot | nil), minSize: (CS.Microsoft.Xna.Framework.Point | nil), maxSize: (CS.Microsoft.Xna.Framework.Point | nil), absoluteSpacing?: integer, relativeSpacing?: number, extraSpacing: (fun(arg: integer): integer), startOffsetAbsolute?: integer, startOffsetRelative?: number, isHorizontal?: boolean, textAlignment?: CS.Barotrauma.Alignment, style?: string): CS.Barotrauma.GUIButton[]
function CS.Barotrauma.GUI.CreateButtons(count, absoluteSize, parent, anchor, pivot, absoluteSpacing, relativeSpacing, extraSpacing, startOffsetAbsolute, startOffsetRelative, isHorizontal, textAlignment, style) end

---@param radius integer
---@param height integer
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.GUI.CreateCapsule(radius, height) end

---@param radius integer
---@param filled? boolean
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.GUI.CreateCircle(radius, filled) end

--- Creates a 7-segment display.
---@param rect CS.Barotrauma.RectTransform
---@param leftLabelText CS.Barotrauma.LocalizedString
---@param rightLabelText CS.Barotrauma.LocalizedString
---@param tooltip CS.Barotrauma.LocalizedString
---@param leftLabelFont CS.Barotrauma.GUIFont
---@return CS.Barotrauma.GUITextBlock
---@return CS.Barotrauma.GUITextBlock
---@return CS.Barotrauma.GUITextBlock
function CS.Barotrauma.GUI.CreateDigitalDisplay(rect, leftLabelText, rightLabelText, tooltip, leftLabelFont) end

---@param value CS.System.Enum
---@param elementHeight integer
---@param name CS.Barotrauma.LocalizedString
---@param parent CS.Barotrauma.RectTransform
---@param toolTip string
---@param font CS.Barotrauma.GUIFont
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUI.CreateEnumField(value, elementHeight, name, parent, toolTip, font) end

--- Creates a pre-built filter box.
---@param rectT CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUITextBox
function CS.Barotrauma.GUI.CreateFilterBox(rectT) end

---@param rect CS.Barotrauma.RectTransform
---@param style? string
---@param label CS.Barotrauma.LocalizedString
---@param tooltip CS.Barotrauma.LocalizedString
---@param labelFont CS.Barotrauma.GUIFont
---@return CS.Barotrauma.GUITickBox
function CS.Barotrauma.GUI.CreateIndicatorLight(rect, style, label, tooltip, labelFont) end

---@param value CS.Microsoft.Xna.Framework.Point
---@param elementHeight integer
---@param displayName CS.Barotrauma.LocalizedString
---@param parent CS.Barotrauma.RectTransform
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUI.CreatePointField(value, elementHeight, displayName, parent, toolTip) end

---@param width integer
---@param height integer
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.GUI.CreateRectangle(width, height) end

---@param value CS.Microsoft.Xna.Framework.Rectangle
---@param elementHeight integer
---@param name CS.Barotrauma.LocalizedString
---@param parent CS.Barotrauma.RectTransform
---@param toolTip CS.Barotrauma.LocalizedString
---@param font CS.Barotrauma.GUIFont
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUI.CreateRectangleField(value, elementHeight, name, parent, toolTip, font) end

---@param rectT CS.Barotrauma.RectTransform
---@param text string
---@param placeholder CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUITextBox
function CS.Barotrauma.GUI.CreateTextBoxWithPlaceholder(rectT, text, placeholder) end

---@param value CS.Microsoft.Xna.Framework.Vector2
---@param elementHeight integer
---@param name CS.Barotrauma.LocalizedString
---@param parent CS.Barotrauma.RectTransform
---@param toolTip CS.Barotrauma.LocalizedString
---@param font CS.Barotrauma.GUIFont
---@param decimalsToDisplay? integer
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUI.CreateVector2Field(value, elementHeight, name, parent, toolTip, font, decimalsToDisplay) end

---@param textTag string
---@param confirmAction fun()
function CS.Barotrauma.GUI.CreateVerificationPrompt(textTag, confirmAction) end

---@param delay? number
function CS.Barotrauma.GUI.DisableSavingIndicatorDelayed(delay) end

--- By default, all the gui elements are drawn automatically in the same order they appear on the update list.
---@param cam CS.Barotrauma.Camera
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUI.Draw(cam, spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param backgroundSprite CS.Barotrauma.Sprite
---@param color CS.Microsoft.Xna.Framework.Color
---@param drawArea CS.Microsoft.Xna.Framework.Rectangle | nil
---@param spriteEffects? CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
function CS.Barotrauma.GUI.DrawBackgroundSprite(spriteBatch, backgroundSprite, color, drawArea, spriteEffects) end

--- Draws a bezier curve with dots.
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param control CS.Microsoft.Xna.Framework.Vector2
---@param pointCount integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param dotSize? integer
function CS.Barotrauma.GUI.DrawBezierWithDots(spriteBatch, start, __end__, control, pointCount, color, dotSize) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param text string
---@param color CS.Microsoft.Xna.Framework.Color
---@param isHoldable? boolean
---@return boolean
function CS.Barotrauma.GUI.DrawButton(sb, rect, text, color, isHoldable) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param length number
---@param radius number
---@param rotation number
---@param clr CS.Microsoft.Xna.Framework.Color
---@param depth? number
---@param thickness? number
function CS.Barotrauma.GUI.DrawCapsule(sb, origin, length, radius, rotation, clr, depth, thickness) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUI.DrawCursor(spriteBatch) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param radii CS.Barotrauma.Range<number>
---@param sectionRad number
---@param clr CS.Microsoft.Xna.Framework.Color
---@param depth? number
---@param rotationRad? number
function CS.Barotrauma.GUI.DrawDonutSection(sb, center, radii, sectionRad, clr, depth, rotationRad) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param clr CS.Microsoft.Xna.Framework.Color
---@param depth? number
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, start: CS.Microsoft.Xna.Framework.Vector2, size: CS.Microsoft.Xna.Framework.Vector2, clr: CS.Microsoft.Xna.Framework.Color, depth?: number)
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, position: CS.Microsoft.Xna.Framework.Vector2, size: CS.Microsoft.Xna.Framework.Vector2, pivot: CS.Microsoft.Xna.Framework.Vector2, rotation: number, clr: CS.Microsoft.Xna.Framework.Color, depth?: number)
function CS.Barotrauma.GUI.DrawFilledRectangle(sb, rect, clr, depth) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param cam CS.Barotrauma.Camera
---@param hideDist number
---@param sprite CS.Barotrauma.Sprite
---@param color CS.Microsoft.Xna.Framework.Color
---@param createOffset? boolean
---@param scaleMultiplier? number
---@param overrideAlpha number | nil
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, worldPosition: CS.Microsoft.Xna.Framework.Vector2, cam: CS.Barotrauma.Camera, visibleRange: CS.Barotrauma.Range<number>, sprite: CS.Barotrauma.Sprite, color: CS.Microsoft.Xna.Framework.Color, createOffset?: boolean, scaleMultiplier?: number, overrideAlpha: (number | nil), label: CS.Barotrauma.LocalizedString): nil, CS.Microsoft.Xna.Framework.Vector2, CS.Barotrauma.Range<number>, CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.GUI.DrawIndicator(spriteBatch, worldPosition, cam, hideDist, sprite, color, createOffset, scaleMultiplier, overrideAlpha) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param clr CS.Microsoft.Xna.Framework.Color
---@param depth? number
---@param width? number
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, sprite: CS.Barotrauma.Sprite, start: CS.Microsoft.Xna.Framework.Vector2, end: CS.Microsoft.Xna.Framework.Vector2, clr: CS.Microsoft.Xna.Framework.Color, depth?: number, width?: integer)
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, start: CS.Microsoft.Xna.Framework.Vector2, end: CS.Microsoft.Xna.Framework.Vector2, clr: CS.Microsoft.Xna.Framework.Color, depth?: number, width?: integer)
function CS.Barotrauma.GUI.DrawLine(sb, start, __end__, clr, depth, width) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUI.DrawMessageBoxesOnly(spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.GUI.DrawMessages(spriteBatch, cam) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@param progress number
---@param clr CS.Microsoft.Xna.Framework.Color
---@param depth? number
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, start: CS.Microsoft.Xna.Framework.Vector2, size: CS.Microsoft.Xna.Framework.Vector2, progress: number, clr: CS.Microsoft.Xna.Framework.Color, outlineColor: CS.Microsoft.Xna.Framework.Color, depth?: number)
function CS.Barotrauma.GUI.DrawProgressBar(sb, start, size, progress, clr, depth) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param corners CS.Microsoft.Xna.Framework.Vector2[]
---@param clr CS.Microsoft.Xna.Framework.Color
---@param depth? number
---@param thickness? number
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, rect: CS.Microsoft.Xna.Framework.Rectangle, clr: CS.Microsoft.Xna.Framework.Color, isFilled?: boolean, depth?: number, thickness?: number)
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, start: CS.Microsoft.Xna.Framework.Vector2, size: CS.Microsoft.Xna.Framework.Vector2, clr: CS.Microsoft.Xna.Framework.Color, isFilled?: boolean, depth?: number, thickness?: number)
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, center: CS.Microsoft.Xna.Framework.Vector2, width: number, height: number, rotation: number, clr: CS.Microsoft.Xna.Framework.Color, depth?: number, thickness?: number)
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, position: CS.Microsoft.Xna.Framework.Vector2, size: CS.Microsoft.Xna.Framework.Vector2, origin: CS.Microsoft.Xna.Framework.Vector2, rotation: number, clr: CS.Microsoft.Xna.Framework.Color, depth?: number, thickness?: number, outlinePos?: CS.Barotrauma.GUI.OutlinePosition)
function CS.Barotrauma.GUI.DrawRectangle(sb, corners, clr, depth, thickness) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUI.DrawSavingIndicator(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param from CS.Microsoft.Xna.Framework.Vector2
---@param dir CS.Microsoft.Xna.Framework.Vector2
---@param amplitude number
---@param length number
---@param scale number
---@param pointCount integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param dotSize? integer
function CS.Barotrauma.GUI.DrawSineWithDots(spriteBatch, from, dir, amplitude, length, scale, pointCount, color, dotSize) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param text CS.Barotrauma.LocalizedString
---@param color CS.Microsoft.Xna.Framework.Color
---@param backgroundColor CS.Microsoft.Xna.Framework.Color | nil
---@param backgroundPadding? integer
---@param font CS.Barotrauma.GUIFont
---@param forceUpperCase? CS.Barotrauma.ForceUpperCase
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, pos: CS.Microsoft.Xna.Framework.Vector2, text: string, color: CS.Microsoft.Xna.Framework.Color, backgroundColor: (CS.Microsoft.Xna.Framework.Color | nil), backgroundPadding?: integer, font: CS.Barotrauma.GUIFont, forceUpperCase?: CS.Barotrauma.ForceUpperCase)
function CS.Barotrauma.GUI.DrawString(sb, pos, text, color, backgroundColor, backgroundPadding, font, forceUpperCase) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param text string
---@param color CS.Microsoft.Xna.Framework.Color
---@param richTextData CS.Barotrauma.RichTextData[] | nil
---@param backgroundColor CS.Microsoft.Xna.Framework.Color | nil
---@param backgroundPadding? integer
---@param font CS.Barotrauma.GUIFont
---@param depth? number
---@return nil
---@return CS.Barotrauma.RichTextData[] | nil
function CS.Barotrauma.GUI.DrawStringWithColors(sb, pos, text, color, richTextData, backgroundColor, backgroundPadding, font, depth) end

---@param c CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUI.ForceMouseOn(c) end

---@return fun(): CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUI.GetAdditions() end

---@private
---@param deltaTime number
function CS.Barotrauma.GUI.HandlePersistingElements(deltaTime) end

---@param referenceResolution CS.Microsoft.Xna.Framework.Point
---@param referenceUIScale number
---@param referenceHUDScale number
---@return boolean
function CS.Barotrauma.GUI.HasSizeChanged(referenceResolution, referenceUIScale, referenceHUDScale) end

function CS.Barotrauma.GUI.Init() end

---@param f number
---@return integer
function CS.Barotrauma.GUI.IntScale(f) end

---@param f number
---@return integer
function CS.Barotrauma.GUI.IntScaleCeiling(f) end

---@param f number
---@return integer
function CS.Barotrauma.GUI.IntScaleFloor(f) end

--- Is the mouse on the specified UI component or any of its children?
---@param target CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.GUI.IsMouseOn(target) end

---@param header CS.Barotrauma.LocalizedString
---@param body CS.Barotrauma.LocalizedString
function CS.Barotrauma.GUI.NotifyPrompt(header, body) end

---@param v CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.GUI.PointScale(v) end

---@param elements CS.Barotrauma.GUIComponent[]
---@param disallowedAreas CS.Microsoft.Xna.Framework.Rectangle[]
---@param clampArea CS.Microsoft.Xna.Framework.Rectangle | nil
function CS.Barotrauma.GUI.PreventElementOverlap(elements, disallowedAreas, clampArea) end

---@private
function CS.Barotrauma.GUI.ProcessAdditions() end

---@private
---@param list CS.Barotrauma.GUIComponent[]
function CS.Barotrauma.GUI.ProcessHelperList(list) end

---@private
function CS.Barotrauma.GUI.ProcessRemovals() end

---@param header CS.Barotrauma.LocalizedString
---@param body string
---@param onConfirm fun(obj: string)
---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.GUI.PromptTextInput(header, body, onConfirm) end

---@private
function CS.Barotrauma.GUI.RefreshUpdateList() end

--- Adds the component on the removal queue. Removal list is evaluated last, and thus any item on both lists are not added to update list.
---@param component CS.Barotrauma.GUIComponent
---@param alsoChildren? boolean
function CS.Barotrauma.GUI.RemoveFromUpdateList(component, alsoChildren) end

---@param waitSeconds? integer
---@param endCondition fun(): boolean
function CS.Barotrauma.GUI.SetCursorWaiting(waitSeconds, endCondition) end

---@param enabled boolean
function CS.Barotrauma.GUI.SetSavingIndicatorState(enabled) end

---@overload fun(button: CS.Barotrauma.GUIButton, obj: any): boolean
function CS.Barotrauma.GUI.TogglePauseMenu() end

---@private
---@param data CS.Microsoft.Xna.Framework.Color[]
---@param index integer
---@param value CS.Microsoft.Xna.Framework.Color
---@return boolean
function CS.Barotrauma.GUI.TrySetArray(data, index, value) end

---@param deltaTime number
function CS.Barotrauma.GUI.Update(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.GUI.UpdateGUIMessageBoxesOnly(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.GUI.UpdateMessages(deltaTime) end

---@private
---@param c CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.CursorState
function CS.Barotrauma.GUI.UpdateMouseCursorState(c) end

--- Updated automatically before updating the elements on the update list.
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUI.UpdateMouseOn() end

---@private
---@param deltaTime number
function CS.Barotrauma.GUI.UpdateSavingIndicator(deltaTime) end

---@generic T
---@param generic0 userdata
---@param count integer
---@param absoluteSize CS.Microsoft.Xna.Framework.Point
---@param parent CS.Barotrauma.RectTransform
---@param constructor fun(arg: CS.Barotrauma.RectTransform): T
---@param anchor? CS.Barotrauma.Anchor
---@param pivot CS.Barotrauma.Pivot | nil
---@param absoluteSpacing? integer
---@param relativeSpacing? number
---@param extraSpacing fun(arg: integer): integer
---@param startOffsetAbsolute? integer
---@param startOffsetRelative? number
---@param isHorizontal? boolean
---@return T[]
---@overload fun(generic0: userdata, count: integer, relativeSize: CS.Microsoft.Xna.Framework.Vector2, parent: CS.Barotrauma.RectTransform, constructor: (fun(arg: CS.Barotrauma.RectTransform): T), anchor?: CS.Barotrauma.Anchor, pivot: (CS.Barotrauma.Pivot | nil), minSize: (CS.Microsoft.Xna.Framework.Point | nil), maxSize: (CS.Microsoft.Xna.Framework.Point | nil), absoluteSpacing?: integer, relativeSpacing?: number, extraSpacing: (fun(arg: integer): integer), startOffsetAbsolute?: integer, startOffsetRelative?: number, isHorizontal?: boolean): T[]
---@overload fun(generic0: userdata, count: integer, parent: CS.Barotrauma.RectTransform, constructor: (fun(arg: CS.Barotrauma.RectTransform): T), relativeSize: (CS.Microsoft.Xna.Framework.Vector2 | nil), absoluteSize: (CS.Microsoft.Xna.Framework.Point | nil), anchor?: CS.Barotrauma.Anchor, pivot: (CS.Barotrauma.Pivot | nil), minSize: (CS.Microsoft.Xna.Framework.Point | nil), maxSize: (CS.Microsoft.Xna.Framework.Point | nil), absoluteSpacing?: integer, relativeSpacing?: number, extraSpacing: (fun(arg: integer): integer), startOffsetAbsolute?: integer, startOffsetRelative?: number, isHorizontal?: boolean): T[]
function CS.Barotrauma.GUI.CreateElements(generic0, count, absoluteSize, parent, constructor, anchor, pivot, absoluteSpacing, relativeSpacing, extraSpacing, startOffsetAbsolute, startOffsetRelative, isHorizontal) end

---@class CS.Barotrauma.GUI.DebugDrawMetaData
---@field Enabled boolean
---@field FactionMetadata boolean
---@field Offset integer
---@field UpgradeLevels boolean
---@field UpgradePrices boolean
---@overload fun(): CS.Barotrauma.GUI.DebugDrawMetaData
CS.Barotrauma.GUI.DebugDrawMetaData = {}

---@enum CS.Barotrauma.GUI.OutlinePosition
CS.Barotrauma.GUI.OutlinePosition = {
    Default = 0,
    Inside = 1,
    Centered = 2,
    Outside = 3,
}

---@enum CS.Barotrauma.GUI.SavingIndicatorState
CS.Barotrauma.GUI.SavingIndicatorState = {
    None = 0,
    FadingIn = 1,
    FadingOut = 2,
}

---@class CS.Barotrauma.GUIButton: CS.Barotrauma.GUIComponent
---@field ClickSound CS.Barotrauma.GUISoundType
---@field Color CS.Microsoft.Xna.Framework.Color
---@field DisabledTextColor CS.Microsoft.Xna.Framework.Color
---@field Enabled boolean
---@field FlashTimer number
---@field Font CS.Barotrauma.GUIFont
---@field ForceUpperCase CS.Barotrauma.ForceUpperCase
---@field Frame CS.Barotrauma.GUIFrame
---@field HoldDurationSeconds number
---@field HoverColor CS.Microsoft.Xna.Framework.Color
---@field HoverTextColor CS.Microsoft.Xna.Framework.Color
---@field OutlineColor CS.Microsoft.Xna.Framework.Color
---@field PlaySoundOnSelect boolean
---@field PressedColor CS.Microsoft.Xna.Framework.Color
---@field Pulse boolean
---@field RequireHold boolean
---@field SelectedColor CS.Microsoft.Xna.Framework.Color
---@field SelectedTextColor CS.Microsoft.Xna.Framework.Color
---@field Text CS.Barotrauma.LocalizedString
---@field TextBlock CS.Barotrauma.GUITextBlock
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field ToolTip CS.Barotrauma.RichString
---@field CanBeSelected boolean
---@field OnButtonDown fun(): boolean
---@field OnClicked fun(button: CS.Barotrauma.GUIButton, obj: any): boolean
---@field OnPressed fun(): boolean
---@field private flashed boolean
---@field protected frame CS.Barotrauma.GUIFrame
---@field private holdOverlay CS.Barotrauma.GUIComponent
---@field private holdTimer number
---@field private pulseExpand number
---@field private pulseTimer number
---@field private requireHold boolean
---@field protected textBlock CS.Barotrauma.GUITextBlock
---@overload fun(rectT: CS.Barotrauma.RectTransform, textAlignment?: CS.Barotrauma.Alignment, style?: string, color: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.GUIButton
---@overload fun(rectT: CS.Barotrauma.RectTransform, text: CS.Barotrauma.LocalizedString, textAlignment?: CS.Barotrauma.Alignment, style?: string, color: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.GUIButton
CS.Barotrauma.GUIButton = {}

---@param style CS.Barotrauma.GUIComponentStyle
function CS.Barotrauma.GUIButton.ApplyStyle(style) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIButton.Draw(spriteBatch) end

---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param flashDuration? number
---@param useRectangleFlash? boolean
---@param useCircularFlash? boolean
---@param flashRectInflate CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.GUIButton.Flash(color, flashDuration, useRectangleFlash, useCircularFlash, flashRectInflate) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIButton.Update(deltaTime) end

---@alias CS.Barotrauma.GUIButton.OnButtonDownHandler fun(): boolean

---@alias CS.Barotrauma.GUIButton.OnClickedHandler fun(button: CS.Barotrauma.GUIButton, obj: any): boolean

---@alias CS.Barotrauma.GUIButton.OnPressedHandler fun(): boolean

---@class CS.Barotrauma.GUICanvas: CS.Barotrauma.RectTransform
---@field Instance CS.Barotrauma.GUICanvas
---@field protected NonScaledUIRect CS.Microsoft.Xna.Framework.Rectangle
---@field private Size CS.Microsoft.Xna.Framework.Vector2
---@field private childrenWeakRef CS.System.WeakReference<CS.Barotrauma.RectTransform>[]
---@field private _instance CS.Barotrauma.GUICanvas
---@overload fun(): CS.Barotrauma.GUICanvas
CS.Barotrauma.GUICanvas = {}

---@private
---@param _ CS.Barotrauma.RectTransform
function CS.Barotrauma.GUICanvas.OnChildrenChanged(_) end

---@private
function CS.Barotrauma.GUICanvas.RecalculateSize() end

---@private
function CS.Barotrauma.GUICanvas.RefreshChildren() end

---@enum CS.Barotrauma.GUICanvas.ResizeAxis
CS.Barotrauma.GUICanvas.ResizeAxis = {
    Both = 0,
    X = 1,
    Y = 2,
}

---@class CS.Barotrauma.GUIColor: CS.Barotrauma.GUISelector<CS.Barotrauma.GUIColorPrefab>
---@field Value CS.Microsoft.Xna.Framework.Color
---@field private fallbackColor CS.Microsoft.Xna.Framework.Color
---@operator mul(number): CS.Microsoft.Xna.Framework.Color
---@overload fun(identifier: string, fallbackColor: CS.Microsoft.Xna.Framework.Color): CS.Barotrauma.GUIColor
CS.Barotrauma.GUIColor = {}

---@class CS.Barotrauma.GUIColorPicker: CS.Barotrauma.GUIComponent
---@field CurrentColor CS.Microsoft.Xna.Framework.Color
---@field private HueArea CS.Microsoft.Xna.Framework.Rectangle
---@field private MainArea CS.Microsoft.Xna.Framework.Rectangle
---@field OnColorSelected fun(component: CS.Barotrauma.GUIColorPicker, color: CS.Microsoft.Xna.Framework.Color): boolean
---@field SelectedHue number
---@field SelectedSaturation number
---@field SelectedValue number
---@field private colorData CS.Microsoft.Xna.Framework.Color[]
---@field private hueTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private isInitialized boolean
---@field private mainTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private mouseHeld boolean
---@field private selectedRect CS.Microsoft.Xna.Framework.Rectangle
---@field private transparentBlack CS.Microsoft.Xna.Framework.Color
---@field private transparentWhite CS.Microsoft.Xna.Framework.Color
---@overload fun(rectT: CS.Barotrauma.RectTransform, style: string): CS.Barotrauma.GUIColorPicker
CS.Barotrauma.GUIColorPicker = {}

---@private
---@param data CS.Microsoft.Xna.Framework.Color[]
---@param width integer
---@param height integer
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.GUIColorPicker.CreateGradientTexture(data, width, height) end

function CS.Barotrauma.GUIColorPicker.Dispose() end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIColorPicker.Draw(spriteBatch) end

---@private
---@param x number
---@param y number
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.GUIColorPicker.DrawHVArea(x, y) end

---@private
---@param x number
---@param y number
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.GUIColorPicker.DrawHueArea(x, y) end

---@private
---@param data CS.Microsoft.Xna.Framework.Color[]
---@param width integer
---@param height integer
---@param algorithm fun(arg1: number, arg2: number): CS.Microsoft.Xna.Framework.Color
---@return nil
---@return CS.Microsoft.Xna.Framework.Color[]
function CS.Barotrauma.GUIColorPicker.GenerateGradient(data, width, height, algorithm) end

---@private
function CS.Barotrauma.GUIColorPicker.Init() end

function CS.Barotrauma.GUIColorPicker.RefreshHue() end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIColorPicker.Update(deltaTime) end

---@alias CS.Barotrauma.GUIColorPicker.OnColorSelectedHandler fun(component: CS.Barotrauma.GUIColorPicker, color: CS.Microsoft.Xna.Framework.Color): boolean

---@class CS.Barotrauma.GUIColorPrefab: CS.Barotrauma.GUIPrefab
---@field Color CS.Microsoft.Xna.Framework.Color
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.UIStyleFile): CS.Barotrauma.GUIColorPrefab
CS.Barotrauma.GUIColorPrefab = {}

function CS.Barotrauma.GUIColorPrefab.Dispose() end

---@class CS.Barotrauma.GUIComponent
---@field AutoDraw boolean
---@field AutoUpdate boolean
---@field Bounce boolean
---@field Center CS.Microsoft.Xna.Framework.Vector2
---@field Children fun(): CS.Barotrauma.GUIComponent
---@field ClampMouseRectToParent boolean
---@field Color CS.Microsoft.Xna.Framework.Color
---@field ColorCrossFadeTime number
---@field ColorTransition CS.Barotrauma.TransitionMode
---@field CountChildren integer
--- Currently only used for the fade effect in GUIListBox, should be set to the same value as Color but only assigned once
---@field DefaultColor CS.Microsoft.Xna.Framework.Color
---@field DisabledColor CS.Microsoft.Xna.Framework.Color
---@field Enabled boolean
---@field FallBackState CS.Barotrauma.SpriteFallBackState
---@field FlashTimer number
---@field Font CS.Barotrauma.GUIFont
---@field GlowOnSelect boolean
---@field HoverColor CS.Microsoft.Xna.Framework.Color
---@field IgnoreLayoutGroups boolean
---@field MouseRect CS.Microsoft.Xna.Framework.Rectangle
---@field OutlineColor CS.Microsoft.Xna.Framework.Color
---@field OutlineThickness number
---@field Parent CS.Barotrauma.GUIComponent
---@field PlaySoundOnSelect boolean
---@field PressedColor CS.Microsoft.Xna.Framework.Color
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field RectTransform CS.Barotrauma.RectTransform
---@field Selected boolean
---@field SelectedColor CS.Microsoft.Xna.Framework.Color
---@field SpriteCrossFadeTime number
---@field State CS.Barotrauma.GUIComponent.ComponentState
---@field Style CS.Barotrauma.GUIComponentStyle
---@field ToolTip CS.Barotrauma.RichString
---@field UVOffset CS.Microsoft.Xna.Framework.Vector2
---@field UpdateOrder integer
---@field Visible boolean
---@field AlwaysOverrideCursor boolean
---@field CanBeFocused boolean
--- If set, the mouse rect of this element is clamped within the bounds of the specified component (Rectangle) and ClampMouseRectToParent).
---@field ClampMouseRectToGUIComponent CS.Barotrauma.GUIComponent
---@field ExternalHighlight boolean
---@field HoverCursor CS.Barotrauma.CursorState
---@field OnAddedToGUIUpdateList fun(obj: CS.Barotrauma.GUIComponent)
--- Triggers when a tooltip should be draw on the component. Note that the callback triggers even if the item has no tooltip (which can be useful for e.g. only contructing the tooltip when needed).
---@field OnDrawToolTip fun(obj: CS.Barotrauma.GUIComponent)
---@field OnSecondaryClicked fun(component: CS.Barotrauma.GUIComponent, userData: any): boolean
---@field SpriteEffects CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@field UserData any
---@field protected _currentColor CS.Microsoft.Xna.Framework.Color
---@field protected _previousState CS.Barotrauma.GUIComponent.ComponentState
---@field protected _state CS.Barotrauma.GUIComponent.ComponentState
---@field protected alignment CS.Barotrauma.Alignment
---@field private bounceDown boolean
---@field private bounceJump number
---@field private bounceTimer number
---@field protected color CS.Microsoft.Xna.Framework.Color
---@field private colorFadeTimer number
---@field protected disabledColor CS.Microsoft.Xna.Framework.Color
---@field protected enabled boolean
---@field protected flashColor CS.Microsoft.Xna.Framework.Color
---@field protected flashDuration number
---@field private flashRectInflate CS.Microsoft.Xna.Framework.Vector2
---@field protected flashTimer number
---@field protected hoverColor CS.Microsoft.Xna.Framework.Color
---@field private ignoreLayoutGroups boolean
---@field protected isSelected boolean
---@field protected pressedColor CS.Microsoft.Xna.Framework.Color
---@field private pulsateCoroutine CS.Barotrauma.CoroutineHandle
---@field private rectTransform CS.Barotrauma.RectTransform
---@field protected selectedColor CS.Microsoft.Xna.Framework.Color
---@field private spriteFadeTimer number
---@field sprites table<CS.Barotrauma.GUIComponent.ComponentState, CS.Barotrauma.UISprite[]>
---@field protected styleHierarchy CS.Barotrauma.Identifier[]
---@field private toolTip CS.Barotrauma.RichString
---@field private useCircularFlash boolean
---@field private useRectangleFlash boolean
---@field OpenAccordionPopups CS.Barotrauma.GUIComponent[]
---@field private toolTipBlock CS.Barotrauma.GUITextBlock
CS.Barotrauma.GUIComponent = {}

---@param ignoreChildren? boolean
---@param order? integer
function CS.Barotrauma.GUIComponent.AddToGUIUpdateList(ignoreChildren, order) end

---@param style CS.Barotrauma.GUIComponentStyle
function CS.Barotrauma.GUIComponent.ApplySizeRestrictions(style) end

---@param style CS.Barotrauma.GUIComponentStyle
function CS.Barotrauma.GUIComponent.ApplyStyle(style) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.GUIComponent.CheckConditional(element) end

---@protected
---@param r CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.GUIComponent.ClampRect(r) end

--- Clamps the component's rect position to the specified area. Does not resize the component.
---@param clampArea CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.GUIComponent.ClampToArea(clampArea) end

function CS.Barotrauma.GUIComponent.ClearChildren() end

---@private
---@param startScale CS.Microsoft.Xna.Framework.Vector2
---@param endScale CS.Microsoft.Xna.Framework.Vector2
---@param duration number
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.GUIComponent.DoPulsate(startScale, endScale, duration) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIComponent.Draw(spriteBatch) end

--- Only GUI should call this method. Auto drawing follows the order of GUI update list. This order can be tweaked by changing the UpdateOrder property.
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIComponent.DrawAuto(spriteBatch) end

--- Draws all the children manually.
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param recursive boolean
function CS.Barotrauma.GUIComponent.DrawChildren(spriteBatch, recursive) end

--- By default, all the gui elements are drawn automatically in the same order they appear on the update list.
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param alsoChildren? boolean
---@param recursive? boolean
function CS.Barotrauma.GUIComponent.DrawManually(spriteBatch, alsoChildren, recursive) end

--- Creates and draws a tooltip.
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, toolTip: CS.Barotrauma.RichString, pos: CS.Microsoft.Xna.Framework.Vector2, textColor: (CS.Microsoft.Xna.Framework.Color | nil), backgroundColor: (CS.Microsoft.Xna.Framework.Color | nil))
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, toolTip: CS.Barotrauma.RichString, targetElement: CS.Microsoft.Xna.Framework.Rectangle, anchor?: CS.Barotrauma.Anchor, pivot?: CS.Barotrauma.Pivot)
function CS.Barotrauma.GUIComponent.DrawToolTip(spriteBatch) end

---@param wait number
---@param duration number
---@param alsoChildren? boolean
function CS.Barotrauma.GUIComponent.FadeIn(wait, duration, alsoChildren) end

---@param duration number
---@param removeAfter boolean
---@param wait? number
---@param onRemove fun()
---@param alsoChildren? boolean
function CS.Barotrauma.GUIComponent.FadeOut(duration, removeAfter, wait, onRemove, alsoChildren) end

---@param predicate fun(arg: CS.Barotrauma.GUIComponent): boolean
---@param recursive? boolean
---@return CS.Barotrauma.GUIComponent
---@overload fun(userData: any, recursive?: boolean): CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIComponent.FindChild(predicate, recursive) end

---@param userData any
---@return fun(): CS.Barotrauma.GUIComponent
---@overload fun(predicate: (fun(arg: CS.Barotrauma.GUIComponent): boolean)): fun(): CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIComponent.FindChildren(userData) end

---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param flashDuration? number
---@param useRectangleFlash? boolean
---@param useCircularFlash? boolean
---@param flashRectInflate CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.GUIComponent.Flash(color, flashDuration, useRectangleFlash, useCircularFlash, flashRectInflate) end

function CS.Barotrauma.GUIComponent.ForceLayoutRecalculation() end

function CS.Barotrauma.GUIComponent.ForceUpdate() end

---@param element CS.Barotrauma.ContentXElement
---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIComponent.FromXML(element, parent) end

---@return fun(): CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIComponent.GetAllChildren() end

---@protected
---@param targetColor CS.Microsoft.Xna.Framework.Color
---@param blendedColor CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.GUIComponent.GetBlendedColor(targetColor, blendedColor) end

---@param index integer
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIComponent.GetChild(index) end

---@param obj any
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIComponent.GetChildByUserData(obj) end

---@param child CS.Barotrauma.GUIComponent
---@return integer
function CS.Barotrauma.GUIComponent.GetChildIndex(child) end

---@protected
---@param state CS.Barotrauma.GUIComponent.ComponentState
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.GUIComponent.GetColor(state) end

---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.GUIComponent.ImmediateFlash(color) end

--- Sets the minimum height of the transfrom to equal to the largest of the children's minimum heights (i.e. makes the rect at least large enough to fit the largest element in it vertically)
---@param additionalHeight? integer
function CS.Barotrauma.GUIComponent.InheritChildrenMinHeight(additionalHeight) end

--- Sets the minimum height of the transfrom to equal to the sum of the heights of the children (i.e. makes the element at least large enough to fit all the children vertically)
---@param additionalHeight? integer
function CS.Barotrauma.GUIComponent.InheritTotalChildrenHeight(additionalHeight) end

--- Sets the minimum height of the transfrom to equal to the sum of the minimum heights of the children (i.e. makes the element at least large enough to fit all the children vertically)
---@param additionalHeight? integer
function CS.Barotrauma.GUIComponent.InheritTotalChildrenMinHeight(additionalHeight) end

---@param component CS.Barotrauma.GUIComponent
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.GUIComponent.IsChildOf(component, recursive) end

---@param component CS.Barotrauma.GUIComponent
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.GUIComponent.IsParentOf(component, recursive) end

---@private
---@param to number
---@param duration number
---@param removeAfter boolean
---@param wait? number
---@param onRemove fun()
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.GUIComponent.LerpAlpha(to, duration, removeAfter, wait, onRemove) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parent CS.Barotrauma.RectTransform
---@param openOnTop boolean
---@return CS.Barotrauma.GUIButton
function CS.Barotrauma.GUIComponent.LoadAccordion(element, parent, openOnTop) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIButton
function CS.Barotrauma.GUIComponent.LoadGUIButton(element, parent) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIFrame
function CS.Barotrauma.GUIComponent.LoadGUIFrame(element, parent) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIImage
function CS.Barotrauma.GUIComponent.LoadGUIImage(element, parent) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.GUIComponent.LoadGUILayoutGroup(element, parent) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIListBox
function CS.Barotrauma.GUIComponent.LoadGUIListBox(element, parent) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.RectTransform
---@param overrideText string
---@param anchor CS.Barotrauma.Anchor | nil
---@return CS.Barotrauma.GUITextBlock
function CS.Barotrauma.GUIComponent.LoadGUITextBlock(element, parent, overrideText, anchor) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.RectTransform
function CS.Barotrauma.GUIComponent.LoadGridText(element, parent) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIButton
function CS.Barotrauma.GUIComponent.LoadLink(element, parent) end

---@param startScale CS.Microsoft.Xna.Framework.Vector2
---@param endScale CS.Microsoft.Xna.Framework.Vector2
---@param duration number
function CS.Barotrauma.GUIComponent.Pulsate(startScale, endScale, duration) end

---@param child CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIComponent.RemoveChild(child) end

---@param alsoChildren? boolean
function CS.Barotrauma.GUIComponent.RemoveFromGUIUpdateList(alsoChildren) end

---@protected
---@param a number
function CS.Barotrauma.GUIComponent.SetAlpha(a) end

function CS.Barotrauma.GUIComponent.SetAsFirstChild() end

function CS.Barotrauma.GUIComponent.SetAsLastChild() end

---@param wait number
---@param duration number
---@param amount integer
---@param direction CS.Barotrauma.SlideDirection
function CS.Barotrauma.GUIComponent.SlideIn(wait, duration, amount, direction) end

---@param duration number
---@param amount integer
---@param direction CS.Barotrauma.SlideDirection
function CS.Barotrauma.GUIComponent.SlideOut(duration, amount, direction) end

---@private
---@param duration number
---@param wait number
---@param target CS.Microsoft.Xna.Framework.Vector2
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.GUIComponent.SlideToPosition(duration, wait, target) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIComponent.Update(deltaTime) end

--- Only GUI should call this method. Auto updating follows the order of GUI update list. This order can be tweaked by changing the UpdateOrder property.
---@param deltaTime number
function CS.Barotrauma.GUIComponent.UpdateAuto(deltaTime) end

--- Updates all the children manually.
---@param deltaTime number
---@param recursive boolean
function CS.Barotrauma.GUIComponent.UpdateChildren(deltaTime, recursive) end

--- By default, all the gui elements are updated automatically in the same order they appear on the update list.
---@param deltaTime number
---@param alsoChildren? boolean
---@param recursive? boolean
function CS.Barotrauma.GUIComponent.UpdateManually(deltaTime, alsoChildren, recursive) end

---@generic T
---@param generic0 userdata
---@return T
function CS.Barotrauma.GUIComponent.GetAnyChild(generic0) end

---@enum CS.Barotrauma.GUIComponent.ComponentState
CS.Barotrauma.GUIComponent.ComponentState = {
    None = 0,
    Hover = 1,
    Pressed = 2,
    Selected = 3,
    HoverSelected = 4,
}

---@alias CS.Barotrauma.GUIComponent.SecondaryButtonDownHandler fun(component: CS.Barotrauma.GUIComponent, userData: any): boolean

---@class CS.Barotrauma.GUIComponentStyle: CS.Barotrauma.GUIPrefab
---@field Height integer | nil
---@field Width integer | nil
---@field ChildStyles table<CS.Barotrauma.Identifier, CS.Barotrauma.GUIComponentStyle>
---@field Color CS.Microsoft.Xna.Framework.Color
---@field ColorCrossFadeTime number
---@field DisabledColor CS.Microsoft.Xna.Framework.Color
---@field DisabledTextColor CS.Microsoft.Xna.Framework.Color
---@field Element CS.Barotrauma.ContentXElement
---@field FallBackState CS.Barotrauma.SpriteFallBackState
---@field Font CS.Barotrauma.Identifier
---@field ForceUpperCase boolean
---@field HoverColor CS.Microsoft.Xna.Framework.Color
---@field HoverSelectedTextColor CS.Microsoft.Xna.Framework.Color
---@field HoverTextColor CS.Microsoft.Xna.Framework.Color
---@field Name string
---@field OutlineColor CS.Microsoft.Xna.Framework.Color
---@field Padding CS.Microsoft.Xna.Framework.Vector4
---@field ParentStyle CS.Barotrauma.GUIComponentStyle
---@field PressedColor CS.Microsoft.Xna.Framework.Color
---@field PressedTextColor CS.Microsoft.Xna.Framework.Color
---@field SelectedColor CS.Microsoft.Xna.Framework.Color
---@field SelectedTextColor CS.Microsoft.Xna.Framework.Color
---@field SpriteCrossFadeTime number
---@field Sprites table<CS.Barotrauma.GUIComponent.ComponentState, CS.Barotrauma.UISprite[]>
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field TransitionMode CS.Barotrauma.TransitionMode
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.UIStyleFile, parent: CS.Barotrauma.GUIComponentStyle): CS.Barotrauma.GUIComponentStyle
CS.Barotrauma.GUIComponentStyle = {}

function CS.Barotrauma.GUIComponentStyle.Dispose() end

---@param hierarchy fun(): CS.Barotrauma.Identifier
---@return CS.Barotrauma.GUIComponentStyle
function CS.Barotrauma.GUIComponentStyle.FromHierarchy(hierarchy) end

---@return CS.Barotrauma.Sprite
function CS.Barotrauma.GUIComponentStyle.GetDefaultSprite() end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.GUIComponentStyle.GetSize(element) end

---@param state CS.Barotrauma.GUIComponent.ComponentState
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.GUIComponentStyle.GetSprite(state) end

function CS.Barotrauma.GUIComponentStyle.RefreshSize() end

---@param style CS.Barotrauma.GUIComponentStyle
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.GUIComponentStyle.ToHierarchy(style) end

---@class CS.Barotrauma.GUIContextMenu: CS.Barotrauma.GUIComponent
---@field HeaderLabel CS.Barotrauma.GUITextBlock
---@field private Options table<CS.Barotrauma.ContextMenuOption, CS.Barotrauma.GUITextBlock>
---@field ParentOption CS.Barotrauma.GUITextBlock
---@field private SubMenu CS.Barotrauma.GUIContextMenu
---@field CurrentContextMenu CS.Barotrauma.GUIContextMenu
---@overload fun(position: (CS.Microsoft.Xna.Framework.Vector2 | nil), header: CS.Barotrauma.LocalizedString, style: string, ...: CS.Barotrauma.ContextMenuOption): CS.Barotrauma.GUIContextMenu
CS.Barotrauma.GUIContextMenu = {}

function CS.Barotrauma.GUIContextMenu.AddActiveToGUIUpdateList() end

---@param ignoreChildren? boolean
---@param order? integer
function CS.Barotrauma.GUIContextMenu.AddToGUIUpdateList(ignoreChildren, order) end

---@param ... CS.Barotrauma.ContextMenuOption
---@return CS.Barotrauma.GUIContextMenu
---@overload fun(pos: (CS.Microsoft.Xna.Framework.Vector2 | nil), header: CS.Barotrauma.LocalizedString, headerColor: (CS.Microsoft.Xna.Framework.Color | nil), ...: CS.Barotrauma.ContextMenuOption): CS.Barotrauma.GUIContextMenu
function CS.Barotrauma.GUIContextMenu.CreateContextMenu(...) end

--- Inflates a point by the size of the text
---@private
---@param size CS.Microsoft.Xna.Framework.Point
---@param label CS.Barotrauma.LocalizedString
---@param font CS.Barotrauma.ScalableFont
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.GUIContextMenu.InflateSize(size, label, font) end

--- Checks if the mouse cursor is over this context menu or any of its sub menus
---@private
---@return boolean
function CS.Barotrauma.GUIContextMenu.IsMouseOver() end

---@private
---@param _ CS.Barotrauma.GUIComponent
---@param data any
---@return boolean
function CS.Barotrauma.GUIContextMenu.OnSelected(_, data) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIContextMenu.Update(deltaTime) end

---@class CS.Barotrauma.GUICursor: CS.Barotrauma.GUISelector<CS.Barotrauma.GUICursorPrefab>
---@field [CS.Barotrauma.CursorState] CS.Barotrauma.Sprite
---@overload fun(identifier: string): CS.Barotrauma.GUICursor
CS.Barotrauma.GUICursor = {}

---@class CS.Barotrauma.GUICursorPrefab: CS.Barotrauma.GUIPrefab
---@field Sprites CS.Barotrauma.Sprite[]
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.UIStyleFile): CS.Barotrauma.GUICursorPrefab
CS.Barotrauma.GUICursorPrefab = {}

function CS.Barotrauma.GUICursorPrefab.Dispose() end

--- GUIComponent that can be used to render custom content on the UI
---@class CS.Barotrauma.GUICustomComponent: CS.Barotrauma.GUIComponent
---@field HideElementsOutsideFrame boolean
---@field OnDraw fun(arg1: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, arg2: CS.Barotrauma.GUICustomComponent)
---@field OnUpdate fun(arg1: number, arg2: CS.Barotrauma.GUICustomComponent)
---@overload fun(rectT: CS.Barotrauma.RectTransform, onDraw: (fun(arg1: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, arg2: CS.Barotrauma.GUICustomComponent)), onUpdate: (fun(arg1: number, arg2: CS.Barotrauma.GUICustomComponent))): CS.Barotrauma.GUICustomComponent
CS.Barotrauma.GUICustomComponent = {}

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUICustomComponent.Draw(spriteBatch) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUICustomComponent.Update(deltaTime) end

---@class CS.Barotrauma.GUIDragHandle: CS.Barotrauma.GUIComponent
---@field Dragging boolean
---@field DragArea CS.Microsoft.Xna.Framework.Rectangle
---@field ValidatePosition fun(arg: CS.Barotrauma.RectTransform): boolean
---@field private dragStart CS.Microsoft.Xna.Framework.Vector2
---@field private dragStarted boolean
---@field private elementToMove CS.Barotrauma.RectTransform
---@field private originalOffset CS.Microsoft.Xna.Framework.Point
---@overload fun(rectT: CS.Barotrauma.RectTransform, elementToMove: CS.Barotrauma.RectTransform, style?: string): CS.Barotrauma.GUIDragHandle
CS.Barotrauma.GUIDragHandle = {}

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIDragHandle.Update(deltaTime) end

---@class CS.Barotrauma.GUIDropDown: CS.Barotrauma.GUIComponent
---@field AllowNonText boolean
---@field Button CS.Barotrauma.GUIButton
---@field ButtonEnabled boolean
---@field ButtonTextColor CS.Microsoft.Xna.Framework.Color
---@field DropDownIcon CS.Barotrauma.GUIImage
---@field Dropped boolean
---@field Enabled boolean
---@field Font CS.Barotrauma.GUIFont
---@field ListBox CS.Barotrauma.GUIListBox
---@field Padding CS.Microsoft.Xna.Framework.Vector4
---@field Selected boolean
---@field SelectedComponent CS.Barotrauma.GUIComponent
---@field SelectedData any
---@field SelectedDataMultiple fun(): any
---@field SelectedIndex integer
---@field SelectedIndexMultiple fun(): integer
---@field SelectedItemData any
---@field Text CS.Barotrauma.LocalizedString
---@field ToolTip CS.Barotrauma.RichString
--- Triggers after an item has been selected from the dropdown, all validation has been done and the new value has been set.
---@field AfterSelected fun(selected: CS.Barotrauma.GUIComponent, obj: any): boolean
---@field MustSelectAtLeastOne boolean
---@field OnDropped fun(selected: CS.Barotrauma.GUIComponent, obj: any): boolean
--- Triggers when some item is cliecked from the dropdown. Note that SelectedData is not set yet when this callback triggers, and returning false from the callback disallows selecting it. If you want to access the new value, use the obj argument.
---@field OnSelected fun(selected: CS.Barotrauma.GUIComponent, obj: any): boolean
---@field private button CS.Barotrauma.GUIButton
---@field private currentHighestParent CS.Barotrauma.RectTransform
---@field private icon CS.Barotrauma.GUIImage
---@field private listBox CS.Barotrauma.GUIListBox
---@field private parentHierarchy CS.Barotrauma.RectTransform[]
---@field private selectMultiple boolean
---@field private selectedDataMultiple any[]
---@field private selectedIndexMultiple integer[]
---@field private wasOpened boolean
---@overload fun(rectT: CS.Barotrauma.RectTransform, text: CS.Barotrauma.LocalizedString, elementCount?: integer, style?: string, selectMultiple?: boolean, dropAbove?: boolean, textAlignment?: CS.Barotrauma.Alignment, listBoxScale?: number): CS.Barotrauma.GUIDropDown
CS.Barotrauma.GUIDropDown = {}

---@param text CS.Barotrauma.LocalizedString
---@param userData any
---@param toolTip CS.Barotrauma.LocalizedString
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param textColor CS.Microsoft.Xna.Framework.Color | nil
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIDropDown.AddItem(text, userData, toolTip, color, textColor) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIDropDown.AddListBoxToGUIUpdateList(parent) end

---@param ignoreChildren? boolean
---@param order? integer
function CS.Barotrauma.GUIDropDown.AddToGUIUpdateList(ignoreChildren, order) end

function CS.Barotrauma.GUIDropDown.ClearChildren() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param alsoChildren? boolean
---@param recursive? boolean
function CS.Barotrauma.GUIDropDown.DrawManually(spriteBatch, alsoChildren, recursive) end

--- Finds the component after which the listbox should be drawn //(= the component highest in the hierarchy, to get the listbox //to be rendered on top of all of it's children)
---@private
---@return CS.Barotrauma.RectTransform
function CS.Barotrauma.GUIDropDown.FindHighestParent() end

---@return fun(): CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIDropDown.GetChildren() end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param obj any
---@return boolean
function CS.Barotrauma.GUIDropDown.OnClicked(component, obj) end

---@param command string
function CS.Barotrauma.GUIDropDown.ReceiveCommandInput(command) end

---@param text string
---@param start integer
---@param length integer
function CS.Barotrauma.GUIDropDown.ReceiveEditingInput(text, start, length) end

---@param key CS.Microsoft.Xna.Framework.Input.Keys
function CS.Barotrauma.GUIDropDown.ReceiveSpecialInput(key) end

---@param inputChar string
---@overload fun(text: string)
function CS.Barotrauma.GUIDropDown.ReceiveTextInput(inputChar) end

function CS.Barotrauma.GUIDropDown.RefreshListBoxParent() end

---@param index integer
function CS.Barotrauma.GUIDropDown.Select(index) end

---@param userData any
---@overload fun(component: CS.Barotrauma.GUIComponent, obj: any): boolean
function CS.Barotrauma.GUIDropDown.SelectItem(userData) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIDropDown.Update(deltaTime) end

---@alias CS.Barotrauma.GUIDropDown.OnSelectedHandler fun(selected: CS.Barotrauma.GUIComponent, obj: any): boolean

--- A scrollable area with both vertical and horizontal scrollbars. Add child elements to the Content property.
---@class CS.Barotrauma.GUIDualScrollArea: CS.Barotrauma.GUIFrame
---@field ScrollAreaRect CS.Microsoft.Xna.Framework.Rectangle
---@field AllowScroll boolean
---@field Content CS.Barotrauma.GUIFrame
---@field HorizontalScrollBar CS.Barotrauma.GUIScrollBar
---@field VerticalScrollBar CS.Barotrauma.GUIScrollBar
---@field private childTotalRect CS.Microsoft.Xna.Framework.Rectangle
---@field private scissor CS.Barotrauma.GUIScissorComponent
---@field private scrollCoroutine CS.Barotrauma.CoroutineHandle
---@overload fun(rectT: CS.Barotrauma.RectTransform, style?: string): CS.Barotrauma.GUIDualScrollArea
CS.Barotrauma.GUIDualScrollArea = {}

---@private
---@param c CS.Barotrauma.GUIComponent
---@param startScrollX number
---@param startScrollY number
---@param t number
function CS.Barotrauma.GUIDualScrollArea.PerformScroll(c, startScrollX, startScrollY, t) end

function CS.Barotrauma.GUIDualScrollArea.Recalculate() end

---@param horizontal number
---@param vertical number
function CS.Barotrauma.GUIDualScrollArea.Scroll(horizontal, vertical) end

---@param offset CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUIDualScrollArea.ScrollArea(offset) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param duration number
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.GUIDualScrollArea.ScrollCoroutine(component, duration) end

---@private
---@param scroll number
function CS.Barotrauma.GUIDualScrollArea.ScrollHorizontally(scroll) end

--- Scrolls the area so the specified element is in the middle of the view.
---@param component CS.Barotrauma.GUIComponent
---@param duration? number
function CS.Barotrauma.GUIDualScrollArea.ScrollToElement(component, duration) end

---@private
---@param scroll number
function CS.Barotrauma.GUIDualScrollArea.ScrollVertically(scroll) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIDualScrollArea.Update(deltaTime) end

---@class CS.Barotrauma.GUIFont: CS.Barotrauma.GUISelector<CS.Barotrauma.GUIFontPrefab>
---@field ForceUpperCase boolean
---@field HasValue boolean
---@field LineHeight number
---@field Size integer
---@field Value CS.Barotrauma.ScalableFont
---@overload fun(identifier: string): CS.Barotrauma.GUIFont
CS.Barotrauma.GUIFont = {}

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param text CS.Barotrauma.LocalizedString
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param forceUpperCase? CS.Barotrauma.ForceUpperCase
---@param italics? boolean
---@param strikethrough CS.Barotrauma.Strikethrough | nil
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, forceUpperCase?: CS.Barotrauma.ForceUpperCase, italics?: boolean, strikethrough: (CS.Barotrauma.Strikethrough | nil))
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: CS.Barotrauma.LocalizedString, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, spriteEffects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil))
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, spriteEffects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil))
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: CS.Barotrauma.LocalizedString, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: number, spriteEffects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil))
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: number, spriteEffects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil))
function CS.Barotrauma.GUIFont.DrawString(sb, text, position, color, forceUpperCase, italics, strikethrough) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param text CS.Barotrauma.LocalizedString
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param rotation number
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@param spriteEffects CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@param layerDepth number
---@param richTextData CS.Barotrauma.RichTextData[] | nil
---@param rtdOffset? integer
---@param alignment? CS.Barotrauma.Alignment
---@param forceUpperCase? CS.Barotrauma.ForceUpperCase
---@param strikethrough CS.Barotrauma.Strikethrough | nil
---@return nil
---@return CS.Barotrauma.RichTextData[] | nil
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, spriteEffects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, richTextData: (CS.Barotrauma.RichTextData[] | nil), rtdOffset?: integer, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil)): nil, CS.Barotrauma.RichTextData[] | nil
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: CS.Barotrauma.LocalizedString, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: number, spriteEffects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, richTextData: (CS.Barotrauma.RichTextData[] | nil), rtdOffset?: integer, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil)): nil, CS.Barotrauma.RichTextData[] | nil
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: number, spriteEffects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, richTextData: (CS.Barotrauma.RichTextData[] | nil), rtdOffset?: integer, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil)): nil, CS.Barotrauma.RichTextData[] | nil
function CS.Barotrauma.GUIFont.DrawStringWithColors(sb, text, position, color, rotation, origin, scale, spriteEffects, layerDepth, richTextData, rtdOffset, alignment, forceUpperCase, strikethrough) end

---@private
---@param str CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.ScalableFont
---@overload fun(str: string): CS.Barotrauma.ScalableFont
function CS.Barotrauma.GUIFont.GetFontForStr(str) end

---@param c string
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUIFont.MeasureChar(c) end

---@param str CS.Barotrauma.LocalizedString
---@param removeExtraSpacing? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUIFont.MeasureString(str, removeExtraSpacing) end

---@param text string
---@param width number
---@return string
---@overload fun(text: string, width: number): string, CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(text: string, width: number, requestCharPos: integer): string, CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUIFont.WrapText(text, width) end

---@class CS.Barotrauma.GUIFontPrefab: CS.Barotrauma.GUIPrefab
---@field Font CS.Barotrauma.ScalableFont
---@field IconFontCharacterMap table<CS.Barotrauma.Identifier, integer>
---@field Language CS.Barotrauma.LanguageIdentifier
---@field private element CS.Barotrauma.ContentXElement
---@field private font CS.Barotrauma.ScalableFont
---@field private specialHandlingFonts table<CS.Barotrauma.TextManager.SpeciallyHandledCharCategory, CS.Barotrauma.ScalableFont>
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.UIStyleFile): CS.Barotrauma.GUIFontPrefab
CS.Barotrauma.GUIFontPrefab = {}

function CS.Barotrauma.GUIFontPrefab.Dispose() end

---@private
---@param flag CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ScalableFont
function CS.Barotrauma.GUIFontPrefab.ExtractFont(flag, element) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ScalableFont
---@return table<CS.Barotrauma.Identifier, integer>
function CS.Barotrauma.GUIFontPrefab.ExtractIconFont(element) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.GUIFontPrefab.GetFontDynamicLoading(element) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return string
function CS.Barotrauma.GUIFontPrefab.GetFontFilePath(element) end

---@param category CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
---@return CS.Barotrauma.ScalableFont
function CS.Barotrauma.GUIFontPrefab.GetFontForCategory(category) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param defaultSize? integer
---@return integer
function CS.Barotrauma.GUIFontPrefab.GetFontSize(element, defaultSize) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
function CS.Barotrauma.GUIFontPrefab.GetShcc(element) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.GUIFontPrefab.IsValidOverride(element) end

function CS.Barotrauma.GUIFontPrefab.LoadFont() end

---@class CS.Barotrauma.GUIFrame: CS.Barotrauma.GUIComponent
---@overload fun(rectT: CS.Barotrauma.RectTransform, style?: string, color: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.GUIFrame
CS.Barotrauma.GUIFrame = {}

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIFrame.Draw(spriteBatch) end

---@class CS.Barotrauma.GUIImage: CS.Barotrauma.GUIComponent
---@field Crop boolean
---@field LoadingTextures boolean
---@field Scale number
---@field SourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field Sprite CS.Barotrauma.Sprite
---@field BlendState CS.Microsoft.Xna.Framework.Graphics.BlendState
---@field LoadAsynchronously boolean
---@field OverrideState CS.Barotrauma.GUIComponent.ComponentState | nil
---@field Rotation number
---@field private crop boolean
---@field private lazyLoaded boolean
---@field private loading boolean
---@field private origin CS.Microsoft.Xna.Framework.Vector2
---@field private scaleToFit CS.Barotrauma.GUIImage.ScalingMode
---@field private sourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field private sprite CS.Barotrauma.Sprite
---@field private activeTextureLoads string[]
---@field private loadingTextures boolean
---@overload fun(rectT: CS.Barotrauma.RectTransform, style: string, scaleToFit: boolean): CS.Barotrauma.GUIImage
---@overload fun(rectT: CS.Barotrauma.RectTransform, style: string, scaleToFit?: CS.Barotrauma.GUIImage.ScalingMode): CS.Barotrauma.GUIImage
---@overload fun(rectT: CS.Barotrauma.RectTransform, sprite: CS.Barotrauma.Sprite, scaleToFit: boolean, sourceRect: (CS.Microsoft.Xna.Framework.Rectangle | nil)): CS.Barotrauma.GUIImage
---@overload fun(rectT: CS.Barotrauma.RectTransform, sprite: CS.Barotrauma.Sprite, sourceRect: (CS.Microsoft.Xna.Framework.Rectangle | nil), scaleToFit?: CS.Barotrauma.GUIImage.ScalingMode): CS.Barotrauma.GUIImage
---@overload fun(rectT: CS.Barotrauma.RectTransform, sprite: CS.Barotrauma.Sprite, sourceRect: (CS.Microsoft.Xna.Framework.Rectangle | nil), scaleToFit: CS.Barotrauma.GUIImage.ScalingMode, style: string): CS.Barotrauma.GUIImage
CS.Barotrauma.GUIImage = {}

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIImage.Draw(spriteBatch) end

---@private
---@async
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Barotrauma.GUIImage.LoadTextureAsync() end

---@private
function CS.Barotrauma.GUIImage.RecalculateScale() end

---@param state boolean
---@param center? boolean
function CS.Barotrauma.GUIImage.SetCrop(state, center) end

---@enum CS.Barotrauma.GUIImage.ScalingMode
CS.Barotrauma.GUIImage.ScalingMode = {
    None = 0,
    ScaleToFitSmallestExtent = 1,
    ScaleToFitLargestExtent = 2,
}

---@class CS.Barotrauma.GUILayoutGroup: CS.Barotrauma.GUIComponent
---@field AbsoluteSpacing integer
---@field ChildAnchor CS.Barotrauma.Anchor
---@field IsHorizontal boolean
---@field NeedsToRecalculate boolean
---@field RelativeSpacing number
--- Note that stretching cannot be undone, because the previous child sizes are not stored.
---@field Stretch boolean
---@field private absoluteSpacing integer
---@field private childAnchor CS.Barotrauma.Anchor
---@field private isHorizontal boolean
---@field private needsToRecalculate boolean
---@field private relativeSpacing number
---@field private stretch boolean
---@overload fun(rectT: CS.Barotrauma.RectTransform, isHorizontal?: boolean, childAnchor?: CS.Barotrauma.Anchor): CS.Barotrauma.GUILayoutGroup
CS.Barotrauma.GUILayoutGroup = {}

function CS.Barotrauma.GUILayoutGroup.ForceLayoutRecalculation() end

function CS.Barotrauma.GUILayoutGroup.Recalculate() end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUILayoutGroup.Update(deltaTime) end

---@class CS.Barotrauma.GUIListBox: CS.Barotrauma.GUIComponent
---@field AllSelected fun(): CS.Barotrauma.GUIComponent
---@field AllowArrowKeyScroll boolean
---@field AllowMouseWheelScroll boolean
--- Automatically hides the scroll bar when the content fits in.
---@field AutoHideScrollBar boolean
---@field BarScroll number
---@field BarSize number
--- Setting this to true and CanBeFocused to false allows the list background to be unfocusable while the elements can still be interacted with.
---@field CanInteractWhenUnfocusable boolean
---@field CanTakeKeyBoardFocus boolean
---@field ChildrenNeedRecalculation boolean
--- Whether to only allow scrolling from one element to the next when smooth scrolling is enabled
---@field ClampScrollToElements boolean
---@field Color CS.Microsoft.Xna.Framework.Color
--- A frame that contains the contents of the listbox. The frame itself is not rendered.
---@field Content CS.Barotrauma.GUIFrame
--- A frame drawn behind the content of the listbox
---@field ContentBackground CS.Barotrauma.GUIFrame
---@field CurrentDragMode CS.Barotrauma.GUIListBox.DragMode
---@field DimensionsNeedRecalculation boolean
---@field DraggedElement CS.Barotrauma.GUIComponent
--- When set to true elements at the bottom of the list are gradually faded
---@field FadeElements boolean
---@field HasDraggedElementIndexChanged boolean
---@field private IsScrollBarOnDefaultSide boolean
---@field KeepSpaceForScrollBar boolean
---@field MouseRect CS.Microsoft.Xna.Framework.Rectangle
--- Adds enough extra padding to the bottom so the end of the scroll will only contain the last element
---@field PadBottom boolean
---@field Padding CS.Microsoft.Xna.Framework.Vector4
---@field PlaySoundOnDragStop boolean
---@field PlaySoundOnSelect boolean
---@field ScrollBar CS.Barotrauma.GUIScrollBar
--- Disables the scroll bar without hiding it.
---@field ScrollBarEnabled boolean
---@field ScrollBarNeedsRecalculation boolean
---@field private ScrollBarSize integer
---@field ScrollBarVisible boolean
---@field SelectMultiple boolean
--- When set to true always selects the topmost item on the list
---@field SelectTop boolean
---@field Selected boolean
---@field SelectedComponent CS.Barotrauma.GUIComponent
---@field SelectedData any
---@field SelectedIndex integer
--- Scrolls the list smoothly
---@field SmoothScroll boolean
---@field SoundOnDragStart CS.Barotrauma.GUISoundType | nil
---@field SoundOnDragStop CS.Barotrauma.GUISoundType | nil
---@field Spacing integer
---@field TotalSize number
---@field UseGridLayout boolean
---@field private isDraggingElement boolean
--- Triggers after some element has been selected from the listbox.
---@field AfterSelected fun(component: CS.Barotrauma.GUIComponent, obj: any): boolean
---@field CheckSelected fun(): any
---@field CurrentSelectMode CS.Barotrauma.GUIListBox.SelectMode
---@field HideChildrenOutsideFrame boolean
---@field HideDraggedElement boolean
--- Triggers once when hover starts on a list item.
---@field OnHoverEnded fun(): boolean
--- Triggers once when hover starts on a list item.
---@field OnHoverStarted fun(component: CS.Barotrauma.GUIComponent, obj: any): boolean
---@field OnRearranged fun(listBox: CS.Barotrauma.GUIListBox, obj: any)
--- Triggers when some element is clicked on the listbox. Note that SelectedData is not set yet when this callback triggers, and returning false from the callback disallows selecting it.
---@field OnSelected fun(component: CS.Barotrauma.GUIComponent, obj: any): boolean
---@field ResizeContentToMakeSpaceForScrollBar boolean
---@field private alreadySelected integer[]
---@field private childVisible table<CS.Barotrauma.GUIComponent, boolean>
---@field private childrenNeedsRecalculation boolean
---@field private currentDragMode CS.Barotrauma.GUIListBox.DragMode
---@field private dimensionsNeedsRecalculation boolean
---@field private dragMousePosRelativeToTopLeftCorner CS.Microsoft.Xna.Framework.Point
---@field private draggedElement CS.Barotrauma.GUIComponent
---@field private hovered CS.Barotrauma.GUIComponent
---@field private isHorizontal boolean
---@field private isMouseOverSomething boolean
---@field private lastDragStartTime number
---@field private overridePadding CS.Microsoft.Xna.Framework.Vector4 | nil
---@field private scrollBarNeedsRecalculation boolean
---@field private scrollToElement CS.Barotrauma.GUIComponent
---@field protected selected CS.Barotrauma.GUIComponent[]
---@field private totalSize integer
---@field private useGridLayout boolean
--- true if mouse down should select elements instead of mouse up
---@field private useMouseDownToSelect boolean
---@overload fun(rectT: CS.Barotrauma.RectTransform, isHorizontal?: boolean, color: (CS.Microsoft.Xna.Framework.Color | nil), style?: string, isScrollBarOnDefaultSide?: boolean, useMouseDownToSelect?: boolean): CS.Barotrauma.GUIListBox
CS.Barotrauma.GUIListBox = {}

---@param ignoreChildren? boolean
---@param order? integer
function CS.Barotrauma.GUIListBox.AddToGUIUpdateList(ignoreChildren, order) end

---@private
---@param callback fun(arg1: integer, arg2: CS.Microsoft.Xna.Framework.Point)
function CS.Barotrauma.GUIListBox.CalculateChildrenOffsets(callback) end

---@private
---@param isHorizontal boolean
---@param scrollBarSize integer
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.GUIListBox.CalculateFrameSize(isHorizontal, scrollBarSize) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUIListBox.CalculateTopOffset() end

---@private
---@param rectT CS.Barotrauma.RectTransform
function CS.Barotrauma.GUIListBox.CheckForChildren(rectT) end

---@private
---@param child CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIListBox.ClampChildMouseRects(child) end

function CS.Barotrauma.GUIListBox.ClearChildren() end

function CS.Barotrauma.GUIListBox.Deselect() end

---@param child CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIListBox.DeselectElement(child) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIListBox.Draw(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param recursive boolean
function CS.Barotrauma.GUIListBox.DrawChildren(spriteBatch, recursive) end

---@private
---@param target CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIListBox
function CS.Barotrauma.GUIListBox.FindScrollableParentListBox(target) end

function CS.Barotrauma.GUIListBox.ForceLayoutRecalculation() end

---@private
---@param b boolean
---@return CS.Barotrauma.GUIListBox.AutoScroll
function CS.Barotrauma.GUIListBox.GetAutoScroll(b) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return integer
function CS.Barotrauma.GUIListBox.GetScrollBarSize(rect) end

---@private
---@param child CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.GUIListBox.IsChildInsideFrame(child) end

function CS.Barotrauma.GUIListBox.RecalculateChildren() end

---@param command string
function CS.Barotrauma.GUIListBox.ReceiveCommandInput(command) end

---@param text string
---@param start integer
---@param length integer
function CS.Barotrauma.GUIListBox.ReceiveEditingInput(text, start, length) end

---@param key CS.Microsoft.Xna.Framework.Input.Keys
function CS.Barotrauma.GUIListBox.ReceiveSpecialInput(key) end

---@param inputChar string
---@overload fun(text: string)
function CS.Barotrauma.GUIListBox.ReceiveTextInput(inputChar) end

---@param child CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIListBox.RemoveChild(child) end

---@private
function CS.Barotrauma.GUIListBox.RepositionChildren() end

---@param component CS.Barotrauma.GUIComponent
---@param playSelectSound? CS.Barotrauma.GUIListBox.PlaySelectSound
function CS.Barotrauma.GUIListBox.ScrollToElement(component, playSelectSound) end

---@param duration number
function CS.Barotrauma.GUIListBox.ScrollToEnd(duration) end

---@param children fun(): CS.Barotrauma.GUIComponent
---@overload fun(userData: any, force?: CS.Barotrauma.GUIListBox.Force, autoScroll?: CS.Barotrauma.GUIListBox.AutoScroll): boolean
---@overload fun(childIndex: integer, force?: CS.Barotrauma.GUIListBox.Force, autoScroll?: CS.Barotrauma.GUIListBox.AutoScroll, takeKeyBoardFocus?: CS.Barotrauma.GUIListBox.TakeKeyBoardFocus, playSelectSound?: CS.Barotrauma.GUIListBox.PlaySelectSound, onSelectedAlreadyCalled?: boolean)
function CS.Barotrauma.GUIListBox.Select(children) end

---@param force? CS.Barotrauma.GUIListBox.Force
---@param autoScroll? CS.Barotrauma.GUIListBox.AutoScroll
---@param takeKeyBoardFocus? CS.Barotrauma.GUIListBox.TakeKeyBoardFocus
---@param playSelectSound? CS.Barotrauma.GUIListBox.PlaySelectSound
function CS.Barotrauma.GUIListBox.SelectNext(force, autoScroll, takeKeyBoardFocus, playSelectSound) end

---@param force? CS.Barotrauma.GUIListBox.Force
---@param autoScroll? CS.Barotrauma.GUIListBox.AutoScroll
---@param takeKeyBoardFocus? CS.Barotrauma.GUIListBox.TakeKeyBoardFocus
---@param playSelectSound? CS.Barotrauma.GUIListBox.PlaySelectSound
function CS.Barotrauma.GUIListBox.SelectPrevious(force, autoScroll, takeKeyBoardFocus, playSelectSound) end

---@private
---@param child CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIListBox.StartDraggingElement(child) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIListBox.Update(deltaTime) end

---@private
function CS.Barotrauma.GUIListBox.UpdateChildrenRect() end

function CS.Barotrauma.GUIListBox.UpdateDimensions() end

---@private
---@return boolean
function CS.Barotrauma.GUIListBox.UpdateDragging() end

function CS.Barotrauma.GUIListBox.UpdateScrollBarSize() end

---@enum CS.Barotrauma.GUIListBox.AutoScroll
CS.Barotrauma.GUIListBox.AutoScroll = {
    Enabled = 0,
    Disabled = 1,
}

---@alias CS.Barotrauma.GUIListBox.CheckSelectedHandler fun(): any

---@enum CS.Barotrauma.GUIListBox.DragMode
CS.Barotrauma.GUIListBox.DragMode = {
    NoDragging = 0,
    DragWithinBox = 1,
    DragOutsideBox = 2,
    DragOutsideBoxWithoutRepositioning = 3,
}

---@enum CS.Barotrauma.GUIListBox.Force
CS.Barotrauma.GUIListBox.Force = {
    Yes = 0,
    No = 1,
}

---@alias CS.Barotrauma.GUIListBox.OnHoverEndedHandler fun(): boolean

---@alias CS.Barotrauma.GUIListBox.OnHoverStartedHandler fun(component: CS.Barotrauma.GUIComponent, obj: any): boolean

---@alias CS.Barotrauma.GUIListBox.OnRearrangedHandler fun(listBox: CS.Barotrauma.GUIListBox, obj: any)

---@alias CS.Barotrauma.GUIListBox.OnSelectedHandler fun(component: CS.Barotrauma.GUIComponent, obj: any): boolean

---@enum CS.Barotrauma.GUIListBox.PlaySelectSound
CS.Barotrauma.GUIListBox.PlaySelectSound = {
    Yes = 0,
    No = 1,
}

---@enum CS.Barotrauma.GUIListBox.SelectMode
CS.Barotrauma.GUIListBox.SelectMode = {
    SelectSingle = 0,
    SelectMultiple = 1,
    RequireShiftToSelectMultiple = 2,
    None = 3,
}

---@enum CS.Barotrauma.GUIListBox.TakeKeyBoardFocus
CS.Barotrauma.GUIListBox.TakeKeyBoardFocus = {
    Yes = 0,
    No = 1,
}

---@class CS.Barotrauma.GUIMessage
---@field Color CS.Microsoft.Xna.Framework.Color
---@field DrawPos CS.Microsoft.Xna.Framework.Vector2
---@field Font CS.Barotrauma.GUIFont
---@field LifeTime number
---@field Pos CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field Text string
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field Timer number
---@field WorldSpace boolean
---@field private coloredText CS.Barotrauma.ColoredText
---@field private lifeTime number
---@field private pos CS.Microsoft.Xna.Framework.Vector2
---@field private size CS.Microsoft.Xna.Framework.Vector2
---@overload fun(text: string, color: CS.Microsoft.Xna.Framework.Color, lifeTime: number, font: CS.Barotrauma.GUIFont): CS.Barotrauma.GUIMessage
---@overload fun(text: string, color: CS.Microsoft.Xna.Framework.Color, position: CS.Microsoft.Xna.Framework.Vector2, velocity: CS.Microsoft.Xna.Framework.Vector2, lifeTime: number, textAlignment?: CS.Barotrauma.Alignment, font: CS.Barotrauma.GUIFont, sub: CS.Barotrauma.Submarine): CS.Barotrauma.GUIMessage
CS.Barotrauma.GUIMessage = {}

---@class CS.Barotrauma.GUIMessageBox: CS.Barotrauma.GUIFrame
---@field BackgroundIcon CS.Barotrauma.GUIImage
---@field Buttons CS.Barotrauma.GUIButton[]
---@field Closed boolean
---@field Content CS.Barotrauma.GUILayoutGroup
---@field private DefaultWidth integer
---@field Draggable boolean
---@field FlashOnAutoCloseCondition boolean
---@field HasBackgroundIcon boolean
---@field Header CS.Barotrauma.GUITextBlock
---@field Icon CS.Barotrauma.GUIImage
---@field IconColor CS.Microsoft.Xna.Framework.Color
---@field InnerFrame CS.Barotrauma.GUIFrame
---@field private IsAnimated boolean
---@field MessageBoxType CS.Barotrauma.GUIMessageBox.Type
---@field OnEnterPressed fun()
---@field Tag CS.Barotrauma.Identifier
---@field Text CS.Barotrauma.GUITextBlock
---@field VisibleBox CS.Barotrauma.GUIComponent
--- Close the message box automatically after enough time has passed (inGameCloseTime)
---@field AutoClose boolean
---@field DisplayInLoadingScreens boolean
---@field DraggingPosition CS.Microsoft.Xna.Framework.Vector2
--- If enabled, the box is always drawn in front of all other elements.
---@field DrawOnTop boolean
--- Close the message box automatically if the condition is met
---@field private autoCloseCondition fun(): boolean
---@field private closing boolean
---@field private iconState number
---@field private iconSwitching boolean
---@field private inGameCloseTimer number
---@field private newBackgroundIcon CS.Barotrauma.GUIImage
---@field private openState number
---@field private type CS.Barotrauma.GUIMessageBox.Type
---@field MessageBoxes CS.Barotrauma.GUIComponent[]
---@field private inGameCloseTime number
---@field private messageBoxTypes CS.Barotrauma.GUIMessageBox.Type[]
---@overload fun(hintIdentifier: CS.Barotrauma.Identifier, text: CS.Barotrauma.LocalizedString, icon: CS.Barotrauma.Sprite): CS.Barotrauma.GUIMessageBox
---@overload fun(headerText: CS.Barotrauma.LocalizedString, text: CS.Barotrauma.LocalizedString, relativeSize: (CS.Microsoft.Xna.Framework.Vector2 | nil), minSize: (CS.Microsoft.Xna.Framework.Point | nil), type?: CS.Barotrauma.GUIMessageBox.Type): CS.Barotrauma.GUIMessageBox
---@overload fun(headerText: CS.Barotrauma.RichString, text: CS.Barotrauma.RichString, buttons: CS.Barotrauma.LocalizedString[], relativeSize: (CS.Microsoft.Xna.Framework.Vector2 | nil), minSize: (CS.Microsoft.Xna.Framework.Point | nil), textAlignment?: CS.Barotrauma.Alignment, type?: CS.Barotrauma.GUIMessageBox.Type, tag?: string, icon: CS.Barotrauma.Sprite, iconStyle?: string, backgroundIcon: CS.Barotrauma.Sprite, autoCloseCondition: (fun(): boolean), hideCloseButton?: boolean): CS.Barotrauma.GUIMessageBox
CS.Barotrauma.GUIMessageBox = {}

function CS.Barotrauma.GUIMessageBox.AddActiveToGUIUpdateList() end

---@param rectT CS.Barotrauma.RectTransform
---@param text string
---@param onClick fun(button: CS.Barotrauma.GUIButton, obj: any): boolean
function CS.Barotrauma.GUIMessageBox.AddButton(rectT, text, onClick) end

---@overload fun(tag: CS.Barotrauma.Identifier)
---@overload fun(tag: string)
---@overload fun(button: CS.Barotrauma.GUIButton, obj: any): boolean
function CS.Barotrauma.GUIMessageBox.Close() end

function CS.Barotrauma.GUIMessageBox.CloseAll() end

---@param text CS.Barotrauma.LocalizedString
---@param buttons CS.System.ValueTuple<CS.Barotrauma.LocalizedString, fun(obj: CS.Barotrauma.GUIMessageBox)>[]
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.GUIMessageBox.CreateLoadingBox(text, buttons, relativeSize) end

---@param icon CS.Barotrauma.Sprite
function CS.Barotrauma.GUIMessageBox.SetBackgroundIcon(icon) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIMessageBox.Update(deltaTime) end

---@enum CS.Barotrauma.GUIMessageBox.Type
CS.Barotrauma.GUIMessageBox.Type = {
    Default = 0,
    InGame = 1,
    Vote = 2,
    Hint = 3,
    Tutorial = 4,
    Warning = 5,
}

---@class CS.Barotrauma.GUINumberInput: CS.Barotrauma.GUIComponent
---@field DecimalsToDisplay integer
---@field Enabled boolean
---@field FloatValue number
---@field Font CS.Barotrauma.GUIFont
---@field InputType CS.Barotrauma.NumberType
---@field IntValue integer
---@field private IsPressedTimerRunning boolean
---@field LayoutGroup CS.Barotrauma.GUILayoutGroup
---@field MaxValueFloat number | nil
---@field MaxValueInt integer | nil
---@field MinValueFloat number | nil
---@field MinValueInt integer | nil
---@field MinusButton CS.Barotrauma.GUIButton
---@field PlusButton CS.Barotrauma.GUIButton
--- Whether or not the default +- buttons should be shown. Defaults to Automatic, which enables it for all integers and for those floats that have a defined range, because for these it is implicitly more obvious how to increment them.
---@field PlusMinusButtonVisibility CS.Barotrauma.GUINumberInput.ButtonVisibility
---@field Readonly boolean
---@field TextBox CS.Barotrauma.GUITextBox
---@field ToolTip CS.Barotrauma.RichString
---@field OnValueChanged fun(numberInput: CS.Barotrauma.GUINumberInput)
---@field OnValueEntered fun(numberInput: CS.Barotrauma.GUINumberInput)
---@field ValueStep number
--- If enabled, the value wraps around to Max when you go below Min, and vice versa
---@field WrapAround boolean
---@field private _plusMinusButtonVisibility CS.Barotrauma.GUINumberInput.ButtonVisibility
---@field private decimalsToDisplay integer
---@field private floatValue number
---@field private inputType CS.Barotrauma.NumberType
---@field private intValue integer
---@field private maxValueFloat number | nil
---@field private maxValueInt integer | nil
---@field private minValueFloat number | nil
---@field private minValueInt integer | nil
---@field private pressedDelay number
---@field private pressedTimer number
---@overload fun(rectT: CS.Barotrauma.RectTransform, inputType: CS.Barotrauma.NumberType, style?: string, textAlignment?: CS.Barotrauma.Alignment, relativeButtonAreaWidth: (number | nil), buttonVisibility?: CS.Barotrauma.GUINumberInput.ButtonVisibility, customPlusMinusButtons: (CS.System.ValueTuple<CS.Barotrauma.GUIButton, CS.Barotrauma.GUIButton> | nil)): CS.Barotrauma.GUINumberInput
CS.Barotrauma.GUINumberInput = {}

---@private
function CS.Barotrauma.GUINumberInput.ClampFloatValue() end

---@private
function CS.Barotrauma.GUINumberInput.ClampIntValue() end

---@private
function CS.Barotrauma.GUINumberInput.HidePlusMinusButtons() end

---@private
function CS.Barotrauma.GUINumberInput.IncreaseValue() end

---@private
function CS.Barotrauma.GUINumberInput.ReduceValue() end

--- Calculates one percent between the range as the increment/decrement. This value is rounded so that the bigger it is, the less decimals are used (min 0, max 3). Return value is clamped between 0.1f and 1000.
---@private
---@return number
function CS.Barotrauma.GUINumberInput.Round() end

---@private
function CS.Barotrauma.GUINumberInput.ShowPlusMinusButtons() end

---@private
---@param textBox CS.Barotrauma.GUITextBox
---@param text string
---@return boolean
function CS.Barotrauma.GUINumberInput.TextChanged(textBox, text) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUINumberInput.Update(deltaTime) end

---@private
function CS.Barotrauma.GUINumberInput.UpdatePlusMinusButtonVisibility() end

---@private
function CS.Barotrauma.GUINumberInput.UpdateText() end

---@enum CS.Barotrauma.GUINumberInput.ButtonVisibility
CS.Barotrauma.GUINumberInput.ButtonVisibility = {
    Automatic = 0,
    Manual = 1,
    ForceVisible = 2,
    ForceHidden = 3,
}

---@alias CS.Barotrauma.GUINumberInput.OnValueChangedHandler fun(numberInput: CS.Barotrauma.GUINumberInput)

---@alias CS.Barotrauma.GUINumberInput.OnValueEnteredHandler fun(numberInput: CS.Barotrauma.GUINumberInput)

---@class CS.Barotrauma.GUIPrefab: CS.Barotrauma.Prefab
CS.Barotrauma.GUIPrefab = {}

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.GUIPrefab.DetermineIdentifier(element) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@param attributeName string
---@return integer
function CS.Barotrauma.GUIPrefab.ParseSize(element, attributeName) end

---@class CS.Barotrauma.GUIProgressBar: CS.Barotrauma.GUIComponent
---@field BarSize number
---@field IsHorizontal boolean
---@field ProgressGetter fun(): number
---@field private barSize number
---@field private frame CS.Barotrauma.GUIFrame
---@field private isHorizontal boolean
---@field private showFrame boolean
---@field private slider CS.Barotrauma.GUIFrame
---@overload fun(rectT: CS.Barotrauma.RectTransform, barSize: number, color: (CS.Microsoft.Xna.Framework.Color | nil), style?: string, showFrame?: boolean): CS.Barotrauma.GUIProgressBar
CS.Barotrauma.GUIProgressBar = {}

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIProgressBar.Draw(spriteBatch) end

--- Get the area the slider should be drawn inside
---@param fillAmount number
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.GUIProgressBar.GetSliderRect(fillAmount) end

---@alias CS.Barotrauma.GUIProgressBar.ProgressGetterHandler fun(): number

---@class CS.Barotrauma.GUIRadioButtonGroup: CS.Barotrauma.GUIComponent
---@field Enabled boolean
---@field Selected integer | nil
---@field SelectedRadioButton CS.Barotrauma.GUITickBox
---@field OnSelect fun(rbg: CS.Barotrauma.GUIRadioButtonGroup, val: (integer | nil))
---@field private radioButtons table<integer, CS.Barotrauma.GUITickBox>
---@field private selected integer | nil
---@overload fun(): CS.Barotrauma.GUIRadioButtonGroup
CS.Barotrauma.GUIRadioButtonGroup = {}

---@param key integer
---@param radioButton CS.Barotrauma.GUITickBox
function CS.Barotrauma.GUIRadioButtonGroup.AddRadioButton(key, radioButton) end

---@param radioButton CS.Barotrauma.GUITickBox
function CS.Barotrauma.GUIRadioButtonGroup.SelectRadioButton(radioButton) end

---@alias CS.Barotrauma.GUIRadioButtonGroup.RadioButtonGroupDelegate fun(rbg: CS.Barotrauma.GUIRadioButtonGroup, val: (integer | nil))

---@class CS.Barotrauma.GUIScissorComponent: CS.Barotrauma.GUIComponent
---@field Content CS.Barotrauma.GUIComponent
---@overload fun(rectT: CS.Barotrauma.RectTransform): CS.Barotrauma.GUIScissorComponent
CS.Barotrauma.GUIScissorComponent = {}

---@param ignoreChildren? boolean
---@param order? integer
function CS.Barotrauma.GUIScissorComponent.AddToGUIUpdateList(ignoreChildren, order) end

---@private
---@param rectT CS.Barotrauma.RectTransform
function CS.Barotrauma.GUIScissorComponent.CheckForChildren(rectT) end

---@private
---@param child CS.Barotrauma.GUIComponent
function CS.Barotrauma.GUIScissorComponent.ClampChildMouseRects(child) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUIScissorComponent.Draw(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param recursive boolean
function CS.Barotrauma.GUIScissorComponent.DrawChildren(spriteBatch, recursive) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIScissorComponent.Update(deltaTime) end

---@class CS.Barotrauma.GUIScrollBar: CS.Barotrauma.GUIComponent
---@field Bar CS.Barotrauma.GUIButton
---@field BarScroll number
---@field BarScrollValue number
---@field BarSize number
---@field DraggingBar CS.Barotrauma.GUIScrollBar
---@field Enabled boolean
---@field Frame CS.Barotrauma.GUIFrame
---@field IsHorizontal boolean
---@field MaxValue number
---@field MinValue number
---@field Padding CS.Microsoft.Xna.Framework.Vector4
---@field Range CS.Microsoft.Xna.Framework.Vector2
---@field Step number
---@field StepValue number
---@field ToolTip CS.Barotrauma.RichString
---@field IsBooleanSwitch boolean
---@field OnMoved fun(scrollBar: CS.Barotrauma.GUIScrollBar, barScroll: number): boolean
---@field OnReleased fun(scrollBar: CS.Barotrauma.GUIScrollBar, barScroll: number): boolean
---@field ScrollToValue fun(scrollBar: CS.Barotrauma.GUIScrollBar, f: number): number
--- ListBoxes with lots of content in them clamp the size of the scrollbar above a certain minimum size; this is the relative bar size without the clamping applied.
---@field UnclampedBarSize number
---@field ValueToScroll fun(scrollBar: CS.Barotrauma.GUIScrollBar, f: number): number
---@field private barScroll number
---@field private barSize number
---@field private dragStartPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private isHorizontal boolean
---@field private maxValue number
---@field private minValue number
---@field private range CS.Microsoft.Xna.Framework.Vector2
---@field private step number
---@overload fun(rectT: CS.Barotrauma.RectTransform, barSize?: number, color: (CS.Microsoft.Xna.Framework.Color | nil), style?: string, isHorizontal: (boolean | nil)): CS.Barotrauma.GUIScrollBar
CS.Barotrauma.GUIScrollBar = {}

---@param moveAmount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUIScrollBar.MoveButton(moveAmount) end

---@private
---@return boolean
function CS.Barotrauma.GUIScrollBar.SelectBar() end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUIScrollBar.Update(deltaTime) end

---@private
function CS.Barotrauma.GUIScrollBar.UpdateRect() end

---@alias CS.Barotrauma.GUIScrollBar.OnMovedHandler fun(scrollBar: CS.Barotrauma.GUIScrollBar, barScroll: number): boolean

---@alias CS.Barotrauma.GUIScrollBar.ScrollConversion fun(scrollBar: CS.Barotrauma.GUIScrollBar, f: number): number

---@class CS.Barotrauma.GUISelectionCarousel<T>: CS.Barotrauma.GUIComponent
---@field Color CS.Microsoft.Xna.Framework.Color
--- Are there some conditions for selecting a particular element?
---@field ElementSelectionCondition fun(arg: T): boolean
---@field Enabled boolean
---@field HoverColor CS.Microsoft.Xna.Framework.Color
---@field LeftButton CS.Barotrauma.GUIButton
---@field RightButton CS.Barotrauma.GUIButton
---@field SelectedElement CS.Barotrauma.GUISelectionCarousel.Element<T>
---@field SelectedText CS.Barotrauma.LocalizedString
---@field SelectedValue T
---@field TextBlock CS.Barotrauma.GUITextBlock
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field OnValueChanged fun(carousel: CS.Barotrauma.GUISelectionCarousel<T>)
---@field private elements CS.Barotrauma.GUISelectionCarousel.Element<T>[]
---@field private layoutGroup CS.Barotrauma.GUILayoutGroup
---@overload fun(rectT: CS.Barotrauma.RectTransform, style?: string, ...: CS.System.ValueTuple<T, CS.Barotrauma.LocalizedString>): CS.Barotrauma.GUISelectionCarousel<T>
CS.Barotrauma.GUISelectionCarousel = {}

---@class CS.Barotrauma.GUISelectionCarousel.Element<T>
---@field text CS.Barotrauma.LocalizedString
---@field toolTip CS.Barotrauma.LocalizedString
---@field value T
---@overload fun(original: CS.Barotrauma.GUISelectionCarousel.Element<T>): CS.Barotrauma.GUISelectionCarousel.Element<T>
---@overload fun(value: T, text: CS.Barotrauma.LocalizedString, toolTip: CS.Barotrauma.LocalizedString): CS.Barotrauma.GUISelectionCarousel.Element<T>
CS.Barotrauma.GUISelectionCarousel.Element = {}

---@alias CS.Barotrauma.GUISelectionCarousel.OnValueChangedHandler<T> fun(carousel: CS.Barotrauma.GUISelectionCarousel<T>)

---@class CS.Barotrauma.GUISelector<T>
---@field Identifier CS.Barotrauma.Identifier
---@field Prefabs fun(): T
CS.Barotrauma.GUISelector = {}

---@class CS.Barotrauma.GUISound: CS.Barotrauma.SoundPrefab
---@field Type CS.Barotrauma.GUISoundType
---@field GUISoundPrefabs fun(): CS.Barotrauma.GUISound
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.SoundsFile): CS.Barotrauma.GUISound
CS.Barotrauma.GUISound = {}

---@enum CS.Barotrauma.GUISoundType
CS.Barotrauma.GUISoundType = {
    UIMessage = 0,
    ChatMessage = 1,
    RadioMessage = 2,
    DeadMessage = 3,
    Select = 4,
    PickItem = 5,
    PickItemFail = 6,
    DropItem = 7,
    PopupMenu = 8,
    Decrease = 9,
    Increase = 10,
    UISwitch = 11,
    TickBox = 12,
    ConfirmTransaction = 13,
    Cart = 14,
}

---@class CS.Barotrauma.GUISprite: CS.Barotrauma.GUISelector<CS.Barotrauma.GUISpritePrefab>
---@field Value CS.Barotrauma.UISprite
---@overload fun(identifier: string): CS.Barotrauma.GUISprite
CS.Barotrauma.GUISprite = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param color CS.Microsoft.Xna.Framework.Color
---@param spriteEffects? CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, rect: CS.Microsoft.Xna.Framework.Rectangle, color: CS.Microsoft.Xna.Framework.Color, spriteEffects?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects)
function CS.Barotrauma.GUISprite.Draw(spriteBatch, rect, color, spriteEffects) end

---@class CS.Barotrauma.GUISpritePrefab: CS.Barotrauma.GUIPrefab
---@field Sprite CS.Barotrauma.UISprite
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.UIStyleFile): CS.Barotrauma.GUISpritePrefab
CS.Barotrauma.GUISpritePrefab = {}

function CS.Barotrauma.GUISpritePrefab.Dispose() end

---@class CS.Barotrauma.GUISpriteSheet: CS.Barotrauma.GUISelector<CS.Barotrauma.GUISpriteSheetPrefab>
---@field FrameCount integer
---@field FrameSize CS.Microsoft.Xna.Framework.Point
---@field Value CS.Barotrauma.SpriteSheet
---@overload fun(identifier: string): CS.Barotrauma.GUISpriteSheet
CS.Barotrauma.GUISpriteSheet = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param rotate? number
---@param scale? number
---@param spriteEffects? CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch, pos: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, origin: CS.Microsoft.Xna.Framework.Vector2, rotate?: number, scale?: number, spriteEffects?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, depth: (number | nil))
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch, spriteIndex: integer, pos: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, origin: CS.Microsoft.Xna.Framework.Vector2, rotate: number, scale: CS.Microsoft.Xna.Framework.Vector2, spriteEffects?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, depth: (number | nil))
function CS.Barotrauma.GUISpriteSheet.Draw(spriteBatch, pos, rotate, scale, spriteEffects) end

---@class CS.Barotrauma.GUISpriteSheetPrefab: CS.Barotrauma.GUIPrefab
---@field SpriteSheet CS.Barotrauma.SpriteSheet
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.UIStyleFile): CS.Barotrauma.GUISpriteSheetPrefab
CS.Barotrauma.GUISpriteSheetPrefab = {}

function CS.Barotrauma.GUISpriteSheetPrefab.Dispose() end

---@class CS.Barotrauma.GUIStyle
---@field ItemFrameMargin CS.Microsoft.Xna.Framework.Point
---@field ItemFrameOffset CS.Microsoft.Xna.Framework.Point
---@field ItemFrameTopBarHeight integer
---@field Arrow CS.Barotrauma.GUISprite
---@field BeaconIcon CS.Barotrauma.GUISprite
--- General blue color used for elements whose colors are set from code
---@field Blue CS.Barotrauma.GUIColor
---@field BrokenIcon CS.Barotrauma.GUISprite
---@field BuffColorHigh CS.Barotrauma.GUIColor
---@field BuffColorLow CS.Barotrauma.GUIColor
---@field BuffColorMedium CS.Barotrauma.GUIColor
---@field ButtonPulse CS.Barotrauma.GUISprite
---@field CaveIcon CS.Barotrauma.GUISprite
---@field ColorInventoryBackground CS.Barotrauma.GUIColor
---@field ColorInventoryEmpty CS.Barotrauma.GUIColor
---@field ColorInventoryEmptyOverlay CS.Barotrauma.GUIColor
---@field ColorInventoryFull CS.Barotrauma.GUIColor
---@field ColorInventoryHalf CS.Barotrauma.GUIColor
---@field ColorReputationHigh CS.Barotrauma.GUIColor
---@field ColorReputationLow CS.Barotrauma.GUIColor
---@field ColorReputationNeutral CS.Barotrauma.GUIColor
---@field ColorReputationVeryHigh CS.Barotrauma.GUIColor
---@field ColorReputationVeryLow CS.Barotrauma.GUIColor
---@field Colors table<CS.Barotrauma.Identifier, CS.Barotrauma.GUIColor>
---@field ComponentStyles fun(): CS.Barotrauma.GUIComponentStyle
---@field CorpseIcon CS.Barotrauma.GUISprite
---@field CrewWalletIconSmall CS.Barotrauma.GUISprite
---@field CursorSprite CS.Barotrauma.GUICursor
---@field DebuffColorHigh CS.Barotrauma.GUIColor
---@field DebuffColorLow CS.Barotrauma.GUIColor
---@field DebuffColorMedium CS.Barotrauma.GUIColor
---@field DigitalFont CS.Barotrauma.GUIFont
---@field EndRoundButtonPulse CS.Barotrauma.GUISprite
---@field EnemyIcon CS.Barotrauma.GUISprite
---@field EquipmentSlotIconColor CS.Barotrauma.GUIColor
---@field FocusIndicator CS.Barotrauma.GUISpriteSheet
---@field Font CS.Barotrauma.GUIFont
---@field Fonts table<CS.Barotrauma.Identifier, CS.Barotrauma.GUIFont>
---@field GenericThrobber CS.Barotrauma.GUISpriteSheet
--- General green color used for elements whose colors are set from code
---@field Green CS.Barotrauma.GUIColor
---@field HealthBarColorHigh CS.Barotrauma.GUIColor
---@field HealthBarColorLow CS.Barotrauma.GUIColor
---@field HealthBarColorMedium CS.Barotrauma.GUIColor
---@field HealthBarColorPoisoned CS.Barotrauma.GUIColor
---@field HotkeyFont CS.Barotrauma.GUIFont
---@field IconFont CS.Barotrauma.GUIFont
---@field IconOverflowIndicator CS.Barotrauma.GUISprite
---@field InteractionLabelBackground CS.Barotrauma.GUISprite
---@field InteractionLabelColor CS.Barotrauma.GUIColor
---@field InteractionLabelHoverColor CS.Barotrauma.GUIColor
---@field ItemQualityColorExcellent CS.Barotrauma.GUIColor
---@field ItemQualityColorGood CS.Barotrauma.GUIColor
---@field ItemQualityColorMasterwork CS.Barotrauma.GUIColor
---@field ItemQualityColorNormal CS.Barotrauma.GUIColor
---@field ItemQualityColorPoor CS.Barotrauma.GUIColor
---@field LargeFont CS.Barotrauma.GUIFont
--- Color to display the name of modded servers in the server list.
---@field ModdedServerColor CS.Barotrauma.GUIColor
---@field MonospacedFont CS.Barotrauma.GUIFont
--- General orange color used for elements whose colors are set from code
---@field Orange CS.Barotrauma.GUIColor
---@field OutpostIcon CS.Barotrauma.GUISprite
---@field PingCircle CS.Barotrauma.GUISprite
---@field Radiation CS.Barotrauma.GUISprite
---@field RadiationAnimSpriteSheet CS.Barotrauma.GUISpriteSheet
--- General red color used for elements whose colors are set from code
---@field Red CS.Barotrauma.GUIColor
---@field RuinIcon CS.Barotrauma.GUISprite
---@field SavingIndicator CS.Barotrauma.GUISpriteSheet
---@field ShuttleIcon CS.Barotrauma.GUISprite
---@field SmallFont CS.Barotrauma.GUIFont
---@field SpeechBubbleIcon CS.Barotrauma.GUISprite
---@field SpeechBubbleIconSliced CS.Barotrauma.GUISprite
---@field SpriteSheets table<CS.Barotrauma.Identifier, CS.Barotrauma.GUISpriteSheet>
---@field Sprites table<CS.Barotrauma.Identifier, CS.Barotrauma.GUISprite>
---@field SubHeadingFont CS.Barotrauma.GUIFont
---@field SubLocationIcon CS.Barotrauma.GUISprite
---@field SubmarineLocationIcon CS.Barotrauma.GUISprite
---@field TalentGlow CS.Barotrauma.GUISprite
---@field TextColorBright CS.Barotrauma.GUIColor
---@field TextColorDark CS.Barotrauma.GUIColor
---@field TextColorDim CS.Barotrauma.GUIColor
---@field TextColorNormal CS.Barotrauma.GUIColor
---@field UIGlow CS.Barotrauma.GUISprite
---@field UIGlowCircular CS.Barotrauma.GUISprite
---@field UIGlowSolidCircular CS.Barotrauma.GUISprite
---@field UIThermalGlow CS.Barotrauma.GUISprite
---@field UnscaledSmallFont CS.Barotrauma.GUIFont
---@field WalletPortraitBG CS.Barotrauma.GUISprite
---@field WreckIcon CS.Barotrauma.GUISprite
--- General yellow color used for elements whose colors are set from code
---@field Yellow CS.Barotrauma.GUIColor
---@field YouAreHereCircle CS.Barotrauma.GUISprite
---@field private defaultItemFrameMargin CS.Microsoft.Xna.Framework.Point
CS.Barotrauma.GUIStyle = {}

---@param targetComponent CS.Barotrauma.GUIComponent
---@param styleName? string
---@param parent CS.Barotrauma.GUIComponent
---@overload fun(targetComponent: CS.Barotrauma.GUIComponent, styleName: CS.Barotrauma.Identifier, parent: CS.Barotrauma.GUIComponent)
function CS.Barotrauma.GUIStyle.Apply(targetComponent, styleName, parent) end

---@param styleName string
---@return CS.Barotrauma.GUIComponentStyle
---@overload fun(identifier: CS.Barotrauma.Identifier): CS.Barotrauma.GUIComponentStyle
function CS.Barotrauma.GUIStyle.GetComponentStyle(styleName) end

---@param quality integer
---@return CS.Barotrauma.GUIColor
function CS.Barotrauma.GUIStyle.GetQualityColor(quality) end

function CS.Barotrauma.GUIStyle.RecalculateFonts() end

function CS.Barotrauma.GUIStyle.RecalculateSizeRestrictions() end

---@class CS.Barotrauma.GUITextBlock: CS.Barotrauma.GUIComponent
--- When enabled, the text is automatically scaled down to fit the textblock horizontally.
---@field AutoScaleHorizontal boolean
--- When enabled, the text is automatically scaled down to fit the textblock vertically.
---@field AutoScaleVertical boolean
---@field Censor boolean
---@field CensoredText string
---@field ClickableAreas CS.Barotrauma.GUITextBlock.ClickableArea[]
---@field DisabledTextColor CS.Microsoft.Xna.Framework.Color
---@field Font CS.Barotrauma.GUIFont
---@field ForceUpperCase CS.Barotrauma.ForceUpperCase
---@field HasColorHighlight boolean
---@field HoverSelectedTextColor CS.Microsoft.Xna.Framework.Color
---@field HoverTextColor CS.Microsoft.Xna.Framework.Color
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field OverflowClipActive boolean
---@field Padding CS.Microsoft.Xna.Framework.Vector4
---@field PressedTextColor CS.Microsoft.Xna.Framework.Color
---@field RichTextData CS.Barotrauma.RichTextData[] | nil
---@field SelectedTextColor CS.Microsoft.Xna.Framework.Color
---@field Shadow boolean
---@field Text CS.Barotrauma.RichString
---@field TextAlignment CS.Barotrauma.Alignment
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field TextDepth number
---@field TextOffset CS.Microsoft.Xna.Framework.Vector2
---@field TextPos CS.Microsoft.Xna.Framework.Vector2
---@field TextScale number
---@field TextSize CS.Microsoft.Xna.Framework.Vector2
---@field WrappedText CS.Barotrauma.LocalizedString
---@field OverflowClip boolean
---@field OverrideRichTextData CS.Barotrauma.RichTextData[] | nil
---@field OverrideRichTextDataAlpha boolean
---@field RoundToNearestPixel boolean
---@field Strikethrough CS.Barotrauma.Strikethrough | nil
---@field TextGetter fun(): CS.Barotrauma.LocalizedString
--- Kinda expensive, use sparingly, only if Shadow doesn't look good
---@field TextOutlineColor CS.Microsoft.Xna.Framework.Color | nil
---@field Wrap boolean
---@field private autoScaleHorizontal boolean
---@field private autoScaleVertical boolean
---@field private cachedCaretPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field private cachedCaretPositionsText string
---@field private censoredText string
---@field protected disabledTextColor CS.Microsoft.Xna.Framework.Color
---@field private forceUpperCase CS.Barotrauma.ForceUpperCase
---@field private hoverSelectedTextColor CS.Microsoft.Xna.Framework.Color | nil
---@field private hoverTextColor CS.Microsoft.Xna.Framework.Color | nil
---@field protected origin CS.Microsoft.Xna.Framework.Vector2
---@field private overflowClipActive boolean
---@field private padding CS.Microsoft.Xna.Framework.Vector4
---@field private pressedTextColor CS.Microsoft.Xna.Framework.Color | nil
---@field protected selectedTextColor CS.Microsoft.Xna.Framework.Color
---@field protected text CS.Barotrauma.RichString
---@field protected textAlignment CS.Barotrauma.Alignment
---@field protected textColor CS.Microsoft.Xna.Framework.Color
---@field private textDepth number
---@field protected textPos CS.Microsoft.Xna.Framework.Vector2
---@field private textScale number
---@field private wrappedText CS.Barotrauma.LocalizedString
---@overload fun(rectT: CS.Barotrauma.RectTransform, text: CS.Barotrauma.RichString, textColor: (CS.Microsoft.Xna.Framework.Color | nil), font: CS.Barotrauma.GUIFont, textAlignment?: CS.Barotrauma.Alignment, wrap?: boolean, style?: string, color: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.GUITextBlock
CS.Barotrauma.GUITextBlock = {}

---@param componentStyle CS.Barotrauma.GUIComponentStyle
function CS.Barotrauma.GUITextBlock.ApplyStyle(componentStyle) end

--- Set the text scale of the GUITextBlocks so that they all use the same scale and can fit the text within the block.
---@param ... CS.Barotrauma.GUITextBlock
---@overload fun(scaleHorizontal?: boolean, scaleVertical?: boolean, ...: CS.Barotrauma.GUITextBlock)
---@overload fun(textBlocks: (fun(): CS.Barotrauma.GUITextBlock), scaleHorizontal?: boolean, scaleVertical?: boolean, defaultScale: (number | nil))
function CS.Barotrauma.GUITextBlock.AutoScaleAndNormalize(...) end

---@param padding? integer
---@param removeExtraSpacing? boolean
function CS.Barotrauma.GUITextBlock.CalculateHeightFromText(padding, removeExtraSpacing) end

function CS.Barotrauma.GUITextBlock.ClearCaretPositions() end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUITextBlock.Draw(spriteBatch) end

---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.GUITextBlock.GetAllCaretPositions() end

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@return integer
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUITextBlock.GetCaretIndexFromLocalPos(pos) end

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@return integer
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUITextBlock.GetCaretIndexFromScreenPos(pos) end

---@private
---@param text CS.Barotrauma.LocalizedString
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(text: string): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.GUITextBlock.MeasureText(text) end

--- Overrides the color for all the states.
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.GUITextBlock.OverrideTextColor(color) end

---@protected
---@param a number
function CS.Barotrauma.GUITextBlock.SetAlpha(a) end

---@param richText CS.Barotrauma.LocalizedString
function CS.Barotrauma.GUITextBlock.SetRichText(richText) end

function CS.Barotrauma.GUITextBlock.SetTextPos() end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUITextBlock.Update(deltaTime) end

---@class CS.Barotrauma.GUITextBlock.ClickableArea
---@field Data CS.Barotrauma.RichTextData
---@field OnClick fun(textBlock: CS.Barotrauma.GUITextBlock, area: CS.Barotrauma.GUITextBlock.ClickableArea)
---@field OnSecondaryClick fun(textBlock: CS.Barotrauma.GUITextBlock, area: CS.Barotrauma.GUITextBlock.ClickableArea)
---@overload fun(): CS.Barotrauma.GUITextBlock.ClickableArea
CS.Barotrauma.GUITextBlock.ClickableArea = {}

---@alias CS.Barotrauma.GUITextBlock.ClickableArea.OnClickDelegate fun(textBlock: CS.Barotrauma.GUITextBlock, area: CS.Barotrauma.GUITextBlock.ClickableArea)

---@alias CS.Barotrauma.GUITextBlock.TextGetterHandler fun(): CS.Barotrauma.LocalizedString

---@class CS.Barotrauma.GUITextBox: CS.Barotrauma.GUIComponent
---@field CaretColor CS.Microsoft.Xna.Framework.Color | nil
---@field CaretEnabled boolean
---@field CaretIndex integer
---@field CaretScreenPos CS.Microsoft.Xna.Framework.Vector2
---@field Censor boolean
---@field ClampText boolean
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Enabled boolean
---@field Font CS.Barotrauma.GUIFont
---@field Frame CS.Barotrauma.GUIFrame
---@field HoverColor CS.Microsoft.Xna.Framework.Color
---@field IsIMEActive boolean
---@field private IsLeftToRight boolean
---@field MaxTextLength integer | nil
--- When enabled, clips the left side of the text if it's too long to fit in the box (i.e. allows you to enter longer texts without the text overflowing from the box).
---@field OverflowClip boolean
---@field Padding CS.Microsoft.Xna.Framework.Vector4
---@field PlaySoundOnSelect boolean
---@field Readonly boolean
---@field Selected boolean
---@field SelectionColor CS.Microsoft.Xna.Framework.Color
---@field Text string
---@field TextBlock CS.Barotrauma.GUITextBlock
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field TextGetter fun(): CS.Barotrauma.LocalizedString
---@field ToolTip CS.Barotrauma.RichString
---@field Wrap boolean
---@field WrappedText string
---@field DeselectAfterMessage boolean
---@field OnEnterPressed fun(textBox: CS.Barotrauma.GUITextBox, text: string): boolean
---@field private _caretIndex integer
---@field private caretAndSelectionRenderer CS.Barotrauma.GUICustomComponent
---@field protected caretPos CS.Microsoft.Xna.Framework.Vector2
---@field private caretPosDirty boolean
---@field private caretTimer number
---@field private caretVisible boolean
---@field private frame CS.Barotrauma.GUIFrame
---@field private icon CS.Barotrauma.GUIImage
---@field private imePreviewTextHandler CS.Barotrauma.IMEPreviewTextHandler
---@field private isSelecting boolean
---@field private maxTextLength integer | nil
---@field private memento CS.Barotrauma.Memento<string>
---@field private mouseHeldInside boolean
---@field private selected boolean
---@field private selectedCharacters integer
---@field private selectedText string
---@field private selectionEndIndex integer
---@field private selectionStartIndex integer
---@field private skipUpdate boolean
---@field private textBlock CS.Barotrauma.GUITextBlock
---@field textFilterFunction fun(arg: string): string
---@overload fun(rectT: CS.Barotrauma.RectTransform, text?: string, textColor: (CS.Microsoft.Xna.Framework.Color | nil), font: CS.Barotrauma.GUIFont, textAlignment?: CS.Barotrauma.Alignment, wrap?: boolean, style?: string, color: (CS.Microsoft.Xna.Framework.Color | nil), createClearButton?: boolean, createPenIcon?: boolean): CS.Barotrauma.GUITextBox
CS.Barotrauma.GUITextBox = {}

---@private
function CS.Barotrauma.GUITextBox.CalculateCaretPos() end

---@private
function CS.Barotrauma.GUITextBox.CalculateSelection() end

---@private
function CS.Barotrauma.GUITextBox.ClearSelection() end

---@private
function CS.Barotrauma.GUITextBox.CopySelectedText() end

function CS.Barotrauma.GUITextBox.Deselect() end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param customComponent CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.GUITextBox.DrawCaretAndSelection(spriteBatch, customComponent) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUITextBox.DrawIMEPreview(spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GUITextBox.DrawSelectionRect(spriteBatch) end

---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param flashDuration? number
---@param useRectangleFlash? boolean
---@param useCircularFlash? boolean
---@param flashRectOffset CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.GUITextBox.Flash(color, flashDuration, useRectangleFlash, useCircularFlash, flashRectOffset) end

---@private
---@return string
function CS.Barotrauma.GUITextBox.GetCopiedText() end

---@private
---@return number
function CS.Barotrauma.GUITextBox.GetWrapWidth() end

---@private
function CS.Barotrauma.GUITextBox.HandleCaretBoundsOverflow() end

---@private
function CS.Barotrauma.GUITextBox.InitSelectionStart() end

function CS.Barotrauma.GUITextBox.InvokeOnTextChanged() end

---@param command string
function CS.Barotrauma.GUITextBox.ReceiveCommandInput(command) end

---@param text string
---@param start integer
---@param length integer
function CS.Barotrauma.GUITextBox.ReceiveEditingInput(text, start, length) end

---@param key CS.Microsoft.Xna.Framework.Input.Keys
function CS.Barotrauma.GUITextBox.ReceiveSpecialInput(key) end

---@param inputChar string
---@overload fun(input: string)
function CS.Barotrauma.GUITextBox.ReceiveTextInput(inputChar) end

---@private
function CS.Barotrauma.GUITextBox.RemoveSelectedText() end

function CS.Barotrauma.GUITextBox.ResetDelegates() end

---@param forcedCaretIndex? integer
---@param ignoreSelectSound? boolean
function CS.Barotrauma.GUITextBox.Select(forcedCaretIndex, ignoreSelectSound) end

function CS.Barotrauma.GUITextBox.SelectAll() end

---@private
---@param text string
---@param store? boolean
---@return boolean
function CS.Barotrauma.GUITextBox.SetText(text, store) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUITextBox.Update(deltaTime) end

---@alias CS.Barotrauma.GUITextBox.OnEnterHandler fun(textBox: CS.Barotrauma.GUITextBox, text: string): boolean

---@alias CS.Barotrauma.GUITextBox.OnTextChangedHandler fun(textBox: CS.Barotrauma.GUITextBox, text: string): boolean

---@deprecated
---@class CS.Barotrauma.GUITextBox.TextPosPreservation
---@field private textBlock CS.Barotrauma.GUITextBlock
---@field private textBox CS.Barotrauma.GUITextBox
---@field private textPos CS.Microsoft.Xna.Framework.Vector2
---@field private wasOverflowClipActive boolean
---@overload fun(tb: CS.Barotrauma.GUITextBox): userdata
CS.Barotrauma.GUITextBox.TextPosPreservation = {}

function CS.Barotrauma.GUITextBox.TextPosPreservation.Dispose() end

---@class CS.Barotrauma.GUITickBox: CS.Barotrauma.GUIComponent
---@field Box CS.Barotrauma.GUIFrame
---@field ContentWidth number
---@field Enabled boolean
---@field Font CS.Barotrauma.GUIFont
---@field PlaySoundOnSelect boolean
---@field Selected boolean
---@field private SoundType CS.Barotrauma.GUISoundType
---@field State CS.Barotrauma.GUIComponent.ComponentState
---@field Text CS.Barotrauma.LocalizedString
---@field TextBlock CS.Barotrauma.GUITextBlock
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field ToolTip CS.Barotrauma.RichString
---@field OnSelected fun(obj: CS.Barotrauma.GUITickBox): boolean
---@field private box CS.Barotrauma.GUIFrame
---@field private layoutGroup CS.Barotrauma.GUILayoutGroup
---@field private radioButtonGroup CS.Barotrauma.GUIRadioButtonGroup
---@field private text CS.Barotrauma.GUITextBlock
---@overload fun(rectT: CS.Barotrauma.RectTransform, label: CS.Barotrauma.LocalizedString, font: CS.Barotrauma.GUIFont, style?: string): CS.Barotrauma.GUITickBox
CS.Barotrauma.GUITickBox = {}

function CS.Barotrauma.GUITickBox.ResizeBox() end

---@param rbg CS.Barotrauma.GUIRadioButtonGroup
function CS.Barotrauma.GUITickBox.SetRadioButtonGroup(rbg) end

---@param selected boolean
---@param callOnSelected? boolean
function CS.Barotrauma.GUITickBox.SetSelected(selected, callOnSelected) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GUITickBox.Update(deltaTime) end

---@alias CS.Barotrauma.GUITickBox.OnSelectedHandler fun(obj: CS.Barotrauma.GUITickBox): boolean

---@class CS.Barotrauma.GameMain: CS.Microsoft.Xna.Framework.Game
---@field ActiveChatMode CS.Barotrauma.ChatMode
---@field CurrentUpdateRate integer
---@field GameSession CS.Barotrauma.GameSession
---@field GraphicsDeviceManager CS.Microsoft.Xna.Framework.GraphicsDeviceManager
---@field GraphicsHeight integer
---@field GraphicsWidth integer
---@field HasLoaded boolean
---@field Instance CS.Barotrauma.GameMain
---@field IsExiting boolean
---@field IsFirstLaunch boolean
---@field IsMultiplayer boolean
---@field IsSingleplayer boolean
---@field LoadingScreenOpen boolean
---@field MainThread CS.System.Threading.Thread
---@field NetworkMember CS.Barotrauma.Networking.NetworkMember
---@field Paused boolean
---@field ScissorTestEnable CS.Microsoft.Xna.Framework.Graphics.RasterizerState
---@field VanillaContent CS.Barotrauma.ContentPackage
---@field WindowActive boolean
---@field WindowMode CS.Barotrauma.WindowMode
---@field World CS.FarseerPhysics.Dynamics.World
---@field package ConnectCommand CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand>
---@field ConsoleArguments string[]
---@field private clientName string
---@field private defaultViewport CS.Microsoft.Xna.Framework.Graphics.Viewport
---@field private fixedTime CS.Microsoft.Xna.Framework.GameTime
---@field private initialLoadingThread CS.System.Threading.Thread
---@field private loadingScreenOpen boolean
---@field CampaignEndScreen CS.Barotrauma.CampaignEndScreen
---@field CharacterEditorScreen CS.Barotrauma.CharacterEditor.CharacterEditorScreen
---@field Client CS.Barotrauma.Networking.GameClient
---@field CrashInfoScreen CS.Barotrauma.CrashInfoScreen
---@field DebugDraw boolean
--- Doesn't automatically enable los or bot AI or do anything like that. Probably not fully implemented.
---@field DevMode boolean
---@field EventEditorScreen CS.Barotrauma.EventEditorScreen
---@field GCHelperOverlay boolean
---@field GameScreen CS.Barotrauma.GameScreen
---@field private GfxProfile CS.Microsoft.Xna.Framework.Graphics.GraphicsProfile
---@field LevelEditorScreen CS.Barotrauma.LevelEditorScreen
---@field LightManager CS.Barotrauma.Lights.LightManager
---@field MainMenuScreen CS.Barotrauma.MainMenuScreen
---@field ModDownloadScreen CS.Barotrauma.ModDownloadScreen
---@field NetLobbyScreen CS.Barotrauma.NetLobbyScreen
---@field ParticleEditorScreen CS.Barotrauma.ParticleEditorScreen
---@field ParticleManager CS.Barotrauma.Particles.ParticleManager
---@field PerformanceCounter CS.Barotrauma.PerformanceCounter
---@field ServerListScreen CS.Barotrauma.ServerListScreen
---@field ShowFPS boolean
---@field ShowPerf boolean
---@field SoundManager CS.Barotrauma.Sounds.SoundManager
---@field SpriteEditorScreen CS.Barotrauma.SpriteEditorScreen
---@field SubEditorScreen CS.Barotrauma.SubEditorScreen
---@field TestScreen CS.Barotrauma.TestScreen
---@field TitleScreen CS.Barotrauma.LoadingScreen
---@field Version CS.System.Version
---@field private contentLoaded boolean
---@field private gameSession CS.Barotrauma.GameSession
---@field private performanceCounterTimer CS.System.Diagnostics.Stopwatch
---@field private postContentLoadActions fun(): fun()
---@field private spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@field private updateCount integer
---@field private waitForKeyHit boolean
---@field private world CS.FarseerPhysics.Dynamics.World
--- NOTE: Use very carefully. You need to ensure that you ALWAYS unsubscribe from this when you no longer need the subscriber! If you're subscribing to this from something else than a singleton or something that there's only ever one instance of, you're probably in dangerous territory.
---@field ResolutionChanged CS.EventFacade<fun()>
---@overload fun(args: string[]): CS.Barotrauma.GameMain
CS.Barotrauma.GameMain = {}

---@param recalculateFontsAndStyles? boolean
function CS.Barotrauma.GameMain.ApplyGraphicsSettings(recalculateFontsAndStyles) end

function CS.Barotrauma.GameMain.CleanUpReferencesToGameSession() end

--- This is called when the game should draw itself.
---@protected
---@param gameTime CS.Microsoft.Xna.Framework.GameTime
function CS.Barotrauma.GameMain.Draw(gameTime) end

---@param action fun()
function CS.Barotrauma.GameMain.ExecuteAfterContentFinishedLoading(action) end

---@private
function CS.Barotrauma.GameMain.FixRazerCortex() end

--- Allows the game to perform any initialization it needs to before starting to run. This is where it can query for any required services and load any non-graphic related content. Calling base.Initialize will enumerate through any components and initialize them as well.
---@protected
function CS.Barotrauma.GameMain.Initialize() end

---@private
function CS.Barotrauma.GameMain.Load() end

--- LoadContent will be called once per game and is the place to load all of your content.
---@protected
function CS.Barotrauma.GameMain.LoadContent() end

---@protected
---@param sender any
---@param args CS.System.EventArgs
function CS.Barotrauma.GameMain.OnExiting(sender, args) end

---@param sender any
---@param args CS.Microsoft.Xna.Framework.FileDropEventArgs
function CS.Barotrauma.GameMain.OnFileDropped(sender, args) end

---@private
---@param connectCommand string
---@overload fun(friend: CS.Steamworks.Friend, connectCommand: string)
function CS.Barotrauma.GameMain.OnInvitedToSteamGame(connectCommand) end

---@private
---@param lobby CS.Steamworks.Data.Lobby
---@param friendId CS.Steamworks.SteamId
function CS.Barotrauma.GameMain.OnSteamLobbyJoinRequested(lobby, friendId) end

---@param save boolean
---@overload fun(save: boolean, showVerificationPrompt: boolean)
function CS.Barotrauma.GameMain.QuitToMainMenu(save) end

function CS.Barotrauma.GameMain.ResetFrameTime() end

function CS.Barotrauma.GameMain.ResetIMEWorkaround() end

function CS.Barotrauma.GameMain.ResetNetLobbyScreen() end

function CS.Barotrauma.GameMain.ResetViewPort() end

---@param windowMode CS.Barotrauma.WindowMode
---@param display integer
function CS.Barotrauma.GameMain.SetWindowMode(windowMode, display) end

function CS.Barotrauma.GameMain.ShowBugReporter() end

---@param loader fun(): CS.Barotrauma.CoroutineStatus
---@param waitKeyHit? boolean
---@return CS.Barotrauma.CoroutineHandle
function CS.Barotrauma.GameMain.ShowLoading(loader, waitKeyHit) end

---@param url string
---@param promptText CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIMessageBox
---@overload fun(url: string, promptTextTag?: string, promptExtensionTag: string): CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.GameMain.ShowOpenUriPrompt(url, promptText) end

--- UnloadContent will be called once per game and is the place to unload all content.
---@protected
function CS.Barotrauma.GameMain.UnloadContent() end

--- Allows the game to run logic such as updating the world, checking for collisions, gathering input, and playing audio.
---@protected
---@param gameTime CS.Microsoft.Xna.Framework.GameTime
function CS.Barotrauma.GameMain.Update(gameTime) end

---@class CS.Barotrauma.GameMode
---@field CrewManager CS.Barotrauma.CrewManager
---@field IsSinglePlayer boolean
---@field Missions fun(): CS.Barotrauma.Mission
---@field Name CS.Barotrauma.LocalizedString
---@field Paused boolean
---@field Preset CS.Barotrauma.GameModePreset
---@field protected preset CS.Barotrauma.GameModePreset
---@field protected startTime CS.System.DateTime
---@field PresetList CS.Barotrauma.GameModePreset[]
---@overload fun(preset: CS.Barotrauma.GameModePreset): CS.Barotrauma.GameMode
CS.Barotrauma.GameMode = {}

---@param levelData CS.Barotrauma.LevelData
function CS.Barotrauma.GameMode.AddExtraMissions(levelData) end

function CS.Barotrauma.GameMode.AddToGUIUpdateList() end

---@protected
function CS.Barotrauma.GameMode.AddToGUIUpdateListGameModeSpecific() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GameMode.Draw(spriteBatch) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GameMode.DrawGameModeSpecific(spriteBatch) end

---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
function CS.Barotrauma.GameMode.End(transitionType) end

function CS.Barotrauma.GameMode.HUDScaleChanged() end

function CS.Barotrauma.GameMode.Remove() end

function CS.Barotrauma.GameMode.ShowStartMessage() end

function CS.Barotrauma.GameMode.Start() end

---@param deltaTime number
function CS.Barotrauma.GameMode.Update(deltaTime) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GameMode.UpdateGameModeSpecific(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.GameMode.UpdateWhilePaused(deltaTime) end

---@class CS.Barotrauma.GameModePreset
---@field Description CS.Barotrauma.LocalizedString
---@field GameModeType CS.System.Type
---@field Identifier CS.Barotrauma.Identifier
---@field IsSinglePlayer boolean
---@field Name CS.Barotrauma.LocalizedString
---@field Votable boolean
---@field DevSandbox CS.Barotrauma.GameModePreset
---@field List CS.Barotrauma.GameModePreset[]
---@field Mission CS.Barotrauma.GameModePreset
---@field MultiPlayerCampaign CS.Barotrauma.GameModePreset
---@field PvP CS.Barotrauma.GameModePreset
---@field Sandbox CS.Barotrauma.GameModePreset
---@field SinglePlayerCampaign CS.Barotrauma.GameModePreset
---@field TestMode CS.Barotrauma.GameModePreset
---@field Tutorial CS.Barotrauma.GameModePreset
---@overload fun(identifier: CS.Barotrauma.Identifier, type: CS.System.Type, isSinglePlayer?: boolean, votable?: boolean): CS.Barotrauma.GameModePreset
CS.Barotrauma.GameModePreset = {}

function CS.Barotrauma.GameModePreset.Init() end

---@class CS.Barotrauma.GameScreen: CS.Barotrauma.Screen
---@field BlueprintEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field Cam CS.Barotrauma.Camera
---@field FadeToBlackSpeed number
---@field ForceFadeToBlack boolean
---@field GameTime number
---@field GradientEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field GrainEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field MonochromeEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field PostProcessEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field ThresholdTintEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field DamageEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field private cam CS.Barotrauma.Camera
---@field private damageStencil CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private distortTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private fadeToBlackState number
---@field private physicsTime number
---@field private positionalDistortions CS.Barotrauma.GameScreen.PositionalDistortion[]
---@field private renderTarget CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field private renderTargetBackground CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field private renderTargetDamageable CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field private renderTargetFinal CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field private renderTargetWater CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field private updateLock any
---@field private MaxPositionalDistortions integer
---@overload fun(): CS.Barotrauma.GameScreen
---@overload fun(graphics: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice): CS.Barotrauma.GameScreen
CS.Barotrauma.GameScreen = {}

--- Creates a "positional distortion effect" (like a black hole sucking things in). Note that this must be called each frame for the effect to persist.
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param strength number
---@param radius number
function CS.Barotrauma.GameScreen.AddPositionalDistortion(origin, strength, radius) end

function CS.Barotrauma.GameScreen.AddToGUIUpdateList() end

---@private
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
function CS.Barotrauma.GameScreen.CreateRenderTargets(graphics) end

function CS.Barotrauma.GameScreen.Deselect() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GameScreen.Draw(deltaTime, graphics, spriteBatch) end

---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime number
function CS.Barotrauma.GameScreen.DrawMap(graphics, spriteBatch, deltaTime) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GameScreen.DrawPositionIndicators(spriteBatch) end

---@private
function CS.Barotrauma.GameScreen.ExecutePhysics() end

function CS.Barotrauma.GameScreen.Select() end

--- Allows the game to run logic such as updating the world, checking for collisions, gathering input, and playing audio.
---@param deltaTime number
function CS.Barotrauma.GameScreen.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.GameScreen.UpdateProjSpecific(deltaTime) end

---@class CS.Barotrauma.GameScreen.PositionalDistortion
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field Radius number
---@field Strength number
---@overload fun(Origin: CS.Microsoft.Xna.Framework.Vector2, Strength: number, Radius: number): CS.Barotrauma.GameScreen.PositionalDistortion
CS.Barotrauma.GameScreen.PositionalDistortion = {}

---@class CS.Barotrauma.GameSession
---@field AllowHrManagerBotTakeover boolean
---@field Campaign CS.Barotrauma.CampaignMode
---@field Casualties fun(): CS.Barotrauma.Character
---@field DataPath CS.Barotrauma.CampaignDataPath
---@field DisallowLeavingLocation boolean
---@field DisallowSaving boolean
---@field EndLocation CS.Barotrauma.Location
---@field EnemySubInfo CS.Barotrauma.SubmarineInfo
--- Is a round currently running?
---@field IsRunning boolean
---@field IsTabMenuOpen boolean
---@field LastSaveVersion CS.System.Version
---@field Level CS.Barotrauma.Level
---@field LevelData CS.Barotrauma.LevelData
---@field Map CS.Barotrauma.Map
---@field MirrorLevel boolean
---@field Missions fun(): CS.Barotrauma.Mission
---@field RoundDuration number
---@field RoundEnding boolean
---@field RoundSummary CS.Barotrauma.RoundSummary
---@field StartLocation CS.Barotrauma.Location
---@field Submarine CS.Barotrauma.Submarine
---@field SubmarineInfo CS.Barotrauma.SubmarineInfo
---@field TabMenuInstance CS.Barotrauma.TabMenu
---@field TopLeftButtonGroup CS.Barotrauma.GUILayoutGroup
---@field TraitorsEnabled boolean
---@field UnlockedRecipes fun(): CS.System.ValueTuple<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Identifier>
---@field CrewManager CS.Barotrauma.CrewManager
---@field DeathPrompt CS.Barotrauma.DeathPrompt
---@field EventManager CS.Barotrauma.EventManager
---@field ForceOutpostModule CS.Barotrauma.SubmarineInfo
---@field GameMode CS.Barotrauma.GameMode
---@field OwnedSubmarines CS.Barotrauma.SubmarineInfo[]
---@field TimeSpentCleaning number
---@field TimeSpentPainting number
---@field WinningTeam CS.Barotrauma.CharacterTeamType | nil
---@field private casualties fun(): CS.Barotrauma.Character
---@field private commandButton CS.Barotrauma.GUIButton
---@field private crewListButton CS.Barotrauma.GUIButton
---@field private deathChoiceButtonContainer CS.Barotrauma.GUIComponent
---@field private deathChoiceInfoFrame CS.Barotrauma.GUIComponent
---@field private deathChoiceTickBox CS.Barotrauma.GUITickBox
---@field private dummyLocations CS.Barotrauma.Location[]
---@field private eventLogNotification CS.Barotrauma.GUIImage
---@field private hrManagerButton CS.Barotrauma.GUIButton
---@field private missions CS.Barotrauma.Mission[]
---@field private permadeathsPerAccount table<CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>, integer>
---@field private prevTopLeftButtonsResolution CS.Microsoft.Xna.Framework.Point
---@field private respawnInfoText CS.Barotrauma.GUITextBlock
---@field private tabMenu CS.Barotrauma.TabMenu
---@field private tabMenuButton CS.Barotrauma.GUIButton
---@field private takeOverBotButton CS.Barotrauma.GUIButton
---@field private talentPointNotification CS.Barotrauma.GUIImage
---@field private topLeftButtonGroup CS.Barotrauma.GUILayoutGroup
---@field private unlockedRecipes fun(): CS.System.ValueTuple<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Identifier>
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.GameSession
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, ownedSubmarines: CS.Barotrauma.SubmarineInfo[], doc: CS.System.Xml.Linq.XDocument, campaignData: CS.Barotrauma.CampaignDataPath): CS.Barotrauma.GameSession
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, gameModePreset: CS.Barotrauma.GameModePreset, seed: string, missionPrefabs: (fun(): CS.Barotrauma.MissionPrefab), enemySub: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.GameSession
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, dataPath: CS.Barotrauma.CampaignDataPath, gameModePreset: CS.Barotrauma.GameModePreset, settings: CS.Barotrauma.CampaignSettings, seed: string, missionTypes: (fun(): CS.Barotrauma.Identifier), enemySub: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.GameSession
CS.Barotrauma.GameSession = {}

function CS.Barotrauma.GameSession.AddToGUIUpdateList() end

---@private
---@param sub CS.Barotrauma.Submarine
---@param outpost CS.Barotrauma.Submarine
---@param locationType CS.Barotrauma.LocationType
---@param outpostPort CS.Barotrauma.Items.Components.DockingPort
---@return nil
---@return CS.Barotrauma.Items.Components.DockingPort
function CS.Barotrauma.GameSession.CreateDockingPortExtensionIfNeeded(sub, outpost, locationType, outpostPort) end

---@param levelData CS.Barotrauma.LevelData
---@param forceLocationType CS.Barotrauma.LocationType
---@return CS.Barotrauma.Location[]
---@overload fun(seed: string, forceLocationType: CS.Barotrauma.LocationType): CS.Barotrauma.Location[]
---@overload fun(rand: CS.System.Random, forceLocationType: CS.Barotrauma.LocationType): CS.Barotrauma.Location[]
function CS.Barotrauma.GameSession.CreateDummyLocations(levelData, forceLocationType) end

---@param parent CS.Barotrauma.GUIComponent
---@param offset? boolean
---@return CS.Barotrauma.GUIImage
function CS.Barotrauma.GameSession.CreateNotificationIcon(parent, offset) end

---@private
function CS.Barotrauma.GameSession.CreateTopLeftButtons() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.GameSession.Draw(spriteBatch) end

---@param enabled boolean
function CS.Barotrauma.GameSession.EnableEventLogNotificationIcon(enabled) end

---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
function CS.Barotrauma.GameSession.EndMissions(transitionType) end

---@param endMessage string
---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
---@param traitorResults CS.Barotrauma.TraitorManager.TraitorResults | nil
---@param createRoundSummary? boolean
---@param endMissions? boolean
function CS.Barotrauma.GameSession.EndRound(endMessage, transitionType, traitorResults, createRoundSummary, endMissions) end

---@param missionIdentifiers CS.Barotrauma.Identifier[]
function CS.Barotrauma.GameSession.EnforceMissionOrder(missionIdentifiers) end

---@param index integer
---@return CS.Barotrauma.Mission
function CS.Barotrauma.GameSession.GetMission(index) end

---@param mission CS.Barotrauma.Mission
---@return integer
function CS.Barotrauma.GameSession.GetMissionIndex(mission) end

---@return CS.Barotrauma.PerkCollection
function CS.Barotrauma.GameSession.GetPerks() end

--- Returns a list of crew characters currently in the game with a given filter.
---@param type CS.Barotrauma.CharacterType
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.GameSession.GetSessionCrewCharacters(type) end

---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.GameSession.GetToggleButtonSize() end

function CS.Barotrauma.GameSession.HUDScaleChanged() end

---@param character CS.Barotrauma.Character
---@param itemIdentifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.GameSession.HasUnlockedRecipe(character, itemIdentifier) end

---@param accountId CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
function CS.Barotrauma.GameSession.IncrementPermadeath(accountId) end

---@private
---@param submarineInfo CS.Barotrauma.SubmarineInfo
---@param ownedSubmarines CS.Barotrauma.SubmarineInfo[]
function CS.Barotrauma.GameSession.InitOwnedSubs(submarineInfo, ownedSubmarines) end

---@private
---@param level CS.Barotrauma.Level
function CS.Barotrauma.GameSession.InitializeLevel(level) end

---@private
---@param gameModePreset CS.Barotrauma.GameModePreset
---@param seed string
---@param selectedSub CS.Barotrauma.SubmarineInfo
---@param settings CS.Barotrauma.CampaignSettings
---@param missionPrefabs fun(): CS.Barotrauma.MissionPrefab
---@param missionTypes fun(): CS.Barotrauma.Identifier
---@return CS.Barotrauma.GameMode
function CS.Barotrauma.GameSession.InstantiateGameMode(gameModePreset, seed, selectedSub, settings, missionPrefabs, missionTypes) end

---@param contentPackageNames string[]
---@return boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.GameSession.IsCompatibleWithEnabledContentPackages(contentPackageNames) end

---@return boolean
function CS.Barotrauma.GameSession.IsCurrentLocationRadiated() end

---@param query CS.Barotrauma.SubmarineInfo
---@return boolean
function CS.Barotrauma.GameSession.IsSubmarineOwned(query) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.GameSession.KillCharacter(character) end

function CS.Barotrauma.GameSession.LoadPreviousSave() end

--- Locks a previously unlocked recipe. Doesn't notify the clients, so needs to be done both server-side and client-side.
---@param team CS.Barotrauma.CharacterTeamType
---@param identifier CS.Barotrauma.Identifier
function CS.Barotrauma.GameSession.LockRecipe(team, identifier) end

---@param eventId string
---@param traitorResults CS.Barotrauma.TraitorManager.TraitorResults | nil
function CS.Barotrauma.GameSession.LogEndRoundStats(eventId, traitorResults) end

---@private
function CS.Barotrauma.GameSession.LogStartRoundStats() end

---@param accountId CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
---@return integer
function CS.Barotrauma.GameSession.PermadeathCountForAccount(accountId) end

---@param sub CS.Barotrauma.Submarine
---@param level CS.Barotrauma.Level
---@param placeAtStart? boolean
---@param forceDocking? boolean
function CS.Barotrauma.GameSession.PlaceSubAtInitialPosition(sub, level, placeAtStart, forceDocking) end

--- If there are any menu panels etc. open that contain information about the current player character, refresh it. Useful when the player character changes, e.g. at permadeath, and subsequent taking over of a bot character.
function CS.Barotrauma.GameSession.RefreshAnyOpenPlayerInfo() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.GameSession.ReviveCharacter(character) end

---@param filePath string
---@param isSavingOnLoading boolean
function CS.Barotrauma.GameSession.Save(filePath, isSavingOnLoading) end

--- This method controls the content and visibility logic of the respawn-related GUI elements at the top left of the game screen.
---@param text string
---@param textColor CS.Microsoft.Xna.Framework.Color
---@param waitForNextRoundRespawn boolean
---@param hideButtons? boolean
function CS.Barotrauma.GameSession.SetRespawnInfo(text, textColor, waitForNextRoundRespawn, hideButtons) end

---@param preset CS.Barotrauma.GameModePreset
---@return boolean
function CS.Barotrauma.GameSession.ShouldApplyDisembarkPoints(preset) end

---@param preset CS.Barotrauma.GameModePreset
---@param missionTypes fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.GameSession.ShouldIgnorePerksThatCanNotApplyWithoutSubmarine(preset, missionTypes) end

---@param levelData CS.Barotrauma.LevelData
---@param mirrorLevel? boolean
---@overload fun(levelSeed: string, difficulty: (number | nil), levelGenerationParams: CS.Barotrauma.LevelGenerationParams, forceBiome: CS.Barotrauma.Identifier)
function CS.Barotrauma.GameSession.StartRound(levelData, mirrorLevel) end

--- Switch to another submarine. The sub is loaded when the next round starts.
---@param newSubmarine CS.Barotrauma.SubmarineInfo
---@param transferItems boolean
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.GameSession.SwitchSubmarine(newSubmarine, transferItems, client) end

---@return boolean
function CS.Barotrauma.GameSession.ToggleTabMenu() end

---@private
---@param moduleInfo CS.Barotrauma.SubmarineInfo
---@return boolean
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.GameSession.TryGenerateStationAroundModule(moduleInfo) end

---@param newSubmarine CS.Barotrauma.SubmarineInfo
---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.GameSession.TryPurchaseSubmarine(newSubmarine, client) end

---@param team CS.Barotrauma.CharacterTeamType
---@param identifier CS.Barotrauma.Identifier
---@param showNotifications boolean
function CS.Barotrauma.GameSession.UnlockRecipe(team, identifier, showNotifications) end

---@param deltaTime number
function CS.Barotrauma.GameSession.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.GameSession.UpdateProjSpecific(deltaTime) end

---@param indicator CS.Barotrauma.GUIImage
function CS.Barotrauma.GameSession.UpdateTalentNotificationIndicator(indicator) end

---@param preset CS.Barotrauma.GameModePreset
---@param missionTypes fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.GameSession.ValidatedDisembarkPoints(preset, missionTypes) end

---@class CS.Barotrauma.GameSettings
---@field CurrentConfig CS.Barotrauma.GameSettings.Config
---@field OnGameMainHasLoaded fun()
---@field PlayerConfigPath string
---@field private currentConfig CS.Barotrauma.GameSettings.Config
CS.Barotrauma.GameSettings = {}

function CS.Barotrauma.GameSettings.Init() end

---@private
---@param configElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.GameSettings.LoadSubEditorImages(configElement) end

function CS.Barotrauma.GameSettings.SaveCurrentConfig() end

---@param newConfig CS.Barotrauma.GameSettings.Config
---@return nil
---@return CS.Barotrauma.GameSettings.Config
function CS.Barotrauma.GameSettings.SetCurrentConfig(newConfig) end

---@class CS.Barotrauma.GameSettings.Config
---@field RemoteContentTimeoutMs integer
---@field AimAssistAmount number
---@field Audio CS.Barotrauma.GameSettings.Config.AudioSettings
---@field AutoOrderModList boolean
---@field AutoSaveIntervalSeconds integer
---@field ChatOpen boolean
---@field ChatSpeechBubbles boolean
---@field CorpseDespawnDelay integer
---@field CorpseDespawnDelayPvP integer
---@field CorpsesPerSubDespawnThreshold integer
---@field CrewMenuOpen boolean
---@field DisableGlobalSpamList boolean
---@field DisableInGameHints boolean
---@field EnableMouseLook boolean
---@field EnableSplashScreen boolean
---@field EnableSubmarineAutoSave boolean
---@field Graphics CS.Barotrauma.GameSettings.Config.GraphicsSettings
---@field InteractionLabelDisplayMode CS.Barotrauma.InteractionLabelDisplayMode
---@field InventoryKeyMap CS.Barotrauma.GameSettings.Config.InventoryKeyMapping
---@field KeyMap CS.Barotrauma.GameSettings.Config.KeyMapping
---@field Language CS.Barotrauma.LanguageIdentifier
---@field MaxAutoSaves integer
---@field PauseOnFocusLost boolean
---@field QuickStartSub CS.Barotrauma.Identifier
---@field RemoteContentTimeoutSeconds number
---@field RemoteMainMenuContentUrl string
---@field SaveDebugConsoleLogs boolean
---@field SavePath string
---@field SavedCampaignSettings CS.System.Xml.Linq.XElement
---@field ShowEnemyHealthBars CS.Barotrauma.EnemyHealthBarMode
---@field ShowOffensiveServerPrompt boolean
---@field SubEditorBackground CS.Microsoft.Xna.Framework.Color
---@field SubEditorUndoBuffer integer
---@field TutorialSkipWarning boolean
---@field UseDualModeSockets boolean
---@field VerboseLogging boolean
---@field DefaultAimAssist number
---@overload fun(): CS.Barotrauma.GameSettings.Config
CS.Barotrauma.GameSettings.Config = {}

---@param element CS.System.Xml.Linq.XElement
---@param fallback CS.Barotrauma.GameSettings.Config | nil
---@return CS.Barotrauma.GameSettings.Config
---@return CS.Barotrauma.GameSettings.Config | nil
function CS.Barotrauma.GameSettings.Config.FromElement(element, fallback) end

---@return CS.Barotrauma.GameSettings.Config
function CS.Barotrauma.GameSettings.Config.GetDefault() end
