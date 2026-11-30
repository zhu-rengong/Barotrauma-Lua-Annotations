---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.WayPoint: CS.Barotrauma.MapEntity
---@field AssignedJob CS.Barotrauma.JobPrefab
---@field ConnectedDoor CS.Barotrauma.Items.Components.Door
---@field ConnectedGap CS.Barotrauma.Gap
---@field CurrentHull CS.Barotrauma.Hull
---@field ExitPointSize CS.Microsoft.Xna.Framework.Point
---@field ExitPointWorldRect CS.Microsoft.Xna.Framework.Rectangle
---@field IdCardDesc string
---@field IdCardTags string[]
---@field IsInWater boolean
---@field IsTraversable boolean
---@field Name string
---@field OnLinksChanged fun(obj: CS.Barotrauma.WayPoint)
---@field SelectableInEditor boolean
---@field SpawnType CS.Barotrauma.SpawnType
---@field Tags fun(): CS.Barotrauma.Identifier
---@field BlockingItems fun(): CS.Barotrauma.Item
---@field Cave CS.Barotrauma.Level.Cave
---@field Ladders CS.Barotrauma.Items.Components.Ladder
--- Connections to other waypoints that are currently obstructed (non-traversable)
---@field ObstructedConnections fun(): CS.Barotrauma.WayPoint
---@field Ruin CS.Barotrauma.RuinGeneration.Ruin
---@field Stairs CS.Barotrauma.Structure
---@field Tunnel CS.Barotrauma.Level.Tunnel
---@field private gapId integer
---@field private idCardTags string[]
---@field private ladderId integer
---@field private openGaps fun(): CS.Barotrauma.Gap
---@field protected spawnType CS.Barotrauma.SpawnType
---@field private tags fun(): CS.Barotrauma.Identifier
---@field LadderWaypointInterval number
---@field ShowSpawnPoints boolean
---@field ShowWayPoints boolean
---@field private SpawnPointSize integer
--- How high above the floor the waypoint generator aims to place the waypoints.
---@field WayPointHeightFromFloor number
---@field WayPointList CS.Barotrauma.WayPoint[]
---@field private WaypointSize integer
---@field private iconSprites table<string, CS.Barotrauma.Sprite>
---@overload fun(prefab: CS.Barotrauma.MapEntityPrefab, rectangle: CS.Microsoft.Xna.Framework.Rectangle): CS.Barotrauma.WayPoint
---@overload fun(newRect: CS.Microsoft.Xna.Framework.Rectangle, submarine: CS.Barotrauma.Submarine): CS.Barotrauma.WayPoint
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, spawnType: CS.Barotrauma.SpawnType, submarine: CS.Barotrauma.Submarine, gap: CS.Barotrauma.Gap): CS.Barotrauma.WayPoint
---@overload fun(type: CS.Barotrauma.WayPoint.Type, newRect: CS.Microsoft.Xna.Framework.Rectangle, submarine: CS.Barotrauma.Submarine, id?: integer): CS.Barotrauma.WayPoint
CS.Barotrauma.WayPoint = {}

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.WayPoint.ChangeSpawnType(button, obj) end

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.WayPoint.Clone() end

---@param wayPoint2 CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.ConnectTo(wayPoint2) end

---@private
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.WayPoint.CreateEditingHUD() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, editing: boolean, back?: boolean)
function CS.Barotrauma.WayPoint.Draw(spriteBatch, drawPos) end

---@private
---@param dir integer
---@param horizontalSearch boolean
---@param tolerance CS.Microsoft.Xna.Framework.Vector2
---@param ignoredBody CS.FarseerPhysics.Dynamics.Body
---@param ignored fun(): CS.Barotrauma.WayPoint
---@param filter fun(arg: CS.Barotrauma.WayPoint): boolean
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.FindClosest(dir, horizontalSearch, tolerance, ignoredBody, ignored, filter) end

---@private
---@param waypointList fun(): CS.System.ValueTuple<CS.Barotrauma.WayPoint, integer>
---@param tolerance number
---@param ignoredBody CS.FarseerPhysics.Dynamics.Body
---@param ignored fun(): CS.Barotrauma.WayPoint
---@param filter fun(arg: CS.System.ValueTuple<CS.Barotrauma.WayPoint, integer>): boolean
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.FindClosestOutside(waypointList, tolerance, ignoredBody, ignored, filter) end

function CS.Barotrauma.WayPoint.FindHull() end

---@private
---@return CS.Barotrauma.Structure
function CS.Barotrauma.WayPoint.FindStairs() end

