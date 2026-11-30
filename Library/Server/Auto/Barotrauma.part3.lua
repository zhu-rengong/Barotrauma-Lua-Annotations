---@meta

--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Auto-generated from DedicatedServer
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.ContentXElement
---@field BaseUri string
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field Document CS.System.Xml.Linq.XDocument
---@field HasElements boolean
---@field Name CS.System.Xml.Linq.XName
---@field Parent CS.Barotrauma.ContentXElement
---@field Element CS.System.Xml.Linq.XElement
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.ContentXElement
CS.Barotrauma.ContentXElement = {}

---@param elem CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.Add(elem) end

---@param elem CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.AddAfterSelf(elem) end

---@param elem CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.AddFirst(elem) end

---@return fun(): CS.System.Xml.Linq.XAttribute
---@overload fun(name: string): fun(): CS.System.Xml.Linq.XAttribute
function CS.Barotrauma.ContentXElement.Attributes() end

---@param other CS.Barotrauma.ContentXElement
---@return boolean
function CS.Barotrauma.ContentXElement.ComesAfter(other) end

---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.Descendants() end

---@param key string
---@return boolean
function CS.Barotrauma.ContentXElement.DoesAttributeReferenceFileNameAlone(key) end

---@return string
function CS.Barotrauma.ContentXElement.ElementInnerText() end

---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.Elements() end

---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.ElementsBeforeSelf() end

---@param obj any
---@return boolean
function CS.Barotrauma.ContentXElement.Equals(obj) end

---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.FirstElement() end

---@param name string
---@return fun(): CS.Barotrauma.ContentXElement
---@overload fun(...: string): fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.GetAllChildElements(name) end

---@param name string
---@return CS.System.Xml.Linq.XAttribute
function CS.Barotrauma.ContentXElement.GetAttribute(name) end

---@param key string
---@param def boolean
---@return boolean
function CS.Barotrauma.ContentXElement.GetAttributeBool(key, def) end

---@param key string
---@return CS.Microsoft.Xna.Framework.Color | nil
---@overload fun(key: string, def: CS.Microsoft.Xna.Framework.Color): CS.Microsoft.Xna.Framework.Color, CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.ContentXElement.GetAttributeColor(key) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Color[]
---@return CS.Microsoft.Xna.Framework.Color[]
function CS.Barotrauma.ContentXElement.GetAttributeColorArray(key, def) end

---@param key string
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.ContentXElement.GetAttributeContentPath(key) end

---@param key string
---@param def number
---@return number
---@overload fun(def: number, ...: string): number
function CS.Barotrauma.ContentXElement.GetAttributeFloat(key, def) end

---@param key string
---@param def number[]
---@return number[]
function CS.Barotrauma.ContentXElement.GetAttributeFloatArray(key, def) end

---@param key string
---@param def string
---@return CS.Barotrauma.Identifier
---@overload fun(key: string, def: CS.Barotrauma.Identifier): CS.Barotrauma.Identifier
function CS.Barotrauma.ContentXElement.GetAttributeIdentifier(key, def) end

---@param def CS.Barotrauma.Identifier[]
---@param ... string
---@return CS.Barotrauma.Identifier[]
---@overload fun(key: string, def: CS.Barotrauma.Identifier[], trim?: boolean): CS.Barotrauma.Identifier[]
function CS.Barotrauma.ContentXElement.GetAttributeIdentifierArray(def, ...) end

---@param key string
---@param def fun(): CS.Barotrauma.Identifier
---@param trim? boolean
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.ContentXElement.GetAttributeIdentifierImmutableHashSet(key, def, trim) end

---@param key string
---@param def integer
---@return integer
function CS.Barotrauma.ContentXElement.GetAttributeInt(key, def) end

---@param key string
---@param def integer[]
---@return integer[]
function CS.Barotrauma.ContentXElement.GetAttributeIntArray(key, def) end

---@param key string
---@return number | nil
function CS.Barotrauma.ContentXElement.GetAttributeNullableFloat(key) end

---@param key string
---@return integer | nil
function CS.Barotrauma.ContentXElement.GetAttributeNullableInt(key) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.ContentXElement.GetAttributePoint(key, def) end

---@param key string
---@param def CS.Barotrauma.Range<integer>
---@return CS.Barotrauma.Range<integer>
---@return CS.Barotrauma.Range<integer>
function CS.Barotrauma.ContentXElement.GetAttributeRange(key, def) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.ContentXElement.GetAttributeRect(key, def) end

---@param key string
---@param def string
---@return string
function CS.Barotrauma.ContentXElement.GetAttributeString(key, def) end

---@param key string
---@param def string[]
---@param convertToLowerInvariant? boolean
---@return string[]
function CS.Barotrauma.ContentXElement.GetAttributeStringArray(key, def, convertToLowerInvariant) end

---@param key string
---@param def string
---@return string
function CS.Barotrauma.ContentXElement.GetAttributeStringUnrestricted(key, def) end

---@param key string
---@param def integer
---@return integer
function CS.Barotrauma.ContentXElement.GetAttributeUInt16(key, def) end

---@param key string
---@param def integer[]
---@return integer[]
function CS.Barotrauma.ContentXElement.GetAttributeUIntArray(key, def) end

---@param key string
---@param def integer[]
---@return integer[]
function CS.Barotrauma.ContentXElement.GetAttributeUshortArray(key, def) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ContentXElement.GetAttributeVector2(key, def) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Vector4
---@return CS.Microsoft.Xna.Framework.Vector4
---@return CS.Microsoft.Xna.Framework.Vector4
function CS.Barotrauma.ContentXElement.GetAttributeVector4(key, def) end

---@param key string
---@param def CS.System.Version
---@return CS.System.Version
function CS.Barotrauma.ContentXElement.GetAttributeVersion(key, def) end

---@param name string
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.GetChildElement(name) end

---@param name string
---@return fun(): CS.Barotrauma.ContentXElement
---@overload fun(...: string): fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.GetChildElements(name) end

---@return integer
function CS.Barotrauma.ContentXElement.GetHashCode() end

---@return boolean
function CS.Barotrauma.ContentXElement.IsOverride() end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.ContentXElement.NameAsIdentifier() end

---@return string
function CS.Barotrauma.ContentXElement.ParseContentPathFromUri() end

function CS.Barotrauma.ContentXElement.Remove() end

---@param key string
---@param val string
function CS.Barotrauma.ContentXElement.SetAttributeValue(key, val) end

---@return string
function CS.Barotrauma.ContentXElement.ToString() end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.ContentXElement.VariantOf() end

---@generic T
---@param generic0 userdata
---@param key string
---@param def T
---@return T
---@return T
function CS.Barotrauma.ContentXElement.GetAttributeEnum(generic0, key, def) end

---@generic T
---@param generic0 userdata
---@param key string
---@param def T[]
---@return T[]
function CS.Barotrauma.ContentXElement.GetAttributeEnumArray(generic0, key, def) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param key string
---@param def CS.System.ValueTuple<T1, T2>
---@return CS.System.ValueTuple<T1, T2>
---@return CS.System.ValueTuple<T1, T2>
function CS.Barotrauma.ContentXElement.GetAttributeTuple(generic0, generic1, key, def) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param key string
---@param def CS.System.ValueTuple<T1, T2>[]
---@return CS.System.ValueTuple<T1, T2>[]
---@return CS.System.ValueTuple<T1, T2>[]
function CS.Barotrauma.ContentXElement.GetAttributeTupleArray(generic0, generic1, key, def) end

---@class CS.Barotrauma.ContentXElementExtensions
CS.Barotrauma.ContentXElementExtensions = {}

---@param elements fun(): CS.Barotrauma.ContentXElement
---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElementExtensions.Elements(elements) end

---@param element CS.System.Xml.Linq.XElement
---@param contentPackage CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElementExtensions.FromPackage(element, contentPackage) end

--- Triggers a "conversation popup" with text and support for different branching options.
---@class CS.Barotrauma.ConversationAction: CS.Barotrauma.EventAction
---@field ContinueAutomatically boolean
---@field ContinueConversation boolean
--- Is the dialog of this action currently open (i.e. are we waiting for the target clients to respond)?
---@field DialogOpened boolean
---@field DialogType CS.Barotrauma.ConversationAction.DialogTypes
---@field DisableCloseButton boolean
---@field EndEventIfInterrupted boolean
---@field EventSprite string
---@field FadeToBlack boolean
---@field ForceSay boolean
---@field ForceSayEvenIfCantSpeak boolean
---@field ForceSayInRadio boolean
---@field ForceSayOnlyShowToOthers boolean
---@field ForceSayOptions CS.Barotrauma.ForceSayOptions
---@field ForceSayRemoveQuotes boolean
---@field ForceSayRemoveSquareBrackets boolean
---@field ForceSayText string
---@field IgnoreInterruptDistance boolean
---@field Interrupted CS.Barotrauma.EventAction.SubactionGroup
---@field InterruptedGotoLabel string
---@field InvokerTag CS.Barotrauma.Identifier
--- Is the dialog of this action open and waiting for the target(s) to choose an option?
---@field private IsWaitingForResponse boolean
---@field OnlyInterruptInDialogue boolean
---@field Options CS.Barotrauma.ConversationAction.OptionActionGroup[]
---@field ParentMission CS.Barotrauma.Mission
---@field Priority integer
---@field SelectedOption integer
---@field Speaker CS.Barotrauma.Character
---@field SpeakerTag CS.Barotrauma.Identifier
--- Clients who this Conversation prompt is being currently shown to
---@field TargetClients fun(): CS.Barotrauma.Networking.Client
---@field TargetTag CS.Barotrauma.Identifier
---@field Text string
---@field WaitForInteraction boolean
---@field Identifier integer
---@field private dialogOpened boolean
--- A fallback speaking entity resolved from the SpeakerTag when no matching characters are found.
---@field private forceSaySpeakingEntity CS.Barotrauma.ISpeakable
---@field private ignoredClients table<CS.Barotrauma.Networking.Client, CS.System.DateTime>
---@field private interrupt boolean
--- The character who started the conversation with the speaker, also passed down to nested conversations. Used as the target when checking for interruptions if the conversation has no TargetTag.
---@field private invokingCharacter CS.Barotrauma.Character
---@field private lastActiveTime number
---@field private npcFollowObjective CS.Barotrauma.AIObjective
---@field private openingFromSubConversation boolean
---@field private prevGotoObjective CS.Barotrauma.AIObjective
---@field private prevIdleObjective CS.Barotrauma.AIObjective
---@field private selectedOption integer
---@field private startDelay number
--- Clients who this Conversation prompt is being currently shown to
---@field private targetClients fun(): CS.Barotrauma.Networking.Client
---@field private textElement CS.System.Xml.Linq.XElement
--- Other events can't trigger conversations if some other event has triggered one within this time. Intended to prevent multiple events from triggering conversations at the same time.
---@field private BlockOtherConversationsDuration number
---@field private InterruptDistance number
---@field private actionCount integer
---@field private lastActiveAction table<CS.Barotrauma.Networking.Client, CS.Barotrauma.ConversationAction>
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.ConversationAction
CS.Barotrauma.ConversationAction = {}