---@param submarine CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.WayPoint.GenerateSubWaypoints(submarine) end

---@param spawnType? CS.Barotrauma.SpawnType
---@param assignedJob CS.Barotrauma.JobPrefab
---@param sub CS.Barotrauma.Submarine
---@param useSyncedRand? boolean
---@param spawnPointTag string
---@param ignoreSubmarine? boolean
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.GetRandom(spawnType, assignedJob, sub, useSyncedRand, spawnPointTag, ignoreSubmarine) end

function CS.Barotrauma.WayPoint.InitializeLinks() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.WayPoint.IsMouseOn(position) end

---@param worldView CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.WayPoint.IsVisible(worldView) end

---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.Load(element, submarine, idRemap) end

--- Only called by a Gap when the state changes. So in practice used like an event callback, although technically just a method (It would be cleaner to use an actual event in Gap.cs, but event registering and unregistering might cause an extra hassle)
---@param open boolean
---@param gap CS.Barotrauma.Gap
function CS.Barotrauma.WayPoint.OnGapStateChanged(open, gap) end

function CS.Barotrauma.WayPoint.OnMapLoaded() end

function CS.Barotrauma.WayPoint.Remove() end

---@param wayPoint2 CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.RemoveConnectionTo(wayPoint2) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.WayPoint.Save(parentElement) end

---@param crew CS.Barotrauma.CharacterInfo[]
---@param submarine CS.Barotrauma.Submarine
---@return CS.Barotrauma.WayPoint[]
function CS.Barotrauma.WayPoint.SelectCrewSpawnPoints(crew, submarine) end

---@param crew CS.Barotrauma.CharacterInfo[]
---@param teamID CS.Barotrauma.CharacterTeamType
---@return CS.Barotrauma.WayPoint[]
function CS.Barotrauma.WayPoint.SelectOutpostSpawnPoints(crew, teamID) end

---@param disabled boolean
function CS.Barotrauma.WayPoint.SetDisabled(disabled) end

function CS.Barotrauma.WayPoint.ShallowRemove() end

---@private
---@return boolean
function CS.Barotrauma.WayPoint.ShouldDrawIcon() end

---@return string
function CS.Barotrauma.WayPoint.ToString() end

---@param cam CS.Barotrauma.Camera
---@param deltaTime number
function CS.Barotrauma.WayPoint.UpdateEditing(cam, deltaTime) end

--- Goes through every waypoint and re-checks which hull they are in
function CS.Barotrauma.WayPoint.UpdateHulls() end

---@private
---@generic T
---@param generic0 userdata
---@param worldPos CS.Microsoft.Xna.Framework.Vector2
---@param list fun(): T
---@param match fun(obj: T)
---@param noMatch fun(obj: T)
---@param inflate? integer
function CS.Barotrauma.WayPoint.UpdateLinkedEntity(generic0, worldPos, list, match, noMatch, inflate) end

---@enum CS.Barotrauma.WayPoint.Type
CS.Barotrauma.WayPoint.Type = {
    WayPoint = 0,
    SpawnPoint = 1,
}

---@class CS.Barotrauma.WearableSprite
---@field AlphaClipOtherWearables boolean
--- Tags or identifiers of items that can hide this one.
---@field CanBeHiddenByItem fun(): CS.Barotrauma.Identifier
---@field CanBeHiddenByOtherWearables boolean
---@field DepthLimb CS.Barotrauma.LimbType
---@field HideLimb boolean
---@field HideOtherWearables boolean
---@field HideWearablesOfType CS.Barotrauma.WearableType[]
---@field IgnoreLimbScale boolean
---@field IgnoreRagdollScale boolean
---@field IgnoreTextureScale boolean
---@field InheritLimbDepth boolean
---@field InheritOrigin boolean
--- Does the wearable inherit all the scalings of the wearer? Also the wearable's own scale is used!
---@field InheritScale boolean
---@field InheritSourceRect boolean
---@field IsActive boolean
--- The sprite is only drawn if these conditions are fulfilled.
---@field IsActiveConditionals CS.Barotrauma.PropertyConditional[]
---@field IsInitialized boolean
---@field LightComponent CS.Barotrauma.Items.Components.LightComponent
---@field LightComponents CS.Barotrauma.Items.Components.LightComponent[]
---@field Limb CS.Barotrauma.LimbType
---@field ObscureOtherWearables CS.Barotrauma.WearableSprite.ObscuringMode
--- None = Any/Not Defined -> no effect. Changing the gender forces re-initialization, because the textures can be different for male and female characters.
---@field Picker CS.Barotrauma.Character
---@field RelativeDepth number
---@field Rotation number
---@field Scale number
---@field SheetIndex CS.Microsoft.Xna.Framework.Point | nil
---@field Sound string
---@field SourceElement CS.Barotrauma.ContentXElement
---@field Sprite CS.Barotrauma.Sprite
---@field SpritePath string
---@field Type CS.Barotrauma.WearableType
---@field UnassignedSpritePath CS.Barotrauma.ContentPath
---@field Variant integer
---@field WearableComponent CS.Barotrauma.Items.Components.Wearable
---@field private _lightComponents CS.Barotrauma.Items.Components.LightComponent[]
---@field private _picker CS.Barotrauma.Character
---@field private _sprite CS.Barotrauma.Sprite
---@field private _wearableComponent CS.Barotrauma.Items.Components.Wearable
---@overload fun(subElement: CS.Barotrauma.ContentXElement, type: CS.Barotrauma.WearableType): CS.Barotrauma.WearableSprite
---@overload fun(subElement: CS.Barotrauma.ContentXElement, wearable: CS.Barotrauma.Items.Components.Wearable, variant?: integer): CS.Barotrauma.WearableSprite
CS.Barotrauma.WearableSprite = {}

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.WearableSprite.Equip(limb) end

---@param picker CS.Barotrauma.Character
function CS.Barotrauma.WearableSprite.Init(picker) end

---@param parseSpritePath boolean
function CS.Barotrauma.WearableSprite.ParsePath(parseSpritePath) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.WearableSprite.ParseSpritePath(element) end

function CS.Barotrauma.WearableSprite.Remove() end

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.WearableSprite.Unequip(limb) end

function CS.Barotrauma.WearableSprite.UpdateIsActive() end

---@enum CS.Barotrauma.WearableSprite.ObscuringMode
CS.Barotrauma.WearableSprite.ObscuringMode = {
    None = 0,
    Hide = 1,
    AlphaClip = 2,
}

---@enum CS.Barotrauma.WearableType
CS.Barotrauma.WearableType = {
    Item = 0,
    Hair = 1,
    Beard = 2,
    Moustache = 3,
    FaceAttachment = 4,
    Husk = 5,
    Herpes = 6,
}

---@class CS.Barotrauma.Widget
---@field DrawPos CS.Microsoft.Xna.Framework.Vector2
---@field DrawRect CS.Microsoft.Xna.Framework.Rectangle
---@field EnableMultiSelect boolean
---@field Enabled boolean
---@field InputRect CS.Microsoft.Xna.Framework.Rectangle
---@field IsControlled boolean
---@field IsMouseOver boolean
---@field IsSelected boolean
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Data any
---@field Id string
---@field InputAreaMargin integer
--- Currently used only for rectangles.
---@field IsFilled boolean
---@field LinkedWidget CS.Barotrauma.Widget
---@field Refresh fun()
---@field RequireMouseOn boolean
---@field SecondaryColor CS.Microsoft.Xna.Framework.Color | nil
---@field Shape CS.Barotrauma.WidgetShape
---@field ShowTooltip boolean
--- Used only for circles.
---@field Sides integer
---@field Size integer
---@field TextBackgroundColor CS.Microsoft.Xna.Framework.Color
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field Thickness number
---@field Tooltip CS.Barotrauma.LocalizedString
---@field TooltipOffset CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private enabled boolean
---@field SelectedWidgets CS.Barotrauma.Widget[]
---@field private multiselect boolean
---@field Deselected CS.EventFacade<fun()>
---@field Hovered CS.EventFacade<fun()>
---@field MouseDown CS.EventFacade<fun()>
---@field MouseUp CS.EventFacade<fun()>
---@field Selected CS.EventFacade<fun()>
---@overload fun(id: string, size: integer, shape: CS.Barotrauma.WidgetShape): CS.Barotrauma.Widget
CS.Barotrauma.Widget = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime number
function CS.Barotrauma.Widget.Draw(spriteBatch, deltaTime) end

---@param deltaTime number
function CS.Barotrauma.Widget.Update(deltaTime) end

---@enum CS.Barotrauma.WidgetShape
CS.Barotrauma.WidgetShape = {
    Rectangle = 0,
    Circle = 1,
    Cross = 2,
}

---@enum CS.Barotrauma.WindowMode
CS.Barotrauma.WindowMode = {
    Windowed = 0,
    Fullscreen = 1,
    BorderlessWindowed = 2,
}