--- Is it possible for the client to receive ConversationActions (just checking if they're in game, controlling a character and not marked as ignoring the action, but not accounting for whether this action targets them or not).
---@private
---@param c CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.ConversationAction.CanClientReceive(c) end

---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.ConversationAction.CanClientStartConversation(client) end

---@private
---@param speaker CS.Barotrauma.Character
function CS.Barotrauma.ConversationAction.ClearTalkInteraction(speaker) end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ConversationAction.GetDisplayText() end

---@return integer[]
function CS.Barotrauma.ConversationAction.GetEndingOptions() end

---@return fun(): CS.Barotrauma.EventAction
function CS.Barotrauma.ConversationAction.GetSubActions() end

---@param c CS.Barotrauma.Networking.Client
---@param seconds number
function CS.Barotrauma.ConversationAction.IgnoreClient(c, seconds) end

---@private
---@param targets fun(): CS.Barotrauma.Entity
---@param duration number
---@return boolean
---@overload fun(targetClient: CS.Barotrauma.Networking.Client, duration: number): boolean
function CS.Barotrauma.ConversationAction.IsBlockedByAnotherConversation(targets, duration) end

--- Does the character currently have a conversation prompt open? Only applies to player-controlled characters.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.ConversationAction.IsConversationOpenFor(character) end

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.ConversationAction.IsFinished(goTo) end

---@private
---@param e CS.Barotrauma.Entity
---@param requirePlayerControlled? boolean
---@return boolean
function CS.Barotrauma.ConversationAction.IsValidTarget(e, requirePlayerControlled) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.ConversationAction.Reset(shouldEndConversations) end

---@private
function CS.Barotrauma.ConversationAction.ResetSpeaker() end

--- Retriggers the conversation after the specified delay.
---@param delay number
function CS.Barotrauma.ConversationAction.RetriggerAfter(delay) end

---@param speaker CS.Barotrauma.Character
---@param client CS.Barotrauma.Networking.Client
---@param interrupt boolean
function CS.Barotrauma.ConversationAction.ServerWrite(speaker, client, interrupt) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.ConversationAction.ServerWriteSelectedOption(client) end

---@param goTo string
---@return boolean
function CS.Barotrauma.ConversationAction.SetGoToTarget(goTo) end

---@private
---@param requireTarget boolean
---@return boolean
function CS.Barotrauma.ConversationAction.ShouldInterrupt(requireTarget) end

---@private
---@param speaker CS.Barotrauma.Character
---@param targetCharacter CS.Barotrauma.Character
function CS.Barotrauma.ConversationAction.ShowDialog(speaker, targetCharacter) end

---@private
---@param speaker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.ConversationAction.SpeakerHasBlockingConversationActive(speaker) end

---@return string
function CS.Barotrauma.ConversationAction.ToDebugString() end

---@private
---@param speaker CS.Barotrauma.Character
---@param targetCharacter CS.Barotrauma.Character
function CS.Barotrauma.ConversationAction.TryStartConversation(speaker, targetCharacter) end

---@param deltaTime number
function CS.Barotrauma.ConversationAction.Update(deltaTime) end

---@private
function CS.Barotrauma.ConversationAction.UpdateIgnoredClients() end

---@enum CS.Barotrauma.ConversationAction.DialogTypes
CS.Barotrauma.ConversationAction.DialogTypes = {
    Regular = 0,
    Small = 1,
    Mission = 2,
}

---@class CS.Barotrauma.ConversationAction.OptionActionGroup: CS.Barotrauma.EventAction.SubactionGroup
---@field EndConversation boolean
---@field ForceSay boolean
---@field ForceSayEvenIfCantSpeak boolean
---@field ForceSayInRadio boolean
---@field ForceSayOnlyShowToOthers boolean
---@field ForceSayOptions CS.Barotrauma.ForceSayOptions
---@field ForceSayRemoveQuotes boolean
---@field ForceSayRemoveSquareBrackets boolean
---@field ForceSayText string
---@field Text string
---@overload fun(scriptedEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.ConversationAction.OptionActionGroup
CS.Barotrauma.ConversationAction.OptionActionGroup = {}

---@class CS.Barotrauma.CoreEntityPrefab: CS.Barotrauma.MapEntityPrefab
---@field Aliases fun(): string
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field Category CS.Barotrauma.MapEntityCategory
---@field GapPrefab CS.Barotrauma.CoreEntityPrefab
---@field HullPrefab CS.Barotrauma.CoreEntityPrefab
---@field Name CS.Barotrauma.LocalizedString
---@field OriginalName string
---@field SpawnPointPrefab CS.Barotrauma.CoreEntityPrefab
---@field Sprite CS.Barotrauma.Sprite
---@field Tags fun(): CS.Barotrauma.Identifier
---@field WayPointPrefab CS.Barotrauma.CoreEntityPrefab
---@field private constructor CS.System.Reflection.ConstructorInfo
---@field Prefabs fun(): CS.Barotrauma.CoreEntityPrefab
---@overload fun(identifier: CS.Barotrauma.Identifier, constructor: CS.System.Reflection.ConstructorInfo, resizeHorizontal?: boolean, resizeVertical?: boolean, linkable?: boolean, allowedLinks: (fun(): CS.Barotrauma.Identifier), aliases: (fun(): string)): CS.Barotrauma.CoreEntityPrefab
CS.Barotrauma.CoreEntityPrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CoreEntityPrefab.CreateInstance(rect) end

function CS.Barotrauma.CoreEntityPrefab.Dispose() end

function CS.Barotrauma.CoreEntityPrefab.InitCorePrefabs() end

---@class CS.Barotrauma.CorePackage: CS.Barotrauma.ContentPackage
---@overload fun(doc: CS.System.Xml.Linq.XDocument, path: string): CS.Barotrauma.CorePackage
CS.Barotrauma.CorePackage = {}

---@class CS.Barotrauma.CoroutineHandle
---@field AbortRequested boolean
---@field Coroutine CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.CoroutineStatus>
---@field Exception CS.System.Exception
---@field Name string
---@overload fun(coroutine: CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.CoroutineStatus>, name?: string): CS.Barotrauma.CoroutineHandle
CS.Barotrauma.CoroutineHandle = {}

---@class CS.Barotrauma.CoroutineStatus
---@field Failure CS.Barotrauma.CoroutineStatus
---@field Running CS.Barotrauma.CoroutineStatus
---@field Success CS.Barotrauma.CoroutineStatus
CS.Barotrauma.CoroutineStatus = {}

---@param deltaTime number
---@return boolean
function CS.Barotrauma.CoroutineStatus.CheckFinished(deltaTime) end

---@param handle CS.Barotrauma.CoroutineHandle
---@return boolean
function CS.Barotrauma.CoroutineStatus.EndsCoroutine(handle) end

---@class CS.Barotrauma.CorpsePrefab: CS.Barotrauma.HumanPrefab
---@field MaxMoney integer
---@field MinMoney integer
---@field SpawnPosition CS.Barotrauma.Level.PositionType
---@field Prefabs fun(): CS.Barotrauma.CorpsePrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.CorpsesFile): CS.Barotrauma.CorpsePrefab
CS.Barotrauma.CorpsePrefab = {}

function CS.Barotrauma.CorpsePrefab.Dispose() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.CorpsePrefab
function CS.Barotrauma.CorpsePrefab.Get(identifier) end

---@param sync? CS.Barotrauma.Rand.RandSync
---@return CS.Barotrauma.CorpsePrefab
function CS.Barotrauma.CorpsePrefab.Random(sync) end

---@class CS.Barotrauma.CorpsesFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.CorpsePrefab>
---@field protected Prefabs fun(): CS.Barotrauma.CorpsePrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.CorpsesFile
CS.Barotrauma.CorpsesFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.CorpsePrefab
function CS.Barotrauma.CorpsesFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CorpsesFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CorpsesFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.CreatureMetrics
---@field Encountered fun(): CS.Barotrauma.Identifier
---@field IsInitialized boolean
---@field Killed fun(): CS.Barotrauma.Identifier
--- Resets every round.
---@field RecentlyEncountered fun(): CS.Barotrauma.Identifier
---@field UnlockAll boolean
---@field Unlocked fun(): CS.Barotrauma.Identifier
---@field private path string
---@field private vanillaCharacters fun(): CS.Barotrauma.CharacterFile
CS.Barotrauma.CreatureMetrics = {}

---@param species CS.Barotrauma.Identifier
function CS.Barotrauma.CreatureMetrics.AddEncounter(species) end

function CS.Barotrauma.CreatureMetrics.Init() end

---@private
function CS.Barotrauma.CreatureMetrics.Load() end

---@param species CS.Barotrauma.Identifier
function CS.Barotrauma.CreatureMetrics.RecordKill(species) end

function CS.Barotrauma.CreatureMetrics.Save() end

---@private
function CS.Barotrauma.CreatureMetrics.SyncSets() end

---@param species CS.Barotrauma.Identifier
function CS.Barotrauma.CreatureMetrics.UnlockInEditor(species) end

--- Responsible for keeping track of the characters in the player crew, saving and loading their orders, managing the crew list UI
---@class CS.Barotrauma.CrewManager
---@field ActiveOrders CS.Barotrauma.CrewManager.ActiveOrder[]
---@field HasBots boolean
---@field IsSinglePlayer boolean
---@field ActiveReadyCheck CS.Barotrauma.ReadyCheck
---@field private characterInfos CS.Barotrauma.CharacterInfo[]
---@field private characters CS.Barotrauma.Character[]
---@field private conversationLineTimer number
---@field private conversationTimer number
---@field private pendingConversationLines CS.System.ValueTuple<CS.Barotrauma.Character, string>[]
---@field private reserveBench CS.Barotrauma.CharacterInfo[]
---@field private welcomeMessageNPC CS.Barotrauma.Character
---@field private ConversationIntervalMax number
---@field private ConversationIntervalMin number
---@field private ConversationIntervalMultiplierMultiplayer number
---@field MaxCrewSize integer
---@overload fun(isSinglePlayer: boolean): CS.Barotrauma.CrewManager
CS.Barotrauma.CrewManager = {}

---@param character CS.Barotrauma.Character
---@param changeItemTeams? boolean
---@param createNetworkEvent? boolean
function CS.Barotrauma.CrewManager.AddCharacter(character, changeItemTeams, createNetworkEvent) end

---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.AddCharacterInfo(characterInfo) end

---@param conversationLines CS.System.ValueTuple<CS.Barotrauma.Character, string>[]
function CS.Barotrauma.CrewManager.AddConversation(conversationLines) end

---@param order CS.Barotrauma.Order
---@param fadeOutTime number | nil
---@return boolean
function CS.Barotrauma.CrewManager.AddOrder(order, fadeOutTime) end

--- Updates an item (ie. its wifi and ID card components) to the given team.
---@param item CS.Barotrauma.Item
---@param teamID CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.CrewManager.ApplyTeamChangeToItem(item, teamID) end

--- Changes the team of all the items in the character's inventory to the character's current team. Thus, callers must change the character's team before calling this.
---@param character CS.Barotrauma.Character
---@param sub CS.Barotrauma.Submarine
---@param allowStealing boolean
function CS.Barotrauma.CrewManager.ChangeItemTeam(character, sub, allowStealing) end

function CS.Barotrauma.CrewManager.ClearCharacterInfos() end

function CS.Barotrauma.CrewManager.ClearCurrentOrders() end

---@private
function CS.Barotrauma.CrewManager.CreateRandomConversation() end

---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.FireCharacter(characterInfo) end

---@param order CS.Barotrauma.Order
---@param controlledCharacter CS.Barotrauma.Character
---@param characters fun(): CS.Barotrauma.Character
---@param includeSelf? boolean
---@return CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.GetCharacterForQuickAssignment(order, controlledCharacter, characters, includeSelf) end

--- NOTE: When called from client code, this method will include players, but NOT when called from server code. CrewManager is used for dealing with things relevant to AI characters, like hiring, firing, renaming, and the reserve bench. In single player/client code, player CharacterInfos are still stored in it but only for displaying crew listings in the GUI correctly. Use GetSessionCrewCharacters to get all the characters regardless if they're player or AI controlled.
---@param includeReserveBench? boolean
---@return fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.GetCharacterInfos(includeReserveBench) end

---@param order CS.Barotrauma.Order
---@param characters fun(): CS.Barotrauma.Character
---@param controlledCharacter CS.Barotrauma.Character
---@param includeSelf boolean
---@param extraCharacters fun(): CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.GetCharactersSortedForOrder(order, characters, controlledCharacter, includeSelf, extraCharacters) end

--- Returns the potential crew spawnpositions for the crew in the loaded outpost
---@param team CS.Barotrauma.CharacterTeamType
---@return fun(): CS.Barotrauma.WayPoint
function CS.Barotrauma.CrewManager.GetOutpostSpawnpoints(team) end

---@return fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.GetReserveBenchInfos() end

function CS.Barotrauma.CrewManager.InitRound() end

---@param character CS.Barotrauma.Character
---@param mainSubWaypoint CS.Barotrauma.WayPoint
---@param spawnWaypoint CS.Barotrauma.WayPoint
---@param randSync? CS.Barotrauma.Rand.RandSync
---@param createNetworkEvent? boolean
function CS.Barotrauma.CrewManager.InitializeCharacter(character, mainSubWaypoint, spawnWaypoint, randSync, createNetworkEvent) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.CrewManager.IsFired(character) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CrewManager.LoadCharacterElements(element) end

--- Restores the crew-wide orders (e.g. ignore orders) after loading a campaign save. There's no corresponding save method, since the ignored status is saved on the entities themselves (OrderedToBeIgnored, OrderedToBeIgnored). Character-specific orders are saved and loaded separately in SaveOrderData.
---@param legacyElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.CrewManager.LoadCrewWideOrders(legacyElement) end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CrewManager.LoadLegacyCrewWideOrders(element) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.CrewManager.ReadToggleReserveBenchMessage(inc, sender) end

--- Remove the character from the crew (and crew menus).
---@param character CS.Barotrauma.Character
---@param removeInfo? boolean
---@param resetCrewListIndex? boolean
---@param changeItemTeams? boolean
---@param createNetworkEvent? boolean
function CS.Barotrauma.CrewManager.RemoveCharacter(character, removeInfo, resetCrewListIndex, changeItemTeams, createNetworkEvent) end

--- Remove info of a selected character. The character will not be visible in any menus or the round summary.
---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.RemoveCharacterInfo(characterInfo) end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@param newName string
function CS.Barotrauma.CrewManager.RenameCharacter(characterInfo, newName) end

--- Recreate the ignore orders for loaded entities, so they're displayed and can be unignored.
---@private
function CS.Barotrauma.CrewManager.RestoreIgnoreOrders() end

--- Saves bots in multiplayer
---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CrewManager.SaveMultiplayer(parentElement) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.CrewManager.ServerWriteActiveOrders(msg) end

--- Used to correctly handle (and document) transitions between the different possible statuses (BotStatus) bots might have relating to the reserve bench, assigning them the correct new status and into the right CrewManager lists. This will only take care of things relevant to the CrewManager (like maximum crew size), and will assume requirements to hiring (money, permissions) have already been handled.
---@param characterInfo CS.Barotrauma.CharacterInfo
---@param client CS.Barotrauma.Networking.Client
---@param pendingHire? boolean
---@param confirmPendingHire? boolean
---@param sendUpdate? boolean
function CS.Barotrauma.CrewManager.ToggleReserveBenchStatus(characterInfo, client, pendingHire, confirmPendingHire, sendUpdate) end

---@param deltaTime number
function CS.Barotrauma.CrewManager.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.CrewManager.UpdateConversations(deltaTime) end

---@class CS.Barotrauma.CrewManager.ActiveOrder
---@field FadeOutTime number | nil
---@field Order CS.Barotrauma.Order
---@overload fun(order: CS.Barotrauma.Order, fadeOutTime: (number | nil)): CS.Barotrauma.CrewManager.ActiveOrder
CS.Barotrauma.CrewManager.ActiveOrder = {}

--- Defines a mission where the success and failure are determined solely by its state. Intended to be used alongside MissionStateAction.
---@class CS.Barotrauma.CustomMission: CS.Barotrauma.Mission
---@field FailureState integer
---@field RequireDestinationReached boolean
---@field SuccessState integer
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.CustomMission
CS.Barotrauma.CustomMission = {}

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.CustomMission.DetermineCompleted(transitionType) end

---@class CS.Barotrauma.DamageModifier
---@field AfflictionIdentifiers string
---@field AfflictionTypes string
---@field ArmorSector CS.Microsoft.Xna.Framework.Vector2
---@field ArmorSectorInRadians CS.Microsoft.Xna.Framework.Vector2
---@field DamageMultiplier number
---@field DeflectProjectiles boolean
---@field Name string
---@field ParsedAfflictionIdentifiers CS.Barotrauma.Identifier[]
---@field ParsedAfflictionTypes CS.Barotrauma.Identifier[]
---@field ProbabilityMultiplier number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field private parsedAfflictionIdentifiers CS.Barotrauma.Identifier[]
---@field private parsedAfflictionTypes CS.Barotrauma.Identifier[]
---@field private rawAfflictionIdentifierString string
---@field private rawAfflictionTypeString string
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string, checkErrors?: boolean): CS.Barotrauma.DamageModifier
CS.Barotrauma.DamageModifier = {}

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.DamageModifier.Deserialize(element) end