---@enum CS.Barotrauma.WorldHostilityOption
CS.Barotrauma.WorldHostilityOption = {
    Low = 0,
    Medium = 1,
    High = 2,
    Hellish = 3,
}

---@class CS.Barotrauma.WrappedLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private font CS.Barotrauma.GUIFont
---@field private lineLength number
---@field private nestedStr CS.Barotrauma.LocalizedString
---@field private textScale number
---@operator len: integer
---@overload fun(text: CS.Barotrauma.LocalizedString, lineLength: number, font: CS.Barotrauma.GUIFont, textScale?: number): CS.Barotrauma.WrappedLString
CS.Barotrauma.WrappedLString = {}

function CS.Barotrauma.WrappedLString.RetrieveValue() end

---@class CS.Barotrauma.WreckAI: CS.Barotrauma.SubmarineTurretAI
---@field Config CS.Barotrauma.WreckAIConfig
---@field IsAlive boolean
---@field private IsClient boolean
---@field private MaxCellCount integer
---@field private MaxCellsInside integer
---@field private MaxCellsOutside integer
---@field private MaxCellsPerRoom integer
---@field private MinCellsInside integer
---@field private MinCellsOutside integer
---@field private MinCellsPerBrainRoom integer
---@field private MinWaterLevel number
---@field private brain CS.Barotrauma.Item
---@field private cellSpawnTimer number
---@field private destroyedOrgans CS.Barotrauma.Item[]
---@field private fadeOutRoutine CS.Barotrauma.CoroutineHandle
---@field private hulls CS.Barotrauma.Hull[]
---@field private initialCellsSpawned boolean
---@field private jammedDoors CS.Barotrauma.Items.Components.Door[]
---@field private populatedHulls CS.Barotrauma.Hull[]
---@field private protectiveCells CS.Barotrauma.Character[]
---@field private spawnOrgans CS.Barotrauma.Item[]
---@field private thalamusItems CS.Barotrauma.Item[]
---@field private thalamusStructures CS.Barotrauma.Structure[]
---@field private wayPoints CS.Barotrauma.WayPoint[]
---@overload fun(wreck: CS.Barotrauma.Submarine): CS.Barotrauma.WreckAI
CS.Barotrauma.WreckAI = {}

---@private
---@param minValue integer
---@param maxValue integer
---@return integer
function CS.Barotrauma.WreckAI.CalculateCellCount(minValue, maxValue) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.WreckAI.ClientEventRead(msg, sendingTime) end

---@param wreck CS.Barotrauma.Submarine
---@return CS.Barotrauma.WreckAI
function CS.Barotrauma.WreckAI.Create(wreck) end

---@private
---@overload fun(time: number): fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.WreckAI.FadeOutColors() end

---@private
function CS.Barotrauma.WreckAI.GetConfig() end

---@param wreck CS.Barotrauma.Submarine
---@param wreckAI CS.Barotrauma.WreckAIConfig
---@param minSize CS.Microsoft.Xna.Framework.Point
---@param thalamusItems fun(): CS.Barotrauma.Item
---@return CS.System.ValueTuple<CS.Barotrauma.Hull, number>[]
function CS.Barotrauma.WreckAI.GetPotentialBrainRooms(wreck, wreckAI, minSize, thalamusItems) end

---@private
---@return number
function CS.Barotrauma.WreckAI.GetSpawnTime() end

---@private
---@param wreck CS.Barotrauma.Submarine
---@param tag CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.WreckAI.GetThalamusEntities(wreck, tag) end

---@private
---@param targetPos CS.Microsoft.Xna.Framework.Vector2
---@param minDist number
---@return boolean
function CS.Barotrauma.WreckAI.IsCloseEnough(targetPos, minDist) end

---@private
---@param entityPrefab CS.Barotrauma.MapEntityPrefab
---@return boolean
---@overload fun(entityPrefab: CS.Barotrauma.MapEntityPrefab, tag: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.WreckAI.IsThalamus(entityPrefab) end

function CS.Barotrauma.WreckAI.Kill() end

---@protected
function CS.Barotrauma.WreckAI.LoadAllTurrets() end

---@private
---@param character CS.Barotrauma.Character
---@param causeOfDeath CS.Barotrauma.CauseOfDeath
function CS.Barotrauma.WreckAI.OnCellDeath(character, causeOfDeath) end

function CS.Barotrauma.WreckAI.Remove() end

---@param wreck CS.Barotrauma.Submarine
function CS.Barotrauma.WreckAI.RemoveThalamusItems(wreck) end

---@private
function CS.Barotrauma.WreckAI.SpawnInitialCells() end

---@private
---@param targetEntity CS.Barotrauma.ISpatialEntity
---@return boolean
---@return CS.Barotrauma.Character
function CS.Barotrauma.WreckAI.TrySpawnCell(targetEntity) end

---@param deltaTime number
function CS.Barotrauma.WreckAI.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.WreckAI.UpdateReinforcements(deltaTime) end

---@class CS.Barotrauma.WreckAIConfig: CS.Barotrauma.PrefabWithUintIdentifier
---@field AgentSpawnCountDifficultyMultiplier number
---@field AgentSpawnDelay number
---@field AgentSpawnDelayDifficultyMultiplier number
---@field AgentSpawnDelayRandomFactor number
---@field Brain string
---@field BrainRoomBackground string
---@field BrainRoomHorizontalWall string
---@field BrainRoomVerticalWall string
---@field DeadEntityColorFadeOutTime number
---@field DeadEntityColorMultiplier number
---@field DefensiveAgent CS.Barotrauma.Identifier
---@field Entity CS.Barotrauma.Identifier
---@field KillAgentsWhenEntityDies boolean
---@field MaxAgentCount integer
---@field MaxAgentsInside integer
---@field MaxAgentsOutside integer
---@field MaxAgentsPerRoom integer
---@field MinAgentsInside integer
---@field MinAgentsOutside integer
---@field MinAgentsPerBrainRoom integer
---@field MinWaterLevel number
---@field Name string
---@field OffensiveAgent string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Spawner CS.Barotrauma.Identifier
---@field ForbiddenAmmunition CS.Barotrauma.Identifier[]
---@field Prefabs fun(): CS.Barotrauma.WreckAIConfig
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.WreckAIConfigFile): CS.Barotrauma.WreckAIConfig
CS.Barotrauma.WreckAIConfig = {}

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.WreckAIConfig.DetermineIdentifier(element) end

function CS.Barotrauma.WreckAIConfig.Dispose() end

---@return CS.Barotrauma.WreckAIConfig
function CS.Barotrauma.WreckAIConfig.GetRandom() end

---@class CS.Barotrauma.WreckAIConfigFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.WreckAIConfig>
---@field protected Prefabs fun(): CS.Barotrauma.WreckAIConfig
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.WreckAIConfigFile
CS.Barotrauma.WreckAIConfigFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.WreckAIConfig
function CS.Barotrauma.WreckAIConfigFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.WreckAIConfigFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.WreckAIConfigFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.WreckFile: CS.Barotrauma.BaseSubFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.WreckFile
CS.Barotrauma.WreckFile = {}

---@class CS.Barotrauma.WreckInfo: CS.Barotrauma.ExtraSubmarineInfo
---@field WreckContainsThalamus CS.Barotrauma.WreckInfo.HasThalamus
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.WreckInfo
---@overload fun(original: CS.Barotrauma.WreckInfo): CS.Barotrauma.WreckInfo
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.WreckInfo
CS.Barotrauma.WreckInfo = {}

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.WreckInfo.TryDetermineThalamusIfUnknown(element) end

---@enum CS.Barotrauma.WreckInfo.HasThalamus
CS.Barotrauma.WreckInfo.HasThalamus = {
    Unknown = 0,
    Yes = 1,
    No = 2,
}

---@class CS.Barotrauma.WriteOnlyBitField
---@field private Buffer integer[]
---@field private disposed boolean
---@field private index integer
---@field private AmountOfBoolsInByte integer
---@overload fun(): CS.Barotrauma.WriteOnlyBitField
CS.Barotrauma.WriteOnlyBitField = {}

function CS.Barotrauma.WriteOnlyBitField.Dispose() end

---@private
function CS.Barotrauma.WriteOnlyBitField.ThrowIfDisposed() end

---@param b boolean
function CS.Barotrauma.WriteOnlyBitField.WriteBoolean(b) end

---@param value number
---@param min number
---@param max number
---@param numberOfBits integer
function CS.Barotrauma.WriteOnlyBitField.WriteFloat(value, min, max, numberOfBits) end

---@param value integer
---@param min integer
---@param max integer
function CS.Barotrauma.WriteOnlyBitField.WriteInteger(value, min, max) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.WriteOnlyBitField.WriteToMessage(msg) end