--- Returns true if the type or the identifier matches the defined types/identifiers.
---@param affliction CS.Barotrauma.Affliction
---@return boolean
---@overload fun(identifier: string, type: string): boolean
---@overload fun(identifier: CS.Barotrauma.Identifier, type: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.DamageModifier.MatchesAffliction(affliction) end

---@param identifier string
---@return boolean
---@overload fun(identifier: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.DamageModifier.MatchesAfflictionIdentifier(identifier) end

---@param type string
---@return boolean
---@overload fun(type: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.DamageModifier.MatchesAfflictionType(type) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.DamageModifier.Serialize(element) end

---@class CS.Barotrauma.DebugConsole
---@field Commands CS.Barotrauma.DebugConsole.Command[]
--- If set to true, disables any fancy console input/output features, such as autocomplete and text coloring. Useful for servers running under a simulated TTY that doesn't support all the TTY features (e.g. pterodactyl).
---@field EnableSimpleIO boolean
---@field private BanDurationFormatHelp string
---@field CheatsEnabled boolean
---@field private ItemQualityNames string[]
---@field private MaxMessages integer
---@field MessageHandler CS.Barotrauma.NamedEvent<CS.Barotrauma.ColoredText>
---@field Messages CS.Barotrauma.ColoredText[]
---@field QueuedCommands string[]
---@field SavePath string
---@field private activeQuestionCallback fun(answer: string)
---@field private commandMemory string[]
---@field private commands CS.Barotrauma.DebugConsole.Command[]
---@field private currentAutoCompletedCommand string
---@field private currentAutoCompletedIndex integer
---@field private input string
---@field private loggedErrorIdentifiers fun(): string
---@field private memoryIndex integer
---@field private messagesPerFile integer
---@field private previousControlledCharacter CS.System.WeakReference<CS.Barotrauma.Character>
---@field private queuedMessages fun(): CS.Barotrauma.ColoredText
---@field private rateLimiter CS.Barotrauma.RateLimiter
---@field private unsavedMessages CS.Barotrauma.ColoredText[]
CS.Barotrauma.DebugConsole = {}

---@package
---@param message string
---@param callingAssembly CS.System.Reflection.Assembly
---@return string
function CS.Barotrauma.DebugConsole.AddAssemblyInfoToMessage(message, callingAssembly) end

---@package
---@param message string
---@param contentPackage CS.Barotrauma.ContentPackage
---@return string
function CS.Barotrauma.DebugConsole.AddContentPackageInfoToMessage(message, contentPackage) end

--- Throws the error in debug builds. In non-debug builds, logs it instead. Use for handling non-critical errors that shouldn't go unnoticed in debug builds (like warnings might), but which don't break the game and thus doesn't have to open the console.
---@param error string
---@param contentPackage CS.Barotrauma.ContentPackage
function CS.Barotrauma.DebugConsole.AddSafeError(error, contentPackage) end

---@param warning string
---@param contentPackage CS.Barotrauma.ContentPackage
---@param pluginAssembly CS.System.Reflection.Assembly
function CS.Barotrauma.DebugConsole.AddWarning(warning, contentPackage, pluginAssembly) end

---@private
---@param names string
---@param onClientRequestExecute fun(arg1: CS.Barotrauma.Networking.Client, arg2: CS.Microsoft.Xna.Framework.Vector2, arg3: string[])
function CS.Barotrauma.DebugConsole.AssignOnClientRequestExecute(names, onClientRequestExecute) end

---@private
---@param names string
---@param onExecute fun(obj: string[])
function CS.Barotrauma.DebugConsole.AssignOnExecute(names, onExecute) end

---@param command string
---@param increment? integer
---@return string
function CS.Barotrauma.DebugConsole.AutoComplete(command, increment) end

function CS.Barotrauma.DebugConsole.Clear() end

---@package
---@param contentPackage CS.Barotrauma.ContentPackage
---@return string
function CS.Barotrauma.DebugConsole.ContentPackageLogName(contentPackage) end

function CS.Barotrauma.DebugConsole.DeactivateCheats() end

---@param client CS.Barotrauma.Networking.Client
---@param cursorWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param command string
function CS.Barotrauma.DebugConsole.ExecuteClientCommand(client, cursorWorldPos, command) end

--- Executes the specific command or commands
---@param inputtedCommands string
function CS.Barotrauma.DebugConsole.ExecuteCommand(inputtedCommands) end

---@private
---@param arg string
---@return CS.Barotrauma.Networking.Client
function CS.Barotrauma.DebugConsole.FindClient(arg) end

---@param commandName string
---@return CS.Barotrauma.DebugConsole.Command
function CS.Barotrauma.DebugConsole.FindCommand(commandName) end

---@private
---@param args string[]
---@param ignoreRemotePlayers? boolean
---@param allowedRemotePlayer CS.Barotrauma.Networking.Client
---@param botsOnly? boolean
---@return CS.Barotrauma.Character
function CS.Barotrauma.DebugConsole.FindMatchingCharacter(args, ignoreRemotePlayers, allowedRemotePlayer, botsOnly) end

---@private
---@param args string[]
---@return fun(): CS.Barotrauma.Character
---@overload fun(speciesName: string): fun(): CS.Barotrauma.Character
function CS.Barotrauma.DebugConsole.FindMatchingSpecies(args) end

---@private
---@param clientName string
---@param args string[]
---@param onReady fun(arg1: string, arg2: (CS.System.TimeSpan | nil))
function CS.Barotrauma.DebugConsole.GetBanReasonAndDuration(clientName, args, onReady) end

---@private
---@param includeMeArgument? boolean
---@param includeCrewArgument? boolean
---@return string[]
function CS.Barotrauma.DebugConsole.GetCharacterNames(includeMeArgument, includeCrewArgument) end

---@private
---@param path string
---@return CS.Barotrauma.ContentFile
function CS.Barotrauma.DebugConsole.GetContentFile(path) end

---@private
---@return fun(): string
function CS.Barotrauma.DebugConsole.GetItemNameOrIdParams() end

---@private
---@return fun(): string
function CS.Barotrauma.DebugConsole.GetSpawnPosParams() end

---@private
---@return string[]
function CS.Barotrauma.DebugConsole.GetSpawnedSpeciesNames() end

---@private
---@param args string[]
---@param action fun(obj: CS.Barotrauma.Character)
---@param targetClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.DebugConsole.HandleCommandForCrewOrSingleCharacter(args, action, targetClient) end

---@private
---@param healedCharacter CS.Barotrauma.Character
---@param healAll boolean
---@param targetClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.DebugConsole.HealCharacter(healedCharacter, healAll, targetClient) end

---@private
function CS.Barotrauma.DebugConsole.InitProjectSpecific() end

---@private
---@return string[]
function CS.Barotrauma.DebugConsole.ListAvailableLocations() end

---@private
---@return string[]
function CS.Barotrauma.DebugConsole.ListAvailableSubmarines() end

---@private
---@param includeMeArgument? boolean
---@param includeCrewArgument? boolean
---@return string[]
function CS.Barotrauma.DebugConsole.ListCharacterNames(includeMeArgument, includeCrewArgument) end

---@private
---@return string[]
function CS.Barotrauma.DebugConsole.ListContentFilePaths() end

---@param message CS.Barotrauma.LocalizedString
---@overload fun(message: string)
function CS.Barotrauma.DebugConsole.Log(message) end

---@param msg string
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param contentPackage CS.Barotrauma.ContentPackage
function CS.Barotrauma.DebugConsole.LogError(msg, color, contentPackage) end

---@param command string
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.DebugConsole.NewCommand(command, color) end

---@param msg CS.Barotrauma.LocalizedString
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param debugOnly? boolean
---@overload fun(msg: string, color: (CS.Microsoft.Xna.Framework.Color | nil), debugOnly?: boolean)
---@overload fun(msg: string, color: CS.Microsoft.Xna.Framework.Color, isCommand: boolean, isError: boolean)
function CS.Barotrauma.DebugConsole.NewMessage(msg, color, debugOnly) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.DebugConsole.ReadDebugValues(msg) end

function CS.Barotrauma.DebugConsole.ResetAutoComplete() end

---@private
---@param input string
function CS.Barotrauma.DebugConsole.RewriteInputToCommandLine(input) end

function CS.Barotrauma.DebugConsole.SaveLogs() end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.DebugConsole.ServerRead(inc, sender) end

---@private
---@param command CS.Barotrauma.DebugConsole.Command
function CS.Barotrauma.DebugConsole.ShowHelpMessage(command) end

---@param question string
---@param onAnswered fun(answer: string)
---@param args string[]
---@param argCount? integer
function CS.Barotrauma.DebugConsole.ShowQuestionPrompt(question, onAnswered, args, argCount) end

---@private
---@param characterList fun(): CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.DebugConsole.SortSpawnedSpecies(characterList) end

---@private
---@param args string[]
---@param cursorWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param usePreConfiguredNPC? boolean
function CS.Barotrauma.DebugConsole.SpawnCharacter(args, cursorWorldPos, usePreConfiguredNPC) end

---@private
---@param args string[]
---@param cursorPos CS.Microsoft.Xna.Framework.Vector2
---@param controlledCharacter CS.Barotrauma.Character
---@return nil
---@return string
function CS.Barotrauma.DebugConsole.SpawnItem(args, cursorPos, controlledCharacter) end

---@private
---@param cursorWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param controlledCharacter CS.Barotrauma.Character
---@param args string[]
function CS.Barotrauma.DebugConsole.TeleportCharacter(cursorWorldPos, controlledCharacter, args) end

---@private
---@param targetCharacter CS.Barotrauma.Character
---@param locationNameArgument string
---@param defaultWorldPosition CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.DebugConsole.TeleportSpecificCharacter(targetCharacter, locationNameArgument, defaultWorldPosition) end

---@param fixedSeed string
---@param amount integer | nil
---@param onMapGenerated fun(arg1: string, arg2: CS.Barotrauma.Map, arg3: CS.Barotrauma.CampaignMode)
---@param onBatchFinished fun()
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.DebugConsole.TestMaps(fixedSeed, amount, onMapGenerated, onBatchFinished) end

---@param error string
---@param e CS.System.Exception
---@param contentPackage CS.Barotrauma.ContentPackage
---@param pluginAssembly CS.System.Reflection.Assembly
---@param createMessageBox? boolean
---@param appendStackTrace? boolean
function CS.Barotrauma.DebugConsole.ThrowError(error, e, contentPackage, pluginAssembly, createMessageBox, appendStackTrace) end

---@param gaIdentifier string
---@param errorMsg string
function CS.Barotrauma.DebugConsole.ThrowErrorAndLogToGA(gaIdentifier, errorMsg) end

---@param error CS.Barotrauma.LocalizedString
---@param e CS.System.Exception
---@param contentPackage CS.Barotrauma.ContentPackage
---@param pluginAssembly CS.System.Reflection.Assembly
---@param createMessageBox? boolean
---@param appendStackTrace? boolean
function CS.Barotrauma.DebugConsole.ThrowErrorLocalized(error, e, contentPackage, pluginAssembly, createMessageBox, appendStackTrace) end

--- Log the error message, but only if an error with the same identifier hasn't been thrown yet during this session.
---@param identifier string
---@param errorMsg string
---@param e CS.System.Exception
function CS.Barotrauma.DebugConsole.ThrowErrorOnce(identifier, errorMsg, e) end

---@private
---@param restrictions CS.Barotrauma.EnemyTargetingRestrictions
function CS.Barotrauma.DebugConsole.ToggleEnemyAITargetingRestrictions(restrictions) end

---@private
---@param locationName string
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.DebugConsole.TryFindTeleportPosition(locationName) end

---@private
---@param s string
---@return boolean
---@return CS.System.TimeSpan | nil
function CS.Barotrauma.DebugConsole.TryParseBanDuration(s) end

---@private
---@param s string
---@return boolean
---@return CS.System.TimeSpan
function CS.Barotrauma.DebugConsole.TryParseTimeSpan(s) end

---@private
---@param args string[]
function CS.Barotrauma.DebugConsole.TrySpawnItem(args) end

function CS.Barotrauma.DebugConsole.Update() end

---@param maxTime integer
function CS.Barotrauma.DebugConsole.UpdateCommandLine(maxTime) end

---@private
---@param txt string
function CS.Barotrauma.DebugConsole.WriteAndResetLine(txt) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.DebugConsole.WriteDebugValues(msg) end

---@private
---@generic TFile
---@param generic0 userdata
---@return TFile[]
function CS.Barotrauma.DebugConsole.GetContentFiles(generic0) end

---@private
---@generic TFile
---@param generic0 userdata
---@param submarineName string
---@return TFile
function CS.Barotrauma.DebugConsole.GetSubmarineFile(generic0, submarineName) end

---@private
---@generic TFile
---@param generic0 userdata
---@return TFile[]
function CS.Barotrauma.DebugConsole.GetSubmarineFiles(generic0) end

---@private
---@generic TFile
---@param generic0 userdata
---@return string[]
function CS.Barotrauma.DebugConsole.ListSubmarineFileNames(generic0) end

---@class CS.Barotrauma.DebugConsole.Command
---@field GetValidArgs fun(): string[][]
---@field Help string
---@field IsCheat boolean
---@field Names CS.Barotrauma.Identifier[]
---@field OnClientRequestExecute fun(arg1: CS.Barotrauma.Networking.Client, arg2: CS.Microsoft.Xna.Framework.Vector2, arg3: string[])
---@field OnExecute fun(obj: string[])
---@overload fun(name: string, help: string, onExecute: (fun(obj: string[])), getValidArgs: (fun(): string[][]), isCheat?: boolean): CS.Barotrauma.DebugConsole.Command
CS.Barotrauma.DebugConsole.Command = {}

function CS.Barotrauma.DebugConsole.Command.Dispose() end

---@param args string[]
function CS.Barotrauma.DebugConsole.Command.Execute(args) end

---@return integer
function CS.Barotrauma.DebugConsole.Command.GetHashCode() end

---@param searchPattern string
---@return boolean
function CS.Barotrauma.DebugConsole.Command.Matches(searchPattern) end

---@param client CS.Barotrauma.Networking.Client
---@param cursorWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param args string[]
function CS.Barotrauma.DebugConsole.Command.ServerExecuteOnClientRequest(client, cursorWorldPos, args) end

---@class CS.Barotrauma.Decal
---@field BaseAlpha number
---@field CenterPosition CS.Microsoft.Xna.Framework.Vector2
---@field Color CS.Microsoft.Xna.Framework.Color
---@field FadeInTime number
---@field FadeOutTime number
---@field FadeTimer number
---@field LifeTime number
---@field NonClampedPosition CS.Microsoft.Xna.Framework.Vector2
---@field SpriteIndex integer
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field Prefab CS.Barotrauma.DecalPrefab
---@field Scale number
---@field Sprite CS.Barotrauma.Sprite
---@field private affectedSections fun(): CS.Barotrauma.BackgroundSection
---@field private baseAlpha number
---@field private cleaned boolean
---@field private clippedSourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field private fadeTimer number
---@field private hull CS.Barotrauma.Hull
---@field private position CS.Microsoft.Xna.Framework.Vector2
---@overload fun(prefab: CS.Barotrauma.DecalPrefab, scale: number, worldPosition: CS.Microsoft.Xna.Framework.Vector2, hull: CS.Barotrauma.Hull, multiplyByPrefabScale: boolean, spriteIndex: (integer | nil)): CS.Barotrauma.Decal
CS.Barotrauma.Decal = {}

---@param section CS.Barotrauma.BackgroundSection
---@return boolean
function CS.Barotrauma.Decal.AffectsSection(section) end

---@param val number
function CS.Barotrauma.Decal.Clean(val) end

---@param val number
function CS.Barotrauma.Decal.ForceRefreshFadeTimer(val) end

---@private
---@return number
function CS.Barotrauma.Decal.GetAlpha() end

function CS.Barotrauma.Decal.StopFadeIn() end

---@param deltaTime number
function CS.Barotrauma.Decal.Update(deltaTime) end

---@class CS.Barotrauma.DecalManager
---@field GrimeSpriteCount integer
---@field GrimeSprites fun(): CS.Barotrauma.GrimeSprite
---@field Prefabs fun(): CS.Barotrauma.DecalPrefab
CS.Barotrauma.DecalManager = {}

---@param decalIdentifier CS.Barotrauma.Identifier
---@param scale number
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param hull CS.Barotrauma.Hull
---@param multiplyByPrefabScale boolean
---@param spriteIndex integer | nil
---@return CS.Barotrauma.Decal
function CS.Barotrauma.DecalManager.CreateDecal(decalIdentifier, scale, worldPosition, hull, multiplyByPrefabScale, spriteIndex) end

---@param configFile CS.Barotrauma.DecalsFile
function CS.Barotrauma.DecalManager.LoadFromFile(configFile) end

---@param configFile CS.Barotrauma.DecalsFile
function CS.Barotrauma.DecalManager.RemoveByFile(configFile) end

function CS.Barotrauma.DecalManager.SortAll() end

---@class CS.Barotrauma.DecalPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field Name string
---@field Color CS.Microsoft.Xna.Framework.Color
---@field FadeInTime number
---@field FadeOutTime number
---@field LifeTime number
---@field MaxScale number
---@field MinScale number
---@field Sprites CS.Barotrauma.Sprite[]
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.DecalsFile): CS.Barotrauma.DecalPrefab
CS.Barotrauma.DecalPrefab = {}

function CS.Barotrauma.DecalPrefab.Dispose() end

---@class CS.Barotrauma.DecalsFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.DecalsFile
CS.Barotrauma.DecalsFile = {}

function CS.Barotrauma.DecalsFile.LoadFile() end

function CS.Barotrauma.DecalsFile.Sort() end

function CS.Barotrauma.DecalsFile.UnloadFile() end

---@class CS.Barotrauma.DeconstructItem
---@field ActivateButtonText string
---@field Amount integer
---@field Commonness number
---@field CopyCondition boolean
---@field InfoText string
---@field InfoTextOnOtherItemMissing string
---@field ItemIdentifier CS.Barotrauma.Identifier
---@field MaxCondition number
---@field MinCondition number
---@field OutConditionMax number
---@field OutConditionMin number
---@field RequiredDeconstructor CS.Barotrauma.Identifier[]
---@field RequiredOtherItem CS.Barotrauma.Identifier[]
---@overload fun(element: CS.System.Xml.Linq.XElement, parentDebugName: CS.Barotrauma.Identifier): CS.Barotrauma.DeconstructItem
CS.Barotrauma.DeconstructItem = {}

---@param deconstructor CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.DeconstructItem.IsValidDeconstructor(deconstructor) end

---@class CS.Barotrauma.DeformableSprite
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Sprite CS.Barotrauma.Sprite
---@overload fun(element: CS.Barotrauma.ContentXElement, subdivisionsX: (integer | nil), subdivisionsY: (integer | nil), filePath?: string, lazyLoad?: boolean, invert?: boolean, sourceRectScale?: number): CS.Barotrauma.DeformableSprite
CS.Barotrauma.DeformableSprite = {}

---@class CS.Barotrauma.DelayedEffect: CS.Barotrauma.StatusEffect
---@field private delay number
---@field private delayType CS.Barotrauma.DelayedEffect.DelayTypes
---@field DelayList CS.Barotrauma.DelayedListElement[]
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.DelayedEffect
CS.Barotrauma.DelayedEffect = {}

---@param type CS.Barotrauma.ActionType
---@param deltaTime number
---@param entity CS.Barotrauma.Entity
---@param target CS.Barotrauma.ISerializableEntity
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(type: CS.Barotrauma.ActionType, deltaTime: number, entity: CS.Barotrauma.Entity, targets: (fun(): CS.Barotrauma.ISerializableEntity), worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil))
function CS.Barotrauma.DelayedEffect.Apply(type, deltaTime, entity, target, worldPosition) end

---@param deltaTime number
function CS.Barotrauma.DelayedEffect.Update(deltaTime) end

---@enum CS.Barotrauma.DelayedEffect.DelayTypes
CS.Barotrauma.DelayedEffect.DelayTypes = {
    Timer = 0,
    ReachCursor = 1,
}

---@class CS.Barotrauma.DelayedListElement
---@field Delay number
---@field Entity CS.Barotrauma.Entity
--- Should the delayed effect attempt to determine the position of the effect based on the targets, or just use the position that was passed to the constructor.
---@field GetPositionBasedOnTargets boolean
---@field Parent CS.Barotrauma.DelayedEffect
---@field StartPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@field Targets CS.Barotrauma.ISerializableEntity[]
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(parentEffect: CS.Barotrauma.DelayedEffect, parentEntity: CS.Barotrauma.Entity, targets: (fun(): CS.Barotrauma.ISerializableEntity), delay: number, worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil), startPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil)): CS.Barotrauma.DelayedListElement
CS.Barotrauma.DelayedListElement = {}

---@class CS.Barotrauma.DestructibleLevelWall: CS.Barotrauma.LevelWall
---@field Damage number
---@field Destroyed boolean
---@field FadeOutDuration number
---@field FadeOutTimer number
---@field Health number
---@field MaxHealth number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field NetworkUpdatePending boolean
---@overload fun(vertices: CS.Microsoft.Xna.Framework.Vector2[], color: CS.Microsoft.Xna.Framework.Color, level: CS.Barotrauma.Level, health: (number | nil), giftWrap?: boolean): CS.Barotrauma.DestructibleLevelWall
CS.Barotrauma.DestructibleLevelWall = {}

---@param damage number
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@overload fun(attacker: CS.Barotrauma.Character, worldPosition: CS.Microsoft.Xna.Framework.Vector2, attack: CS.Barotrauma.Attack, impulseDirection: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, playSound?: boolean): CS.Barotrauma.AttackResult
function CS.Barotrauma.DestructibleLevelWall.AddDamage(damage, worldPosition) end

---@private
function CS.Barotrauma.DestructibleLevelWall.CreateFragments() end

function CS.Barotrauma.DestructibleLevelWall.Destroy() end

---@param deltaTime number
function CS.Barotrauma.DestructibleLevelWall.Update(deltaTime) end

---@enum CS.Barotrauma.Direction
CS.Barotrauma.Direction = {
    None = 0,
    Left = 1,
    Right = 2,
}

---@class CS.Barotrauma.DisembarkPerkFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.DisembarkPerkPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.DisembarkPerkPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.DisembarkPerkFile
CS.Barotrauma.DisembarkPerkFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.DisembarkPerkPrefab
function CS.Barotrauma.DisembarkPerkFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.DisembarkPerkFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.DisembarkPerkFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.DisembarkPerkPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field Cost integer
---@field Description CS.Barotrauma.LocalizedString
--- When this perk is selected, the perks in this set cannot be selected at the same time.
---@field MutuallyExclusivePerks fun(): CS.Barotrauma.Identifier
---@field Name CS.Barotrauma.LocalizedString
---@field PerkBehaviors CS.Barotrauma.PerkBehaviors.PerkBase[]
--- When set to an identifier of another perk, this perk cannot be selected unless the prerequisite perk is selected.
---@field Prerequisite CS.Barotrauma.Identifier
---@field SortCategory CS.Barotrauma.Identifier
--- After the perks have been sorted by category and cost, they are sorted using this key. Use if you want the perks to be arranged in specific order when their cost are the same.
---@field SortKey integer
---@field Prefabs fun(): CS.Barotrauma.DisembarkPerkPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, prefabFile: CS.Barotrauma.DisembarkPerkFile): CS.Barotrauma.DisembarkPerkPrefab
CS.Barotrauma.DisembarkPerkPrefab = {}

function CS.Barotrauma.DisembarkPerkPrefab.Dispose() end

---@class CS.Barotrauma.DoSProtection
---@field private clients table<CS.Barotrauma.Networking.Client, CS.Barotrauma.DoSProtection.OffenseData>
---@field private stopwatchResetTimer number
---@field private strikesResetTimer number
---@field private MinPacketLimitMultipler integer
---@field private StopwatchResetInterval integer
---@field private StrikeThreshold integer
---@field private StrikesResetInterval integer
---@overload fun(): CS.Barotrauma.DoSProtection
CS.Barotrauma.DoSProtection = {}