---@class CS.Barotrauma.XMLExtensions
---@field private Converters table<CS.System.Type, fun(arg1: string, arg2: any): any>
---@field ReaderSettings CS.System.Xml.XmlReaderSettings
---@field private monoGameColors table<CS.Barotrauma.Identifier, CS.Microsoft.Xna.Framework.Color>
CS.Barotrauma.XMLExtensions = {}

---@deprecated
---@param color CS.Microsoft.Xna.Framework.Color
---@return string
function CS.Barotrauma.XMLExtensions.ColorToString(color) end

---@param element CS.System.Xml.Linq.XElement
---@param other CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.XMLExtensions.ComesAfter(element, other) end

---@param stream CS.System.IO.Stream
---@param baseUri? string
---@return CS.System.Xml.XmlReader
function CS.Barotrauma.XMLExtensions.CreateReader(stream, baseUri) end

--- Check if the given value equals to the default value of the property. Takes into account that certain default values (e.g. Vectors and other values that aren't compile-time constants) are defined as strings.
---@param defaultValue any
---@param value any
---@return boolean
function CS.Barotrauma.XMLExtensions.DefaultValueEquals(defaultValue, value) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@return boolean
function CS.Barotrauma.XMLExtensions.DoesAttributeReferenceFileNameAlone(element, name) end

---@param el CS.System.Xml.Linq.XElement
---@return string
function CS.Barotrauma.XMLExtensions.ElementInnerText(el) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.FirstElement(element) end

--- Returns all child elements, including grandchildren, that match the name using the provided comparison method.
---@param container CS.System.Xml.Linq.XContainer
---@param ... string
---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(container: CS.System.Xml.Linq.XContainer, name: string, comparisonMethod?: CS.System.StringComparison): fun(): CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.GetAllChildElements(container, ...) end

---@param element CS.System.Xml.Linq.XElement
---@param name CS.Barotrauma.Identifier
---@return CS.System.Xml.Linq.XAttribute
---@overload fun(element: CS.System.Xml.Linq.XElement, predicate: (fun(arg: CS.System.Xml.Linq.XAttribute): boolean)): CS.System.Xml.Linq.XAttribute
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, comparisonMethod?: CS.System.StringComparison): CS.System.Xml.Linq.XAttribute
function CS.Barotrauma.XMLExtensions.GetAttribute(element, name) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue boolean
---@return boolean
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: boolean): boolean
function CS.Barotrauma.XMLExtensions.GetAttributeBool(attribute, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@return CS.Microsoft.Xna.Framework.Color | nil
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: CS.Microsoft.Xna.Framework.Color): CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.XMLExtensions.GetAttributeColor(element, name) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Color[]
---@return CS.Microsoft.Xna.Framework.Color[]
function CS.Barotrauma.XMLExtensions.GetAttributeColorArray(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param contentPackage CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.XMLExtensions.GetAttributeContentPath(element, name, contentPackage) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@return CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
function CS.Barotrauma.XMLExtensions.GetAttributeDateTime(element, name) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue number
---@return number
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: number): number
function CS.Barotrauma.XMLExtensions.GetAttributeDouble(attribute, defaultValue) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue number
---@return number
---@overload fun(element: CS.System.Xml.Linq.XElement, defaultValue: number, ...: string): number
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: number): number
function CS.Barotrauma.XMLExtensions.GetAttributeFloat(attribute, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue number[]
---@return number[]
function CS.Barotrauma.XMLExtensions.GetAttributeFloatArray(element, name, defaultValue) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@return CS.Barotrauma.Either<CS.Barotrauma.Identifier, number>
function CS.Barotrauma.XMLExtensions.GetAttributeFloatOrIdentifier(attribute) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue string
---@return CS.Barotrauma.Identifier
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: CS.Barotrauma.Identifier): CS.Barotrauma.Identifier
function CS.Barotrauma.XMLExtensions.GetAttributeIdentifier(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param defaultValue CS.Barotrauma.Identifier[]
---@param ... string
---@return CS.Barotrauma.Identifier[]
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: CS.Barotrauma.Identifier[], trim?: boolean): CS.Barotrauma.Identifier[]
function CS.Barotrauma.XMLExtensions.GetAttributeIdentifierArray(element, defaultValue, ...) end