--- Adds processing time that couldn't be measured with the timer, because it happened before the packet was passed to the server (e.g. decompressing the packet). Should be called after Client), so the time is taken into account when the timed region ends.
---@param client CS.Barotrauma.Networking.Client
---@param time CS.System.TimeSpan
function CS.Barotrauma.DoSProtection.AddProcessingTime(client, time) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.DoSProtection.EndFor(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.DoSProtection.OffenseData
function CS.Barotrauma.DoSProtection.GetData(client) end

---@private
---@param settings CS.Barotrauma.Networking.ServerSettings
---@return integer
function CS.Barotrauma.DoSProtection.GetMaxPacketLimit(settings) end

--- Temporary pauses the timer for the client. Used when we know a packet is going to slow down the server but we don't want to count it as a strike. For example when a client is starting a round.
--- return type 'DoSAction' is a ref struct and cannot be returned to Lua
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.DoSProtection.Pause(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.DoSProtection.PauseFor(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.DoSProtection.ResumeFor(client) end

--- Called when the server receives a packet to start logging how much time it takes to process.
--- return type 'DoSAction' is a ref struct and cannot be returned to Lua
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.DoSProtection.Start(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.DoSProtection.StartFor(client) end

---@param deltaTime number
function CS.Barotrauma.DoSProtection.Update(deltaTime) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param data CS.Barotrauma.DoSProtection.OffenseData
function CS.Barotrauma.DoSProtection.UpdateOffense(client, data) end

---@deprecated
---@class CS.Barotrauma.DoSProtection.DoSAction
---@field private ["end"] fun(obj: CS.Barotrauma.Networking.Client)
---@field private sender CS.Barotrauma.Networking.Client
---@overload fun(sender: CS.Barotrauma.Networking.Client, start: (fun(obj: CS.Barotrauma.Networking.Client)), end: (fun(obj: CS.Barotrauma.Networking.Client))): userdata
CS.Barotrauma.DoSProtection.DoSAction = {}

function CS.Barotrauma.DoSProtection.DoSAction.Dispose() end

---@class CS.Barotrauma.DoSProtection.OffenseData
---@field Elapsed CS.System.TimeSpan
---@field ExtraProcessingTime CS.System.TimeSpan
---@field PacketCount integer
---@field Stopwatch CS.System.Diagnostics.Stopwatch
---@field Strikes integer
---@overload fun(): CS.Barotrauma.DoSProtection.OffenseData
CS.Barotrauma.DoSProtection.OffenseData = {}

function CS.Barotrauma.DoSProtection.OffenseData.ResetStrikes() end

function CS.Barotrauma.DoSProtection.OffenseData.ResetTimer() end

---@class CS.Barotrauma.DummyFireSource: CS.Barotrauma.FireSource
---@field DamageRange number
---@field protected SpreadToOtherHullsProbability number
---@field CausedByPsychosis boolean
---@field private maxSize CS.Microsoft.Xna.Framework.Vector2
---@overload fun(maxSize: CS.Microsoft.Xna.Framework.Vector2, worldPosition: CS.Microsoft.Xna.Framework.Vector2, spawningHull: CS.Barotrauma.Hull, isNetworkMessage?: boolean): CS.Barotrauma.DummyFireSource
CS.Barotrauma.DummyFireSource = {}

---@protected
---@param growModifier number
---@param deltaTime number
function CS.Barotrauma.DummyFireSource.AdjustXPos(growModifier, deltaTime) end

---@protected
function CS.Barotrauma.DummyFireSource.LimitSize() end

---@protected
---@param deltaTime number
function CS.Barotrauma.DummyFireSource.ReduceOxygen(deltaTime) end

---@class CS.Barotrauma.DurationListElement
---@field Duration number
---@field User CS.Barotrauma.Character
---@field Entity CS.Barotrauma.Entity
---@field Parent CS.Barotrauma.StatusEffect
---@field Targets CS.Barotrauma.ISerializableEntity[]
---@field Timer number
---@overload fun(parentEffect: CS.Barotrauma.StatusEffect, parentEntity: CS.Barotrauma.Entity, targets: (fun(): CS.Barotrauma.ISerializableEntity), duration: number, user: CS.Barotrauma.Character): CS.Barotrauma.DurationListElement
CS.Barotrauma.DurationListElement = {}

---@param duration number
---@param newUser CS.Barotrauma.Character
function CS.Barotrauma.DurationListElement.Reset(duration, newUser) end

--- Dynamically loaded files do not have a type defined in the vanilla game, It could be an erroneous or misspelled type name, or a type defined by a plugin. Since ContentFiles are loaded before the content package is loaded, even if the content package is disabled, we need this type for plugin-defined content types since the plugin code is not loaded until the content package is loaded.
---@class CS.Barotrauma.DynamicallyLoadedFile: CS.Barotrauma.ContentFile
--- We cannot be sure if the content is synced in multiplayer since the underlying content file is not known at the point when this is checked. So the best we can do is assume it based on if the plugin info is synced in multiplayer or not.
---@field NotSyncedInMultiplayer boolean
---@field ContentName string
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.DynamicallyLoadedFile
---@overload fun(contentName: string, contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.DynamicallyLoadedFile
CS.Barotrauma.DynamicallyLoadedFile = {}

---@private
function CS.Barotrauma.DynamicallyLoadedFile.Fail() end

function CS.Barotrauma.DynamicallyLoadedFile.LoadFile() end

function CS.Barotrauma.DynamicallyLoadedFile.Sort() end

---@private
---@return boolean
---@return CS.Barotrauma.ContentFile
function CS.Barotrauma.DynamicallyLoadedFile.TryFindFile() end

function CS.Barotrauma.DynamicallyLoadedFile.UnloadFile() end

---@class CS.Barotrauma.EditableParams
---@field private Doc CS.System.Xml.Linq.XDocument
---@field FileName string
---@field FileNameWithoutExtension string
---@field Folder string
---@field IsLoaded boolean
---@field MainElement CS.Barotrauma.ContentXElement
---@field Name string
---@field OriginalElement CS.Barotrauma.ContentXElement
---@field Path CS.Barotrauma.ContentPath
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field protected doc CS.System.Xml.Linq.XDocument
---@field protected rootElement CS.Barotrauma.ContentXElement
CS.Barotrauma.EditableParams = {}

---@protected
---@param name string
---@param ... any
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.EditableParams.CreateElement(name, ...) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.EditableParams.Deserialize(element) end

---@protected
---@return string
function CS.Barotrauma.EditableParams.GetName() end

---@protected
---@param file CS.Barotrauma.ContentPath
---@return boolean
function CS.Barotrauma.EditableParams.Load(file) end

---@param forceReload? boolean
---@return boolean
function CS.Barotrauma.EditableParams.Reset(forceReload) end

---@param fileNameWithoutExtension string
---@param settings CS.System.Xml.XmlWriterSettings
---@return boolean
function CS.Barotrauma.EditableParams.Save(fileNameWithoutExtension, settings) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.EditableParams.Serialize(element) end

---@protected
---@param fullPath CS.Barotrauma.ContentPath
function CS.Barotrauma.EditableParams.UpdatePath(fullPath) end

---@class CS.Barotrauma.Either<T, U>
CS.Barotrauma.Either = {}

---@generic V
---@param generic0 userdata
---@param t fun(arg: T): V
---@param u fun(arg: U): V
---@return V
function CS.Barotrauma.Either.Match(generic0, t, u) end

---@generic V
---@param generic0 userdata
---@return boolean
---@return V
function CS.Barotrauma.Either.TryCast(generic0) end

---@class CS.Barotrauma.EliminateTargetsMission: CS.Barotrauma.Mission
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field private TargetSub CS.Barotrauma.Submarine
---@field PrioritizeThalamus boolean
---@field TargetSubType CS.Barotrauma.SubmarineType
---@field private allTargets fun(): CS.Barotrauma.Entity
---@field private existingTargets fun(): CS.Barotrauma.Entity
---@field private minEnemyCount integer
---@field private spawnedTargets fun(): CS.Barotrauma.Character
---@field private targetEnemyIdentifiers CS.Barotrauma.Identifier[]
---@field private targetItemIdentifiers CS.Barotrauma.Identifier[]
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.EliminateTargetsMission
CS.Barotrauma.EliminateTargetsMission = {}

---@private
---@return boolean
function CS.Barotrauma.EliminateTargetsMission.AllTargetsEliminated() end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.EliminateTargetsMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.EliminateTargetsMission.EndMissionSpecific(completed) end

---@private
---@param enemy CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EliminateTargetsMission.IsEnemyDefeated(enemy) end

---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.EliminateTargetsMission.IsItemDestroyed(item) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.EliminateTargetsMission.ServerWriteInitial(msg, c) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.EliminateTargetsMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.EliminateTargetsMission.UpdateMissionSpecific(deltaTime) end

---@enum CS.Barotrauma.EncounterType
CS.Barotrauma.EncounterType = {
    Patrol = 0,
    Transport = 1,
    Cave = 2,
    Wreck = 3,
}

---@class CS.Barotrauma.EndMission: CS.Barotrauma.Mission
---@field private Phase CS.Barotrauma.EndMission.MissionPhase
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field State integer
---@field private boss CS.Barotrauma.Character
---@field private bossPrefab CS.Barotrauma.CharacterPrefab
---@field private bossSpawnPoint CS.Barotrauma.WayPoint
---@field protected bossWakeUpDelay number
---@field protected cameraWaitDuration number
---@field private destructibleItemTag CS.Barotrauma.Identifier
---@field private destructibleItems CS.Barotrauma.Item[]
---@field private endCinematicSound string
---@field private endCinematicTimer number
---@field private minionCount integer
---@field private minionPrefab CS.Barotrauma.CharacterPrefab
---@field private minionScatter number
---@field private minions CS.Barotrauma.Character[]
---@field private projectilePrefab CS.Barotrauma.ItemPrefab
---@field private projectileTimer number
---@field private spawnPointTag CS.Barotrauma.Identifier
---@field private startCinematicDistance number
---@field protected wakeUpCinematicDelay number
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.EndMission
CS.Barotrauma.EndMission = {}

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.EndMission.DetermineCompleted(transitionType) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.EndMission.ServerWriteInitial(msg, c) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.EndMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.EndMission.UpdateMissionSpecific(deltaTime) end

---@enum CS.Barotrauma.EndMission.MissionPhase
CS.Barotrauma.EndMission.MissionPhase = {
    Initial = 0,
    NoItemsDestroyed = 1,
    SomeItemsDestroyed = 2,
    AllItemsDestroyed = 3,
    BossKilled = 4,
}

---@class CS.Barotrauma.EnemyAIController: CS.Barotrauma.AIController
--- Shorthand for AI with null checking.
---@field AIParams CS.Barotrauma.CharacterParams.AIParams
---@field ActiveAttack CS.Barotrauma.Attack
---@field AttackHumans boolean
---@field AttackLimb CS.Barotrauma.Limb
---@field AttackRooms boolean
---@field CanAttackDoors boolean
---@field CanEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field CanFlip boolean
---@field CombatStrength number
---@field CurrentTargetMemory CS.Barotrauma.AITargetMemory
---@field CurrentTargetingParams CS.Barotrauma.CharacterParams.TargetParams
---@field private FishAnimController CS.Barotrauma.FishAnimController
---@field private FleeHealthThreshold number
---@field private Hearing number
---@field private IsAggressiveBoarder boolean
---@field private IsAttackRunning boolean
---@field private IsBeingChased boolean
---@field private IsCoolDownRunning boolean
---@field IsInAggressiveState boolean
---@field private IsLatchedOnSub boolean
---@field LatchOntoAI CS.Barotrauma.LatchOntoAI
---@field private PathSteering CS.Barotrauma.IndoorsSteeringManager
---@field PetBehavior CS.Barotrauma.PetBehavior
---@field PreviousState CS.Barotrauma.AIState
---@field PriorityFearIncrement number
---@field Reverse boolean
---@field private Sight number
---@field State CS.Barotrauma.AIState
---@field SwarmBehavior CS.Barotrauma.SwarmBehavior
---@field private CirclePhase CS.Barotrauma.CirclePhase
--- Enable the character to attack the outposts and the characters inside them. Disabled by default in normal levels, enabled in outpost levels.
---@field TargetOutposts boolean
---@field private _activeAttack CS.Barotrauma.Attack
---@field private _aiParams CS.Barotrauma.CharacterParams.AIParams
---@field private _attackLimb CS.Barotrauma.Limb
---@field private _previousAttackLimb CS.Barotrauma.Limb
---@field private _state CS.Barotrauma.AIState
---@field private _targetingTags CS.Barotrauma.Identifier[]
---@field private activeTriggers table<CS.Barotrauma.StatusEffect.AITrigger, CS.Barotrauma.CharacterParams.TargetParams>
---@field private aggressionIntensity number
---@field private aimTimer number
---@field private attackLimbSelectionInterval number
---@field private attackLimbSelectionTimer number
---@field private attackLimbs CS.Barotrauma.Limb[]
---@field private attackSimPos CS.Microsoft.Xna.Framework.Vector2
---@field private attackVector CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private attackWorldPos CS.Microsoft.Xna.Framework.Vector2
---@field private avoidTimer number
---@field private blockCheckInterval number
---@field private blockCheckTimer number
---@field private breakCircling boolean
---@field private canAttackCharacters boolean
---@field private canAttackDoors boolean
---@field private canAttackItems boolean
---@field private canAttackWalls boolean
---@field private canSeeTarget boolean
---@field private circleDir number
---@field private circleFallbackDistance number
---@field private circleOffset CS.Microsoft.Xna.Framework.Vector2
---@field private circleRotation number
---@field private circleRotationSpeed number
---@field private currentAttackIntensity number
---@field private currentTargetMemory CS.Barotrauma.AITargetMemory
---@field private currentTargetingParams CS.Barotrauma.CharacterParams.TargetParams
---@field private disableTailCoroutine CS.Barotrauma.CoroutineHandle
---@field private droppingTimer number
---@field private hullWeights number[]
--- How long will the character keep standing still in the idle state?
---@field private idleStandStillTimer number
--- How long will the character wander around before they start standing still in the idle state?
---@field private idleWanderTimer number
---@field private ignoredTargets fun(): CS.Barotrauma.AITarget
---@field private inactiveTriggers fun(): CS.Barotrauma.StatusEffect.AITrigger
---@field private insideSteering CS.Barotrauma.SteeringManager
---@field private inverseDir boolean
---@field private isBlocked boolean
---@field private isStateChanged boolean
---@field private lastAttackLimb CS.Barotrauma.Limb
---@field private lastAttackUpdateTime number
---@field private lastDamageTarget CS.Barotrauma.IDamageable
---@field private lastDroppingTime number
---@field private lastSetAttackTargetEventTime number
---@field private lastTargetLimb CS.Barotrauma.Limb
---@field private lastVisibilityCheckTime number
---@field private maxSteeringBuffer number
---@field private memoryFadeTime number
---@field private minSteeringBuffer number
--- Parameters originally defined in the AI params and modified temporarily.
---@field private modifiedParams table<CS.Barotrauma.Identifier, fun(): CS.Barotrauma.CharacterParams.TargetParams>
---@field private movementMargin number
---@field private myBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private newPatrolTargetIntervalMax number
---@field private newPatrolTargetIntervalMin number
---@field private newPatrolTargetTimer number
---@field private observeTimer number
---@field private outsideSteering CS.Barotrauma.SteeringManager
---@field private patrolTarget CS.Barotrauma.Hull
---@field private patrolTimerMargin number
---@field private playDeadTimer number
---@field private previousTargetingRestrictions CS.Barotrauma.EnemyTargetingRestrictions
---@field private priorityFearIncreasement number
---@field private reachTimer number
---@field private removals CS.Barotrauma.AITarget[]
---@field private requiredHoleCount integer
---@field private returnDir CS.Microsoft.Xna.Framework.Vector2
---@field private returnTimer number
---@field private reverse boolean
---@field private searchingNewHull boolean
---@field private sinTime number
--- How long do we hold on to the current state after losing a target before we reset back to the original state. In other words, how long do we have to idle before the original state is restored.
---@field private stateResetCooldown number
---@field private stateResetTimer number
---@field private steeringBuffer number
---@field private steeringBufferIncreaseSpeed number
---@field private strikeTimer number
---@field private sweepTimer number
---@field private targetHulls CS.Barotrauma.Hull[]
---@field private targetIgnoreTime number
---@field private targetIgnoreTimer number
---@field private targetLimbs CS.Barotrauma.Limb[]
---@field private targetMemories table<CS.Barotrauma.AITarget, CS.Barotrauma.AITargetMemory>
---@field private targetValue number
--- Parameters created temporarily. Not originally defined in the AI params at all.
---@field private tempParams table<CS.Barotrauma.Identifier, CS.Barotrauma.CharacterParams.TargetParams>
---@field private tempParamsList CS.Barotrauma.CharacterParams.TargetParams[]
--- The monster won't try to damage these submarines. Applies to hulls, structures and static items (items without a physics body) belonging to these submarines. Does not apply to non-static items, e.g. flares or other provocative items.
---@field private unattackableSubmarines fun(): CS.Barotrauma.Submarine
---@field private updateMemoriesInverval number
---@field private updateMemoriesTimer number
---@field private updateTargetsInterval number
---@field private updateTargetsTimer number
---@field private wallHits CS.System.ValueTuple<CS.FarseerPhysics.Dynamics.Body, integer, CS.Microsoft.Xna.Framework.Vector2>[]
---@field private wallTarget CS.Barotrauma.EnemyAIController.WallTarget
---@field private weights number[]
---@field DisableEnemyAI boolean
--- How much damage a friendly player needs to do before a pet with AttackWhenProvoked attacks them.
---@field private FriendlyProvocationThreshold number
---@field private MaxDroppingInterval number
---@field private MaxDroppingTime number
--- How often the server can send messages about a limb targeting some attack target. Mainly relevant for attacks with no cooldown, e.g. fractal guardian's steam cannons which run continuously over time (we can't send events every frame)
---@field private MinSetAttackTargetEventInterval number
--- How long the character has to idle without a target before it can start playing dead (again).
---@field private PlayDeadCoolDown number
---@field TargetingRestrictions CS.Barotrauma.EnemyTargetingRestrictions
---@field private VisibilityCheckStep number
---@field private minPriority number
---@field private reachTimeOut number
---@overload fun(c: CS.Barotrauma.Character, seed: string): CS.Barotrauma.EnemyAIController
CS.Barotrauma.EnemyAIController = {}

---@private
---@param deltaTime number
---@param target CS.Barotrauma.ISpatialEntity
---@param weapon CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.EnemyAIController.Aim(deltaTime, target, weapon) end

---@param attack CS.Barotrauma.Attack
---@param targetEntity CS.Barotrauma.ISpatialEntity
function CS.Barotrauma.EnemyAIController.AimRangedAttack(attack, targetEntity) end

---@param wall CS.Barotrauma.Structure
---@param sectionIndex integer
---@return boolean
function CS.Barotrauma.EnemyAIController.CanPassThroughHole(wall, sectionIndex) end

---@private
---@param target CS.Barotrauma.AITarget
---@param dist? number
---@param distSquared? number
---@param checkVisibility? boolean
---@return boolean
function CS.Barotrauma.EnemyAIController.CanPerceive(target, dist, distSquared, checkVisibility) end

--- This method uses Boolean) and caches the results.
---@private
---@param target CS.Barotrauma.ISpatialEntity
---@return boolean
function CS.Barotrauma.EnemyAIController.CanSeeTarget(target) end

---@private
---@param targetParams CS.Barotrauma.CharacterParams.TargetParams
---@param state CS.Barotrauma.AIState
---@param priority number | nil
---@overload fun(tag: CS.Barotrauma.Identifier, state: CS.Barotrauma.AIState, priority: (number | nil), onlyExisting?: boolean, ignoreAttacksIfNotInSameSub?: boolean)
function CS.Barotrauma.EnemyAIController.ChangeParams(targetParams, state, priority) end

---@private
---@param tag CS.Barotrauma.Identifier
---@param state CS.Barotrauma.AIState
---@param priority number | nil
---@overload fun(target: CS.Barotrauma.Character, state: CS.Barotrauma.AIState, priority: (number | nil))
function CS.Barotrauma.EnemyAIController.ChangeTargetState(tag, state, priority) end

---@param deltaTime number
---@return boolean
function CS.Barotrauma.EnemyAIController.Escape(deltaTime) end

---@param probability number | nil
function CS.Barotrauma.EnemyAIController.EvaluatePlayDeadProbability(probability) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.FadeMemories(deltaTime) end

---@private
function CS.Barotrauma.EnemyAIController.FindTargetHulls() end

---@private
---@param attackWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param ignoredLimb CS.Barotrauma.Limb
---@return CS.Barotrauma.Limb
function CS.Barotrauma.EnemyAIController.GetAttackLimb(attackWorldPos, ignoredLimb) end

---@private
---@param limb CS.Barotrauma.Limb
---@return CS.Barotrauma.Item
function CS.Barotrauma.EnemyAIController.GetEquippedItem(limb) end

--- The number of living friendly characters (including this one) within the radius.
---@private
---@param radius number
---@return integer
function CS.Barotrauma.EnemyAIController.GetGroupSize(radius) end

---@private
---@param attack CS.Barotrauma.Attack
---@return fun(): CS.Barotrauma.Limb
function CS.Barotrauma.EnemyAIController.GetLimbsToAimWith(attack) end

---@private
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Character
function CS.Barotrauma.EnemyAIController.GetOwner(item) end

---@private
---@param target CS.Barotrauma.AITarget
---@return number
function CS.Barotrauma.EnemyAIController.GetPerceivingRange(target) end

---@private
---@param range number
---@return number
function CS.Barotrauma.EnemyAIController.GetPerceptionRange(range) end

---@private
---@param dmg number
---@param vitality number
---@return number
function CS.Barotrauma.EnemyAIController.GetRelativeDamage(dmg, vitality) end

---@param attackLimb CS.Barotrauma.Limb
---@param target CS.Barotrauma.Character
---@param targetLimbType? CS.Barotrauma.LimbType
---@return CS.Barotrauma.Limb
function CS.Barotrauma.EnemyAIController.GetTargetLimb(attackLimb, target, targetLimbType) end

---@private
---@param target CS.Barotrauma.AITarget
---@param addIfNotFound? boolean
---@param keepAlive? boolean
---@return CS.Barotrauma.AITargetMemory
function CS.Barotrauma.EnemyAIController.GetTargetMemory(target, addIfNotFound, keepAlive) end

---@private
---@param targetTag CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(targetingTags: (fun(): CS.Barotrauma.Identifier)): fun(): CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.EnemyAIController.GetTargetParams(targetTag) end

---@private
---@param aiTarget CS.Barotrauma.AITarget
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.EnemyAIController.GetTargetingTags(aiTarget) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.HandleLaddersAndPlatforms(deltaTime) end

---@param target CS.Barotrauma.AITarget
function CS.Barotrauma.EnemyAIController.IgnoreTarget(target) end

---@private
---@param other CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsAttackingOwner(other) end

---@param c CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsBeingChasedBy(c) end

---@private
---@param deltaTime number
---@param steerPos CS.Microsoft.Xna.Framework.Vector2
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@return boolean
function CS.Barotrauma.EnemyAIController.IsBlocked(deltaTime, steerPos, collisionCategory) end

---@param target CS.Barotrauma.Character
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsLatchedTo(target, character) end

---@param target CS.Barotrauma.Character
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsLatchedToSomeoneElse(target, character) end

---@private
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.EnemyAIController.IsPositionInsideAllowedZone(pos) end

--- Has the other character made enough damage to provoked this one? Used with AttackWhenProvoked.
---@private
---@param otherCharacter CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsProvokedBy(otherCharacter) end

---@private
---@param target CS.Barotrauma.AITarget
---@param otherTarget CS.Barotrauma.AITarget
---@return boolean
function CS.Barotrauma.EnemyAIController.IsSameTarget(target, otherTarget) end

---@param target CS.Barotrauma.Character
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsTargetBeingChasedBy(target, character) end

---@private
---@param target CS.Barotrauma.AITarget
---@return boolean
function CS.Barotrauma.EnemyAIController.IsTargetInPlayerTeam(target) end

---@private
---@param attackingLimb CS.Barotrauma.Limb
---@param currentContexts fun(): CS.Barotrauma.AttackContext
---@param target CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.EnemyAIController.IsValidAttack(attackingLimb, currentContexts, target) end

---@param trigger CS.Barotrauma.StatusEffect.AITrigger
function CS.Barotrauma.EnemyAIController.LaunchTrigger(trigger) end

---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.EnemyAIController.OnAttacked(attacker, attackResult) end

---@protected
---@param from CS.Barotrauma.AIState
---@param to CS.Barotrauma.AIState
function CS.Barotrauma.EnemyAIController.OnStateChanged(from, to) end

---@protected
---@param previousTarget CS.Barotrauma.AITarget
---@param newTarget CS.Barotrauma.AITarget
function CS.Barotrauma.EnemyAIController.OnTargetChanged(previousTarget, newTarget) end

function CS.Barotrauma.EnemyAIController.ReevaluateAttacks() end

---@private
function CS.Barotrauma.EnemyAIController.ReleaseDragTargets() end

--- Lets go of the target the character is currently eating (grabbing)
---@private
---@param resetAiState? boolean
function CS.Barotrauma.EnemyAIController.ReleaseEatingTarget(resetAiState) end

---@private
function CS.Barotrauma.EnemyAIController.ResetOriginalState() end

---@private
---@param targetParams CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.EnemyAIController.ResetParams(targetParams) end

---@param target CS.Barotrauma.AITarget
---@overload fun(target: CS.Barotrauma.AITarget, priority: number)
function CS.Barotrauma.EnemyAIController.SelectTarget(target) end

---@private
---@param timer? number
function CS.Barotrauma.EnemyAIController.SetAimTimer(timer) end

---@private
function CS.Barotrauma.EnemyAIController.SetStateResetTimer() end

--- Set the submarine(s) the monster won't attack. Applies to hulls, structures and static items (items without a physics body) belonging to these submarines. Does not apply to non-static items, e.g. flares or other provocative items.
---@param submarine CS.Barotrauma.Submarine
---@param includeOwnSub? boolean
---@param includeConnectedSubs? boolean
---@param clearExisting? boolean
function CS.Barotrauma.EnemyAIController.SetUnattackableSubmarines(submarine, includeOwnSub, includeConnectedSubs, clearExisting) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.SteerInsideLevel(deltaTime) end

---@param wall CS.Barotrauma.Structure
---@param section CS.Barotrauma.WallSection
---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@return boolean
---@overload fun(gap: CS.Barotrauma.Gap, targetWorldPos: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, maxDistance?: number, attemptColliderReorientationWithTightGaps?: boolean): boolean
function CS.Barotrauma.EnemyAIController.SteerThroughGap(wall, section, targetWorldPos, deltaTime) end

--- Try to break any doors on the character's current path.
---@private
---@param pathSteering CS.Barotrauma.IndoorsSteeringManager
---@param targetHull CS.Barotrauma.Hull
---@return boolean
function CS.Barotrauma.EnemyAIController.TryBreakDoorsInPath(pathSteering, targetHull) end

--- Resets the target's state to the original value defined in the xml.
---@private
---@param tag CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.EnemyAIController.TryResetOriginalState(tag) end

---@private
---@param deltaTime number
---@return boolean
function CS.Barotrauma.EnemyAIController.TrySteerThroughGaps(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.EnemyAIController.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.UpdateAttack(deltaTime) end

--- Executes some specific behavior if the character is not ready to attack yet. Returns true if the character can attack now.
---@private
---@param currentAttackLimb CS.Barotrauma.Limb
---@param behaviorIfCantAttack fun()
---@return boolean
function CS.Barotrauma.EnemyAIController.UpdateBehaviorIfCantAttackYet(currentAttackLimb, behaviorIfCantAttack) end

---@private
function CS.Barotrauma.EnemyAIController.UpdateCurrentMemoryLocation() end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.UpdateEating(deltaTime) end

---@private
---@param attackWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param followThrough boolean
---@param checkBlocking? boolean
---@param avoidObstacles? boolean
---@return boolean
function CS.Barotrauma.EnemyAIController.UpdateFallBack(attackWorldPos, deltaTime, followThrough, checkBlocking, avoidObstacles) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.UpdateFollow(deltaTime) end

---@private
---@param deltaTime number
---@param followLastTarget? boolean
function CS.Barotrauma.EnemyAIController.UpdateIdle(deltaTime, followLastTarget) end

---@private
---@param deltaTime number
---@param attackSimPos CS.Microsoft.Xna.Framework.Vector2
---@param damageTarget CS.Barotrauma.IDamageable
---@param distance? number
---@param targetLimb CS.Barotrauma.Limb
---@return boolean
function CS.Barotrauma.EnemyAIController.UpdateLimbAttack(deltaTime, attackSimPos, damageTarget, distance, targetLimb) end

---@private
---@param deltaTime number
---@param followLastTarget? boolean
function CS.Barotrauma.EnemyAIController.UpdatePatrol(deltaTime, followLastTarget) end

function CS.Barotrauma.EnemyAIController.UpdateTargets() end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.UpdateTriggers(deltaTime) end

---@private
---@param requiredHoleCount integer
function CS.Barotrauma.EnemyAIController.UpdateWallTarget(requiredHoleCount) end

---@generic T
---@param generic0 userdata
---@return boolean
---@return T
function CS.Barotrauma.EnemyAIController.TryGetAttackTarget(generic0) end

---@class CS.Barotrauma.EnemyAIController.WallTarget
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field SectionIndex integer
---@field Structure CS.Barotrauma.Structure
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, structure: CS.Barotrauma.Structure, sectionIndex?: integer): CS.Barotrauma.EnemyAIController.WallTarget
CS.Barotrauma.EnemyAIController.WallTarget = {}

---@enum CS.Barotrauma.EnemyHealthBarMode
CS.Barotrauma.EnemyHealthBarMode = {
    ShowAll = 0,
    BossHealthBarsOnly = 1,
    HideAll = 2,
}

---@enum CS.Barotrauma.EnemyTargetingRestrictions
CS.Barotrauma.EnemyTargetingRestrictions = {
    None = 0,
    PlayerCharacters = 1,
    PlayerSubmarines = 2,
}

---@class CS.Barotrauma.Entity
---@field AiTarget CS.Barotrauma.AITarget
--- Which content package is this entity from (if it's something like an item or a character that's loaded from a package, otherwise we assume it's the vanilla package).
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field EntityCount integer
---@field ErrorLine string
--- Means the item no longer has any persistent, unique ID that it can be safely referred by. Normally set after the item has been removed, but may be manually freed for "temporary" entities such as gaps on walls.
---@field IdFreed boolean
--- Indetectable characters can't be spotted by AIs and aren't visible on the sonar or health scanner.
---@field InDetectable boolean
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Removed boolean
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SpawnTime number
---@field Submarine CS.Barotrauma.Submarine
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field CreationIndex string
---@field CreationStackTrace string
--- Unique, but non-persistent identifier. Stays the same if the entities are created in the exactly same order, but doesn't persist e.g. between the rounds.
---@field ID integer
---@field protected aiTarget CS.Barotrauma.AITarget
---@field private spawnTime number
---@field DummyID integer
---@field EntitySpawnerID integer
---@field MaxEntityCount integer
---@field NullEntityID integer
---@field ReservedIDStart integer
---@field RespawnManagerID integer
---@field Spawner CS.Barotrauma.EntitySpawner
---@field private creationCounter string
---@field private creationCounterMutex any
---@field private dictionary table<integer, CS.Barotrauma.Entity>
CS.Barotrauma.Entity = {}

---@protected
---@param id integer
---@param submarine CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.Entity.DetermineID(id, submarine) end

---@param count integer
---@param filename string
function CS.Barotrauma.Entity.DumpIds(count, filename) end

--- Find an entity based on the ID
---@param ID integer
---@return CS.Barotrauma.Entity
function CS.Barotrauma.Entity.FindEntityByID(ID) end

---@private
---@param idOffset integer
---@return integer
function CS.Barotrauma.Entity.FindFreeId(idOffset) end

--- Finds a contiguous block of free IDs of at least the given size
---@param minBlockSize integer
---@return integer
function CS.Barotrauma.Entity.FindFreeIdBlock(minBlockSize) end

--- Removes the entity from the entity dictionary and frees up the ID it was using.
function CS.Barotrauma.Entity.FreeID() end

---@return fun(): CS.Barotrauma.Entity
function CS.Barotrauma.Entity.GetEntities() end

function CS.Barotrauma.Entity.Remove() end

function CS.Barotrauma.Entity.RemoveAll() end

---@class CS.Barotrauma.EntityGrid
---@field WorldRect CS.Microsoft.Xna.Framework.Rectangle
---@field Submarine CS.Barotrauma.Submarine
---@field private allEntities CS.Barotrauma.MapEntity[]
---@field private cellSize number
---@field private entities CS.Barotrauma.MapEntity[][]
---@field private limits CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(submarine: CS.Barotrauma.Submarine, cellSize: number): CS.Barotrauma.EntityGrid
---@overload fun(worldRect: CS.Microsoft.Xna.Framework.Rectangle, cellSize: number): CS.Barotrauma.EntityGrid
CS.Barotrauma.EntityGrid = {}

function CS.Barotrauma.EntityGrid.Clear() end

---@return fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.EntityGrid.GetAllEntities() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.EntityGrid.GetEntities(position) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.EntityGrid.GetIndices(rect) end

---@private
function CS.Barotrauma.EntityGrid.InitializeGrid() end

---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.EntityGrid.InsertEntity(entity) end

---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.EntityGrid.RemoveEntity(entity) end

---@class CS.Barotrauma.EntitySpawner: CS.Barotrauma.Entity
---@field private spawnOrRemoveQueue fun(): CS.Barotrauma.Either<CS.Barotrauma.EntitySpawner.IEntitySpawnInfo, CS.Barotrauma.EntitySpawner.EntityRemoveInfo>
---@overload fun(): CS.Barotrauma.EntitySpawner
CS.Barotrauma.EntitySpawner = {}

---@param speciesName CS.Barotrauma.Identifier
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param onSpawn fun(obj: CS.Barotrauma.Character)
---@overload fun(speciesName: CS.Barotrauma.Identifier, position: CS.Microsoft.Xna.Framework.Vector2, sub: CS.Barotrauma.Submarine, onSpawn: (fun(obj: CS.Barotrauma.Character)))
---@overload fun(speciesName: CS.Barotrauma.Identifier, worldPosition: CS.Microsoft.Xna.Framework.Vector2, characterInfo: CS.Barotrauma.CharacterInfo, onSpawn: (fun(obj: CS.Barotrauma.Character)))
function CS.Barotrauma.EntitySpawner.AddCharacterToSpawnQueue(speciesName, worldPosition, onSpawn) end

---@param entity CS.Barotrauma.Entity
---@param onRemoved fun(obj: CS.Barotrauma.Entity)
function CS.Barotrauma.EntitySpawner.AddEntityToRemoveQueue(entity, onRemoved) end

---@param item CS.Barotrauma.Item
---@param onRemoved fun(obj: CS.Barotrauma.Entity)
function CS.Barotrauma.EntitySpawner.AddItemToRemoveQueue(item, onRemoved) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param condition number | nil
---@param quality integer | nil
---@param onSpawned fun(obj: CS.Barotrauma.Item)
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, position: CS.Microsoft.Xna.Framework.Vector2, sub: CS.Barotrauma.Submarine, condition: (number | nil), quality: (integer | nil), onSpawned: (fun(obj: CS.Barotrauma.Item)))
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, inventory: CS.Barotrauma.Inventory, condition: (number | nil), quality: (integer | nil), onSpawned: (fun(obj: CS.Barotrauma.Item)), spawnIfInventoryFull?: boolean, ignoreLimbSlots?: boolean, slot?: CS.Barotrauma.InvSlotType)
function CS.Barotrauma.EntitySpawner.AddItemToSpawnQueue(itemPrefab, worldPosition, condition, quality, onSpawned) end

---@param predicate fun(obj: CS.Barotrauma.EntitySpawner.IEntitySpawnInfo): boolean
---@return integer
function CS.Barotrauma.EntitySpawner.CountSpawnQueue(predicate) end

---@param spawnOrRemove CS.Barotrauma.EntitySpawner.SpawnOrRemove
function CS.Barotrauma.EntitySpawner.CreateNetworkEvent(spawnOrRemove) end

---@private
---@param spawnOrRemove CS.Barotrauma.EntitySpawner.SpawnOrRemove
function CS.Barotrauma.EntitySpawner.CreateNetworkEventProjSpecific(spawnOrRemove) end

---@param entity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.EntitySpawner.IsInRemoveQueue(entity) end

---@param predicate fun(obj: CS.Barotrauma.EntitySpawner.IEntitySpawnInfo): boolean
---@return boolean
function CS.Barotrauma.EntitySpawner.IsInSpawnQueue(predicate) end

---@param createNetworkEvents? boolean
function CS.Barotrauma.EntitySpawner.ProcessAll(createNetworkEvents) end

function CS.Barotrauma.EntitySpawner.Reset() end

---@param message CS.Barotrauma.Networking.IWriteMessage
---@param client CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.EntitySpawner.ServerEventWrite(message, client, extraData) end

---@return string
function CS.Barotrauma.EntitySpawner.ToString() end

---@param createNetworkEvents? boolean
function CS.Barotrauma.EntitySpawner.Update(createNetworkEvents) end

---@class CS.Barotrauma.EntitySpawner.CharacterSpawnInfo
---@field CharacterInfo CS.Barotrauma.CharacterInfo
---@field Identifier CS.Barotrauma.Identifier
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field private onSpawned fun(obj: CS.Barotrauma.Character)
---@overload fun(identifier: CS.Barotrauma.Identifier, worldPosition: CS.Microsoft.Xna.Framework.Vector2, onSpawn: (fun(obj: CS.Barotrauma.Character))): CS.Barotrauma.EntitySpawner.CharacterSpawnInfo
---@overload fun(identifier: CS.Barotrauma.Identifier, position: CS.Microsoft.Xna.Framework.Vector2, sub: CS.Barotrauma.Submarine, onSpawn: (fun(obj: CS.Barotrauma.Character))): CS.Barotrauma.EntitySpawner.CharacterSpawnInfo
---@overload fun(identifier: CS.Barotrauma.Identifier, position: CS.Microsoft.Xna.Framework.Vector2, characterInfo: CS.Barotrauma.CharacterInfo, onSpawn: (fun(obj: CS.Barotrauma.Character))): CS.Barotrauma.EntitySpawner.CharacterSpawnInfo
CS.Barotrauma.EntitySpawner.CharacterSpawnInfo = {}

---@param spawnedCharacter CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.CharacterSpawnInfo.OnSpawned(spawnedCharacter) end

---@return CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.CharacterSpawnInfo.Spawn() end

---@class CS.Barotrauma.EntitySpawner.EntityRemoveInfo
---@field Entity CS.Barotrauma.Entity
---@field OnRemoved fun(obj: CS.Barotrauma.Entity)
---@overload fun(entity: CS.Barotrauma.Entity, onRemoved: (fun(obj: CS.Barotrauma.Entity))): CS.Barotrauma.EntitySpawner.EntityRemoveInfo
CS.Barotrauma.EntitySpawner.EntityRemoveInfo = {}

---@class CS.Barotrauma.EntitySpawner.IEntitySpawnInfo
CS.Barotrauma.EntitySpawner.IEntitySpawnInfo = {}

---@param entity CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.IEntitySpawnInfo.OnSpawned(entity) end

---@return CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.IEntitySpawnInfo.Spawn() end

---@class CS.Barotrauma.EntitySpawner.SpawnOrRemove
---@field ID integer
---@field Entity CS.Barotrauma.Entity
---@field InventoryID integer
---@field ItemContainerIndex integer
---@field SlotIndex integer
CS.Barotrauma.EntitySpawner.SpawnOrRemove = {}

---@return string
function CS.Barotrauma.EntitySpawner.SpawnOrRemove.ToString() end

---@class CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo
---@field Name string
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field private onSpawned fun(obj: CS.Barotrauma.Character)
---@overload fun(name: string, worldPosition: CS.Microsoft.Xna.Framework.Vector2, onSpawn: (fun(obj: CS.Barotrauma.Character))): CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo
CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo = {}

---@param spawnedCharacter CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo.OnSpawned(spawnedCharacter) end

---@return CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo.Spawn() end

---@class CS.Barotrauma.EscortMission: CS.Barotrauma.Mission
--- Number of escorted characters by default.
---@field private baseEscortedCharacters integer
---@field private calculatedReward integer
---@field private characterStatusEffects table<CS.Barotrauma.HumanPrefab, CS.Barotrauma.StatusEffect[]>
---@field private missionSub CS.Barotrauma.Submarine
--- A scaling factor for the number of escorted characters, relative to the recommended crew size of the sub. The total amount of escorted characters is calculated as baseEscortedCharacters + scalingEscortedCharacters * (RecommendedCrewSizeMin + RecommendedCrewSizeMax) / 2
---@field private scalingEscortedCharacters number
--- Dialog tag the terrorists use in their dialog when they become hostile.
---@field private terroristAnnounceDialogTag string
--- The probability for the escorted characters to be "terrorists" (turning them hostile when the sub has progressed enough in the level). A value of 0.5 would mean about half of the characters are terrorist, 1 would mean they all are. There's 20% of randomness applied to the value to make it less predictable.
---@field private terroristChance number
---@field private terroristCharacters CS.Barotrauma.Character[]
---@field private terroristDistanceSquared number
---@field private terroristItemConfig CS.Barotrauma.ContentXElement
---@field private terroristsShouldAct boolean
---@field private vipCharacter CS.Barotrauma.Character
---@field private TerroristTeamChangeIdentifier string
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.EscortMission
CS.Barotrauma.EscortMission = {}

---@private
function CS.Barotrauma.EscortMission.CalculateReward() end

---@private
---@param inMission? boolean
---@return integer
function CS.Barotrauma.EscortMission.CalculateScalingEscortedCharacterCount(inMission) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.EscortMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.EscortMission.EndMissionSpecific(completed) end

---@param sub CS.Barotrauma.Submarine
---@return number
function CS.Barotrauma.EscortMission.GetBaseReward(sub) end

---@private
function CS.Barotrauma.EscortMission.InitCharacters() end

---@private
function CS.Barotrauma.EscortMission.InitEscort() end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EscortMission.IsAlive(character) end

---@private
---@param characterList fun(): CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EscortMission.NonTerroristsStillAlive(characterList) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.EscortMission.ServerWriteInitial(msg, c) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.EscortMission.StartMissionSpecific(level) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EscortMission.Survived(character) end

---@private
function CS.Barotrauma.EscortMission.TryToTriggerTerrorists() end

---@protected
---@param deltaTime number
function CS.Barotrauma.EscortMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.Event
---@field DebugDrawPos CS.Microsoft.Xna.Framework.Vector2
---@field Initialized boolean
---@field IsFinished boolean
---@field ParentSet CS.Barotrauma.EventSet
---@field Prefab CS.Barotrauma.EventPrefab
---@field RandomSeed integer
---@field SpawnPosFilter fun(arg: CS.Barotrauma.Level.InterestingPosition): boolean
---@field TriggeringMission CS.Barotrauma.Mission
---@field protected isFinished boolean
---@field protected prefab CS.Barotrauma.EventPrefab
---@field Finished CS.EventFacade<fun()>
---@overload fun(prefab: CS.Barotrauma.EventPrefab, seed: integer): CS.Barotrauma.Event
CS.Barotrauma.Event = {}

function CS.Barotrauma.Event.Finish() end

---@return string
function CS.Barotrauma.Event.GetDebugInfo() end

---@return fun(): CS.Barotrauma.ContentFile
function CS.Barotrauma.Event.GetFilesToPreload() end

---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.Event.Init(parentSet) end

---@protected
---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.Event.InitEventSpecific(parentSet) end

---@return boolean
function CS.Barotrauma.Event.LevelMeetsRequirements() end

---@return string
function CS.Barotrauma.Event.ToString() end

---@param deltaTime number
function CS.Barotrauma.Event.Update(deltaTime) end

---@class CS.Barotrauma.EventAction
---@field ParentMission CS.Barotrauma.Mission
---@field ParentEvent CS.Barotrauma.ScriptedEvent
CS.Barotrauma.EventAction = {}

---@protected
---@param entity CS.Barotrauma.Entity
---@param hullTag CS.Barotrauma.Identifier
---@param linkedHullTag CS.Barotrauma.Identifier
function CS.Barotrauma.EventAction.ApplyTagsToHulls(entity, hullTag, linkedHullTag) end

---@return boolean
function CS.Barotrauma.EventAction.CanBeFinished() end

---@protected
---@return string
function CS.Barotrauma.EventAction.GetEventDebugName() end

---@return fun(): CS.Barotrauma.EventAction
function CS.Barotrauma.EventAction.GetSubActions() end

---@param scriptedEvent CS.Barotrauma.ScriptedEvent
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.EventAction
function CS.Barotrauma.EventAction.Instantiate(scriptedEvent, element) end

--- Has the action finished.
---@param goToLabel string
---@return boolean
---@return string
function CS.Barotrauma.EventAction.IsFinished(goToLabel) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.EventAction.Reset(shouldEndConversations) end

---@param goTo string
---@return boolean
function CS.Barotrauma.EventAction.SetGoToTarget(goTo) end

--- Rich test to display in debugdraw
---@return string
function CS.Barotrauma.EventAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.EventAction.Update(deltaTime) end

---@class CS.Barotrauma.EventAction.SubactionGroup
---@field CurrentSubAction CS.Barotrauma.EventAction
---@field Actions CS.Barotrauma.EventAction[]
---@field private currentSubAction integer
---@overload fun(scriptedEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.EventAction.SubactionGroup
CS.Barotrauma.EventAction.SubactionGroup = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.EventAction.SubactionGroup.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.EventAction.SubactionGroup.Reset(shouldEndConversations) end

---@param goTo string
---@return boolean
function CS.Barotrauma.EventAction.SubactionGroup.SetGoToTarget(goTo) end

---@param deltaTime number
function CS.Barotrauma.EventAction.SubactionGroup.Update(deltaTime) end

--- Used to store logs of scripted events (a sort of "quest log")
---@class CS.Barotrauma.EventLog
---@field private events table<CS.Barotrauma.Identifier, CS.Barotrauma.EventLog.Event>
---@overload fun(): CS.Barotrauma.EventLog
CS.Barotrauma.EventLog = {}

--- Clears the log, keeping only the entries marked as persistent (see IsPersistent). Called when a new round starts: non-persistent entries only apply to the current round, while persistent ones (e.g. main quest progress) are meant to remain visible for the rest of the campaign.
---@param includePersistent? boolean
function CS.Barotrauma.EventLog.Clear(includePersistent) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventLog.Load(element) end

---@param eventPrefabId CS.Barotrauma.Identifier
---@param targetClients fun(): CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.EventLog.RemoveEvent(eventPrefabId, targetClients) end

--- Removes all the log entries associated with the given event.
---@private
---@param eventPrefabId CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.EventLog.RemoveEventInternal(eventPrefabId) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EventLog.Save() end

---@param eventPrefabId CS.Barotrauma.Identifier
---@param state CS.Barotrauma.ScriptedEvent.State
---@param targetClients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.EventLog.SetEventLogState(eventPrefabId, state, targetClients) end

---@private
---@param eventPrefabId CS.Barotrauma.Identifier
---@param state CS.Barotrauma.ScriptedEvent.State
function CS.Barotrauma.EventLog.SetEventLogStateInternal(eventPrefabId, state) end

---@param eventPrefabId CS.Barotrauma.Identifier
---@param entryId CS.Barotrauma.Identifier
---@param text string
---@param sendMessage boolean
---@param isPersistent boolean
---@param targetClients fun(): CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.EventLog.TryAddEntry(eventPrefabId, entryId, text, sendMessage, isPersistent, targetClients) end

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

---@class CS.Barotrauma.EventManager
---@field ActiveEvents fun(): CS.Barotrauma.Event
---@field CurrentIntensity number
---@field FinishedEvents fun(): CS.Barotrauma.Event
---@field MusicIntensity number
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
---@field private distanceTraveled number
---@field private enemyDanger number
---@field private eventCoolDown number
---@field private eventThreshold number
---@field private eventsInitialized boolean
---@field private finishedEvents fun(): CS.Barotrauma.Event
---@field private fireAmount number
---@field private floodingAmount number
---@field private intensityUpdateTimer number
---@field private isClient boolean
---@field private isCrewAway boolean
---@field private level CS.Barotrauma.Level
---@field private monsterStrength number
---@field private musicIntensity number
---@field private nonRepeatableEvents fun(): CS.Barotrauma.Identifier
---@field private pathFinder CS.Barotrauma.PathFinder
---@field private pendingEventSets CS.Barotrauma.EventSet[]
---@field private preloadedSprites CS.Barotrauma.Sprite[]
---@field private random CS.Barotrauma.MTRandom
---@field private roundDuration number
---@field private selectedEvents table<CS.Barotrauma.EventSet, CS.Barotrauma.Event[]>
---@field private settings CS.Barotrauma.EventManagerSettings
---@field private targetIntensity number
---@field private timeStamps CS.Barotrauma.EventManager.TimeStamp[]
---@field private totalPathLength number
---@field private CalculateDistanceTraveledInterval number
---@field private CrewAwayResetDelay number
---@field private IntensityUpdateInterval number
---@field private MaxEventHistory integer
---@overload fun(): CS.Barotrauma.EventManager
CS.Barotrauma.EventManager = {}

---@param newEvent CS.Barotrauma.Event
function CS.Barotrauma.EventManager.ActivateEvent(newEvent) end

---@param e CS.Barotrauma.Event
function CS.Barotrauma.EventManager.AddTimeStamp(e) end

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

---@private
---@param eventSet CS.Barotrauma.EventSet
function CS.Barotrauma.EventManager.CreateEvents(eventSet) end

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

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.EventManager.ServerRead(inc, sender) end

---@param client CS.Barotrauma.Networking.Client
---@param entry CS.Barotrauma.EventManager.NetEventLogEntry
function CS.Barotrauma.EventManager.ServerWriteEventLog(client, entry) end

---@param client CS.Barotrauma.Networking.Client
---@param removal CS.Barotrauma.EventManager.NetEventLogRemoval
function CS.Barotrauma.EventManager.ServerWriteEventLogRemoval(client, removal) end

---@param client CS.Barotrauma.Networking.Client
---@param logState CS.Barotrauma.EventManager.NetEventLogState
function CS.Barotrauma.EventManager.ServerWriteEventState(client, logState) end

---@param client CS.Barotrauma.Networking.Client
---@param entry CS.Barotrauma.EventManager.NetEventObjective
function CS.Barotrauma.EventManager.ServerWriteObjective(client, entry) end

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

function CS.Barotrauma.Explosion.CleanUpStaticReferences() end

---@private
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param attack CS.Barotrauma.Attack
---@param force number
---@param damageSource CS.Barotrauma.Entity
---@param attacker CS.Barotrauma.Character
---@param range number
function CS.Barotrauma.Explosion.DamageCharacters(worldPosition, attack, force, damageSource, attacker, range) end

function CS.Barotrauma.Explosion.DisableParticles() end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param damageSource CS.Barotrauma.Entity
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.Explosion.Explode(worldPosition, damageSource, attacker) end

---@private
---@param explosionSimPos CS.Microsoft.Xna.Framework.Vector2
---@param explosionWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param targetSimPos CS.Microsoft.Xna.Framework.Vector2
---@param ignoredCover fun(): CS.Barotrauma.Structure
---@return number
function CS.Barotrauma.Explosion.GetObstacleDamageMultiplier(explosionSimPos, explosionWorldPos, targetSimPos, ignoredCover) end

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
---@field ControlledOutpostPercentage number
---@field Description CS.Barotrauma.LocalizedString
---@field IconColor CS.Microsoft.Xna.Framework.Color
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

---@class CS.Barotrauma.GameMain
---@field Instance CS.Barotrauma.GameMain
---@field IsMultiplayer boolean
---@field IsSingleplayer boolean
---@field MainThread CS.System.Threading.Thread
---@field NetworkMember CS.Barotrauma.Networking.NetworkMember
---@field VanillaContent CS.Barotrauma.ContentPackage
---@field World CS.FarseerPhysics.Dynamics.World
---@field CommandLineArgs string[]
---@field GameScreen CS.Barotrauma.GameScreen
---@field GameSession CS.Barotrauma.GameSession
---@field NetLobbyScreen CS.Barotrauma.NetLobbyScreen
---@field Server CS.Barotrauma.Networking.GameServer
---@field ShouldRun boolean
---@field SubEditorScreen CS.Barotrauma.Screen
---@field Version CS.System.Version
---@field private prevUpdateRates fun(): integer
---@field private stopwatch CS.System.Diagnostics.Stopwatch
---@field private updateCount integer
---@field private world CS.FarseerPhysics.Dynamics.World
---@overload fun(args: string[]): CS.Barotrauma.GameMain
CS.Barotrauma.GameMain = {}

---@private
function CS.Barotrauma.GameMain.CheckContentPackage() end

function CS.Barotrauma.GameMain.CloseServer() end

function CS.Barotrauma.GameMain.Exit() end

function CS.Barotrauma.GameMain.Init() end

function CS.Barotrauma.GameMain.ResetFrameTime() end

function CS.Barotrauma.GameMain.Run() end

---@param loader fun(): CS.Barotrauma.CoroutineStatus
---@param waitKeyHit? boolean
---@return CS.Barotrauma.CoroutineHandle
function CS.Barotrauma.GameMain.ShowLoading(loader, waitKeyHit) end

function CS.Barotrauma.GameMain.StartServer() end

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

---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
function CS.Barotrauma.GameMode.End(transitionType) end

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
---@field Cam CS.Barotrauma.Camera
---@field GameTime number
---@field private physicsTime number
---@field private updateLock any
---@overload fun(): CS.Barotrauma.GameScreen
CS.Barotrauma.GameScreen = {}

function CS.Barotrauma.GameScreen.Deselect() end

---@private
function CS.Barotrauma.GameScreen.ExecutePhysics() end

function CS.Barotrauma.GameScreen.Select() end

--- Allows the game to run logic such as updating the world, checking for collisions, gathering input, and playing audio.
---@param deltaTime number
function CS.Barotrauma.GameScreen.Update(deltaTime) end

---@class CS.Barotrauma.GameSession
---@field Campaign CS.Barotrauma.CampaignMode
---@field Casualties fun(): CS.Barotrauma.Character
---@field DataPath CS.Barotrauma.CampaignDataPath
---@field DisallowLeavingLocation boolean
---@field DisallowSaving boolean
---@field EndLocation CS.Barotrauma.Location
---@field EnemySubInfo CS.Barotrauma.SubmarineInfo
--- Is a round currently running?
---@field IsRunning boolean
---@field LastSaveVersion CS.System.Version
---@field Level CS.Barotrauma.Level
---@field LevelData CS.Barotrauma.LevelData
---@field Map CS.Barotrauma.Map
---@field MirrorLevel boolean
---@field Missions fun(): CS.Barotrauma.Mission
---@field RoundDuration number
---@field RoundEnding boolean
---@field StartLocation CS.Barotrauma.Location
---@field Submarine CS.Barotrauma.Submarine
---@field SubmarineInfo CS.Barotrauma.SubmarineInfo
---@field TraitorsEnabled boolean
---@field UnlockedRecipes fun(): CS.System.ValueTuple<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Identifier>
---@field CrewManager CS.Barotrauma.CrewManager
---@field EventManager CS.Barotrauma.EventManager
---@field ForceOutpostModule CS.Barotrauma.SubmarineInfo
---@field GameMode CS.Barotrauma.GameMode
---@field private LastEndRoundErrorMessageTime number
---@field OwnedSubmarines CS.Barotrauma.SubmarineInfo[]
---@field TimeSpentCleaning number
---@field TimeSpentPainting number
---@field WinningTeam CS.Barotrauma.CharacterTeamType | nil
---@field private casualties fun(): CS.Barotrauma.Character
---@field private dummyLocations CS.Barotrauma.Location[]
---@field private missions CS.Barotrauma.Mission[]
---@field private permadeathsPerAccount table<CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>, integer>
---@field private unlockedRecipes fun(): CS.System.ValueTuple<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Identifier>
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.GameSession
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, ownedSubmarines: CS.Barotrauma.SubmarineInfo[], doc: CS.System.Xml.Linq.XDocument, campaignData: CS.Barotrauma.CampaignDataPath): CS.Barotrauma.GameSession
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, gameModePreset: CS.Barotrauma.GameModePreset, seed: string, missionPrefabs: (fun(): CS.Barotrauma.MissionPrefab), enemySub: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.GameSession
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, dataPath: CS.Barotrauma.CampaignDataPath, gameModePreset: CS.Barotrauma.GameModePreset, settings: CS.Barotrauma.CampaignSettings, seed: string, missionTypes: (fun(): CS.Barotrauma.Identifier), enemySub: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.GameSession
CS.Barotrauma.GameSession = {}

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

---@param character CS.Barotrauma.Character
function CS.Barotrauma.GameSession.ReviveCharacter(character) end

---@param filePath string
---@param isSavingOnLoading boolean
function CS.Barotrauma.GameSession.Save(filePath, isSavingOnLoading) end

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

---@param preset CS.Barotrauma.GameModePreset
---@param missionTypes fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.GameSession.ValidatedDisembarkPoints(preset, missionTypes) end

---@class CS.Barotrauma.GameSettings
---@field CurrentConfig CS.Barotrauma.GameSettings.Config
---@field PlayerConfigPath string
---@field private currentConfig CS.Barotrauma.GameSettings.Config
CS.Barotrauma.GameSettings = {}

function CS.Barotrauma.GameSettings.Init() end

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
---@field DisableInGameHints boolean
---@field EnableMouseLook boolean
---@field EnableSplashScreen boolean
---@field EnableSubmarineAutoSave boolean
---@field Graphics CS.Barotrauma.GameSettings.Config.GraphicsSettings
---@field InteractionLabelDisplayMode CS.Barotrauma.InteractionLabelDisplayMode
---@field Language CS.Barotrauma.LanguageIdentifier
---@field MaxAutoSaves integer
---@field PauseOnFocusLost boolean
---@field QuickStartSub CS.Barotrauma.Identifier
---@field RemoteContentTimeoutSeconds number
---@field RemoteMainMenuContentUrl string
---@field SaveDebugConsoleLogs boolean
---@field SavePath string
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
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.GoToMission
CS.Barotrauma.GoToMission = {}

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.GoToMission.DetermineCompleted(transitionType) end

---@protected
---@param deltaTime number
function CS.Barotrauma.GoToMission.UpdateMissionSpecific(deltaTime) end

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
---@field private backgroundSectionUpdateTimer number
---@field private decalUpdatePending boolean
---@field private decalUpdateTimer number
---@field private decals CS.Barotrauma.Decal[]
---@field private isWetRoom boolean
---@field private lastSentFireCount integer
---@field private lastSentOxygen number
---@field private lastSentVolume number
---@field private leftDelta number[]
---@field private lethalPressure number
---@field private moduleTags fun(): CS.Barotrauma.Identifier
---@field private networkUpdatePending boolean
---@field private networkUpdateTimer number
---@field private oxygen number
--- Note that sector != section: a sector is a group of BackgroundSectionsPerNetworkEvent sections that are updated together in a single network event.
---@field private pendingSectorUpdates fun(): integer
---@field private pressure number
---@field properties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field private rightDelta number[]
---@field private roomName string
---@field private statusUpdateTimer number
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
---@field private maxColorStrength number
---@field private minColorStrength number
--- Used in Single)
---@field private priorityQueue CS.System.Collections.Generic.PriorityQueue<CS.System.ValueTuple<CS.Barotrauma.Hull, CS.Microsoft.Xna.Framework.Vector2>, number>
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

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.Hull.Clone() end

---@private
function CS.Barotrauma.Hull.CreateBackgroundSections() end

---@return string
function CS.Barotrauma.Hull.CreateRoomName() end

function CS.Barotrauma.Hull.CreateStatusEvent() end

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

function CS.Barotrauma.Hull.ForceStatusUpdate() end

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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Hull.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Hull.ServerEventWrite(msg, c, extraData) end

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

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Hull.UpdateProjSpecific(deltaTime, cam) end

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