---@param element CS.System.Xml.Linq.XElement
---@param key string
---@param defaultValue fun(): CS.Barotrauma.Identifier
---@param trim? boolean
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.XMLExtensions.GetAttributeIdentifierImmutableHashSet(element, key, defaultValue, trim) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue integer
---@return integer
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: integer): integer
function CS.Barotrauma.XMLExtensions.GetAttributeInt(attribute, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer[]
---@return integer[]
function CS.Barotrauma.XMLExtensions.GetAttributeIntArray(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Barotrauma.KeyOrMouse
---@return CS.Barotrauma.KeyOrMouse
function CS.Barotrauma.XMLExtensions.GetAttributeKeyOrMouse(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param attributeName string
---@return number | nil
function CS.Barotrauma.XMLExtensions.GetAttributeNullableFloat(element, attributeName) end

---@param element CS.System.Xml.Linq.XElement
---@param attributeName string
---@return integer | nil
function CS.Barotrauma.XMLExtensions.GetAttributeNullableInt(element, attributeName) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@return any
function CS.Barotrauma.XMLExtensions.GetAttributeObject(attribute) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.XMLExtensions.GetAttributePoint(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Barotrauma.Range<integer>
---@return CS.Barotrauma.Range<integer>
function CS.Barotrauma.XMLExtensions.GetAttributeRange(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.XMLExtensions.GetAttributeRect(element, name, defaultValue) end

---@private
---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue string
---@return string
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: string): string
function CS.Barotrauma.XMLExtensions.GetAttributeString(attribute, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue string[]
---@param trim? boolean
---@param convertToLowerInvariant? boolean
---@return string[]
function CS.Barotrauma.XMLExtensions.GetAttributeStringArray(element, name, defaultValue, trim, convertToLowerInvariant) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue string
---@return string
function CS.Barotrauma.XMLExtensions.GetAttributeStringUnrestricted(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer
---@return integer
function CS.Barotrauma.XMLExtensions.GetAttributeUInt(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer
---@return integer
function CS.Barotrauma.XMLExtensions.GetAttributeUInt16(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue string
---@return string
function CS.Barotrauma.XMLExtensions.GetAttributeUInt64(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer[]
---@return integer[]
function CS.Barotrauma.XMLExtensions.GetAttributeUIntArray(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer[]
---@return integer[]
function CS.Barotrauma.XMLExtensions.GetAttributeUshortArray(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.XMLExtensions.GetAttributeVector2(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Vector3
---@return CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.XMLExtensions.GetAttributeVector3(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Vector4
---@return CS.Microsoft.Xna.Framework.Vector4
function CS.Barotrauma.XMLExtensions.GetAttributeVector4(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.System.Version
---@return CS.System.Version
function CS.Barotrauma.XMLExtensions.GetAttributeVersion(element, name, defaultValue) end

--- Returns the first child element that matches the name using the provided comparison method.
---@param container CS.System.Xml.Linq.XContainer
---@param name string
---@param comparisonMethod? CS.System.StringComparison
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.GetChildElement(container, name, comparisonMethod) end

--- Returns all child elements that match the name using the provided comparison method.
---@param container CS.System.Xml.Linq.XContainer
---@param ... string
---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(container: CS.System.Xml.Linq.XContainer, name: string, comparisonMethod?: CS.System.StringComparison): fun(): CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.GetChildElements(container, ...) end

--- Get the root element of the document, or the first child element of the root if it's an override element. Or in other words, the "rootmost element that actually contains some content".
---@param doc CS.System.Xml.Linq.XDocument
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.GetRootExcludingOverride(doc) end

---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.XMLExtensions.IsOverride(element) end

---@private
---@param attribute CS.System.Xml.Linq.XAttribute
---@param element CS.System.Xml.Linq.XElement
---@param e CS.System.Exception
function CS.Barotrauma.XMLExtensions.LogAttributeError(attribute, element, e) end

---@param elem CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
---@overload fun(attr: CS.System.Xml.Linq.XAttribute): CS.Barotrauma.Identifier
function CS.Barotrauma.XMLExtensions.NameAsIdentifier(elem) end

---@param stringColor string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.XMLExtensions.ParseColor(stringColor, errorMessages) end

---@param element CS.System.Xml.Linq.XObject
---@return string
function CS.Barotrauma.XMLExtensions.ParseContentPathFromUri(element) end

---@param stringArray string[]
---@return number[]
function CS.Barotrauma.XMLExtensions.ParseFloatArray(stringArray) end

---@param stringPoint string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.XMLExtensions.ParsePoint(stringPoint, errorMessages) end

---@param rangeString string
---@return CS.Barotrauma.Range<integer>
function CS.Barotrauma.XMLExtensions.ParseRange(rangeString) end

---@param stringRect string
---@param requireSize boolean
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.XMLExtensions.ParseRect(stringRect, requireSize, errorMessages) end

---@param value string
---@return any
function CS.Barotrauma.XMLExtensions.ParseToObject(value) end

---@param stringVector2 string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.XMLExtensions.ParseVector2(stringVector2, errorMessages) end

---@param stringVector3 string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.XMLExtensions.ParseVector3(stringVector3, errorMessages) end

---@param stringVector4 string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Vector4
function CS.Barotrauma.XMLExtensions.ParseVector4(stringVector4, errorMessages) end

---@param point CS.Microsoft.Xna.Framework.Point
---@return string
function CS.Barotrauma.XMLExtensions.PointToString(point) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return string
function CS.Barotrauma.XMLExtensions.RectToString(rect) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param value any
function CS.Barotrauma.XMLExtensions.SetAttribute(element, name, value) end

--- Strips characters that are illegal in XML 1.0 from a string so it can be safely written to an XML attribute or element. Without this, an out-of-range control character (e.g. a client-supplied value containing 0x00–0x08/0x0B/0x0C/0x0E–0x1F, or a lone/broken surrogate) makes the XML writer throw ArgumentException when the document is saved, which aborts (and can crash) the save. Only characters XML forbids are removed; every XML-permitted Unicode character is preserved, including CJK, Cyrillic and emoji / other supplementary-plane characters (valid surrogate pairs are kept intact).
---@param str string
---@return string
---@overload fun(document: CS.System.Xml.Linq.XDocument)
---@overload fun(element: CS.System.Xml.Linq.XElement)
function CS.Barotrauma.XMLExtensions.StripInvalidCharacters(str) end

---@param color CS.Microsoft.Xna.Framework.Color
---@return string
function CS.Barotrauma.XMLExtensions.ToStringHex(color) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@return boolean
---@return integer
function CS.Barotrauma.XMLExtensions.TryGetAttributeInt(element, name) end

---@param stream CS.System.IO.Stream
---@return CS.System.Xml.Linq.XDocument
---@overload fun(path: CS.Barotrauma.ContentPath): CS.System.Xml.Linq.XDocument
---@overload fun(filePath: string): CS.System.Xml.Linq.XDocument
---@overload fun(filePath: string): CS.System.Xml.Linq.XDocument, CS.System.Exception
function CS.Barotrauma.XMLExtensions.TryLoadXml(stream) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param value any
---@param comparisonMethod? CS.System.StringComparison
---@return boolean
function CS.Barotrauma.XMLExtensions.TrySetAttributeValue(element, name, value, comparisonMethod) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.XMLExtensions.VariantOf(element) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return string
function CS.Barotrauma.XMLExtensions.Vector2ToString(vector) end

---@param vector CS.Microsoft.Xna.Framework.Vector3
---@param format? string
---@return string
function CS.Barotrauma.XMLExtensions.Vector3ToString(vector, format) end

---@param vector CS.Microsoft.Xna.Framework.Vector4
---@param format? string
---@return string
function CS.Barotrauma.XMLExtensions.Vector4ToString(vector, format) end

---@generic T
---@param generic0 userdata
---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue T
---@return T
function CS.Barotrauma.XMLExtensions.GetAttributeEnum(generic0, element, name, defaultValue) end

---@generic T
---@param generic0 userdata
---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue T[]
---@return T[]
function CS.Barotrauma.XMLExtensions.GetAttributeEnumArray(generic0, element, name, defaultValue) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.System.ValueTuple<T1, T2>
---@return CS.System.ValueTuple<T1, T2>
function CS.Barotrauma.XMLExtensions.GetAttributeTuple(generic0, generic1, element, name, defaultValue) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.System.ValueTuple<T1, T2>[]
---@return CS.System.ValueTuple<T1, T2>[]
function CS.Barotrauma.XMLExtensions.GetAttributeTupleArray(generic0, generic1, element, name, defaultValue) end

---@generic T
---@param generic0 userdata
---@param value string
---@param defaultValue T
---@param attribute CS.System.Xml.Linq.XAttribute
---@return T
function CS.Barotrauma.XMLExtensions.ParseEnumValue(generic0, value, defaultValue, attribute) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param strValue string
---@param defaultValue CS.System.ValueTuple<T1, T2>
---@return CS.System.ValueTuple<T1, T2>
function CS.Barotrauma.XMLExtensions.ParseTuple(generic0, generic1, strValue, defaultValue) end
