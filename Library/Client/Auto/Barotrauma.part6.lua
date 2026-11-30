---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@enum CS.Barotrauma.Level.EventType
CS.Barotrauma.Level.EventType = {
    SingleDestructibleWall = 0,
    GlobalDestructibleWall = 1,
}

---@class CS.Barotrauma.Level.InterestingPosition
---@field Cave CS.Barotrauma.Level.Cave
---@field IsValid boolean
---@field Position CS.Microsoft.Xna.Framework.Point
---@field PositionType CS.Barotrauma.Level.PositionType
---@field Ruin CS.Barotrauma.RuinGeneration.Ruin
---@field Submarine CS.Barotrauma.Submarine
---@overload fun(position: CS.Microsoft.Xna.Framework.Point, positionType: CS.Barotrauma.Level.PositionType, submarine: CS.Barotrauma.Submarine, isValid?: boolean): CS.Barotrauma.Level.InterestingPosition
---@overload fun(position: CS.Microsoft.Xna.Framework.Point, positionType: CS.Barotrauma.Level.PositionType, ruin: CS.Barotrauma.RuinGeneration.Ruin, isValid?: boolean): CS.Barotrauma.Level.InterestingPosition
---@overload fun(position: CS.Microsoft.Xna.Framework.Point, positionType: CS.Barotrauma.Level.PositionType, cave: CS.Barotrauma.Level.Cave, isValid?: boolean): CS.Barotrauma.Level.InterestingPosition
CS.Barotrauma.Level.InterestingPosition = {}

---@return boolean
function CS.Barotrauma.Level.InterestingPosition.IsEnclosedArea() end

---@enum CS.Barotrauma.Level.LevelGenStage
CS.Barotrauma.Level.LevelGenStage = {
    LevelGenParams = 0,
    Size = 1,
    GenStart = 2,
    TunnelGen1 = 3,
    TunnelGen2 = 4,
    AbyssGen = 5,
    CaveGen = 6,
    VoronoiGen = 7,
    VoronoiGen2 = 8,
    VoronoiGen3 = 9,
    Ruins = 10,
    Outposts = 11,
    FloatingIce = 12,
    LevelBodies = 13,
    IceSpires = 14,
    TopAndBottom = 15,
    PlaceLevelObjects = 16,
    GenerateItems = 17,
    Finish = 18,
}

---@class CS.Barotrauma.Level.PathPoint
---@field ClusterLocations CS.Barotrauma.Level.ClusterLocation[]
---@field Id string
---@field NextClusterProbability number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field ResourceIds CS.Barotrauma.Identifier[]
---@field ResourceTags CS.Barotrauma.Identifier[]
---@field ShouldContainResources boolean
---@field TunnelType CS.Barotrauma.Level.TunnelType
---@overload fun(id: string, position: CS.Microsoft.Xna.Framework.Vector2, shouldContainResources: boolean, tunnelType: CS.Barotrauma.Level.TunnelType): CS.Barotrauma.Level.PathPoint
---@overload fun(id: string, position: CS.Microsoft.Xna.Framework.Vector2, shouldContainResources: boolean, tunnelType: CS.Barotrauma.Level.TunnelType, resourceTags: CS.Barotrauma.Identifier[], resourceIds: CS.Barotrauma.Identifier[], clusterLocations: CS.Barotrauma.Level.ClusterLocation[]): CS.Barotrauma.Level.PathPoint
CS.Barotrauma.Level.PathPoint = {}

---@param containsResources boolean
---@return CS.Barotrauma.Level.PathPoint
function CS.Barotrauma.Level.PathPoint.WithResources(containsResources) end

---@class CS.Barotrauma.Level.PlaceableWreck
---@field WreckFile CS.Barotrauma.WreckFile
---@field WreckInfo CS.Barotrauma.WreckInfo
---@overload fun(WreckFile: CS.Barotrauma.WreckFile, WreckInfo: CS.Barotrauma.WreckInfo): CS.Barotrauma.Level.PlaceableWreck
CS.Barotrauma.Level.PlaceableWreck = {}

---@param wreckFile CS.Barotrauma.WreckFile
---@return CS.Barotrauma.Option<CS.Barotrauma.Level.PlaceableWreck>
function CS.Barotrauma.Level.PlaceableWreck.TryCreate(wreckFile) end

---@enum CS.Barotrauma.Level.PlacementType
CS.Barotrauma.Level.PlacementType = {
    Top = 0,
    Bottom = 1,
}

---@enum CS.Barotrauma.Level.PositionType
CS.Barotrauma.Level.PositionType = {
    None = 0,
    MainPath = 1,
    SidePath = 2,
    Cave = 4,
    Ruin = 8,
    Wreck = 16,
    BeaconStation = 32,
    Abyss = 64,
    AbyssCave = 128,
    Outpost = 256,
}

---@class CS.Barotrauma.Level.Tunnel
---@field Cells CS.Voronoi2.VoronoiCell[]
---@field Nodes CS.Microsoft.Xna.Framework.Point[]
---@field WayPoints CS.Barotrauma.WayPoint[]
---@field MinWidth integer
---@field ParentTunnel CS.Barotrauma.Level.Tunnel
---@field Type CS.Barotrauma.Level.TunnelType
---@overload fun(type: CS.Barotrauma.Level.TunnelType, nodes: CS.Microsoft.Xna.Framework.Point[], minWidth: integer, parentTunnel: CS.Barotrauma.Level.Tunnel): CS.Barotrauma.Level.Tunnel
CS.Barotrauma.Level.Tunnel = {}

---@enum CS.Barotrauma.Level.TunnelType
CS.Barotrauma.Level.TunnelType = {
    MainPath = 0,
    SidePath = 1,
    Cave = 2,
}

---@class CS.Barotrauma.LevelData
--- The crush depth of a non-upgraded submarine in in-game coordinates. Note that this can be above the top of the level!
---@field CrushDepth number
---@field GenerationParams CS.Barotrauma.LevelGenerationParams
---@field OutpostGenerationParamsExist boolean
--- The crush depth of a non-upgraded submarine in "real world units" (meters from the surface of Europa). Note that this can be above the top of the level!
---@field RealWorldCrushDepth number
---@field AllowInvalidOutpost boolean
---@field Biome CS.Barotrauma.Biome
---@field Difficulty number
--- Events that have previously triggered in this level. Used for making events the player hasn't seen yet more likely to trigger when re-entering the level. Has a maximum size of MaxEventHistory.
---@field EventHistory CS.Barotrauma.Identifier[]
--- Counts of events that have been finished from each set. Used to prevent new missions from getting triggered when you save and reload the level or leave and re-enter the level. Cleared after one world step (~10 min, see Map.ProgressWorld) has passed.
---@field FinishedEvents table<CS.Barotrauma.EventSet, integer>
---@field ForceBeaconStation CS.Barotrauma.SubmarineInfo
---@field ForceEndOutpost CS.Barotrauma.SubmarineInfo
---@field ForceOutpostGenerationParams CS.Barotrauma.OutpostGenerationParams
---@field ForceRuinGenerationParams CS.Barotrauma.RuinGeneration.RuinGenerationParams
---@field ForceStartOutpost CS.Barotrauma.SubmarineInfo
---@field ForceWreck CS.Barotrauma.SubmarineInfo
---@field HasBeaconStation boolean
---@field HasHuntingGrounds boolean
--- The depth at which the level starts at, in in-game coordinates. E.g. if this was set to 100 000 (= 1000 m), the nav terminal would display the depth as 1000 meters at the top of the level.
---@field InitialDepth integer
---@field IsBeaconActive boolean
--- Determined during level generation based on the size of the submarine. Null if the level hasn't been generated.
---@field MinMainPathWidth integer | nil
--- Events that have already triggered in this level and can never trigger again. OncePerLevel.
---@field NonRepeatableEvents CS.Barotrauma.Identifier[]
---@field OriginallyHadHuntingGrounds boolean
---@field Seed string
---@field Size CS.Microsoft.Xna.Framework.Point
---@field Type CS.Barotrauma.LevelData.LevelType
--- For backwards compatibility (previously "exhausting" one event set exhausted all of them (now we use exhaustedEventSets instead).
---@field private allEventsExhausted boolean
--- 'Exhaustible' sets won't appear in the same level until after one world step (~10 min, see Map.ProgressWorld) has passed. Exhaustible.
---@field private exhaustedEventSets fun(): CS.Barotrauma.Identifier
---@field ConsoleForceBeaconStation CS.Barotrauma.SubmarineInfo
---@field ConsoleForceWreck CS.Barotrauma.SubmarineInfo
---@field ForceThalamus CS.Barotrauma.LevelData.ThalamusSpawn
---@overload fun(locationConnection: CS.Barotrauma.LocationConnection, map: CS.Barotrauma.Map): CS.Barotrauma.LevelData
---@overload fun(element: CS.System.Xml.Linq.XElement, forceDifficulty: (number | nil), clampDifficultyToBiome?: boolean): CS.Barotrauma.LevelData
---@overload fun(location: CS.Barotrauma.Location, map: CS.Barotrauma.Map, difficulty: number): CS.Barotrauma.LevelData
---@overload fun(seed: string, difficulty: number, sizeFactor: number, generationParams: CS.Barotrauma.LevelGenerationParams, biome: CS.Barotrauma.Biome): CS.Barotrauma.LevelData
CS.Barotrauma.LevelData = {}

---@param seed? string
---@param difficulty number | nil
---@param generationParams CS.Barotrauma.LevelGenerationParams
---@param biomeId CS.Barotrauma.Identifier
---@param requireOutpost? boolean
---@param pvpOnly? boolean
---@return CS.Barotrauma.LevelData
function CS.Barotrauma.LevelData.CreateRandom(seed, difficulty, generationParams, biomeId, requireOutpost, pvpOnly) end

--- Marks the event set as "exhausted". Exhausted sets won't appear in the same level until after one world step (~10 min, see Map.ProgressWorld) has passed. Exhaustible.
---@param eventSet CS.Barotrauma.EventSet
function CS.Barotrauma.LevelData.ExhaustEventSet(eventSet) end

---@param location CS.Barotrauma.Location
---@param levelData CS.Barotrauma.LevelData
---@return fun(): CS.Barotrauma.OutpostGenerationParams
function CS.Barotrauma.LevelData.GetSuitableOutpostGenerationParams(location, levelData) end

--- Inclusive (matching the min an max values is accepted).
---@param minDifficulty number
---@param maxDifficulty number
---@return boolean
function CS.Barotrauma.LevelData.IsAllowedDifficulty(minDifficulty, maxDifficulty) end

--- Has the event set been "exhausted"? Exhausted sets won't appear in the same level until after one world step (~10 min, see Map.ProgressWorld) has passed. Exhaustible.
---@param eventSet CS.Barotrauma.EventSet
---@return boolean
function CS.Barotrauma.LevelData.IsEventSetExhausted(eventSet) end

---@param seed string
function CS.Barotrauma.LevelData.ReassignGenerationParams(seed) end

--- Resets all "exhausted" event sets, allowing them to appear in the level again.
function CS.Barotrauma.LevelData.ResetExhaustedEventSets() end

--- Resets the events that have been finished in the level, allowing them (or other events from the same set) to appear again.
function CS.Barotrauma.LevelData.ResetFinishedEvents() end

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.LevelData.Save(parentElement) end

---@enum CS.Barotrauma.LevelData.LevelType
CS.Barotrauma.LevelData.LevelType = {
    LocationConnection = 1,
    Outpost = 2,
}

---@enum CS.Barotrauma.LevelData.ThalamusSpawn
CS.Barotrauma.LevelData.ThalamusSpawn = {
    Random = 0,
    Forced = 1,
    Disabled = 2,
}

---@class CS.Barotrauma.LevelEditorScreen: CS.Barotrauma.EditorScreen
---@field Cam CS.Barotrauma.Camera
---@field private allowInvalidOutpost CS.Barotrauma.GUITickBox
---@field private backgroundCreatureList CS.Barotrauma.GUIListBox
---@field private bottomPanel CS.Barotrauma.GUIFrame
---@field private caveParamsList CS.Barotrauma.GUIListBox
---@field private currentLevelData CS.Barotrauma.LevelData
---@field private cursorLightEnabled CS.Barotrauma.GUITickBox
---@field private editingSprite CS.Barotrauma.Sprite
---@field private editorContainer CS.Barotrauma.GUIListBox
---@field private forceDifficultyInput CS.Barotrauma.GUINumberInput
---@field private leftPanel CS.Barotrauma.GUIFrame
---@field private levelObjectList CS.Barotrauma.GUIListBox
---@field private lightingEnabled CS.Barotrauma.GUITickBox
---@field private mirrorLevel CS.Barotrauma.GUITickBox
---@field private outpostParamsList CS.Barotrauma.GUIListBox
---@field private paramsList CS.Barotrauma.GUIListBox
---@field private pointerLightSource CS.Barotrauma.Lights.LightSource
---@field private prevResolution CS.Microsoft.Xna.Framework.Point
---@field private rightPanel CS.Barotrauma.GUIFrame
---@field private ruinParamsList CS.Barotrauma.GUIListBox
---@field private seedBox CS.Barotrauma.GUITextBox
---@field private selectedBackgroundCreature CS.Barotrauma.BackgroundCreaturePrefab
---@field private selectedBeaconStationDropdown CS.Barotrauma.GUIDropDown
---@field private selectedLevelObject CS.Barotrauma.LevelObjectPrefab
---@field private selectedOutpostGenerationParams CS.Barotrauma.OutpostGenerationParams
---@field private selectedParams CS.Barotrauma.LevelGenerationParams
---@field private selectedRuinGenerationParams CS.Barotrauma.RuinGeneration.RuinGenerationParams
---@field private selectedSubDropDown CS.Barotrauma.GUIDropDown
---@field private selectedWreckDropdown CS.Barotrauma.GUIDropDown
---@field private spriteEditDoneButton CS.Barotrauma.GUIButton
---@field private topPanel CS.Barotrauma.GUIFrame
---@field private tunnelDebugColors CS.Microsoft.Xna.Framework.Color[]
---@overload fun(): CS.Barotrauma.LevelEditorScreen
CS.Barotrauma.LevelEditorScreen = {}

function CS.Barotrauma.LevelEditorScreen.AddToGUIUpdateList() end

---@private
---@param backgroundCreaturePrefab CS.Barotrauma.BackgroundCreaturePrefab
function CS.Barotrauma.LevelEditorScreen.CreateBackgroundCreatureEditor(backgroundCreaturePrefab) end

---@private
---@param caveGenerationParams CS.Barotrauma.CaveGenerationParams
function CS.Barotrauma.LevelEditorScreen.CreateCaveParamsEditor(caveGenerationParams) end

---@private
---@param levelObjectPrefab CS.Barotrauma.LevelObjectPrefab
function CS.Barotrauma.LevelEditorScreen.CreateLevelObjectEditor(levelObjectPrefab) end

---@private
---@param outpostGenerationParams CS.Barotrauma.OutpostGenerationParams
function CS.Barotrauma.LevelEditorScreen.CreateOutpostGenerationParamsEditor(outpostGenerationParams) end

---@private
function CS.Barotrauma.LevelEditorScreen.CreateUI() end

---@protected
function CS.Barotrauma.LevelEditorScreen.DeselectEditorSpecific() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.LevelEditorScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
function CS.Barotrauma.LevelEditorScreen.RefreshSubmarineSelectionDropdowns() end

---@private
---@param forceCreate? boolean
function CS.Barotrauma.LevelEditorScreen.RefreshUI(forceCreate) end

function CS.Barotrauma.LevelEditorScreen.Select() end

---@private
---@param genParams CS.Barotrauma.LevelGenerationParams
function CS.Barotrauma.LevelEditorScreen.Serialize(genParams) end

---@private
function CS.Barotrauma.LevelEditorScreen.SerializeAll() end

---@private
---@param element CS.Barotrauma.GUIComponent
---@param commonness number
function CS.Barotrauma.LevelEditorScreen.SetElementColorBasedOnCommonness(element, commonness) end

---@private
---@param levelData CS.Barotrauma.LevelData
function CS.Barotrauma.LevelEditorScreen.SortBackgroundCreaturesList(levelData) end

---@private
---@param levelData CS.Barotrauma.LevelData
function CS.Barotrauma.LevelEditorScreen.SortLevelObjectsList(levelData) end

---@param amountOfLevelsToGenerate integer
function CS.Barotrauma.LevelEditorScreen.TestLevelGenerationForErrors(amountOfLevelsToGenerate) end

---@param deltaTime number
function CS.Barotrauma.LevelEditorScreen.Update(deltaTime) end

---@private
function CS.Barotrauma.LevelEditorScreen.UpdateBackgroundCreatureList() end

---@private
function CS.Barotrauma.LevelEditorScreen.UpdateCaveParamsList() end

---@private
function CS.Barotrauma.LevelEditorScreen.UpdateLevelObjectsList() end

---@private
function CS.Barotrauma.LevelEditorScreen.UpdateOutpostParamsList() end

---@private
function CS.Barotrauma.LevelEditorScreen.UpdateParamsList() end

---@private
function CS.Barotrauma.LevelEditorScreen.UpdateRuinParamsList() end

---@class CS.Barotrauma.LevelEditorScreen.Wizard
---@field Instance CS.Barotrauma.LevelEditorScreen.Wizard
---@field private newPrefab CS.Barotrauma.LevelObjectPrefab
---@field private instance CS.Barotrauma.LevelEditorScreen.Wizard
---@overload fun(): CS.Barotrauma.LevelEditorScreen.Wizard
CS.Barotrauma.LevelEditorScreen.Wizard = {}

function CS.Barotrauma.LevelEditorScreen.Wizard.AddToGUIUpdateList() end

---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.LevelEditorScreen.Wizard.Create() end

---@class CS.Barotrauma.LevelGenerationParametersFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.LevelGenerationParametersFile
CS.Barotrauma.LevelGenerationParametersFile = {}

---@private
---@param element CS.Barotrauma.ContentXElement
---@param isOverride boolean
function CS.Barotrauma.LevelGenerationParametersFile.LoadBiomes(element, isOverride) end

function CS.Barotrauma.LevelGenerationParametersFile.LoadFile() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param isOverride boolean
function CS.Barotrauma.LevelGenerationParametersFile.LoadLevelGenerationParams(element, isOverride) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param overridePropagation boolean
function CS.Barotrauma.LevelGenerationParametersFile.LoadSubElements(element, overridePropagation) end

function CS.Barotrauma.LevelGenerationParametersFile.Sort() end

function CS.Barotrauma.LevelGenerationParametersFile.UnloadFile() end

---@class CS.Barotrauma.LevelGenerationParams: CS.Barotrauma.PrefabWithUintIdentifier
---@field AbyssIslandCaveProbability number
---@field AbyssIslandCount integer
---@field AbyssIslandSizeMax CS.Microsoft.Xna.Framework.Point
---@field AbyssIslandSizeMin CS.Microsoft.Xna.Framework.Point
---@field AbyssResourceClustersMax integer
---@field AbyssResourceClustersMin integer
---@field AmbientLightColor CS.Microsoft.Xna.Framework.Color
---@field BackgroundColor CS.Microsoft.Xna.Framework.Color
---@field BackgroundCreatureAmount integer
---@field BackgroundSprite CS.Barotrauma.Sprite
---@field BackgroundTextureColor CS.Microsoft.Xna.Framework.Color
---@field BackgroundTopSprite CS.Barotrauma.Sprite
---@field BottomHoleProbability number
---@field CaveCount integer
---@field CaveResourceIntervalRange CS.Microsoft.Xna.Framework.Point
---@field CaveResourceSpawnChance number
---@field CellIrregularity number
---@field CellRoundingAmount number
---@field CellSubdivisionLength integer
---@field Commonness number
---@field CreateHoleNextToEnd boolean
---@field CreateHoleToAbyss boolean
---@field Description CS.Barotrauma.LocalizedString
---@field DestructibleWallEdgeSprite CS.Barotrauma.Sprite
---@field DestructibleWallSprite CS.Barotrauma.Sprite
---@field DisplayName CS.Barotrauma.LocalizedString
---@field EndPosition CS.Microsoft.Xna.Framework.Vector2
---@field FlashColor CS.Microsoft.Xna.Framework.Color
---@field FlashInterval CS.Microsoft.Xna.Framework.Vector2
---@field FlashSound CS.Barotrauma.Sounds.Sound
---@field FloatingIceChunkCount integer
---@field ForceBeaconStation string
---@field ForceOutpostPosition CS.Microsoft.Xna.Framework.Vector2
---@field Height integer
---@field HuskProbability number
---@field IceSpireCount integer
---@field InitialDepthMax integer
---@field InitialDepthMin integer
---@field IsPvPLevel boolean
---@field IslandCount integer
---@field ItemCount integer
---@field LevelObjectAmount integer
---@field MainPathNodeIntervalRange CS.Microsoft.Xna.Framework.Point
---@field MainPathVariance number
---@field MaxCorpseCount integer
---@field MaxLevelDifficulty number
---@field MaxRuinCount integer
---@field MaxWidth integer
---@field MaxWreckCount integer
---@field MinCorpseCount integer
---@field MinLevelDifficulty number
---@field MinRuinCount integer
---@field MinSideTunnelRadius CS.Microsoft.Xna.Framework.Point
---@field MinTunnelRadius integer
---@field MinWidth integer
---@field MinWreckCount integer
---@field MountainCountMax integer
---@field MountainCountMin integer
---@field MountainHeightMax integer
---@field MountainHeightMin integer
---@field Name string
---@field NoLevelGeometry boolean
---@field OldIdentifier CS.Barotrauma.Identifier
---@field PlayNoiseLoopInOutpostLevel boolean
---@field ResourceClusterSizeRange CS.Microsoft.Xna.Framework.Point
---@field ResourceIntervalRange CS.Microsoft.Xna.Framework.Point
---@field ResourceSpawnChance number
---@field RuinCount integer
---@field RuinSpawnProbability number
---@field SeaFloorDepth integer
---@field SeaFloorVariance integer
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SideTunnelCount CS.Microsoft.Xna.Framework.Point
---@field SideTunnelVariance number
---@field StartPosition CS.Microsoft.Xna.Framework.Vector2
---@field ThalamusProbability number
---@field TransitionFromPreviousBiome boolean
---@field Type CS.Barotrauma.LevelData.LevelType
---@field VoronoiSiteInterval CS.Microsoft.Xna.Framework.Point
---@field VoronoiSiteVariance CS.Microsoft.Xna.Framework.Point
---@field WallColor CS.Microsoft.Xna.Framework.Color
---@field WallEdgeExpandInwardsAmount number
---@field WallEdgeExpandOutwardsAmount number
---@field WallEdgeSprite CS.Barotrauma.Sprite
---@field WallEdgeTextureWidth number
---@field WallSprite CS.Barotrauma.Sprite
---@field WallSpriteDestroyed CS.Barotrauma.Sprite
---@field WallTextureExpandInwardsAmount number
---@field WallTextureSize number
---@field WaterAmbienceVolume number
---@field WaterParticleColor CS.Microsoft.Xna.Framework.Color
---@field WaterParticleScale number
---@field WaterParticleVelocity CS.Microsoft.Xna.Framework.Vector2
---@field WaterParticles CS.Barotrauma.Sprite
---@field WreckFloodingHullMaxWaterPercentage number
---@field WreckFloodingHullMinWaterPercentage number
---@field WreckHullFloodingChance number
---@field AllowedBiomeIdentifiers fun(): CS.Barotrauma.Identifier
---@field AnyBiomeAllowed boolean
---@field private bottomHoleProbability number
---@field private caveCount integer
---@field private cellIrregularity number
---@field private cellRoundingAmount number
---@field private cellSubdivisionLength integer
---@field private endPosition CS.Microsoft.Xna.Framework.Vector2
---@field private forceOutpostPosition CS.Microsoft.Xna.Framework.Vector2
---@field private height integer
---@field private initialDepthMax integer
---@field private initialDepthMin integer
---@field private mainPathNodeIntervalRange CS.Microsoft.Xna.Framework.Point
---@field private maxWidth integer
---@field private minWidth integer
---@field private mountainCountMax integer
---@field private mountainCountMin integer
---@field private mountainHeightMax integer
---@field private mountainHeightMin integer
---@field private seaFloorBaseDepth integer
---@field private seaFloorVariance integer
---@field private startPosition CS.Microsoft.Xna.Framework.Vector2
---@field private voronoiSiteInterval CS.Microsoft.Xna.Framework.Point
---@field private voronoiSiteVariance CS.Microsoft.Xna.Framework.Point
---@field private waterParticleScale number
---@field private waterParticleVelocity CS.Microsoft.Xna.Framework.Vector2
---@field LevelParams fun(): CS.Barotrauma.LevelGenerationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.LevelGenerationParametersFile): CS.Barotrauma.LevelGenerationParams
CS.Barotrauma.LevelGenerationParams = {}

function CS.Barotrauma.LevelGenerationParams.CheckValidity() end

function CS.Barotrauma.LevelGenerationParams.Dispose() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelGenerationParams.DrawBackgrounds(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param offset CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LevelGenerationParams.DrawWaterParticles(spriteBatch, cam, offset) end

---@return integer
function CS.Barotrauma.LevelGenerationParams.GetMaxRuinCount() end

---@param seed string
---@param type CS.Barotrauma.LevelData.LevelType
---@param difficulty number
---@param biomeId CS.Barotrauma.Identifier
---@param pvpOnly? boolean
---@param biomeTransition? boolean
---@return CS.Barotrauma.LevelGenerationParams
function CS.Barotrauma.LevelGenerationParams.GetRandom(seed, type, difficulty, biomeId, pvpOnly, biomeTransition) end

---@param offset CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LevelGenerationParams.UpdateWaterParticleOffset(offset, velocity, deltaTime) end

---@return boolean
function CS.Barotrauma.LevelGenerationParams.UseRandomRuinCount() end

---@class CS.Barotrauma.LevelObject
---@field private ["Barotrauma.ISpatialEntity.Position"] CS.Microsoft.Xna.Framework.Vector2
---@field CanBeVisible boolean
---@field CurrentScale CS.Microsoft.Xna.Framework.Vector2
---@field CurrentSpriteDeformation CS.Microsoft.Xna.Framework.Vector2[]
---@field Health number
---@field LightSourceTriggers CS.Barotrauma.LevelTrigger[]
---@field LightSources CS.Barotrauma.Lights.LightSource[]
---@field Name string
---@field NeedsNetworkSyncing boolean
---@field NeedsUpdate boolean
---@field ParticleEmitterTriggers CS.Barotrauma.LevelTrigger[]
---@field ParticleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field PhysicsBody CS.Barotrauma.PhysicsBody
---@field Position CS.Microsoft.Xna.Framework.Vector3
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SonarRadius number
---@field SoundChannels CS.Barotrauma.Sounds.SoundChannel[]
---@field SoundTriggers CS.Barotrauma.LevelTrigger[]
---@field Sounds CS.Barotrauma.RoundSound[]
---@field Sprite CS.Barotrauma.Sprite
---@field Submarine CS.Barotrauma.Submarine
---@field Triggers CS.Barotrauma.LevelTrigger[]
---@field VisibleOnSonar boolean
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field ActivePrefab CS.Barotrauma.LevelObjectPrefab
---@field CurrentRotation number
---@field CurrentScaleOscillation CS.Microsoft.Xna.Framework.Vector2
---@field CurrentSwingAmount number
---@field NetworkUpdateTimer number
---@field ParentCave CS.Barotrauma.Level.Cave
---@field Prefab CS.Barotrauma.LevelObjectPrefab
---@field Rotation number
---@field Scale number
---@field ScaleOscillateTimer number
---@field SwingTimer number
---@field private spriteDeformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field private spriteIndex integer
---@field protected tookDamage boolean
---@overload fun(prefab: CS.Barotrauma.LevelObjectPrefab, position: CS.Microsoft.Xna.Framework.Vector3, scale: number, rotation?: number): CS.Barotrauma.LevelObject
CS.Barotrauma.LevelObject = {}

---@param damage number
---@param deltaTime number
---@param attacker CS.Barotrauma.Entity
---@param isNetworkEvent? boolean
---@overload fun(attacker: CS.Barotrauma.Character, worldPosition: CS.Microsoft.Xna.Framework.Vector2, attack: CS.Barotrauma.Attack, impulseDirection: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, playSound?: boolean): CS.Barotrauma.AttackResult
function CS.Barotrauma.LevelObject.AddDamage(damage, deltaTime, attacker, isNetworkEvent) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LevelObject.ClientRead(msg) end

---@private
function CS.Barotrauma.LevelObject.InitProjSpecific() end

---@param localPosition CS.Microsoft.Xna.Framework.Vector2
---@param swingState? number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LevelObject.LocalToWorld(localPosition, swingState) end

function CS.Barotrauma.LevelObject.Remove() end

---@private
function CS.Barotrauma.LevelObject.RemoveProjSpecific() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.LevelObject.ServerWrite(msg, c) end

---@return string
function CS.Barotrauma.LevelObject.ToString() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelObject.Update(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.LevelObject.UpdateDeformations(deltaTime) end

---@private
---@param positionalDeformation CS.Barotrauma.SpriteDeformations.PositionalDeformation
---@param deltaTime number
function CS.Barotrauma.LevelObject.UpdatePositionalDeformation(positionalDeformation, deltaTime) end

---@class CS.Barotrauma.LevelObjectManager: CS.Barotrauma.Entity
---@field GlobalForceDecreaseTimer number
---@field ForceRefreshVisibleObjects boolean
---@field private NextRefreshTime number
---@field private allVisibleObjects fun(): CS.Barotrauma.ILevelRenderableObject
---@field private currentGridIndices CS.Microsoft.Xna.Framework.Rectangle
---@field private objectGrid CS.Barotrauma.LevelObject[][]
---@field private objects CS.Barotrauma.LevelObject[]
---@field private updateableObjects CS.Barotrauma.LevelObject[]
---@field private visibleObjectsBack CS.Barotrauma.ILevelRenderableObject[]
---@field private visibleObjectsFront CS.Barotrauma.ILevelRenderableObject[]
---@field private visibleObjectsMid CS.Barotrauma.ILevelRenderableObject[]
---@field private GridSize integer
---@field private MaxVisibleObjects integer
---@field ParallaxStrength number
---@field private objectsInRange fun(): CS.Barotrauma.LevelObject
---@overload fun(): CS.Barotrauma.LevelObjectManager
CS.Barotrauma.LevelObjectManager = {}

---@private
---@param newObject CS.Barotrauma.LevelObject
---@param level CS.Barotrauma.Level
function CS.Barotrauma.LevelObjectManager.AddObject(newObject, level) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.LevelObjectManager.ClientEventRead(msg, sendingTime) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param backgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
---@param objectList CS.Barotrauma.ILevelRenderableObject[]
function CS.Barotrauma.LevelObjectManager.DrawObjects(spriteBatch, cam, backgroundCreatureManager, objectList) end

--- Draw the objects behind the level walls
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param backgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelObjectManager.DrawObjectsBack(spriteBatch, backgroundCreatureManager, cam) end

--- Draw the objects in front of the level walls and characters
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param backgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelObjectManager.DrawObjectsFront(spriteBatch, backgroundCreatureManager, cam) end

--- Draw the objects in front of the level walls, but behind characters
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param backgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelObjectManager.DrawObjectsMid(spriteBatch, backgroundCreatureManager, cam) end

---@return fun(): CS.Barotrauma.LevelObject
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, radius: number): fun(): CS.Barotrauma.LevelObject
function CS.Barotrauma.LevelObjectManager.GetAllObjects() end

--- Returns all visible objects, but not in order, because internally uses a HashSet.
---@return fun(): CS.Barotrauma.ILevelRenderableObject
function CS.Barotrauma.LevelObjectManager.GetAllVisibleObjects() end

---@private
---@param cells fun(): CS.Voronoi2.VoronoiCell
---@param spawnPosType CS.Barotrauma.LevelObjectPrefab.SpawnPosType
---@return CS.Barotrauma.LevelObjectManager.SpawnPosition[]
function CS.Barotrauma.LevelObjectManager.GetAvailableSpawnPositions(cells, spawnPosType) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.LevelObjectManager.GetGridIndices(worldPosition) end

---@private
---@param level CS.Barotrauma.Level
---@param availablePrefabs CS.Barotrauma.LevelObjectPrefab[]
---@return CS.Barotrauma.LevelObjectPrefab
---@overload fun(caveParams: CS.Barotrauma.CaveGenerationParams, availablePrefabs: CS.Barotrauma.LevelObjectPrefab[], requireCaveSpecificOverride: boolean): CS.Barotrauma.LevelObjectPrefab
function CS.Barotrauma.LevelObjectManager.GetRandomPrefab(level, availablePrefabs) end

---@private
---@param triggeredObject CS.Barotrauma.LevelObject
---@param trigger CS.Barotrauma.LevelTrigger
---@param triggerer CS.Barotrauma.Entity
function CS.Barotrauma.LevelObjectManager.OnObjectTriggered(triggeredObject, trigger, triggerer) end

---@param level CS.Barotrauma.Level
---@param cave CS.Barotrauma.Level.Cave
---@param nestPosition CS.Microsoft.Xna.Framework.Vector2
---@param nestRadius number
---@param objectAmount integer
function CS.Barotrauma.LevelObjectManager.PlaceNestObjects(level, cave, nestPosition, nestRadius, objectAmount) end

---@private
---@param prefab CS.Barotrauma.LevelObjectPrefab
---@param spawnPosition CS.Barotrauma.LevelObjectManager.SpawnPosition
---@param level CS.Barotrauma.Level
---@param parentCave CS.Barotrauma.Level.Cave
function CS.Barotrauma.LevelObjectManager.PlaceObject(prefab, spawnPosition, level, parentCave) end

---@param level CS.Barotrauma.Level
---@param amount integer
function CS.Barotrauma.LevelObjectManager.PlaceObjects(level, amount) end

--- Checks which level objects are in camera view and adds them to the visibleObjects lists
---@private
---@param currentIndices CS.Microsoft.Xna.Framework.Rectangle
---@param backgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
---@param zoom number
function CS.Barotrauma.LevelObjectManager.RefreshVisibleObjects(currentIndices, backgroundCreatureManager, zoom) end

function CS.Barotrauma.LevelObjectManager.Remove() end

---@private
function CS.Barotrauma.LevelObjectManager.RemoveProjSpecific() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.LevelObjectManager.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelObjectManager.Update(deltaTime, cam) end

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelObjectManager.UpdateProjSpecific(deltaTime, cam) end

---@class CS.Barotrauma.LevelObjectManager.EventData
---@field LevelObject CS.Barotrauma.LevelObject
---@overload fun(levelObject: CS.Barotrauma.LevelObject): CS.Barotrauma.LevelObjectManager.EventData
CS.Barotrauma.LevelObjectManager.EventData = {}

---@class CS.Barotrauma.LevelObjectManager.SpawnPosition
---@field Alignment CS.Barotrauma.Alignment
---@field GraphEdge CS.Voronoi2.GraphEdge
---@field Length number
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@field SpawnPosTypes CS.Barotrauma.LevelObjectPrefab.SpawnPosType[]
---@field private noiseVal number
---@overload fun(graphEdge: CS.Voronoi2.GraphEdge, normal: CS.Microsoft.Xna.Framework.Vector2, spawnPosType: CS.Barotrauma.LevelObjectPrefab.SpawnPosType, alignment: CS.Barotrauma.Alignment): CS.Barotrauma.LevelObjectManager.SpawnPosition
---@overload fun(graphEdge: CS.Voronoi2.GraphEdge, normal: CS.Microsoft.Xna.Framework.Vector2, spawnPosTypes: (fun(): CS.Barotrauma.LevelObjectPrefab.SpawnPosType), alignment: CS.Barotrauma.Alignment): CS.Barotrauma.LevelObjectManager.SpawnPosition
CS.Barotrauma.LevelObjectManager.SpawnPosition = {}

---@param prefab CS.Barotrauma.LevelObjectPrefab
---@return number
function CS.Barotrauma.LevelObjectManager.SpawnPosition.GetSpawnProbability(prefab) end

---@class CS.Barotrauma.LevelObjectPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field AlignWithSurface boolean
--- Which sides of a wall the object can appear on.
---@field Alignment CS.Barotrauma.Alignment
---@field AllowAtEnd boolean
---@field AllowAtStart boolean
---@field ChildObjects CS.Barotrauma.LevelObjectPrefab.ChildObject[]
---@field ClusteringAmount number
---@field ClusteringGroup number
---@field Commonness number
---@field Config CS.System.Xml.Linq.XElement
---@field DeformableSprite CS.Barotrauma.DeformableSprite
---@field DepthRange CS.Microsoft.Xna.Framework.Vector2
---@field EmitterPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field FadeOutDepth number
---@field Health number
---@field HideWhenBroken boolean
---@field LightSourceParams CS.Barotrauma.Lights.LightSourceParams[]
---@field LightSourceTriggerIndex integer[]
---@field MaxCount integer
---@field MaxSize number
---@field MinSize number
---@field MinSurfaceWidth number
---@field Name string
--- A list of prefabs whose properties override this one's properties when a trigger is active. E.g. if a trigger in the index 1 of the trigger list is active, the properties in index 1 in this list are used (unless it's null)
---@field OverrideProperties CS.Barotrauma.LevelObjectPrefab[]
---@field ParticleEmitterPrefabs CS.Barotrauma.Particles.ParticleEmitterPrefab[]
---@field ParticleEmitterTriggerIndex integer[]
---@field PhysicsBodyElement CS.System.Xml.Linq.XElement
---@field PhysicsBodyTriggerIndex integer
---@field RandomOffset CS.Microsoft.Xna.Framework.Vector2
---@field RandomRotation CS.Microsoft.Xna.Framework.Vector2
---@field RandomRotationRad CS.Microsoft.Xna.Framework.Vector2
---@field ScaleOscillation CS.Microsoft.Xna.Framework.Vector2
---@field ScaleOscillationFrequency number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SonarDisruption number
---@field Sounds CS.Barotrauma.LevelObjectPrefab.SoundConfig[]
---@field SpawnPos CS.Barotrauma.LevelObjectPrefab.SpawnPosType
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
--- Only used for editing sprite deformation parameters. The actual LevelObjects use separate SpriteDeformation instances.
---@field SpriteDeformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field SpriteSpecificPhysicsBodyElements table<CS.Barotrauma.Sprite, CS.System.Xml.Linq.XElement>
---@field Sprites CS.Barotrauma.Sprite[]
---@field SwingAmount number
---@field SwingAmountRad number
---@field SwingFrequency number
---@field TakeLevelWallDamage boolean
---@field LevelTriggerElements CS.Barotrauma.ContentXElement[]
--- Overrides the commonness of the object in a specific level type. Key = name of the level type, value = commonness in that level type.
---@field OverrideCommonness table<CS.Barotrauma.Identifier, number>
---@field private randomRotation CS.Microsoft.Xna.Framework.Vector2
---@field private swingAmount number
---@field Prefabs fun(): CS.Barotrauma.LevelObjectPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.LevelObjectPrefabsFile, identifierOverride: CS.Barotrauma.Identifier): CS.Barotrauma.LevelObjectPrefab
CS.Barotrauma.LevelObjectPrefab = {}

function CS.Barotrauma.LevelObjectPrefab.Dispose() end

---@param levelData CS.Barotrauma.LevelData
---@return number
---@overload fun(generationParams: CS.Barotrauma.CaveGenerationParams, requireCaveSpecificOverride?: boolean): number
function CS.Barotrauma.LevelObjectPrefab.GetCommonness(levelData) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.LevelObjectPrefab.InitProjSpecific(element) end

---@private
---@param file CS.Barotrauma.LevelObjectPrefabsFile
---@param element CS.Barotrauma.ContentXElement
---@param parentTriggerIndex integer
function CS.Barotrauma.LevelObjectPrefab.LoadElements(file, element, parentTriggerIndex) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parentTriggerIndex integer
function CS.Barotrauma.LevelObjectPrefab.LoadElementsProjSpecific(element, parentTriggerIndex) end

---@param identifierOverride CS.Barotrauma.Identifier
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.LevelObjectPrefab.ParseIdentifier(identifierOverride, element) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.LevelObjectPrefab.Save(element) end

---@return string
function CS.Barotrauma.LevelObjectPrefab.ToString() end

---@class CS.Barotrauma.LevelObjectPrefab.ChildObject
---@field AllowedNames string[]
---@field MaxCount integer
---@field MinCount integer
---@overload fun(): CS.Barotrauma.LevelObjectPrefab.ChildObject
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.LevelObjectPrefab.ChildObject
CS.Barotrauma.LevelObjectPrefab.ChildObject = {}

---@class CS.Barotrauma.LevelObjectPrefab.SoundConfig
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field SoundElement CS.Barotrauma.ContentXElement
---@field TriggerIndex integer
---@overload fun(element: CS.Barotrauma.ContentXElement, triggerIndex: integer): CS.Barotrauma.LevelObjectPrefab.SoundConfig
CS.Barotrauma.LevelObjectPrefab.SoundConfig = {}

---@enum CS.Barotrauma.LevelObjectPrefab.SpawnPosType
CS.Barotrauma.LevelObjectPrefab.SpawnPosType = {
    None = 0,
    MainPathWall = 1,
    SidePathWall = 2,
    CaveWall = 4,
    Wall = 7,
    NestWall = 8,
    RuinWall = 16,
    SeaFloor = 32,
    MainPath = 64,
    LevelStart = 128,
    LevelEnd = 256,
    OutpostWall = 512,
}

---@class CS.Barotrauma.LevelObjectPrefabsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.LevelObjectPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.LevelObjectPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.LevelObjectPrefabsFile
CS.Barotrauma.LevelObjectPrefabsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.LevelObjectPrefab
function CS.Barotrauma.LevelObjectPrefabsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LevelObjectPrefabsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LevelObjectPrefabsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.LevelRenderer
---@field ChromaticAberrationStrength number
---@field CollapseEffectOrigin CS.Microsoft.Xna.Framework.Vector2
---@field CollapseEffectStrength number
---@field FlashColor CS.Microsoft.Xna.Framework.Color
---@field private chromaticAberrationStrength number
---@field private cullNone CS.Microsoft.Xna.Framework.Graphics.RasterizerState
---@field private flashCooldown number
---@field private flashTimer number
---@field private level CS.Barotrauma.Level
---@field private vertexBuffers CS.Barotrauma.LevelWallVertexBuffer[]
---@field private waterParticleOffset CS.Microsoft.Xna.Framework.Vector2
---@field private waterParticleVelocity CS.Microsoft.Xna.Framework.Vector2
---@field private wallCenterEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@field private wallEdgeEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@field private wallInnerEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@overload fun(level: CS.Barotrauma.Level): CS.Barotrauma.LevelRenderer
CS.Barotrauma.LevelRenderer = {}

function CS.Barotrauma.LevelRenderer.Dispose() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param backgroundSpriteManager CS.Barotrauma.LevelObjectManager
---@param backgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
---@param particleManager CS.Barotrauma.Particles.ParticleManager
function CS.Barotrauma.LevelRenderer.DrawBackground(spriteBatch, cam, backgroundSpriteManager, backgroundCreatureManager, particleManager) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelRenderer.DrawDebugOverlay(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param backgroundCreatureManager CS.Barotrauma.BackgroundCreatureManager
---@param backgroundSpriteManager CS.Barotrauma.LevelObjectManager
function CS.Barotrauma.LevelRenderer.DrawForeground(spriteBatch, cam, backgroundCreatureManager, backgroundSpriteManager) end

function CS.Barotrauma.LevelRenderer.Flash() end

---@param vertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionTexture[]
---@param color CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
function CS.Barotrauma.LevelRenderer.GetColoredVertices(vertices, color) end

function CS.Barotrauma.LevelRenderer.ReloadTextures() end

---@param graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelRenderer.RenderWalls(graphicsDevice, cam) end

---@param wallVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@param wallEdgeVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@param wallInnerVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColor[]
---@param wallTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@param edgeTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.LevelRenderer.SetVertices(wallVertices, wallEdgeVertices, wallInnerVertices, wallTexture, edgeTexture) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.LevelRenderer.Update(deltaTime, cam) end

---@class CS.Barotrauma.LevelTrigger
---@field ColliderRadius number
---@field Force CS.Microsoft.Xna.Framework.Vector2
--- does the force diminish by distance
---@field ForceFalloff boolean
---@field ForceFluctuationInterval number
---@field ForceFluctuationStrength number
---@field ForceMode CS.Barotrauma.LevelTrigger.TriggerForceMode
--- Stop applying forces to objects if they're moving faster than this
---@field ForceVelocityLimit number
---@field GlobalForceDecreaseInterval number
---@field InfectIdentifier CS.Barotrauma.Identifier
---@field InfectionChance number
---@field IsTriggered boolean
---@field NeedsNetworkSyncing boolean
---@field PhysicsBody CS.Barotrauma.PhysicsBody
---@field Rotation number
---@field StatusEffects fun(): CS.Barotrauma.StatusEffect
---@field TriggerOthersDistance number
---@field TriggererPosition table<CS.Barotrauma.Entity, CS.Microsoft.Xna.Framework.Vector2>
---@field Triggerers fun(): CS.Barotrauma.Entity
---@field UseNetworkSyncing boolean
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field OnTriggered fun(arg1: CS.Barotrauma.LevelTrigger, arg2: CS.Barotrauma.Entity)
---@field ParentTrigger CS.Barotrauma.LevelTrigger
---@field private allowedOtherTriggerTags fun(): string
--- Attacks applied to entities that are inside the trigger
---@field private attacks CS.Barotrauma.Attack[]
---@field private cameraShake number
---@field private conditionals CS.Barotrauma.PropertyConditional.LogicalComparison
---@field private currentForceFluctuation number
---@field private forceFluctuationTimer number
---@field private forceMode CS.Barotrauma.LevelTrigger.TriggerForceMode
---@field private randomTriggerInterval number
---@field private randomTriggerProbability number
---@field private randomTriggerTimer number
--- Effects applied to entities that are inside the trigger
---@field private statusEffects CS.Barotrauma.StatusEffect[]
--- How long the trigger stays in the triggered state after triggerers have left
---@field private stayTriggeredDelay number
---@field private tags fun(): string
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private triggerOnce boolean
---@field private triggerSpeciesOrGroup CS.Barotrauma.Identifier
---@field private triggeredBy CS.Barotrauma.LevelTrigger.TriggererType
---@field private triggeredOnce boolean
---@field private triggeredTimer number
---@field private triggerers fun(): CS.Barotrauma.Entity
---@field private unrotatedForce CS.Microsoft.Xna.Framework.Vector2
---@field private worldPosition CS.Microsoft.Xna.Framework.Vector2
---@field private triggerersToRemove CS.Barotrauma.Entity[]
---@overload fun(element: CS.Barotrauma.ContentXElement, position: CS.Microsoft.Xna.Framework.Vector2, rotation: number, scale?: number, parentDebugName?: string): CS.Barotrauma.LevelTrigger
CS.Barotrauma.LevelTrigger = {}

---@param attacks CS.Barotrauma.Attack[]
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@overload fun(attacks: CS.Barotrauma.Attack[], damageable: CS.Barotrauma.IDamageable, worldPosition: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number)
function CS.Barotrauma.LevelTrigger.ApplyAttacks(attacks, worldPosition, deltaTime) end

---@private
---@param body CS.Barotrauma.PhysicsBody
function CS.Barotrauma.LevelTrigger.ApplyForce(body) end

---@param statusEffects CS.Barotrauma.StatusEffect[]
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param triggerer CS.Barotrauma.Entity
---@param deltaTime number
---@param targets CS.Barotrauma.ISerializableEntity[]
---@param targetItem CS.Barotrauma.Item
function CS.Barotrauma.LevelTrigger.ApplyStatusEffects(statusEffects, worldPosition, triggerer, deltaTime, targets, targetItem) end

---@private
function CS.Barotrauma.LevelTrigger.CalculateDirectionalForce() end

--- Are there any active contacts between the physics body and the target entity
---@param triggerBody CS.Barotrauma.PhysicsBody
---@param targetEntity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.LevelTrigger.CheckContactsForEntity(triggerBody, targetEntity) end

--- Checks whether any fixture of the trigger body is in contact with any fixture belonging to the physics bodies of separatingEntity
---@param triggerBody CS.Barotrauma.PhysicsBody
---@param separatingFixture CS.FarseerPhysics.Dynamics.Fixture
---@param separatingEntity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.LevelTrigger.CheckContactsForOtherFixtures(triggerBody, separatingFixture, separatingEntity) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.LevelTrigger.ClientRead(msg) end

---@param triggeredBy CS.Barotrauma.LevelTrigger.TriggererType
---@return CS.FarseerPhysics.Dynamics.Category
function CS.Barotrauma.LevelTrigger.GetCollisionCategories(triggeredBy) end

---@param triggererBody CS.Barotrauma.PhysicsBody
---@param triggerBody CS.Barotrauma.PhysicsBody
---@param colliderRadius number
---@return number
function CS.Barotrauma.LevelTrigger.GetDistanceFactor(triggererBody, triggerBody, colliderRadius) end

---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@return CS.Barotrauma.Entity
function CS.Barotrauma.LevelTrigger.GetEntity(fixture) end

---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(viewPosition: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.LevelTrigger.GetWaterFlowVelocity() end

---@param entity CS.Barotrauma.Entity
---@param triggeredBy CS.Barotrauma.LevelTrigger.TriggererType
---@param triggerSpeciesOrGroup CS.Barotrauma.Identifier
---@param conditionals CS.Barotrauma.PropertyConditional.LogicalComparison
---@param mustBeOnSpecificSub CS.System.ValueTuple<boolean, CS.Barotrauma.Submarine>
---@param mustBeOutside? boolean
---@return boolean
function CS.Barotrauma.LevelTrigger.IsTriggeredByEntity(entity, triggeredBy, triggerSpeciesOrGroup, conditionals, mustBeOnSpecificSub, mustBeOutside) end

---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
---@param triggerOnce boolean
---@param attacks CS.Barotrauma.Attack[]
function CS.Barotrauma.LevelTrigger.LoadAttack(element, parentDebugName, triggerOnce, attacks) end

---@param statusEffects CS.Barotrauma.StatusEffect[]
---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
function CS.Barotrauma.LevelTrigger.LoadStatusEffect(statusEffects, element, parentDebugName) end

--- Another trigger was triggered, check if this one should react to it
---@param otherTrigger CS.Barotrauma.LevelTrigger
---@param triggerer CS.Barotrauma.Entity
function CS.Barotrauma.LevelTrigger.OtherTriggered(otherTrigger, triggerer) end

---@private
---@param fixtureA CS.FarseerPhysics.Dynamics.Fixture
---@param fixtureB CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.LevelTrigger.PhysicsBody_OnCollision(fixtureA, fixtureB, contact) end

---@private
---@param fixtureA CS.FarseerPhysics.Dynamics.Fixture
---@param fixtureB CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
function CS.Barotrauma.LevelTrigger.PhysicsBody_OnSeparation(fixtureA, fixtureB, contact) end

---@param physicsBody CS.Barotrauma.PhysicsBody
---@param triggerers fun(): CS.Barotrauma.Entity
function CS.Barotrauma.LevelTrigger.RemoveInActiveTriggerers(physicsBody, triggerers) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.LevelTrigger.ServerWrite(msg, c) end

---@param deltaTime number
function CS.Barotrauma.LevelTrigger.Update(deltaTime) end

---@enum CS.Barotrauma.LevelTrigger.TriggerForceMode
CS.Barotrauma.LevelTrigger.TriggerForceMode = {
    Force = 0,
    Acceleration = 1,
    Impulse = 2,
    LimitVelocity = 3,
}

---@enum CS.Barotrauma.LevelTrigger.TriggererType
CS.Barotrauma.LevelTrigger.TriggererType = {
    None = 0,
    Human = 1,
    Creature = 2,
    Character = 3,
    Submarine = 4,
    Item = 8,
    OtherTrigger = 16,
}

---@class CS.Barotrauma.LevelWall
---@field Alpha number
---@field Body CS.FarseerPhysics.Dynamics.Body
---@field Cells CS.Voronoi2.VoronoiCell[]
---@field MoveAmount CS.Microsoft.Xna.Framework.Vector2
---@field MoveState number
---@field VertexBuffer CS.Barotrauma.LevelWallVertexBuffer
---@field WallBuffer CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
---@field WallDamageOnTouch number
---@field WallEdgeBuffer CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
---@field MoveSpeed number
---@field private color CS.Microsoft.Xna.Framework.Color
---@field protected level CS.Barotrauma.Level
---@field private moveAmount CS.Microsoft.Xna.Framework.Vector2
---@field private moveLength number
---@field private moveState number
---@field private originalPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private triangles CS.Microsoft.Xna.Framework.Vector2[][]
---@field private wallDamageOnTouch number
---@overload fun(edgePositions: CS.Microsoft.Xna.Framework.Vector2[], extendAmount: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, level: CS.Barotrauma.Level): CS.Barotrauma.LevelWall
---@overload fun(vertices: CS.Microsoft.Xna.Framework.Vector2[], color: CS.Microsoft.Xna.Framework.Color, level: CS.Barotrauma.Level, giftWrap?: boolean, createBody?: boolean): CS.Barotrauma.LevelWall
CS.Barotrauma.LevelWall = {}

function CS.Barotrauma.LevelWall.Dispose() end

function CS.Barotrauma.LevelWall.GenerateVertices() end

---@return CS.Microsoft.Xna.Framework.Matrix
function CS.Barotrauma.LevelWall.GetTransform() end

---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.LevelWall.IsPointInside(point) end

---@param worldView CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.LevelWall.IsVisible(worldView) end

---@param wallVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@param wallEdgeVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@param wallTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@param edgeTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.LevelWall.SetWallVertices(wallVertices, wallEdgeVertices, wallTexture, edgeTexture) end

---@param deltaTime number
function CS.Barotrauma.LevelWall.Update(deltaTime) end

---@class CS.Barotrauma.LevelWallVertexBuffer
---@field IsDisposed boolean
---@field EdgeTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
--- Buffer for the vertices of the "actual" wall texture.
---@field WallBuffer CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
--- Buffer for the vertices of the repeating edge texture drawn at the edges of the walls.
---@field WallEdgeBuffer CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
--- Buffer for the vertices of the inner, non-textured black part of the wall.
---@field WallInnerBuffer CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
---@field WallTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private wallEdgeVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@field private wallInnerVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColor[]
---@field private wallVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@overload fun(wallVertices: CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[], wallEdgeVertices: CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[], wallInnerVertices: CS.Microsoft.Xna.Framework.Graphics.VertexPositionColor[], wallTexture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, edgeTexture: CS.Microsoft.Xna.Framework.Graphics.Texture2D): CS.Barotrauma.LevelWallVertexBuffer
CS.Barotrauma.LevelWallVertexBuffer = {}

---@param newWallVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@param newWallEdgeVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@param newWallInnerVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColor[]
function CS.Barotrauma.LevelWallVertexBuffer.Append(newWallVertices, newWallEdgeVertices, newWallInnerVertices) end

function CS.Barotrauma.LevelWallVertexBuffer.Dispose() end

---@class CS.Barotrauma.Limb
---@field AIState CS.Barotrauma.AIState
---@field ActiveDeformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field ActiveSprite CS.Barotrauma.Sprite
---@field ActiveWearingItems fun(): CS.Barotrauma.WearableSprite
--- Can be used by status effects
---@field Alpha number
---@field AnimTargetPos CS.Microsoft.Xna.Framework.Vector2
---@field AttachedRope CS.Barotrauma.Items.Components.Rope
---@field AttackPriority number
---@field BlinkPhase number
---@field BlinkTimer number
---@field BurnOverlayStrength number
---@field CanBeSeveredAlive boolean
---@field private ConditionalDeformations CS.System.ValueTuple<CS.Barotrauma.ConditionalSprite, fun(): CS.Barotrauma.SpriteDeformations.SpriteDeformation>[]
---@field ConditionalSprites CS.Barotrauma.ConditionalSprite[]
--- Unfiltered joints connected to this limb, exposed as a concrete list so hot-path callers (see Boolean)) can iterate without the allocations of Boolean)'s IEnumerable/LINQ filtering.
---@field package ConnectedJointsRaw CS.Barotrauma.LimbJoint[]
---@field DamageModifiers CS.Barotrauma.DamageModifier[]
---@field DamageOverlayStrength number
---@field DamagedSprite CS.Barotrauma.Sprite
---@field DecorativeSprites CS.Barotrauma.DecorativeSprite[]
---@field DefaultSpriteDepth number
---@field DeformSprite CS.Barotrauma.DeformableSprite
--- Note that different limbs can share the same deformations. Use ragdoll.SpriteDeformations for a collection that cannot have duplicates.
---@field private Deformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field Dir number
---@field Disabled boolean
---@field DoesFlip boolean
---@field DoesMirror boolean
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field EnableHuskSprite boolean
---@field HairWithHatSprite CS.Barotrauma.WearableSprite
---@field Health number
---@field HealthIndex integer
---@field HealthPercentage number
---@field HerpesSprite CS.Barotrauma.WearableSprite
---@field Hidden boolean
---@field Hide boolean
---@field HitSoundTag string
---@field HitSoundVolume number
---@field HuskMask CS.Barotrauma.Sprite
---@field HuskSprite CS.Barotrauma.WearableSprite
---@field IgnoreCollisions boolean
---@field InWater boolean
--- Can this limb be removed by a deliberate medical procedure? Independent from CanBeSeveredAlive, which is about crude violence such as explosions.
---@field IsAmputable boolean
--- Is the limb an arm or a part of an arm (upper or lower arm or hand)
---@field IsArm boolean
---@field IsDead boolean
---@field IsFlipped boolean
---@field IsHuman boolean
--- Is the limb a leg or a part of a leg (upper or lower leg or foot)
---@field IsLeg boolean
--- Is the limb the waist, a part of a leg or a tail?
---@field IsLowerBody boolean
--- Is this limb missing, and not replaced with a prosthetic?
---@field IsSevered boolean
---@field IsStuck boolean
---@field LimbLights fun(): CS.Barotrauma.Limb.LimbLight
---@field LinearVelocity CS.Microsoft.Xna.Framework.Vector2
---@field Mass number
---@field MouthPos CS.Microsoft.Xna.Framework.Vector2
---@field Name string
---@field private NonConditionalDeformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PullJointEnabled boolean
---@field PullJointLocalAnchorA CS.Microsoft.Xna.Framework.Vector2
---@field PullJointMaxForce number
---@field PullJointWorldAnchorA CS.Microsoft.Xna.Framework.Vector2
---@field PullJointWorldAnchorB CS.Microsoft.Xna.Framework.Vector2
---@field RefJointIndex integer
---@field Removed boolean
---@field Rotation number
---@field Scale number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SeveredFadeOutTime number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Sprite CS.Barotrauma.Sprite
---@field StatusEffects table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field SteerForce number
---@field StepOffset CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field TextureScale number
---@field TintHighlightMultiplier number
---@field TintHighlightThreshold number
---@field TintMask CS.Barotrauma.Sprite
---@field private TotalBlinkDurationOut number
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field DebugRefPos CS.Microsoft.Xna.Framework.Vector2
---@field DebugTargetPos CS.Microsoft.Xna.Framework.Vector2
---@field private DecorativeSpriteGroups table<integer, CS.Barotrauma.DecorativeSprite[]>
---@field FreezeBlinkState boolean
--- Is the limb hidden because it's been replaced by a prosthesis?
---@field HiddenByProsthesis boolean
---@field Hull CS.Barotrauma.Hull
---@field LastAttackSoundTime number
---@field LastImpactSoundTime number
--- Other wearables attached to the head. I.e. husk sprite, hair, beard, moustache, and face attachments.
---@field OtherWearables CS.Barotrauma.WearableSprite[]
---@field Params CS.Barotrauma.RagdollParams.LimbParams
--- Contains changes made to wearing items while the limb was severed. Value is if a new item was equipped, and if an already-worn item was unequipped.
---@field SeveredWearableChanges table<CS.Barotrauma.WearableSprite, boolean>
---@field WearingItems CS.Barotrauma.WearableSprite[]
---@field private _alpha number
---@field private _damagedTexturePath string
---@field protected _deformSprite CS.Barotrauma.DeformableSprite
---@field private _hidden boolean
---@field private _texturePath string
---@field private afflictionsCopy CS.Barotrauma.Affliction[]
---@field private alphaClipEffectParams table<CS.Barotrauma.WearableSprite, table<string, any>>
---@field private appliedDamageModifiers CS.Barotrauma.DamageModifier[]
---@field private attachJoint CS.FarseerPhysics.Dynamics.Joints.WeldJoint
---@field attack CS.Barotrauma.Attack
--- The physics body of the limb
---@field body CS.Barotrauma.PhysicsBody
---@field private burnOverLayStrength number
---@field character CS.Barotrauma.Character
---@field private colliderJoint CS.FarseerPhysics.Dynamics.Joints.WeldJoint
--- Joints connected to this limb.
---@field private connectedJoints CS.Barotrauma.LimbJoint[]
---@field private contactBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private damageOverlayStrength number
---@field private deadTimer number
---@field private dir CS.Barotrauma.Direction
---@field private dripParticleTimer number
---@field private enableHuskSprite boolean
---@field private huskSpriteParams CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams
---@field private ignoreCollisions boolean
---@field private isSevered boolean
---@field private lightSourcesDisabled boolean
---@field private limbLights fun(): CS.Barotrauma.Limb.LimbLight
---@field private mouthPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private originalIgnoreCollisions boolean
---@field private pullJoint CS.FarseerPhysics.Dynamics.Joints.FixedMouseJoint
--- Note that during the limb initialization, character.AnimController returns null, whereas this field is already assigned.
---@field ragdoll CS.Barotrauma.Ragdoll
---@field private randomColor CS.Microsoft.Xna.Framework.Color | nil
---@field private reEnableTimer number
---@field private severedFadeOutTimer number
---@field private spriteAnimState table<CS.Barotrauma.DecorativeSprite, CS.Barotrauma.Limb.SpriteState>
---@field private statusEffects table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private tempModifiers CS.Barotrauma.DamageModifier[]
---@field private temporarilyDisabled boolean
---@field private tintEffectParams CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams
---@field type CS.Barotrauma.LimbType
---@field private wearableTypeHidingSprites CS.Barotrauma.WearableSprite[]
---@field private wearableTypesToHide fun(): CS.Barotrauma.WearableType
---@field private wetTimer number
---@field SoundInterval number
---@field private alphaClipEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@overload fun(ragdoll: CS.Barotrauma.Ragdoll, character: CS.Barotrauma.Character, limbParams: CS.Barotrauma.RagdollParams.LimbParams): CS.Barotrauma.Limb
CS.Barotrauma.Limb = {}

---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param damage number
---@param bleedingDamage number
---@param burnDamage number
---@param playSound boolean
---@return CS.Barotrauma.AttackResult
---@overload fun(simPosition: CS.Microsoft.Xna.Framework.Vector2, afflictions: (fun(): CS.Barotrauma.Affliction), playSound: boolean, damageMultiplier?: number, penetration?: number, attacker: CS.Barotrauma.Character): CS.Barotrauma.AttackResult
function CS.Barotrauma.Limb.AddDamage(simPosition, damage, bleedingDamage, burnDamage, playSound) end

---@private
---@param playSound boolean
---@param result CS.Barotrauma.AttackResult
function CS.Barotrauma.Limb.AddDamageProjSpecific(playSound, result) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param wearable CS.Barotrauma.WearableSprite
---@param alphaClipper CS.Barotrauma.WearableSprite
---@param spriteEffect CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
function CS.Barotrauma.Limb.ApplyAlphaClip(spriteBatch, wearable, alphaClipper, spriteEffect) end

---@param actionType CS.Barotrauma.ActionType
---@param deltaTime number
function CS.Barotrauma.Limb.ApplyStatusEffects(actionType, deltaTime) end

function CS.Barotrauma.Limb.Blink() end

---@private
---@param wearable CS.Barotrauma.WearableSprite
---@param depthStep number
---@param color CS.Microsoft.Xna.Framework.Color
---@param alpha number
---@return CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Color, CS.Microsoft.Xna.Framework.Vector2, number, number, number>
function CS.Barotrauma.Limb.CalculateDrawParameters(wearable, depthStep, color, alpha) end

---@private
---@param sprite CS.Barotrauma.Sprite
function CS.Barotrauma.Limb.CalculateHeadPosition(sprite) end

function CS.Barotrauma.Limb.DisableLights() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
---@param disableDeformations? boolean
function CS.Barotrauma.Limb.Draw(spriteBatch, cam, overrideColor, disableDeformations) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param startPos CS.Microsoft.Xna.Framework.Vector2
---@param isScreenSpace boolean
function CS.Barotrauma.Limb.DrawDamageModifiers(spriteBatch, cam, startPos, isScreenSpace) end

---@private
---@param wearable CS.Barotrauma.WearableSprite
---@param depthStep number
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param color CS.Microsoft.Xna.Framework.Color
---@param alpha number
---@param spriteEffect CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
function CS.Barotrauma.Limb.DrawWearable(wearable, depthStep, spriteBatch, color, alpha, spriteEffect) end

---@param setToInitialColorAndAlpha? boolean
function CS.Barotrauma.Limb.EnableLights(setToInitialColorAndAlpha) end

---@param damageTarget CS.Barotrauma.IDamageable
---@param targetLimb CS.Barotrauma.Limb
---@return nil
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Limb.ExecuteAttack(damageTarget, targetLimb) end

function CS.Barotrauma.Limb.Flip() end

---@private
function CS.Barotrauma.Limb.FlipProjSpecific() end

---@param excludeConditionalSprites? boolean
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.Limb.GetActiveSprite(excludeConditionalSprites) end

---@protected
---@param armorSector CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.Limb.GetArmorSectorSize(armorSector) end

---@param ignoreSeverance? boolean
---@return fun(): CS.Barotrauma.LimbJoint
function CS.Barotrauma.Limb.GetConnectedJoints(ignoreSeverance) end

---@return fun(): CS.Barotrauma.Limb
function CS.Barotrauma.Limb.GetConnectedLimbs() end

---@private
---@param texturePath CS.Barotrauma.ContentPath
---@return string
---@overload fun(texturePath: CS.Barotrauma.ContentPath, characterInfo: CS.Barotrauma.CharacterInfo): string
---@overload fun(element: CS.Barotrauma.ContentXElement, spriteParams: CS.Barotrauma.RagdollParams.SpriteParams, path: string): string, string
function CS.Barotrauma.Limb.GetSpritePath(texturePath) end

---@private
---@param type CS.Barotrauma.WearableType
---@return CS.Barotrauma.WearableSprite
function CS.Barotrauma.Limb.GetWearableSprite(type) end

---@param duration? number
---@param ignoreCollisions? boolean
function CS.Barotrauma.Limb.HideAndDisable(duration, ignoreCollisions) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Limb.InitProjSpecific(element) end

function CS.Barotrauma.Limb.LoadHerpesSprite() end

function CS.Barotrauma.Limb.LoadHuskSprite() end

function CS.Barotrauma.Limb.LoadParams() end

---@private
function CS.Barotrauma.Limb.LoadParamsProjSpecific() end

function CS.Barotrauma.Limb.MirrorPullJoint() end

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param force number
---@param pullFromCenter? boolean
function CS.Barotrauma.Limb.MoveToPos(pos, force, pullFromCenter) end

function CS.Barotrauma.Limb.ReEnable() end

function CS.Barotrauma.Limb.RecreateSprites() end

function CS.Barotrauma.Limb.RefreshConnectedJoints() end

---@private
function CS.Barotrauma.Limb.RefreshDeformations() end

function CS.Barotrauma.Limb.Release() end

function CS.Barotrauma.Limb.Remove() end

---@private
function CS.Barotrauma.Limb.RemoveProjSpecific() end

---@param armorSector CS.Microsoft.Xna.Framework.Vector2
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Limb.SectorHit(armorSector, simPosition) end

function CS.Barotrauma.Limb.SkipSeveredFadeOutTimer() end

--- Attach the limb to a target with WeldJoints. Uses sim units.
---@private
---@param target CS.FarseerPhysics.Dynamics.Body
---@param from CS.Microsoft.Xna.Framework.Vector2
---@param to CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Limb.StickTo(target, from, to) end

---@return string
function CS.Barotrauma.Limb.ToString() end

---@param deltaTime number
function CS.Barotrauma.Limb.Update(deltaTime) end

--- Returns true if the attack successfully hit something. If the distance is not given, it will be calculated.
---@param deltaTime number
---@param attackSimPos CS.Microsoft.Xna.Framework.Vector2
---@param damageTarget CS.Barotrauma.IDamageable
---@param distance? number
---@param targetLimb CS.Barotrauma.Limb
---@return boolean
---@return CS.Barotrauma.AttackResult
function CS.Barotrauma.Limb.UpdateAttack(deltaTime, attackSimPos, damageTarget, distance, targetLimb) end

---@param deltaTime number
---@param referenceRotation number
function CS.Barotrauma.Limb.UpdateBlink(deltaTime, referenceRotation) end

---@private
---@param lightSource CS.Barotrauma.Lights.LightSource
function CS.Barotrauma.Limb.UpdateLightSource(lightSource) end

function CS.Barotrauma.Limb.UpdateLights() end

---@private
---@param deltaTime number
function CS.Barotrauma.Limb.UpdateProjSpecific(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.Limb.UpdateSpriteStates(deltaTime) end

function CS.Barotrauma.Limb.UpdateWearableTypesToHide() end

---@class CS.Barotrauma.Limb.LimbLight
---@field InitialAlpha number | nil
---@field InitialColor CS.Microsoft.Xna.Framework.Color
---@field LightSource CS.Barotrauma.Lights.LightSource
---@overload fun(original: CS.Barotrauma.Limb.LimbLight): CS.Barotrauma.Limb.LimbLight
---@overload fun(LightSource: CS.Barotrauma.Lights.LightSource, InitialColor: CS.Microsoft.Xna.Framework.Color, InitialAlpha: (number | nil)): CS.Barotrauma.Limb.LimbLight
CS.Barotrauma.Limb.LimbLight = {}

---@class CS.Barotrauma.Limb.SpriteState
---@field IsActive boolean
---@field OffsetState number
---@field RandomOffsetMultiplier CS.Microsoft.Xna.Framework.Vector2
---@field RandomRotationFactor number
---@field RandomScaleFactor number
---@field RotationState number
---@field ScaleState number
---@overload fun(): CS.Barotrauma.Limb.SpriteState
CS.Barotrauma.Limb.SpriteState = {}

---@class CS.Barotrauma.LimbJoint
---@field BodyA CS.FarseerPhysics.Dynamics.Body
---@field BodyB CS.FarseerPhysics.Dynamics.Body
--- Is this limb generally of a type that can be severed? Will always return true for such limbs, even if the particular limb might already be severed, or other conditions prevent severing.
---@field CanBeSevered boolean
---@field Enabled boolean
---@field IsSevered boolean
---@field Joint CS.FarseerPhysics.Dynamics.Joints.Joint
---@field JointAngle number
---@field LimitEnabled boolean
---@field LocalAnchorA CS.Microsoft.Xna.Framework.Vector2
---@field LocalAnchorB CS.Microsoft.Xna.Framework.Vector2
---@field LowerLimit number
---@field Scale number
---@field UpperLimit number
---@field WorldAnchorA CS.Microsoft.Xna.Framework.Vector2
---@field WorldAnchorB CS.Microsoft.Xna.Framework.Vector2
--- Equivalent to Dir, used to keep track of whether the joint has been flipped or not.
---@field Dir number
---@field LimbA CS.Barotrauma.Limb
---@field LimbB CS.Barotrauma.Limb
---@field Params CS.Barotrauma.RagdollParams.JointParams
---@field private isSevered boolean
---@field ragdoll CS.Barotrauma.Ragdoll
---@field revoluteJoint CS.FarseerPhysics.Dynamics.Joints.RevoluteJoint
---@field weldJoint CS.FarseerPhysics.Dynamics.Joints.WeldJoint
---@overload fun(limbA: CS.Barotrauma.Limb, limbB: CS.Barotrauma.Limb, jointParams: CS.Barotrauma.RagdollParams.JointParams, ragdoll: CS.Barotrauma.Ragdoll): CS.Barotrauma.LimbJoint
---@overload fun(limbA: CS.Barotrauma.Limb, limbB: CS.Barotrauma.Limb, anchor1: CS.Microsoft.Xna.Framework.Vector2, anchor2: CS.Microsoft.Xna.Framework.Vector2, weld?: boolean): CS.Barotrauma.LimbJoint
CS.Barotrauma.LimbJoint = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.LimbJoint.Draw(spriteBatch) end

function CS.Barotrauma.LimbJoint.Flip() end

function CS.Barotrauma.LimbJoint.LoadParams() end

---@param deltaTime number
function CS.Barotrauma.LimbJoint.UpdateDeformations(deltaTime) end

---@enum CS.Barotrauma.LimbType
CS.Barotrauma.LimbType = {
    None = 0,
    LeftHand = 1,
    RightHand = 2,
    LeftArm = 3,
    RightArm = 4,
    LeftForearm = 5,
    RightForearm = 6,
    LeftLeg = 7,
    RightLeg = 8,
    LeftFoot = 9,
    RightFoot = 10,
    Head = 11,
    Torso = 12,
    Tail = 13,
    Legs = 14,
    RightThigh = 15,
    LeftThigh = 16,
    Waist = 17,
    Jaw = 18,
}

---@class CS.Barotrauma.LimitLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private cachedFont CS.Barotrauma.ScalableFont
---@field private font CS.Barotrauma.GUIFont
---@field private maxWidth integer
---@field private nestedStr CS.Barotrauma.LocalizedString
---@operator len: integer
---@overload fun(text: CS.Barotrauma.LocalizedString, font: CS.Barotrauma.GUIFont, maxWidth: integer): CS.Barotrauma.LimitLString
CS.Barotrauma.LimitLString = {}

---@protected
---@return boolean
function CS.Barotrauma.LimitLString.MustRetrieveValue() end

function CS.Barotrauma.LimitLString.RetrieveValue() end

---@class CS.Barotrauma.LinkedSubmarine: CS.Barotrauma.MapEntity
---@field CargoCapacity integer
---@field Linkable boolean
---@field LoadSub boolean
---@field OriginalLinkedToID integer
---@field Sub CS.Barotrauma.Submarine
---@field private filePath string
---@field private loadSub boolean
---@field private originalLinkedPort CS.Barotrauma.Items.Components.DockingPort
---@field private originalLinkedToID integer
---@field private originalMyPortID integer
---@field private positionRelativeToMainSub CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private purchasedLostShuttles boolean
---@field private saveElement CS.System.Xml.Linq.XElement
---@field private sub CS.Barotrauma.Submarine
---@field private wallVertices CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(submarine: CS.Barotrauma.Submarine, id?: integer): CS.Barotrauma.LinkedSubmarine
CS.Barotrauma.LinkedSubmarine = {}

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.LinkedSubmarine.Clone() end

---@param mainSub CS.Barotrauma.Submarine
---@param linkedSub CS.Barotrauma.Submarine
---@return CS.Barotrauma.LinkedSubmarine
---@overload fun(mainSub: CS.Barotrauma.Submarine, filePath: string, position: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.LinkedSubmarine
---@overload fun(mainSub: CS.Barotrauma.Submarine, element: CS.System.Xml.Linq.XElement, position: CS.Microsoft.Xna.Framework.Vector2, id?: integer): CS.Barotrauma.LinkedSubmarine
function CS.Barotrauma.LinkedSubmarine.CreateDummy(mainSub, linkedSub) end

---@private
---@param inGame? boolean
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.LinkedSubmarine.CreateEditingHUD(inGame) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param back? boolean
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, drawPos: CS.Microsoft.Xna.Framework.Vector2, alpha?: number)
function CS.Barotrauma.LinkedSubmarine.Draw(spriteBatch, editing, back) end

---@private
---@param rootElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.LinkedSubmarine.GenerateWallVertices(rootElement) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.LinkedSubmarine.IsMouseOn(position) end

function CS.Barotrauma.LinkedSubmarine.LinkDummyToMainSubmarine() end

---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.LinkedSubmarine
function CS.Barotrauma.LinkedSubmarine.Load(element, submarine, idRemap) end

function CS.Barotrauma.LinkedSubmarine.OnMapLoaded() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.LinkedSubmarine.Reload(button, obj) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.LinkedSubmarine.Save(parentElement) end

function CS.Barotrauma.LinkedSubmarine.SetPositionRelativeToMainSub() end

---@param cam CS.Barotrauma.Camera
---@param deltaTime number
function CS.Barotrauma.LinkedSubmarine.UpdateEditing(cam, deltaTime) end

---@class CS.Barotrauma.LinkedSubmarinePrefab: CS.Barotrauma.MapEntityPrefab
---@field Aliases fun(): string
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field Category CS.Barotrauma.MapEntityCategory
---@field Name CS.Barotrauma.LocalizedString
---@field OriginalName string
---@field Sprite CS.Barotrauma.Sprite
---@field Tags fun(): CS.Barotrauma.Identifier
---@field subInfo CS.Barotrauma.SubmarineInfo
---@field private allowedLinks fun(): CS.Barotrauma.Identifier
---@overload fun(subInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.LinkedSubmarinePrefab
CS.Barotrauma.LinkedSubmarinePrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.LinkedSubmarinePrefab.CreateInstance(rect) end

function CS.Barotrauma.LinkedSubmarinePrefab.Dispose() end

---@param target CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.LinkedSubmarinePrefab.IsLinkedAllowed(target) end

---@class CS.Barotrauma.ListDictionary<TKey, TValue>
---@field Count integer
---@field Keys fun(): TKey
---@field Values fun(): TValue
---@field private keyToIndex table<TKey, integer>
---@field private list fun(): TValue
---@field [TKey] TValue
---@operator len: integer
---@overload fun(list: (fun(): TValue), len: integer, keyFunc: (fun(arg: integer): TKey)): fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>
CS.Barotrauma.ListDictionary = {}

---@class CS.Barotrauma.LoadingScreen
---@field PlayingSplashScreen boolean
---@field WaitForLanguageSelection boolean
---@field AvailableLanguages CS.Barotrauma.LanguageIdentifier[]
---@field LoadState number
--- Triplet.first = filepath, Triplet.second = resolution, Triplet.third = audio gain
---@field PendingSplashScreens fun(): CS.Barotrauma.LoadingScreen.PendingSplashScreen
---@field private currSplashScreen CS.Barotrauma.Media.Video
---@field private currentBackgroundTexture CS.Barotrauma.Sprite
---@field private decorativeGraph CS.Barotrauma.SpriteSheet
---@field private decorativeMap CS.Barotrauma.SpriteSheet
---@field private defaultBackgroundTexture CS.Barotrauma.Sprite
---@field private drawn boolean
---@field private languageSelectionCursor CS.Barotrauma.Sprite
---@field private languageSelectionFont CS.Barotrauma.ScalableFont
---@field private languageSelectionFontCJK CS.Barotrauma.ScalableFont
---@field private noiseSprite CS.Barotrauma.Sprite
---@field private overlay CS.Barotrauma.Sprite
---@field private randText string
---@field private selectedTip CS.Barotrauma.RichString
---@field private selectedTipRichTextData CS.Barotrauma.RichTextData[] | nil
---@field private selectedTipString string
---@field private videoStartTime CS.System.DateTime
---@overload fun(graphics: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice): CS.Barotrauma.LoadingScreen
CS.Barotrauma.LoadingScreen = {}

---@private
function CS.Barotrauma.LoadingScreen.DisableSplashScreen() end

---@param loader fun(): CS.Barotrauma.CoroutineStatus
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.LoadingScreen.DoLoading(loader) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param deltaTime number
function CS.Barotrauma.LoadingScreen.Draw(spriteBatch, graphics, deltaTime) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
function CS.Barotrauma.LoadingScreen.DrawLanguageSelectionPrompt(spriteBatch, graphicsDevice) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
function CS.Barotrauma.LoadingScreen.DrawSplashScreen(spriteBatch, graphics) end

---@private
---@param tip CS.Barotrauma.LocalizedString
function CS.Barotrauma.LoadingScreen.SetSelectedTip(tip) end

---@class CS.Barotrauma.LoadingScreen.PendingSplashScreen
---@field Filename string
---@field Gain number
---@overload fun(filename: string, gain: number): CS.Barotrauma.LoadingScreen.PendingSplashScreen
CS.Barotrauma.LoadingScreen.PendingSplashScreen = {}

---@class CS.Barotrauma.LocalizedString
---@field Language CS.Barotrauma.LanguageIdentifier
---@field Length integer
---@field Loaded boolean
--- Did the text fail to load in the selected language, but we ended up using the text in the default language (English) instead?
---@field UsingDefaultLanguageAsFallback boolean
---@field Value string
---@field protected cachedValue string
---@field private languageVersion integer
---@field EmptyString CS.Barotrauma.RawLString
---@operator add(CS.Barotrauma.LocalizedString): CS.Barotrauma.LocalizedString
---@operator add(any): CS.Barotrauma.LocalizedString
---@operator len: integer
CS.Barotrauma.LocalizedString = {}

---@protected
---@param strs fun(): CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.LocalizedString.CombinedUsingDefaultLanguageAsFallback(strs) end

---@param obj any
---@return integer
function CS.Barotrauma.LocalizedString.CompareTo(obj) end

---@param subStr string
---@param comparison? CS.System.StringComparison
---@return boolean
---@overload fun(chr: string, comparison?: CS.System.StringComparison): boolean
function CS.Barotrauma.LocalizedString.Contains(subStr, comparison) end

---@param obj any
---@return boolean
---@overload fun(other: CS.Barotrauma.LocalizedString, comparison?: CS.System.StringComparison): boolean
---@overload fun(other: string, comparison?: CS.System.StringComparison): boolean
function CS.Barotrauma.LocalizedString.Equals(obj) end

--- Use this text instead if the original text cannot be found.
---@param fallback CS.Barotrauma.LocalizedString
---@param useDefaultLanguageIfFound? boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.Fallback(fallback, useDefaultLanguageIfFound) end

---@return integer
function CS.Barotrauma.LocalizedString.GetHashCode() end

---@param separator string
---@param ... CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
---@overload fun(separator: string, subStrs: (fun(): CS.Barotrauma.LocalizedString)): CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.Join(separator, ...) end

---@param separator string
---@param ... CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.JoinIfNotNullOrEmpty(separator, ...) end

---@protected
---@return boolean
---@overload fun(str: CS.Barotrauma.LocalizedString): boolean
function CS.Barotrauma.LocalizedString.MustRetrieveValue() end

---@param find CS.Barotrauma.Identifier
---@param replace CS.Barotrauma.LocalizedString
---@param stringComparison? CS.System.StringComparison
---@return CS.Barotrauma.LocalizedString
---@overload fun(find: string, replace: CS.Barotrauma.LocalizedString, stringComparison?: CS.System.StringComparison): CS.Barotrauma.LocalizedString
---@overload fun(find: CS.Barotrauma.LocalizedString, replace: CS.Barotrauma.LocalizedString, stringComparison?: CS.System.StringComparison): CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.Replace(find, replace, stringComparison) end

function CS.Barotrauma.LocalizedString.RetrieveValue() end

---@param ... string
---@return fun(): CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.Split(...) end

---@param other CS.Barotrauma.LocalizedString
---@param comparison? CS.System.StringComparison
---@return boolean
---@overload fun(other: string, comparison?: CS.System.StringComparison): boolean
function CS.Barotrauma.LocalizedString.StartsWith(other, comparison) end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.ToLower() end

---@return string
function CS.Barotrauma.LocalizedString.ToString() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.ToUpper() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.TrimEnd() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.LocalizedString.TrimStart() end

---@protected
function CS.Barotrauma.LocalizedString.UpdateLanguage() end

---@enum CS.Barotrauma.LocalizedString.LoadedSuccessfully
CS.Barotrauma.LocalizedString.LoadedSuccessfully = {
    Unknown = 0,
    No = 1,
    Yes = 2,
}

---@class CS.Barotrauma.Location
--- Missions that are available and visible in menus (ShowInMenus)
---@field AvailableAndVisibleMissions fun(): CS.Barotrauma.Mission
---@field AvailableMissions fun(): CS.Barotrauma.Mission
--- The base population in the outpost (disregarding killed ones). Normally always the same as InitialPopulation, but can be modified externally (by e.g. mods) to affect the population of the outpost.
---@field BasePopulation integer
---@field Biome CS.Barotrauma.Biome
---@field private DailySpecialPriceModifier number
---@field DailySpecialsCount integer
--- "Discovered" means the location is visible on the map (not hidden by the fog of war). Not the same thing as Visited
---@field Discovered boolean
---@field DisplayName CS.Barotrauma.LocalizedString
---@field Faction CS.Barotrauma.Faction
--- The number of NPCs initially spawning in the outpost (disregarding killed ones). Not known until the outpost has been generated at least once, until that the value is -1.
---@field InitialPopulation integer
--- Is the population below the threshold at which killed NPCs will no longer be replaced and the outpost starts a countdown to becoming abandoned?
---@field IsBelowInsufficientPopulationThreshold boolean
--- Is the faction that controls this location hostile to the player?
---@field IsFactionHostile boolean
---@field KilledCharacters fun(): CS.Barotrauma.Location.KilledCharacter
---@field LevelData CS.Barotrauma.LevelData
---@field LocationIndex integer
--- Is some mission blocking this location from changing its type, or have location type changes been forcibly disabled on the location?
---@field LocationTypeChangesBlocked boolean
---@field MapIndex integer
---@field MapPosition CS.Microsoft.Xna.Framework.Vector2
---@field MechanicalPriceMultiplier number
---@field NameFormatIndex integer
---@field NameIdentifier CS.Barotrauma.Identifier
--- The faction that originally owned the location. In a standard case, set after generating the map.
---@field OriginalFaction CS.Barotrauma.Faction
---@field OriginalType CS.Barotrauma.LocationType
---@field PendingLocationTypeChange CS.System.ValueTuple<CS.Barotrauma.LocationTypeChange, integer, CS.Barotrauma.MissionPrefab> | nil
--- Current population of the outpost, taking killed characters into account. -1 if unknown (if the location has not been visited yet and InitialPopulation not determined).
---@field Population integer
--- Population in the outpost relative to the initial population. A value between 0 and 1.
---@field PopulationPercentage number
---@field PortraitId integer
--- The faction that previously owned the location.
---@field PreviousFaction CS.Barotrauma.Faction
---@field PriceMultiplier number
---@field Reputation CS.Barotrauma.Reputation
---@field private RequestGoodBuyPriceModifier number
---@field private RequestGoodSellPriceModifier number
---@field RequestedGoodsCount integer
---@field SecondaryFaction CS.Barotrauma.Faction
---@field SelectedMissions fun(): CS.Barotrauma.Mission
---@field private StoreBuyPriceModifier number
---@field StoreIdentifiers fun(): CS.Barotrauma.Identifier
---@field StoreInitialBalance integer
---@field StoreMaxReputationModifier number
---@field private StoreMinReputationModifier number
---@field private StorePriceModifierRange integer
---@field private StoreSellPriceModifier number
---@field Stores table<CS.Barotrauma.Identifier, CS.Barotrauma.Location.StoreInfo>
---@field TakenItems fun(): CS.Barotrauma.Location.TakenItem
---@field TurnsInRadiation integer
---@field Type CS.Barotrauma.LocationType
--- Has the location been visited by the player?
---@field Visited boolean
---@field Connections CS.Barotrauma.LocationConnection[]
---@field DisallowLocationTypeChanges boolean
---@field HireManager CS.Barotrauma.HireManager
---@field IsGateBetweenBiomes boolean
---@field LastTypeChangeMessage string
--- When set, this delegate is used to load the outpost instead of generating it procedurally.
---@field LoadOutpost fun(generationParams: CS.Barotrauma.OutpostGenerationParams, locationType: CS.Barotrauma.LocationType, location: CS.Barotrauma.Location, onlyEntrance?: boolean, allowInvalidOutpost?: boolean): CS.Barotrauma.Submarine
---@field LocationTypeChangeCooldown integer
--- Not used by the vanilla game. Can be used by code mods to change the color of the location icon on the campaign map.
---@field OverrideIconColor CS.Microsoft.Xna.Framework.Color | nil
---@field ProximityTimer table<CS.Barotrauma.LocationTypeChange.Modifier, integer>
---@field TimeSinceLastTypeChange integer
--- How many times the location has been visited?
---@field TimesVisited integer
--- How many "world steps" (CampaignMode) have passed since this location was last visited?
---@field WorldStepsSinceVisited integer
---@field private addInitialMissionsForType CS.Barotrauma.LocationType
---@field private availableMissions CS.Barotrauma.Mission[]
---@field private killedCharacters fun(): CS.Barotrauma.Location.KilledCharacter
---@field private killedCharactersResetThisRound boolean
--- How much the stores have left of the items they only sell a limited lifetime total of (see LifetimeAvailable). Kept outside the stores to persist the lifetime stock over the stores reloading and regenerating. Key => store identifier, value => amount left per item.
---@field private lifetimeStockLeft table<CS.Barotrauma.Identifier, table<CS.Barotrauma.Identifier, integer>>
---@field private loadedMissions CS.Barotrauma.Location.LoadedMission[]
---@field private mechanicalpriceMultiplier number
---@field private nameFormatIndex integer
---@field private nameIdentifier CS.Barotrauma.Identifier
---@field private priceMultiplier number
--- For backwards compatibility: a non-localizable name from the old text files.
---@field private rawName string
--- Should the stores be recreated when the round ends? Set to true if the location type changed during a round.
---@field private recreateStoresAfterRound boolean
---@field private selectedMissions CS.Barotrauma.Mission[]
--- Stores added after a mid-round location type change are already built for the new type, so the deferred recreation at the end of the round shouldn't reroll their stock, specials or prices.
---@field private storesAddedAfterTypeChange fun(): CS.Barotrauma.Location.StoreInfo
---@field private takenItems CS.Barotrauma.Location.TakenItem[]
--- How many "world steps" (CampaignMode) must pass for the stores to be reset in the location? Mainly an optimization
---@field ClearStoresDelay integer
---@field private HealMaxDiscountPercentage number
---@field MaxNameLength integer
---@field private MechanicalMaxDiscountPercentage number
--- How many map progress steps it takes before the daily specials and requested goods should be updated.
---@field SpecialsUpdateInterval integer
---@overload fun(campaign: CS.Barotrauma.CampaignMode, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Location
---@overload fun(mapPosition: CS.Microsoft.Xna.Framework.Vector2, zone: (integer | nil), biomeId: (CS.Barotrauma.Identifier | nil), rand: CS.System.Random, requireOutpost?: boolean, forceLocationType: CS.Barotrauma.LocationType, existingLocations: (fun(): CS.Barotrauma.Location)): CS.Barotrauma.Location
CS.Barotrauma.Location = {}

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.Location.AddMission(mission) end

---@param identifier CS.Barotrauma.Identifier
function CS.Barotrauma.Location.AddNewStore(identifier) end

---@param store CS.Barotrauma.Location.StoreInfo
function CS.Barotrauma.Location.AddOrReplaceStore(store) end

---@param items table<CS.Barotrauma.Identifier, CS.Barotrauma.SoldItem[]>
function CS.Barotrauma.Location.AddStock(items) end

---@param type CS.Barotrauma.LocationType
---@param rand CS.System.Random
---@param existingLocations fun(): CS.Barotrauma.Location
function CS.Barotrauma.Location.AssignRandomName(type, rand, existingLocations) end

---@private
---@param interactionType CS.Barotrauma.CampaignMode.InteractionType
---@return boolean
function CS.Barotrauma.Location.CanHaveCampaignInteraction(interactionType) end

---@return boolean
function CS.Barotrauma.Location.CanHaveSubsForSale() end

---@param campaign CS.Barotrauma.CampaignMode
---@param newType CS.Barotrauma.LocationType
---@param createStores? boolean
---@param unlockInitialMissions? boolean
---@param createNetworkEvent? boolean
function CS.Barotrauma.Location.ChangeType(campaign, newType, createStores, unlockInitialMissions, createNetworkEvent) end

--- Removes all unlocked missions from the location
function CS.Barotrauma.Location.ClearMissions() end

--- Removes all information about stores from the location (can be used to avoid storing unnecessary store info about locations that haven't been visited in a long time). The stores are automatically recreated when the player enters the location.
function CS.Barotrauma.Location.ClearStores() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param zone integer | nil
---@param biomeId CS.Barotrauma.Identifier | nil
---@param rand CS.System.Random
---@param requireOutpost boolean
---@param forceLocationType CS.Barotrauma.LocationType
---@param existingLocations fun(): CS.Barotrauma.Location
---@return CS.Barotrauma.Location
function CS.Barotrauma.Location.CreateRandom(position, zone, biomeId, rand, requireOutpost, forceLocationType, existingLocations) end

--- Create stores and stocks for the location. If the location already has stores, the method will not do anything unless the "force" argument is true. />
---@param force? boolean
function CS.Barotrauma.Location.CreateStores(force) end

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.Location.DeselectMission(mission) end

---@param hireableCharacters fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.Location.ForceHireableCharacters(hireableCharacters) end

--- Forces the name to a localized string fetched using the identifier.
---@param nameId CS.Barotrauma.Identifier
function CS.Barotrauma.Location.ForceName(nameId) end

--- "Forcibly" unlocks a mission, ignoring any restrictions that would normally prevent it from being unlocked (e.g. duplicate missions, other missions in the level, etc.)
---@param missionPrefab CS.Barotrauma.MissionPrefab
---@return CS.Barotrauma.Mission
---@overload fun(missionPrefab: CS.Barotrauma.MissionPrefab, connection: CS.Barotrauma.LocationConnection): CS.Barotrauma.Mission
function CS.Barotrauma.Location.ForceUnlockMission(missionPrefab) end

---@param cost integer
---@return integer
function CS.Barotrauma.Location.GetAdjustedHealCost(cost) end

---@param cost integer
---@return integer
function CS.Barotrauma.Location.GetAdjustedMechanicalCost(cost) end

---@param mission CS.Barotrauma.Mission
---@return integer
function CS.Barotrauma.Location.GetAvailableMissionIndex(mission) end

---@param destination CS.Barotrauma.Location
---@return CS.Barotrauma.LocationConnection
function CS.Barotrauma.Location.GetConnection(destination) end

---@return integer
function CS.Barotrauma.Location.GetExtraSpecialSalesCount() end

---@return fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.Location.GetHireableCharacters() end

--- How much of the item the store can still sell before running out of it for good.
---@private
---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemIdentifier CS.Barotrauma.Identifier
---@param priceInfo CS.Barotrauma.PriceInfo
---@return integer
function CS.Barotrauma.Location.GetLifetimeStockLeft(storeIdentifier, itemIdentifier, priceInfo) end

---@return CS.Barotrauma.LocationType
---@overload fun(): CS.Barotrauma.LocationType, CS.Barotrauma.Identifier
function CS.Barotrauma.Location.GetLocationTypeToDisplay() end

--- Returns missions originating from this location that take place in the specified connection.
---@param connection CS.Barotrauma.LocationConnection
---@return fun(): CS.Barotrauma.Mission
function CS.Barotrauma.Location.GetMissionsInConnection(connection) end

---@param locationTypeIdentifier CS.Barotrauma.Identifier
---@param nameFormatIndex integer
---@param nameId CS.Barotrauma.Identifier
---@return CS.Barotrauma.LocalizedString
---@overload fun(type: CS.Barotrauma.LocationType, nameFormatIndex: integer, nameId: CS.Barotrauma.Identifier): CS.Barotrauma.LocalizedString
function CS.Barotrauma.Location.GetName(locationTypeIdentifier, nameFormatIndex, nameId) end

---@return integer[]
function CS.Barotrauma.Location.GetSelectedMissionIndices() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Location.StoreInfo
function CS.Barotrauma.Location.GetStore(identifier) end

--- Is there already a mission of the same type available, preventing another one from being unlocked? Always false if the prefab allows multiple missions of the same type in the same level.
---@private
---@param missionPrefab CS.Barotrauma.MissionPrefab
---@param missionLocations CS.Barotrauma.Location[]
---@return boolean
function CS.Barotrauma.Location.HasDuplicateMission(missionPrefab, missionLocations) end

---@return boolean
function CS.Barotrauma.Location.HasHireableCharacters() end

---@return boolean
function CS.Barotrauma.Location.HasOutpost() end

---@param submarineClass? CS.Barotrauma.SubmarineClass
---@return integer
function CS.Barotrauma.Location.HighestSubmarineTierAvailable(submarineClass) end

---@private
---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemIdentifier CS.Barotrauma.Identifier
---@param amount integer
---@param priceInfo CS.Barotrauma.PriceInfo
---@return integer
function CS.Barotrauma.Location.IncreaseLifetimeStockLeft(storeIdentifier, itemIdentifier, amount, priceInfo) end

---@param map CS.Barotrauma.Map
function CS.Barotrauma.Location.InstantiateLoadedMissions(map) end

---@private
---@param prefab CS.Barotrauma.MissionPrefab
---@return CS.Barotrauma.Mission
---@overload fun(prefab: CS.Barotrauma.MissionPrefab): CS.Barotrauma.Mission, CS.Barotrauma.LocationConnection
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, connection: CS.Barotrauma.LocationConnection): CS.Barotrauma.Mission
function CS.Barotrauma.Location.InstantiateMission(prefab) end

---@return boolean
function CS.Barotrauma.Location.IsCriticallyRadiated() end

---@return boolean
function CS.Barotrauma.Location.IsRadiated() end

---@param info CS.Barotrauma.SubmarineInfo
---@return boolean
function CS.Barotrauma.Location.IsSubmarineAvailable(info) end

--- Load the values of properties that can change mid-campaign and need to be updated when a client receives a new campaign save from the server
---@param element CS.System.Xml.Linq.XElement
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Location.LoadChangingProperties(element, campaign) end

---@param locationElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.LoadLocationTypeChange(locationElement) end

---@param locationElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.LoadMissions(locationElement) end

---@private
---@param savedStoreElement CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Location.StoreInfo
function CS.Barotrauma.Location.LoadStore(savedStoreElement) end

---@param locationElement CS.System.Xml.Linq.XElement
---@param createMissingStores? boolean
function CS.Barotrauma.Location.LoadStores(locationElement, createMissingStores) end

---@private
function CS.Barotrauma.Location.NotifyStoresChanged() end

--- Recreates the stores if the location type changed during the round, called when the round has ended.
function CS.Barotrauma.Location.RecreateStoresIfTypeChangedDuringRound() end

---@private
---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemIdentifier CS.Barotrauma.Identifier
---@param amount integer
---@param priceInfo CS.Barotrauma.PriceInfo
function CS.Barotrauma.Location.ReduceLifetimeStockLeft(storeIdentifier, itemIdentifier, amount, priceInfo) end

---@param characters fun(): CS.Barotrauma.Character
function CS.Barotrauma.Location.RegisterKilledCharacters(characters) end

---@param items fun(): CS.Barotrauma.Item
function CS.Barotrauma.Location.RegisterTakenItems(items) end

function CS.Barotrauma.Location.Remove() end

---@param character CS.Barotrauma.CharacterInfo
function CS.Barotrauma.Location.RemoveHireableCharacter(character) end

function CS.Barotrauma.Location.RemoveProjSpecific() end

---@param items table<CS.Barotrauma.Identifier, CS.Barotrauma.PurchasedItem[]>
function CS.Barotrauma.Location.RemoveStock(items) end

function CS.Barotrauma.Location.RemoveTakenItems() end

---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Location.Reset(campaign) end

--- Discards the current hireable characters so they get regenerated on next access
function CS.Barotrauma.Location.ResetHireableCharacters() end

--- Clears the list of killed characters, making the population go back to BasePopulation.
function CS.Barotrauma.Location.ResetKilledCharacters() end

--- Sanitizes the name: limiting the length to MaxNameLength and removing disallowed symbols.
---@param newName string
---@return string
function CS.Barotrauma.Location.SanitizeName(newName) end

---@param map CS.Barotrauma.Map
---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.Save(map, parentElement) end

---@param locationElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.SaveStores(locationElement) end

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.Location.SelectMission(mission) end

---@param missions fun(): CS.Barotrauma.Mission
function CS.Barotrauma.Location.SetAvailableMissions(missions) end

---@private
---@param storeIdentifier CS.Barotrauma.Identifier
---@param itemIdentifier CS.Barotrauma.Identifier
---@param amountLeft integer
function CS.Barotrauma.Location.SetLifetimeStockLeft(storeIdentifier, itemIdentifier, amountLeft) end

---@param missionIndices fun(): integer
function CS.Barotrauma.Location.SetSelectedMissionIndices(missionIndices) end

---@return string
function CS.Barotrauma.Location.ToString() end

---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Location.TryAssignFactionBasedOnLocationType(campaign) end

--- Forces the name to an unlocalized string.
---@param rawName string
---@return boolean
function CS.Barotrauma.Location.TryForceRawName(rawName) end

--- Attempts to remove existing missions in the level if the new mission requires it or if there are missions of the same type that aren't allowed to take place in the same level.
---@private
---@param mission CS.Barotrauma.Mission
---@return nil
---@return boolean
function CS.Barotrauma.Location.TryRemovingExistingMissionsIfNeeded(mission) end

--- Collect faction candidates from plugins and perform weighted selection. A plugin will always override both primary and secondary faction, even if the latter might be empty, to avoid weird lore-incompatible mixes.
---@private
---@param campaign CS.Barotrauma.CampaignMode
---@return CS.Barotrauma.OutpostFactionCandidate | nil
function CS.Barotrauma.Location.TrySelectFactionIncludingPlugins(campaign) end

---@param randSync? CS.Barotrauma.Rand.RandSync
function CS.Barotrauma.Location.UnlockInitialMissions(randSync) end

---@param missionPrefab CS.Barotrauma.MissionPrefab
---@return CS.Barotrauma.Mission
---@overload fun(missionPrefab: CS.Barotrauma.MissionPrefab, connection: CS.Barotrauma.LocationConnection): CS.Barotrauma.Mission
function CS.Barotrauma.Location.UnlockMission(missionPrefab) end

---@param identifier CS.Barotrauma.Identifier
---@param forceConnection CS.Barotrauma.LocationConnection
---@param invokingContentPackage CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.Mission
function CS.Barotrauma.Location.UnlockMissionByIdentifier(identifier, forceConnection, invokingContentPackage) end

---@param tag CS.Barotrauma.Identifier
---@param random CS.System.Random
---@param forceConnection CS.Barotrauma.LocationConnection
---@param invokingContentPackage CS.Barotrauma.ContentPackage
---@param overrideLevelDifficulty number | nil
---@return CS.Barotrauma.Mission
function CS.Barotrauma.Location.UnlockMissionByTag(tag, random, forceConnection, invokingContentPackage, overrideLevelDifficulty) end

---@param killedCharactersToUnregister fun(): CS.Barotrauma.Location.KilledCharacter
function CS.Barotrauma.Location.UnregisterKilledCharacters(killedCharactersToUnregister) end

function CS.Barotrauma.Location.UpdateSpecials() end

---@private
function CS.Barotrauma.Location.UpdateStoreIdentifiers() end

---@param createStoresIfNotCreated? boolean
function CS.Barotrauma.Location.UpdateStores(createStoresIfNotCreated) end

---@class CS.Barotrauma.Location.KilledCharacter
---@field Identifier integer
---@field WorldStepsSinceKilled integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Location.KilledCharacter
---@overload fun(identifier: integer, worldStepsSinceKilled?: integer): CS.Barotrauma.Location.KilledCharacter
CS.Barotrauma.Location.KilledCharacter = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Location.KilledCharacter.Equals(obj) end

---@return integer
function CS.Barotrauma.Location.KilledCharacter.GetHashCode() end

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.KilledCharacter.Save(parentElement) end

---@class CS.Barotrauma.Location.LoadedMission
---@field DestinationIndex integer
---@field MissionPrefab CS.Barotrauma.MissionPrefab
---@field OriginLocationIndex integer
---@field PathLocationIndices integer[]
---@field SelectedMission boolean
---@field TimesAttempted integer
---@field WorldStepsSinceUnlocked integer
---@field WorldStepsUntilExpiry integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Location.LoadedMission
CS.Barotrauma.Location.LoadedMission = {}

---@class CS.Barotrauma.Location.StoreInfo
---@field Balance integer
---@field CustomStoreType CS.Barotrauma.Identifier
---@field DailySpecials CS.Barotrauma.ItemPrefab[]
---@field DisplayName CS.Barotrauma.LocalizedString
---@field Identifier CS.Barotrauma.Identifier
---@field KeepWhenStoresRecreated boolean
---@field Location CS.Barotrauma.Location
---@field private MaxReputationModifier number
---@field MerchantFaction CS.Barotrauma.Identifier
---@field private MinReputationModifier number
---@field PriceModifier integer
---@field RequestedGoods CS.Barotrauma.ItemPrefab[]
---@field StepsSinceSpecialsUpdated integer
---@field Stock CS.Barotrauma.PurchasedItem[]
---@field StoreIdentifiers fun(): CS.Barotrauma.Identifier
---@overload fun(location: CS.Barotrauma.Location): CS.Barotrauma.Location.StoreInfo
---@overload fun(location: CS.Barotrauma.Location, identifier: CS.Barotrauma.Identifier): CS.Barotrauma.Location.StoreInfo
---@overload fun(location: CS.Barotrauma.Location, storeElement: CS.System.Xml.Linq.XElement): CS.Barotrauma.Location.StoreInfo
CS.Barotrauma.Location.StoreInfo = {}

---@param items CS.Barotrauma.SoldItem[]
function CS.Barotrauma.Location.StoreInfo.AddStock(items) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@return CS.Barotrauma.PurchasedItem
---@overload fun(location: CS.Barotrauma.Location, itemPrefab: CS.Barotrauma.ItemPrefab, priceInfo: CS.Barotrauma.PriceInfo): CS.Barotrauma.PurchasedItem
---@overload fun(location: CS.Barotrauma.Location, itemPrefab: CS.Barotrauma.ItemPrefab, priceInfo: CS.Barotrauma.PriceInfo, lifetimeStockLeft: (integer | nil)): CS.Barotrauma.PurchasedItem
function CS.Barotrauma.Location.StoreInfo.CreateInitialStockItem(itemPrefab, priceInfo) end

---@return CS.Barotrauma.PurchasedItem[]
function CS.Barotrauma.Location.StoreInfo.CreateStock() end

function CS.Barotrauma.Location.StoreInfo.GeneratePriceModifier() end

function CS.Barotrauma.Location.StoreInfo.GenerateSpecials() end

---@param item CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@param considerDailySpecials? boolean
---@return integer
function CS.Barotrauma.Location.StoreInfo.GetAdjustedItemBuyPrice(item, priceInfo, considerDailySpecials) end

---@param item CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@param considerRequestedGoods? boolean
---@return integer
function CS.Barotrauma.Location.StoreInfo.GetAdjustedItemSellPrice(item, priceInfo, considerRequestedGoods) end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Location.StoreInfo.GetMerchantOrLocationFactionIdentifier() end

---@private
---@param item CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@return number
function CS.Barotrauma.Location.StoreInfo.GetPluginBuyPriceMultiplier(item, priceInfo) end

---@param buying boolean
---@return number
function CS.Barotrauma.Location.StoreInfo.GetReputationModifier(buying) end

---@param item CS.Barotrauma.ItemPrefab
---@param priceInfo CS.Barotrauma.PriceInfo
---@return boolean
function CS.Barotrauma.Location.StoreInfo.IsMarkedUp(item, priceInfo) end

---@param priceInfo CS.Barotrauma.PriceInfo
---@return boolean
function CS.Barotrauma.Location.StoreInfo.MeetsPurchaseRequirements(priceInfo) end

---@private
---@param storeKey CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.Location.StoreInfo.ParseStoreIdentifiers(storeKey) end

---@param items CS.Barotrauma.PurchasedItem[]
function CS.Barotrauma.Location.StoreInfo.RemoveStock(items) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Location.StoreInfo.Save() end

---@param factionIdentifier CS.Barotrauma.Identifier
function CS.Barotrauma.Location.StoreInfo.SetMerchantFaction(factionIdentifier) end

---@return string
function CS.Barotrauma.Location.StoreInfo.ToString() end

---@param item CS.Barotrauma.ItemPrefab
---@return boolean
---@return CS.Barotrauma.PriceInfo
function CS.Barotrauma.Location.StoreInfo.TryOverridePriceInfo(item) end

---@class CS.Barotrauma.Location.TakenItem
---@field Identifier CS.Barotrauma.Identifier
---@field ModuleIndex integer
---@field OriginalContainerIndex integer
---@field OriginalID integer
---@overload fun(item: CS.Barotrauma.Item): CS.Barotrauma.Location.TakenItem
---@overload fun(identifier: CS.Barotrauma.Identifier, originalID: integer, originalContainerIndex: integer, moduleIndex: integer): CS.Barotrauma.Location.TakenItem
CS.Barotrauma.Location.TakenItem = {}

---@param obj CS.Barotrauma.Location.TakenItem
---@return boolean
function CS.Barotrauma.Location.TakenItem.IsEqual(obj) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Location.TakenItem.Matches(item) end

---@class CS.Barotrauma.LocationConnection
--- Missions that take place in this level, originating from the location at either side.
---@field AvailableMissions fun(): CS.Barotrauma.Mission
---@field CenterPos CS.Microsoft.Xna.Framework.Vector2
---@field Length number
---@field LevelData CS.Barotrauma.LevelData
---@field Locations CS.Barotrauma.Location[]
---@field Biome CS.Barotrauma.Biome
---@field CrackSegments CS.Microsoft.Xna.Framework.Vector2[][]
---@field Difficulty number
--- Number of icons (e.g. beacon station, hunting grounds, depth warning) on the connection. Calculated by and set by the Map draw methods.
---@field IconCount integer
---@field Locked boolean
--- Mission icons to display on the campaign map. Note that some of the missions may have already been failed/completed, but the icon is still present (e.g. until it moves to the end of the connection)
---@field MissionIcons CS.Barotrauma.Map.MissionIcon[]
---@field Passed boolean
---@overload fun(location1: CS.Barotrauma.Location, location2: CS.Barotrauma.Location): CS.Barotrauma.LocationConnection
CS.Barotrauma.LocationConnection = {}

---@param location CS.Barotrauma.Location
---@return CS.Barotrauma.Location
function CS.Barotrauma.LocationConnection.OtherLocation(location) end

---@class CS.Barotrauma.LocationType: CS.Barotrauma.PrefabWithUintIdentifier
--- Can this location type be used in the random, non-campaign levels that don't take place in any specific zone
---@field AllowInRandomLevels boolean
---@field BiomeGate CS.Barotrauma.LocationType.BiomeGateSetting
---@field DailySpecialPriceModifier number
--- Default number of daily specials in stores. Defaults to 1. Can be overridden by the Store definition.
---@field DailySpecialsCount integer
---@field DescriptionInRadiation CS.Barotrauma.Identifier
--- Used as criteria for validating if a given event set is suitable for this locationType. For example, if set to "city", events that appear in "city" type locations can also appear here (in addition to events configured to be suitable specifically for this location type).
---@field EventLocationType CS.Barotrauma.Identifier
--- If set, forces the location to be assigned to this faction. Set to "None" if you don't want the location to be assigned to any faction.
---@field Faction CS.Barotrauma.Identifier
---@field ForceAsStartOutpost boolean
--- Does this location type by default have any hireable characters? Note that the faction the location belongs to might offer some hires on top of this. Use HasHireableCharacters unless you want to specifically exclude the faction-specific hires.
---@field HasHireableCharacters boolean
---@field HasOutpost boolean
--- If set to true, only event sets that explicitly define this location type in LocationTypeIdentifiers can be selected at this location. Defaults to false.
---@field IgnoreGenericEvents boolean
--- When unlocking a mission, the destination is chosen semi-randomly, preferring paths with less missions, and paths that lead further on the map. This can be used to increase/decrease the preference of choosing a path leading to this location type. Used as a multiplier for the weights of the paths (e.g. 10 would mean the path is x10 more likely to be selected).
---@field MissionDestinationPreferability number
---@field NameFormats fun(): string
---@field RadiationSprite CS.Barotrauma.Sprite
---@field ReplaceInRadiation CS.Barotrauma.Identifier
---@field RequestGoodBuyPriceModifier number
---@field RequestGoodPriceModifier number
--- Default number of requested goods in stores. Defaults to 1. Can be overridden by the Store definition.
---@field RequestedGoodsCount integer
--- If set, forces the location to be assigned to this secondary faction. Set to "None" if you don't want the location to be assigned to any secondary faction.
---@field SecondaryFaction CS.Barotrauma.Identifier
--- Should submarines that can be sold by any faction (= submarines without any SoldByFaction restrictions) be sellable at this location type?
---@field SellSubmarinesSoldByAnyFaction boolean
---@field ShipyardPriceMultiplier number
--- If enabled, an indicator (icon and an arrow pointing towards the location) will be shown on the map when the location is off-screen. Defaults to false.
---@field ShowOffScreenIndicator boolean
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field StoreBuyPriceModifier number
---@field StoreInitialBalance integer
---@field StoreMaxReputationModifier number
---@field StoreMinReputationModifier number
--- In percentages
---@field StorePriceModifierRange integer
---@field StoreSellPriceModifier number
--- Can be used to make the submarine tiers available from the given location type also available from this location type. For example, if set to "city", submarine tiers that can be purchased from the "city" type locations can also be purchased from here.
---@field SubmarineTierLocationType CS.Barotrauma.Identifier
--- When unlocking a mission, the destination is chosen semi-randomly, preferring paths with less missions, and paths that lead further on the map. This can be used to ensure at least one mission is unlocked on the path leading to this location type, even if it requires backtracking.
---@field TryToGuaranteeAsMissionDestination boolean
--- If set, outpost modules configured to be suitable for the specified location type can also be used in this type of location.
---@field UseOutpostModulesOfLocationType CS.Barotrauma.Identifier
---@field UsePortraitInRandomLoadingScreens boolean
--- Should automatic docking always be refused when approaching the outpost in this location?
---@field AlwaysRefuseAutoDocking boolean
---@field AreaSettings CS.Barotrauma.LocationType.AreaSettingData[]
--- Custom text displayed when auto docking is refused in this location.
---@field AutoDockingRefuseText string
--- Can be used to make the location type use the same background music tracks as another location type.
---@field BackgroundMusicLocationType CS.Barotrauma.Identifier
---@field BeaconStationChance number
---@field CanChangeTo CS.Barotrauma.LocationTypeChange[]
---@field ConfigElement CS.Barotrauma.ContentXElement
---@field Description CS.Barotrauma.LocalizedString
--- If set, the type of the location can never be changed (e.g. by missions, events, or a player claiming the outpost)
---@field DisallowLocationTypeChanges boolean
--- Forces all locations of this LocationType to use the given name. Can either be a text tag or the actual name.
---@field ForceLocationName CS.Barotrauma.Identifier
--- Identifiers of the stores that a location of this type is forced to have. Can be used to allow stores that are normally not available in this location type, in case there's e.g. ways for events to spawn some special merchants in the location, without that merchant being present in the outpost generation parameters.
---@field ForcedStoreIdentifiers CS.Barotrauma.Identifier[]
---@field HideEntitySubcategories string[]
--- What percentage of the default population must be alive before killed characters stop being replaced and the outpost starts a countdown to being abandoned?
---@field InsufficientPopulationThreshold number
--- Is this location type considered valid for e.g. events and missions that should be available in "any outpost"?
---@field IsValidForAnyOutpostEventOrMission boolean
---@field MissionIdentifiers CS.Barotrauma.Identifier[]
---@field MissionTags CS.Barotrauma.Identifier[]
---@field Name CS.Barotrauma.LocalizedString
---@field OutpostTeam CS.Barotrauma.CharacterTeamType
--- Should automatic docking be refused when entering this type of outpost for the first time?
---@field RefuseAutoDockingOnFirstVisit boolean
--- How many world steps it takes until killed characters are replaced with new ones?
---@field ReplaceKilledCharactersAfter integer
---@field ShowSonarMarker boolean
---@field private forceOutpostGenerationParamsIdentifier CS.Barotrauma.Identifier
---@field private hireableJobs CS.System.ValueTuple<CS.Barotrauma.Identifier, number, boolean>[]
---@field private nameFormatLanguage CS.Barotrauma.LanguageIdentifier
---@field private nameFormats string[] | nil
---@field private nameIdentifiers CS.Barotrauma.Identifier[] | nil
---@field private portraits CS.Barotrauma.Sprite[]
---@field private rawNames string[]
---@field private totalHireableWeight number
---@field Prefabs fun(): CS.Barotrauma.LocationType
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.LocationTypesFile): CS.Barotrauma.LocationType
CS.Barotrauma.LocationType = {}

function CS.Barotrauma.LocationType.Dispose() end

---@return CS.Barotrauma.OutpostGenerationParams
function CS.Barotrauma.LocationType.GetForcedOutpostGenerationParams() end

---@return fun(): CS.Barotrauma.JobPrefab
function CS.Barotrauma.LocationType.GetHireablesMissingFromCrew() end

---@param randomSeed integer
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.LocationType.GetPortrait(randomSeed) end

---@return CS.Barotrauma.JobPrefab
function CS.Barotrauma.LocationType.GetRandomHireable() end

---@param rand CS.System.Random
---@param existingLocations fun(): CS.Barotrauma.Location
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.LocationType.GetRandomNameId(rand, existingLocations) end

---@param rand CS.System.Random
---@param existingLocations fun(): CS.Barotrauma.Location
---@return string
function CS.Barotrauma.LocationType.GetRandomRawName(rand, existingLocations) end

---@return boolean
function CS.Barotrauma.LocationType.HasCounts() end

---@param zone integer | nil
---@param biomeIdentifier CS.Barotrauma.Identifier | nil
---@return boolean
function CS.Barotrauma.LocationType.IsValidForZoneOrBiome(zone, biomeIdentifier) end

---@param rand CS.System.Random
---@param zone integer | nil
---@param biomeId CS.Barotrauma.Identifier | nil
---@param requireOutpost? boolean
---@param predicate fun(arg: CS.Barotrauma.LocationType): boolean
---@return CS.Barotrauma.LocationType
function CS.Barotrauma.LocationType.Random(rand, zone, biomeId, requireOutpost, predicate) end

---@return string
function CS.Barotrauma.LocationType.ToString() end

---@class CS.Barotrauma.LocationType.AreaSettingData
---@field Commonness number
---@field DesiredPosition number | nil
---@field HasCounts boolean
---@field HasValidData boolean
---@field MaxCount integer | nil
---@field MinCount integer | nil
CS.Barotrauma.LocationType.AreaSettingData = {}

---@param zone integer | nil
---@param biomeId CS.Barotrauma.Identifier | nil
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.Matches(zone, biomeId) end

---@param biomeIdentifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.MatchesBiome(biomeIdentifier) end

---@param map CS.Barotrauma.Map
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.MatchesLocation(map, location) end

---@param locationTypeCount CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.MatchesRemainingCount(locationTypeCount) end

---@param zoneIndex integer
---@return boolean
function CS.Barotrauma.LocationType.AreaSettingData.MatchesZone(zoneIndex) end

---@enum CS.Barotrauma.LocationType.BiomeGateSetting
CS.Barotrauma.LocationType.BiomeGateSetting = {
    Allow = 0,
    Deny = 1,
    Force = 2,
}

---@class CS.Barotrauma.LocationTypeChange
---@field ChangeToType CS.Barotrauma.Identifier
--- The location can't change it's type for this many turns after this location type changes occurs
---@field CooldownAfterChange integer
---@field CurrentType CS.Barotrauma.Identifier
--- The change can't happen if there's one or more of the given types of locations near this one
---@field DisallowedAdjacentLocations CS.Barotrauma.Identifier[]
--- How close the location needs to be to one of the DisallowedAdjacentLocations for the change to be disabled
---@field DisallowedProximity integer
--- Modifiers that adjust the base Probability of the ChangeTo. NOTE: Applied in the order they're defined in the XML, which matters especially when mixing Add and Multiply
---@field Modifiers fun(): CS.Barotrauma.LocationTypeChange.Modifier
--- Base probability per world step for the location to change. Can be further modified by child Modifier elements.
---@field Probability number
---@field RequireDiscovered boolean
--- If a type change is triggered, a value is randomly chosen within this range and the change is delayed for that many world steps.
---@field RequiredDurationRange CS.Microsoft.Xna.Framework.Point
---@field private messageTag string
---@field private requireChangeMessages boolean
--- Hard requirements for the location type change to occur.
---@field private requirements CS.Barotrauma.LocationTypeChange.Modifier
---@overload fun(currentType: CS.Barotrauma.Identifier, element: CS.Barotrauma.ContentXElement, requireChangeMessages: boolean, parentDebugName: string, defaultProbability?: number): CS.Barotrauma.LocationTypeChange
CS.Barotrauma.LocationTypeChange = {}

---@param location CS.Barotrauma.Location
---@return number
function CS.Barotrauma.LocationTypeChange.DetermineProbability(location) end

---@param faction CS.Barotrauma.Faction
---@return fun(): string
function CS.Barotrauma.LocationTypeChange.GetMessages(faction) end

---@class CS.Barotrauma.LocationTypeChange.Modifier
---@field Function CS.Barotrauma.LocationTypeChange.Modifier.FunctionType
---@field MaxPopulation number
---@field MinPopulation number
---@field ProbabilityModifier number
---@field ProximityProbabilityIncrease number
---@field RequireBeaconStation boolean
---@field RequireHuntingGrounds boolean
---@field RequiredLocations CS.Barotrauma.Identifier[]
---@field RequiredProximity integer
---@field RequiredProximityForProbabilityIncrease integer
---@overload fun(element: CS.Barotrauma.ContentXElement, change: CS.Barotrauma.LocationTypeChange, parentDebugName: string, isRootElement?: boolean): CS.Barotrauma.LocationTypeChange.Modifier
CS.Barotrauma.LocationTypeChange.Modifier = {}

---@param startLocation CS.Barotrauma.Location
---@param distance integer
---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.AnyWithinDistance(startLocation, distance) end

---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.HasAnyNearbyLocationRequirements() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.HasProbabilityAttribute(element) end

---@param connection CS.Barotrauma.LocationConnection
---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.MatchesConnection(connection) end

---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.LocationTypeChange.Modifier.MatchesLocation(location) end

---@enum CS.Barotrauma.LocationTypeChange.Modifier.FunctionType
CS.Barotrauma.LocationTypeChange.Modifier.FunctionType = {
    Add = 0,
    Multiply = 1,
}

---@class CS.Barotrauma.LocationTypesFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.LocationType>
---@field protected Prefabs fun(): CS.Barotrauma.LocationType
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.LocationTypesFile
CS.Barotrauma.LocationTypesFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.LocationType
function CS.Barotrauma.LocationTypesFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LocationTypesFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.LocationTypesFile.MatchesSingular(identifier) end

---@enum CS.Barotrauma.LosMode
CS.Barotrauma.LosMode = {
    None = 0,
    Transparent = 1,
    Opaque = 2,
}

---@class CS.Barotrauma.LowerLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString): CS.Barotrauma.LowerLString
CS.Barotrauma.LowerLString = {}

function CS.Barotrauma.LowerLString.RetrieveValue() end

---@class CS.Barotrauma.LuaByte
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaByte
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaByte
CS.Barotrauma.LuaByte = {}

---@return string
function CS.Barotrauma.LuaByte.ToString() end

---@class CS.Barotrauma.LuaConverters
---@field private _luaScriptManagementService CS.Barotrauma.LuaCs.ILuaScriptManagementService
---@overload fun(luaScriptManagementService: CS.Barotrauma.LuaCs.ILuaScriptManagementService): CS.Barotrauma.LuaConverters
CS.Barotrauma.LuaConverters = {}

---@private
---@param __function__ any
---@param ... any
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaConverters.Call(__function__, ...) end

---@private
function CS.Barotrauma.LuaConverters.RegisterAction() end

function CS.Barotrauma.LuaConverters.RegisterLuaConverters() end

---@private
---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
function CS.Barotrauma.LuaConverters.RegisterEither(generic0, generic1) end

---@private
---@generic T1
---@param generic0 userdata
---@overload fun(generic0: userdata, generic1: userdata)
---@overload fun(generic0: userdata, generic1: userdata, generic2: userdata, generic3: userdata, generic4: userdata)
function CS.Barotrauma.LuaConverters.RegisterFunc(generic0) end

---@private
---@generic T
---@param generic0 userdata
function CS.Barotrauma.LuaConverters.RegisterImmutableArray(generic0) end

---@private
---@generic T
---@param generic0 userdata
---@param dataType CS.MoonSharp.Interpreter.DataType
function CS.Barotrauma.LuaConverters.RegisterOption(generic0, dataType) end

---@alias CS.Barotrauma.LuaCsAction fun(args: any[])

---@class CS.Barotrauma.LuaCsConfig
---@overload fun(): CS.Barotrauma.LuaCsConfig
CS.Barotrauma.LuaCsConfig = {}

---@private
---@param types CS.System.Type[]
---@param type CS.System.Type
---@param elem CS.System.Xml.Linq.XElement
function CS.Barotrauma.LuaCsConfig.AddTypeAttr(types, type, elem) end

---@private
---@param types CS.System.Type[]
---@param elem CS.System.Xml.Linq.XElement
---@return CS.System.Type
function CS.Barotrauma.LuaCsConfig.GetTypeAttr(types, elem) end

---@private
---@param elem CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.LuaCsConfig.ValueType
function CS.Barotrauma.LuaCsConfig.GetValueType(elem) end

---@private
---@param typesElem CS.System.Xml.Linq.XElement
---@return CS.System.Type[]
function CS.Barotrauma.LuaCsConfig.LoadDocTypes(typesElem) end

---@private
---@param types CS.System.Type[]
---@param name string
---@param value any
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.LuaCsConfig.ParseObject(types, name, value) end

---@private
---@param types CS.System.Type[]
---@param elem CS.System.Xml.Linq.XElement
---@return any
function CS.Barotrauma.LuaCsConfig.ParseValue(types, elem) end

---@param file CS.System.IO.FileStream
---@param obj any
---@overload fun(path: string, obj: any)
function CS.Barotrauma.LuaCsConfig.Save(file, obj) end

---@private
---@param types fun(): CS.System.Type
---@return fun(): CS.System.Xml.Linq.XElement
function CS.Barotrauma.LuaCsConfig.SaveDocTypes(types) end

---@generic T
---@param generic0 userdata
---@param file CS.System.IO.FileStream
---@return T
---@overload fun(generic0: userdata, path: string): T
function CS.Barotrauma.LuaCsConfig.Load(generic0, file) end

---@enum CS.Barotrauma.LuaCsConfig.ValueType
CS.Barotrauma.LuaCsConfig.ValueType = {
    None = 0,
    Text = 1,
    Integer = 2,
    Decimal = 3,
    Boolean = 4,
    Collection = 5,
    Object = 6,
    Enum = 7,
}

---@alias CS.Barotrauma.LuaCsErrorHandler fun(ex: CS.System.Exception, origin: CS.Barotrauma.LuaCs.LuaCsMessageOrigin)

---@alias CS.Barotrauma.LuaCsExceptionHandler fun(ex: CS.System.Exception, origin: CS.Barotrauma.LuaCs.LuaCsMessageOrigin)

---@class CS.Barotrauma.LuaCsFile
---@field private SaveFolder string
---@field private ProhibitedWriteExtensions string[]
---@overload fun(): CS.Barotrauma.LuaCsFile
CS.Barotrauma.LuaCsFile = {}

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.CanReadFromPath(path) end

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.CanWriteToPath(path) end

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.CreateDirectory(path) end

---@param path string
function CS.Barotrauma.LuaCsFile.Delete(path) end

---@param path string
function CS.Barotrauma.LuaCsFile.DeleteDirectory(path) end

---@param sDir string
---@return string[]
function CS.Barotrauma.LuaCsFile.DirSearch(sDir) end

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.DirectoryExists(path) end

---@param path string
---@return boolean
function CS.Barotrauma.LuaCsFile.Exists(path) end

---@param path string
---@return string[]
function CS.Barotrauma.LuaCsFile.GetDirectories(path) end

---@param path string
---@return string[]
function CS.Barotrauma.LuaCsFile.GetFiles(path) end

---@private
---@param path string
---@return string
function CS.Barotrauma.LuaCsFile.GetFullPath(path) end

---@private
---@param fullPath string
---@param directory string
---@param includeSelf? boolean
---@return boolean
function CS.Barotrauma.LuaCsFile.IsInDirectory(fullPath, directory, includeSelf) end

---@param path string
---@param write? boolean
---@return boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedCsException(path, write) end

---@param path string
---@param write? boolean
---@param origin? CS.Barotrauma.LuaCs.LuaCsMessageOrigin
---@return boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedException(path, write, origin) end

---@param path string
---@param write? boolean
---@return boolean
function CS.Barotrauma.LuaCsFile.IsPathAllowedLuaException(path, write) end

---@param path string
---@param destination string
function CS.Barotrauma.LuaCsFile.Move(path, destination) end

---@param path string
---@return CS.System.IO.FileStream
function CS.Barotrauma.LuaCsFile.OpenRead(path) end

---@param path string
---@return CS.System.IO.FileStream
function CS.Barotrauma.LuaCsFile.OpenWrite(path) end

---@param path string
---@return string
function CS.Barotrauma.LuaCsFile.Read(path) end

---@param path string
---@param text string
function CS.Barotrauma.LuaCsFile.Write(path, text) end

---@alias CS.Barotrauma.LuaCsFunc fun(args: any[]): any

---@class CS.Barotrauma.LuaCsLogger
---@field private overlayFrame CS.Barotrauma.GUIFrame
---@field private showTimer number
---@field private textBlock CS.Barotrauma.GUITextBlock
---@overload fun(): CS.Barotrauma.LuaCsLogger
CS.Barotrauma.LuaCsLogger = {}

function CS.Barotrauma.LuaCsLogger.AddToGUIUpdateList() end

---@private
---@param message string
function CS.Barotrauma.LuaCsLogger.CreateOverlay(message) end

---@param ex CS.System.Exception
---@param origin CS.Barotrauma.LuaCs.LuaCsMessageOrigin
function CS.Barotrauma.LuaCsLogger.HandleException(ex, origin) end

---@param message string
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param messageType? CS.Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCsLogger.Log(message, color, messageType) end

---@param message string
---@overload fun(message: string, origin: CS.Barotrauma.LuaCs.LuaCsMessageOrigin)
function CS.Barotrauma.LuaCsLogger.LogError(message) end

---@param message string
---@param serverColor CS.Microsoft.Xna.Framework.Color | nil
---@param clientColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.LuaCsLogger.LogMessage(message, serverColor, clientColor) end

---@param message string
---@param time? number
---@param duration? number
function CS.Barotrauma.LuaCsLogger.ShowErrorOverlay(message, time, duration) end

---@alias CS.Barotrauma.LuaCsMessageLogger fun(message: string)

---@alias CS.Barotrauma.LuaCsPatch fun(self: any, args: table<string, any>): any

---@alias CS.Barotrauma.LuaCsPatchFunc fun(instance: any, ptable: CS.Barotrauma.LuaCs.LuaPatcherService.ParameterTable): CS.MoonSharp.Interpreter.DynValue

---@deprecated
---@class CS.Barotrauma.LuaCsPerformanceCounter
---@field MemoryUsage number
---@field EnablePerformanceCounter boolean
---@field HookElapsedTime table<string, table<string, number>>
---@field UpdateElapsedTime number
---@overload fun(): CS.Barotrauma.LuaCsPerformanceCounter
CS.Barotrauma.LuaCsPerformanceCounter = {}

---@param eventName string
---@param hookName string
---@param ticks integer
function CS.Barotrauma.LuaCsPerformanceCounter.SetHookElapsedTicks(eventName, hookName, ticks) end

---@class CS.Barotrauma.LuaCsSetup
---@field ConfigService CS.Barotrauma.LuaCs.IConfigService
---@field CsRunPolicyValue string
---@field CurrentRunState CS.Barotrauma.RunState
---@field DebugConsoleCommandVanillaIndex integer
---@field EventService CS.Barotrauma.LuaCs.IEventService
---@field Game CS.Barotrauma.LuaCs.LuaGame
---@field HideUserNamesInLogs boolean
---@field Hook CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook
---@field Instance CS.Barotrauma.LuaCsSetup
---@field IsCsEnabled boolean
---@field IsCsEnabledForSession boolean
---@field IsLuaSandboxDisabled boolean
---@field Logger CS.Barotrauma.LuaCs.ILoggerService
---@field Lua CS.MoonSharp.Interpreter.Script
---@field LuaScriptManagementService CS.Barotrauma.LuaCs.ILuaScriptManagementService
---@field Networking CS.Barotrauma.LuaCs.INetworkingService
---@field NetworkingService CS.Barotrauma.LuaCs.INetworkingService
---@field PackageManagementService CS.Barotrauma.LuaCs.IPackageManagementService
---@field PerformanceCounter CS.Barotrauma.LuaCsPerformanceCounter
---@field PerformanceCounterService CS.Barotrauma.PerformanceCounterService
---@field PluginManagementService CS.Barotrauma.LuaCs.IPluginManagementService
---@field PluginPackageManager CS.Barotrauma.LuaCs.IPluginManagementService
---@field Timer CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer
---@field UseCaching boolean
---@field private _csRunPolicy CS.Barotrauma.LuaCs.Data.ISettingList<string>
---@field private _disableLuaSandbox CS.Barotrauma.LuaCs.Data.ISettingBase<boolean>
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _game CS.Barotrauma.LuaCs.LuaGame
---@field private _hideUserNamesInLogs CS.Barotrauma.LuaCs.Data.ISettingBase<boolean>
---@field private _isCsEnabledForSession CS.Barotrauma.LuaCs.Data.ISettingBase<boolean>
---@field private _performanceCounterService CS.Barotrauma.PerformanceCounterService
---@field private _runState CS.Barotrauma.RunState
---@field private _runStateMachine CS.Barotrauma.LuaCs.StateMachine<CS.Barotrauma.RunState>
---@field private _servicesProvider CS.Barotrauma.LuaCs.IServicesProvider
---@field private _useCaching CS.Barotrauma.LuaCs.Data.ISettingBase<boolean>
---@field ClientAssemblyName string
---@field IsClient boolean
---@field IsServer boolean
---@field PackageName string
---@field ServerAssemblyName string
---@field private _luaCsSetup CS.Barotrauma.LuaCsSetup
---@overload fun(): CS.Barotrauma.LuaCsSetup
CS.Barotrauma.LuaCsSetup = {}

---@param __function__ any
---@param ... any
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaCsSetup.CallLuaFunction(__function__, ...) end

function CS.Barotrauma.LuaCsSetup.Dispose() end

---@private
function CS.Barotrauma.LuaCsSetup.DisposeLuaCsConfig() end

---@private
---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCsSetup.GetEnabledPackagesList() end

---@private
---@param enabledRegular CS.Barotrauma.ContentPackage[]
---@return CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCsSetup.GetLuaCsEnabledPackagesList(enabledRegular) end

---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.LuaCsSetup.GetLuaCsPackage() end

---@package
---@param ex CS.System.Exception
---@param origin CS.Barotrauma.LuaCs.LuaCsMessageOrigin
function CS.Barotrauma.LuaCsSetup.HandleException(ex, origin) end

---@private
function CS.Barotrauma.LuaCsSetup.LoadLuaCsConfig() end

---@private
function CS.Barotrauma.LuaCsSetup.OnConfigsLoaded() end

---@param package CS.Barotrauma.CorePackage
---@param regularPackages fun(): CS.Barotrauma.RegularPackage
function CS.Barotrauma.LuaCsSetup.OnEnabledPackageListChanged(package, regularPackages) end

function CS.Barotrauma.LuaCsSetup.OnReloadAllPackages() end

---@param screen CS.Barotrauma.Screen
function CS.Barotrauma.LuaCsSetup.OnScreenSelected(screen) end

---@param message any
function CS.Barotrauma.LuaCsSetup.PrintCsError(message) end

---@param message any
function CS.Barotrauma.LuaCsSetup.PrintCsMessage(message) end

---@param message any
function CS.Barotrauma.LuaCsSetup.PrintGenericError(message) end

---@param message any
function CS.Barotrauma.LuaCsSetup.PrintLuaError(message) end

---@package
---@param message any
function CS.Barotrauma.LuaCsSetup.PrintMessage(message) end

---@private
---@param packages CS.Barotrauma.ContentPackage[]
function CS.Barotrauma.LuaCsSetup.ProcessEnabledPackageChanges(packages) end

---@param onSelection fun(obj: boolean)
---@param joiningServer boolean
function CS.Barotrauma.LuaCsSetup.PromptCSharpMods(onSelection, joiningServer) end

---@package
---@param luaCsPackage CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.LuaCsSetup.ReadHideFromServerListSetting(luaCsPackage) end

---@param targetRunState CS.Barotrauma.RunState
function CS.Barotrauma.LuaCsSetup.SetRunState(targetRunState) end

---@private
---@return CS.Barotrauma.LuaCs.IServicesProvider
function CS.Barotrauma.LuaCsSetup.SetupServicesProvider() end

---@private
---@param serviceProvider CS.Barotrauma.LuaCs.IServicesProvider
function CS.Barotrauma.LuaCsSetup.SetupServicesProviderClient(serviceProvider) end

---@private
---@return CS.Barotrauma.LuaCs.StateMachine<CS.Barotrauma.RunState>
function CS.Barotrauma.LuaCsSetup.SetupStateMachine() end

---@private
function CS.Barotrauma.LuaCsSetup.SubscribeToLuaCsEvents() end

---@class CS.Barotrauma.LuaCsSteam
---@field private itemsBeingDownloaded CS.Barotrauma.LuaCsSteam.WorkshopItemDownload[]
---@field private lastTimeChecked number
---@overload fun(): CS.Barotrauma.LuaCsSteam
CS.Barotrauma.LuaCsSteam = {}

---@private
---@param sourceDirName string
---@param destDirName string
---@param copySubDirs boolean
---@param overwriteExisting? boolean
function CS.Barotrauma.LuaCsSteam.CopyFolder(sourceDirName, destDirName, copySubDirs, overwriteExisting) end

---@param id string
---@param destination string
---@param callback fun(args: any[])
---@overload fun(item: CS.Steamworks.Ugc.Item, destination: string, callback: (fun(args: any[])))
function CS.Barotrauma.LuaCsSteam.DownloadWorkshopItem(id, destination, callback) end

---@private
---@param download CS.Barotrauma.LuaCsSteam.WorkshopItemDownload
---@param startDownload? boolean
function CS.Barotrauma.LuaCsSteam.DownloadWorkshopItemAsync(download, startDownload) end

---@param id string
---@param callback fun(args: any[])
function CS.Barotrauma.LuaCsSteam.GetWorkshopItem(id, callback) end

function CS.Barotrauma.LuaCsSteam.Update() end

---@class CS.Barotrauma.LuaCsSteam.WorkshopItemDownload
---@field Callback fun(args: any[])
---@field Destination string
---@field Item CS.Steamworks.Ugc.Item
---@overload fun(): CS.Barotrauma.LuaCsSteam.WorkshopItemDownload
CS.Barotrauma.LuaCsSteam.WorkshopItemDownload = {}

---@class CS.Barotrauma.LuaCsTimer
---@field IsDisposed boolean
---@field Time number
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _loggerService CS.Barotrauma.LuaCs.ILoggerService
---@field private timedActions CS.Barotrauma.LuaCsTimer.TimedAction[]
---@overload fun(eventService: CS.Barotrauma.LuaCs.IEventService, loggerService: CS.Barotrauma.LuaCs.ILoggerService): CS.Barotrauma.LuaCsTimer
CS.Barotrauma.LuaCsTimer = {}

---@private
---@param timedAction CS.Barotrauma.LuaCsTimer.TimedAction
function CS.Barotrauma.LuaCsTimer.AddTimer(timedAction) end

function CS.Barotrauma.LuaCsTimer.Clear() end

function CS.Barotrauma.LuaCsTimer.Dispose() end

---@return number
function CS.Barotrauma.LuaCsTimer.GetTime() end

---@param action fun(args: any[])
function CS.Barotrauma.LuaCsTimer.NextFrame(action) end

---@param fixedDeltaTime number
function CS.Barotrauma.LuaCsTimer.OnUpdate(fixedDeltaTime) end

---@return CS.FluentResults.Result
function CS.Barotrauma.LuaCsTimer.Reset() end

---@private
function CS.Barotrauma.LuaCsTimer.SubscribeToEvents() end

---@param action fun(args: any[])
---@param millisecondDelay integer
function CS.Barotrauma.LuaCsTimer.Wait(action, millisecondDelay) end

---@class CS.Barotrauma.LuaCsTimer.TimedAction
---@field Action fun(args: any[])
---@field ExecutionTime number
---@overload fun(action: (fun(args: any[])), delayMs: integer): CS.Barotrauma.LuaCsTimer.TimedAction
CS.Barotrauma.LuaCsTimer.TimedAction = {}

---@class CS.Barotrauma.LuaCsTimer.TimerComparer
---@overload fun(): CS.Barotrauma.LuaCsTimer.TimerComparer
CS.Barotrauma.LuaCsTimer.TimerComparer = {}

---@param timedAction1 CS.Barotrauma.LuaCsTimer.TimedAction
---@param timedAction2 CS.Barotrauma.LuaCsTimer.TimedAction
---@return integer
function CS.Barotrauma.LuaCsTimer.TimerComparer.Compare(timedAction1, timedAction2) end

---@class CS.Barotrauma.LuaDouble
---@field Value number
---@overload fun(v: number): CS.Barotrauma.LuaDouble
---@overload fun(v: string): CS.Barotrauma.LuaDouble
CS.Barotrauma.LuaDouble = {}

---@return string
function CS.Barotrauma.LuaDouble.ToString() end

---@class CS.Barotrauma.LuaInt16
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaInt16
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaInt16
CS.Barotrauma.LuaInt16 = {}

---@return string
function CS.Barotrauma.LuaInt16.ToString() end

---@class CS.Barotrauma.LuaInt32
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaInt32
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaInt32
CS.Barotrauma.LuaInt32 = {}

---@return string
function CS.Barotrauma.LuaInt32.ToString() end

---@class CS.Barotrauma.LuaInt64
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaInt64
---@overload fun(lo: number, hi: number): CS.Barotrauma.LuaInt64
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaInt64
CS.Barotrauma.LuaInt64 = {}

---@return string
function CS.Barotrauma.LuaInt64.ToString() end

---@class CS.Barotrauma.LuaPlatformAccessor: CS.MoonSharp.Interpreter.Platforms.PlatformAccessorBase
---@overload fun(): CS.Barotrauma.LuaPlatformAccessor
CS.Barotrauma.LuaPlatformAccessor = {}

---@param content string
function CS.Barotrauma.LuaPlatformAccessor.DefaultPrint(content) end

---@param module CS.MoonSharp.Interpreter.CoreModules
---@return CS.MoonSharp.Interpreter.CoreModules
function CS.Barotrauma.LuaPlatformAccessor.FilterSupportedCoreModules(module) end

---@param envvarname string
---@return string
function CS.Barotrauma.LuaPlatformAccessor.GetEnvironmentVariable(envvarname) end

---@return string
function CS.Barotrauma.LuaPlatformAccessor.GetPlatformNamePrefix() end

---@param type CS.MoonSharp.Interpreter.Platforms.StandardFileType
---@return CS.System.IO.Stream
function CS.Barotrauma.LuaPlatformAccessor.IO_GetStandardStream(type) end

---@return string
function CS.Barotrauma.LuaPlatformAccessor.IO_OS_GetTempFilename() end

---@param filename string
---@param encoding CS.System.Text.Encoding
---@param mode string
---@return CS.System.IO.Stream
function CS.Barotrauma.LuaPlatformAccessor.IO_OpenFile(filename, encoding, mode) end

---@param cmdline string
---@return integer
function CS.Barotrauma.LuaPlatformAccessor.OS_Execute(cmdline) end

---@param exitCode integer
function CS.Barotrauma.LuaPlatformAccessor.OS_ExitFast(exitCode) end

---@param file string
function CS.Barotrauma.LuaPlatformAccessor.OS_FileDelete(file) end

---@param file string
---@return boolean
function CS.Barotrauma.LuaPlatformAccessor.OS_FileExists(file) end

---@param src string
---@param dst string
function CS.Barotrauma.LuaPlatformAccessor.OS_FileMove(src, dst) end

---@param mode string
---@return CS.System.IO.FileAccess
function CS.Barotrauma.LuaPlatformAccessor.ParseFileAccess(mode) end

---@param mode string
---@return CS.System.IO.FileMode
function CS.Barotrauma.LuaPlatformAccessor.ParseFileMode(mode) end

---@class CS.Barotrauma.LuaRequire
---@field private loadedModules table<string, CS.MoonSharp.Interpreter.DynValue>
---@field private lua CS.MoonSharp.Interpreter.Script
---@overload fun(): CS.Barotrauma.LuaRequire
CS.Barotrauma.LuaRequire = {}

---@private
---@param moduleName string
---@param environment CS.MoonSharp.Interpreter.Table
---@param returnValue CS.MoonSharp.Interpreter.DynValue
---@return nil
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.ExecuteModule(moduleName, environment, returnValue) end

---@private
---@param contentPackagePath string
---@return string
function CS.Barotrauma.LuaRequire.FixContentPackagePath(contentPackagePath) end

---@private
---@param path string
---@return string
---@overload fun(moduleName: string, environment: CS.MoonSharp.Interpreter.Table): string
function CS.Barotrauma.LuaRequire.GetContentPackagePath(path) end

---@private
---@param moduleName string
---@param returnValue CS.MoonSharp.Interpreter.DynValue
---@return boolean
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.GetExistingReturnValue(moduleName, returnValue) end

---@param moduleName string
---@param globalContext CS.MoonSharp.Interpreter.Table
---@return CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.Require(moduleName, globalContext) end

---@private
---@param moduleName string
---@param returnValue CS.MoonSharp.Interpreter.DynValue
function CS.Barotrauma.LuaRequire.SaveReturnValue(moduleName, returnValue) end

---@class CS.Barotrauma.LuaSByte
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaSByte
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaSByte
CS.Barotrauma.LuaSByte = {}

---@return string
function CS.Barotrauma.LuaSByte.ToString() end

---@class CS.Barotrauma.LuaSingle
---@field Value number
---@overload fun(v: number): CS.Barotrauma.LuaSingle
---@overload fun(v: string): CS.Barotrauma.LuaSingle
CS.Barotrauma.LuaSingle = {}

---@return string
function CS.Barotrauma.LuaSingle.ToString() end

---@class CS.Barotrauma.LuaUInt16
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaUInt16
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaUInt16
CS.Barotrauma.LuaUInt16 = {}

---@return string
function CS.Barotrauma.LuaUInt16.ToString() end

---@class CS.Barotrauma.LuaUInt32
---@field Value integer
---@overload fun(v: number): CS.Barotrauma.LuaUInt32
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaUInt32
CS.Barotrauma.LuaUInt32 = {}

---@return string
function CS.Barotrauma.LuaUInt32.ToString() end

---@class CS.Barotrauma.LuaUInt64
---@field Value string
---@overload fun(v: number): CS.Barotrauma.LuaUInt64
---@overload fun(lo: number, hi: number): CS.Barotrauma.LuaUInt64
---@overload fun(v: string, radix?: integer): CS.Barotrauma.LuaUInt64
CS.Barotrauma.LuaUInt64 = {}

---@return string
function CS.Barotrauma.LuaUInt64.ToString() end

--- Mersenne Twister based random
---@class CS.Barotrauma.MTRandom: CS.System.Random
---@field private mag01 integer[]
---@field private mt integer[]
---@field private mti integer
---@field private LOWER_MASK integer
---@field private M integer
---@field private MATRIX_A integer
---@field private N integer
---@field private TEMPER1 integer
---@field private TEMPER2 integer
---@field private TEMPER3 integer
---@field private TEMPER4 integer
---@field private TEMPER5 integer
---@field private TEMPER6 integer
---@field private UPPER_MASK integer
---@field private c_realUnitInt number
---@overload fun(): CS.Barotrauma.MTRandom
---@overload fun(seed: integer): CS.Barotrauma.MTRandom
CS.Barotrauma.MTRandom = {}

---@private
function CS.Barotrauma.MTRandom.GenRandAll() end

--- (Re)initialize this instance with provided 32 bit seed
---@private
---@param seed integer
function CS.Barotrauma.MTRandom.Initialize(seed) end

--- Generates a random value that is greater or equal than 0 and less than Int32.MaxValue
---@return integer
---@overload fun(maxValue: integer): integer
---@overload fun(minValue: integer, maxValue: integer): integer
function CS.Barotrauma.MTRandom.Next() end

---@param buffer integer[]
---@overload fun()
function CS.Barotrauma.MTRandom.NextBytes(buffer) end

--- Returns random value larger or equal to 0.0 and less than 1.0
---@return number
function CS.Barotrauma.MTRandom.NextDouble() end

--- Generates a random value greater or equal than 0 and less or equal than Int32.MaxValue (inclusively)
---@return integer
function CS.Barotrauma.MTRandom.NextInt32() end

--- Generates a random value from UInt32.MinValue to UInt32.MaxValue, inclusively
---@private
---@return integer
function CS.Barotrauma.MTRandom.NextUInt32() end

---@class CS.Barotrauma.MainMenuScreen: CS.Barotrauma.Screen
---@field private RemoteContentUrl string
---@field private backgroundSprite CS.Barotrauma.Sprite
---@field private backgroundSpriteContentPackage CS.Barotrauma.ContentPackage
---@field private buttonsParent CS.Barotrauma.GUIComponent
---@field private campaignSetupUI CS.Barotrauma.SinglePlayerCampaignSetupUI
---@field private creditsPlayer CS.Barotrauma.CreditsPlayer
---@field private extraContentButton CS.Barotrauma.GUIButton
---@field private extraContentNotificationButton CS.Barotrauma.GUIButton
---@field private game CS.Barotrauma.GameMain
---@field private gameAnalyticsStatusText CS.Barotrauma.GUITextBlock
---@field private hostServerButton CS.Barotrauma.GUIButton
---@field private isPublicBox CS.Barotrauma.GUITickBox
---@field private joinServerButton CS.Barotrauma.GUIButton
---@field private karmaBox CS.Barotrauma.GUITickBox
---@field private languageDropdown CS.Barotrauma.GUIDropDown
---@field private leftTextFooterLayout CS.Barotrauma.GUILayoutGroup
---@field private maxPlayersBox CS.Barotrauma.GUITextBox
---@field private menuTabs table<CS.Barotrauma.MainMenuScreen.Tab, CS.Barotrauma.GUIFrame>
---@field private modUpdateStatus CS.System.ValueTuple<CS.System.DateTime, integer>
---@field private modUpdatesButton CS.Barotrauma.GUIButton
---@field private modsButton CS.Barotrauma.GUIButton
---@field private modsButtonContainer CS.Barotrauma.GUIFrame
---@field private passwordBox CS.Barotrauma.GUITextBox
---@field private playstyleBanner CS.Barotrauma.GUIImage
---@field private playstyleDescription CS.Barotrauma.GUITextBlock
---@field private remoteContentContainer CS.Barotrauma.GUIComponent
---@field private remoteContentDoc CS.System.Xml.Linq.XDocument
---@field private rightTextFooterLayout CS.Barotrauma.GUILayoutGroup
---@field private selectedTab CS.Barotrauma.MainMenuScreen.Tab
---@field private serverExecutableDropdown CS.Barotrauma.GUIDropDown
---@field private serverNameBox CS.Barotrauma.GUITextBox
---@field private titleText CS.Barotrauma.GUIComponent
---@field private tutorialBanner CS.Barotrauma.GUIImage
---@field private tutorialDescription CS.Barotrauma.GUITextBlock
---@field private tutorialHeader CS.Barotrauma.GUITextBlock
---@field private tutorialList CS.Barotrauma.GUIListBox
---@field private versionMismatchWarning CS.Barotrauma.GUIComponent
---@field private wrongPasswordBanBox CS.Barotrauma.GUITickBox
---@field DismissedNotifications fun(): CS.Barotrauma.Identifier
---@field private ModUpdateInterval CS.System.TimeSpan
---@field WorkshopItemsToUpdate fun(): string
---@overload fun(game: CS.Barotrauma.GameMain): CS.Barotrauma.MainMenuScreen
CS.Barotrauma.MainMenuScreen = {}

---@param id CS.Barotrauma.Identifier
function CS.Barotrauma.MainMenuScreen.AddDismissedNotification(id) end

function CS.Barotrauma.MainMenuScreen.AddToGUIUpdateList() end

---@private
---@return boolean
function CS.Barotrauma.MainMenuScreen.CanHostServer() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.MainMenuScreen.ChangeMaxPlayers(button, obj) end

---@private
function CS.Barotrauma.MainMenuScreen.CreateCampaignSetupUI() end

---@private
function CS.Barotrauma.MainMenuScreen.CreateHostServerFields() end

---@private
function CS.Barotrauma.MainMenuScreen.CreateTutorialTab() end

function CS.Barotrauma.MainMenuScreen.Deselect() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.MainMenuScreen.Draw(deltaTime, graphics, spriteBatch) end

---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.MainMenuScreen.DrawBackground(graphics, spriteBatch) end

---@private
function CS.Barotrauma.MainMenuScreen.FetchRemoteContent() end

---@private
---@param path string
---@param backupIndex CS.Barotrauma.Option<integer>
function CS.Barotrauma.MainMenuScreen.LoadGame(path, backupIndex) end

function CS.Barotrauma.MainMenuScreen.OnContentPackagesChanged() end

---@param fixedSeed? boolean
---@param sub CS.Barotrauma.Identifier
---@param difficulty? number
---@param levelGenerationParams CS.Barotrauma.LevelGenerationParams
function CS.Barotrauma.MainMenuScreen.QuickStart(fixedSeed, sub, difficulty, levelGenerationParams) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.MainMenuScreen.QuitClicked(button, obj) end

function CS.Barotrauma.MainMenuScreen.RefreshDlcNotificationVisibility() end

---@private
---@param t CS.System.Threading.Tasks.Task
function CS.Barotrauma.MainMenuScreen.RemoteContentReceived(t) end

---@private
---@param button CS.Barotrauma.GUIButton
function CS.Barotrauma.MainMenuScreen.ResetButtonStates(button) end

function CS.Barotrauma.MainMenuScreen.ResetModUpdateButton() end

---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.MainMenuScreen.ReturnToMainMenu(button, obj) end

function CS.Barotrauma.MainMenuScreen.Select() end

---@private
---@param screen CS.Barotrauma.Screen
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.MainMenuScreen.SelectScreenWithWaitCursor(screen) end

---@private
---@param tab CS.Barotrauma.MainMenuScreen.Tab
---@return boolean
---@overload fun(button: CS.Barotrauma.GUIButton, obj: any): boolean
function CS.Barotrauma.MainMenuScreen.SelectTab(tab) end

---@private
---@param tutorial CS.Barotrauma.Tutorials.Tutorial
function CS.Barotrauma.MainMenuScreen.SelectTutorial(tutorial) end

---@private
function CS.Barotrauma.MainMenuScreen.SetBackgroundSprite() end

---@private
function CS.Barotrauma.MainMenuScreen.SetMenuTabPositioning() end

---@private
---@param playStyle CS.Barotrauma.Networking.PlayStyle
function CS.Barotrauma.MainMenuScreen.SetServerPlayStyle(playStyle) end

---@private
---@param tabToContinueTo CS.Barotrauma.MainMenuScreen.Tab
function CS.Barotrauma.MainMenuScreen.ShowTutorialSkipWarning(tabToContinueTo) end

---@private
---@param selectedSub CS.Barotrauma.SubmarineInfo
---@param savePath string
---@param mapSeed string
---@param settings CS.Barotrauma.CampaignSettings
function CS.Barotrauma.MainMenuScreen.StartGame(selectedSub, savePath, mapSeed, settings) end

---@private
function CS.Barotrauma.MainMenuScreen.StartServer() end

---@private
function CS.Barotrauma.MainMenuScreen.TryStartServer() end

---@param deltaTime number
function CS.Barotrauma.MainMenuScreen.Update(deltaTime) end

function CS.Barotrauma.MainMenuScreen.UpdateInstanceTutorialButtons() end

---@private
function CS.Barotrauma.MainMenuScreen.UpdateOutOfDateWorkshopItemCount() end

---@private
function CS.Barotrauma.MainMenuScreen.UpdateTutorialList() end

---@private
---@param messageBox CS.Barotrauma.GUIMessageBox
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.MainMenuScreen.WaitForSubmarineHashCalculations(messageBox) end

---@enum CS.Barotrauma.MainMenuScreen.Tab
CS.Barotrauma.MainMenuScreen.Tab = {
    NewGame = 0,
    LoadGame = 1,
    HostServer = 2,
    Settings = 3,
    Tutorials = 4,
    JoinServer = 5,
    CharacterEditor = 6,
    SubmarineEditor = 7,
    Mods = 8,
    ExtraContent = 9,
    Credits = 10,
    Empty = 11,
}

---@class CS.Barotrauma.MalfunctionEvent: CS.Barotrauma.Event
---@field private decreaseConditionAmount number
---@field private duration number
---@field private maxItemAmount integer
---@field private minItemAmount integer
---@field private targetItemIdentifiers CS.Barotrauma.Identifier[]
---@field private targetItems CS.Barotrauma.Item[]
---@field private timer number
---@overload fun(prefab: CS.Barotrauma.EventPrefab, seed: integer): CS.Barotrauma.MalfunctionEvent
CS.Barotrauma.MalfunctionEvent = {}

---@protected
---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.MalfunctionEvent.InitEventSpecific(parentSet) end

---@return string
function CS.Barotrauma.MalfunctionEvent.ToString() end

---@param deltaTime number
function CS.Barotrauma.MalfunctionEvent.Update(deltaTime) end

---@class CS.Barotrauma.Map
---@field Connections CS.Barotrauma.LocationConnection[]
---@field CurrentLocation CS.Barotrauma.Location
---@field CurrentLocationIndex integer
---@field EndLocations fun(): CS.Barotrauma.Location
---@field GenerationParams CS.Barotrauma.MapGenerationParams
---@field private GenericMissionIconScale number
---@field HasBlockingTooltip boolean
---@field Height integer
---@field HighlightedLocation CS.Barotrauma.Location
---@field IsLocationInfoPanelVisible boolean
---@field LocationToTeleportTo CS.Barotrauma.Location
---@field Locations CS.Barotrauma.Location[]
---@field OrderedBiomes fun(): CS.Barotrauma.Biome
---@field Seed string
---@field SelectedConnection CS.Barotrauma.LocationConnection
---@field SelectedLocation CS.Barotrauma.Location
---@field SelectedLocationIndex integer
---@field StartLocation CS.Barotrauma.Location
---@field Width integer
---@field WorldStepCount integer
---@field AllowDebugTeleport boolean
---@field DrawOffset CS.Microsoft.Xna.Framework.Vector2
--- Is some custom element (implemented by a plugin) currently blocking interaction with the map icons/buttons.
---@field IsCustomElementBlocking boolean
--- From -> To
---@field OnLocationChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Map.LocationChangeInfo>
---@field OnLocationSelected fun(arg1: CS.Barotrauma.Location, arg2: CS.Barotrauma.LocationConnection)
---@field OnMissionsSelected fun(arg1: CS.Barotrauma.LocationConnection, arg2: (fun(): CS.Barotrauma.Mission))
---@field Radiation CS.Barotrauma.Radiation
---@field private _orderedBiomes fun(): CS.Barotrauma.Biome
---@field private beaconStationActiveText CS.Barotrauma.RichString
---@field private beaconStationInactiveText CS.Barotrauma.RichString
---@field private borders CS.Microsoft.Xna.Framework.Rectangle
---@field private cameraNoiseStrength number
---@field private connectionHighlightState number
---@field private currLocationIndicatorPos CS.Microsoft.Xna.Framework.Vector2
---@field private drawOffsetNoise CS.Microsoft.Xna.Framework.Vector2
---@field private endLocations CS.Barotrauma.Location[]
---@field private furthestDiscoveredLocation CS.Barotrauma.Location
---@field private generationParams CS.Barotrauma.MapGenerationParams
---@field private hudVisibility number
---@field private isNotificationBubbleHighlighted boolean
---@field private locationInfoOverlay CS.Barotrauma.GUIComponent
---@field private locationInfoOverlayTimer number
--- Discovered location = location that's visible on the map, not necessarily visited. Locations can be discovered by e.g. a mission unlocking in some remote location.
---@field private locationsDiscovered CS.Barotrauma.Location[]
--- Visited location = a location the player has either actually visited, or a "remotely visited" location.
---@field private locationsVisited CS.Barotrauma.Location[]
--- Locations that have been marked as visited without the players actually going there (e.g. reached by an expedition). Subset of locationsVisited. Removed from here when the players visit the location themselves.
---@field private locationsVisitedRemotely fun(): CS.Barotrauma.Location
---@field private mapAnimQueue fun(): CS.Barotrauma.Map.MapAnim
---@field private mapNotifications CS.Barotrauma.Map.MapNotification[]
---@field private mapTiles CS.Barotrauma.Sprite[]
---@field private pendingSubInfo CS.Barotrauma.SubmarineInfo.PendingSubInfo
---@field private targetZoom number
---@field private tileDiscovered boolean[]
--- Currently active tooltip: isBlocking determines whether the tooltip should disable interaction with elements such as shortcut icons
---@field private tooltip CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Rectangle, CS.Barotrauma.RichString, boolean> | nil
---@field private trackedLocationDiscoveryAndVisitOrder boolean
---@field private zoom number
---@field private LocationHighlightRadiusMultiplier number
--- Delay before the location info overlay is shown when hovering over a location.
---@field private LocationInfoOverlayDelay number
---@field private noiseOverlay CS.Barotrauma.Sprite
---@overload fun(settings: CS.Barotrauma.CampaignSettings): CS.Barotrauma.Map
---@overload fun(campaign: CS.Barotrauma.CampaignMode, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Map
---@overload fun(campaign: CS.Barotrauma.CampaignMode, seed: string): CS.Barotrauma.Map
CS.Barotrauma.Map = {}

---@param message CS.Barotrauma.LocalizedString
---@param relatedLocation CS.Barotrauma.Location
function CS.Barotrauma.Map.AddMapNotification(message, relatedLocation) end

---@private
---@param lt CS.Barotrauma.LocationType
---@return boolean
function CS.Barotrauma.Map.AllowAsBiomeGate(lt) end

--- Assign biomes for the connections between locations, ad for the locations that don't yet have a biome assigned.
---@private
---@param rand CS.System.Random
function CS.Barotrauma.Map.AssignBiomes(rand) end

--- Assigns the correct outpost generation parameters to the end locations. Also checks and ensures that all of them are correctly assigned to the end biome, and have a location type that can be generated in the end biome. Strangely shaped custom maps may sometimes generate in a way that there aren't enough locations in the last biome to assign as the end locations, and we may end up choosing locations in the second-to-last biome instead - let's correct that here.
---@private
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Map.AssignEndLocationLevelData(campaign) end

---@param connection CS.Barotrauma.LocationConnection
---@param campaign CS.Barotrauma.CampaignMode
---@return number
function CS.Barotrauma.Map.CalculateDifficultyForConnection(connection, campaign) end

---@param location CS.Barotrauma.Location
---@param campaign CS.Barotrauma.CampaignMode
---@return number
function CS.Barotrauma.Map.CalculateDifficultyForLocation(location, campaign) end

---@private
---@param mapPosition number
---@param campaign CS.Barotrauma.CampaignMode
---@param biome CS.Barotrauma.Biome
---@return number
function CS.Barotrauma.Map.CalculateDifficultyForMapPosition(mapPosition, campaign, biome) end

--- Changes the type of a location. Can be used by plugins to change location types.
---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
---@param change CS.Barotrauma.LocationTypeChange
---@return boolean
---@overload fun(campaign: CS.Barotrauma.CampaignMode, location: CS.Barotrauma.Location, newType: CS.Barotrauma.LocationType, cooldownAfterChange?: integer): boolean
function CS.Barotrauma.Map.ChangeLocationType(campaign, location, change) end

---@private
---@param location CS.Barotrauma.Location
---@param prevName CS.Barotrauma.LocalizedString
---@param change CS.Barotrauma.LocationTypeChange
function CS.Barotrauma.Map.ChangeLocationTypeProjSpecific(location, prevName, change) end

function CS.Barotrauma.Map.CheckForErrors() end

---@private
---@param drawOffset CS.Microsoft.Xna.Framework.Vector2
---@param mapRect CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Map.ClampDrawOffset(drawOffset, mapRect) end

---@private
function CS.Barotrauma.Map.CleanupLocationInfoOverlay() end

function CS.Barotrauma.Map.ClearAllSelections() end

---@private
function CS.Barotrauma.Map.ClearAnimQueue() end

--- Clears the history of discovered and visited locations. Used when loading a save file to reset the state before applying the saved data, and when resetting the campaign map after finishing the campaign.
function CS.Barotrauma.Map.ClearLocationHistory() end

---@private
function CS.Barotrauma.Map.ClearLocationHistoryProjSpecific() end

---@private
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Map.CreateEndLocation(campaign) end

---@private
---@param location CS.Barotrauma.Location
function CS.Barotrauma.Map.CreateLocationInfoOverlay(location) end

---@private
---@return boolean
function CS.Barotrauma.Map.DetermineRadiationDisabledByPlugin() end

---@param location CS.Barotrauma.Location
---@param checkTalents? boolean
function CS.Barotrauma.Map.Discover(location, checkTalents) end

---@param campaign CS.Barotrauma.CampaignMode
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param mapContainer CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Map.Draw(campaign, spriteBatch, mapContainer) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param connection CS.Barotrauma.LocationConnection
---@param viewArea CS.Microsoft.Xna.Framework.Rectangle
---@param viewOffset CS.Microsoft.Xna.Framework.Vector2
---@param currentDisplayLocation CS.Barotrauma.Location
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Map.DrawConnection(spriteBatch, connection, viewArea, viewOffset, currentDisplayLocation, overrideColor) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Map.DrawDecorativeHUD(spriteBatch, rect) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param strength number
function CS.Barotrauma.Map.DrawNoise(spriteBatch, rect, strength) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param location CS.Barotrauma.Location
---@param currentDisplayLocation CS.Barotrauma.Location
---@param iconPos CS.Microsoft.Xna.Framework.Vector2
---@param iconScale number
---@param pulseAmount number
function CS.Barotrauma.Map.DrawNotificationIcons(spriteBatch, location, currentDisplayLocation, iconPos, iconScale, pulseAmount) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Map.DrawNotifications(spriteBatch, container) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param mapRect CS.Microsoft.Xna.Framework.Rectangle
---@param campaign CS.Barotrauma.CampaignMode
---@param iconColor CS.Microsoft.Xna.Framework.Color
---@param iconPos CS.Microsoft.Xna.Framework.Vector2
---@param location CS.Barotrauma.Location
---@param missionIconScale number
---@param overrideIcon CS.Barotrauma.Sprite
function CS.Barotrauma.Map.DrawOffScreenMissionIcon(spriteBatch, mapRect, campaign, iconColor, iconPos, location, missionIconScale, overrideIcon) end

---@private
---@param seeds CS.Barotrauma.LocationConnection[]
function CS.Barotrauma.Map.ExpandBiomes(seeds) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
function CS.Barotrauma.Map.ForceLocationTypeToNone(campaign, location) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.Map.Generate(campaign) end

---@private
function CS.Barotrauma.Map.GenerateAllLocationConnectionVisuals() end

---@private
---@param connection CS.Barotrauma.LocationConnection
function CS.Barotrauma.Map.GenerateLocationConnectionVisuals(connection) end

---@param mapPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Biome
---@overload fun(xPos: number): CS.Barotrauma.Biome
function CS.Barotrauma.Map.GetBiome(mapPos) end

---@param location CS.Barotrauma.Location
---@return integer | nil
function CS.Barotrauma.Map.GetDiscoveryIndex(location) end

---@param startLocation CS.Barotrauma.Location
---@param maxDistance integer
---@param criteria fun(arg: CS.Barotrauma.Location): boolean
---@param connectionCriteria fun(arg: CS.Barotrauma.LocationConnection): boolean
---@return integer
function CS.Barotrauma.Map.GetDistanceToClosestLocationOrConnection(startLocation, maxDistance, criteria, connectionCriteria) end

--- Difficulty of the most difficult level the player has visited themselves (ignores locations only visited remotely, e.g. by an expedition).
---@return number
function CS.Barotrauma.Map.GetHighestVisitedLevelDifficulty() end

---@param startLocation CS.Barotrauma.Location
---@param maxDistance integer
---@param connectionFilter fun(arg: CS.Barotrauma.LocationConnection): boolean
---@return fun(): CS.Barotrauma.Location
function CS.Barotrauma.Map.GetLocationsWithinDistance(startLocation, maxDistance, connectionFilter) end

---@private
---@param mapRect CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Map.GetMaxDrawOffset(mapRect) end

---@private
---@param mapRect CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Map.GetMinDrawOffset(mapRect) end

---@param startLocation CS.Barotrauma.Location
---@param destination CS.Barotrauma.Location
---@param maxDistance integer
---@param connectionFilter fun(arg: CS.Barotrauma.LocationConnection): boolean
---@return CS.Barotrauma.Location[]
function CS.Barotrauma.Map.GetPathToLocation(startLocation, destination, maxDistance, connectionFilter) end

---@private
---@return number
function CS.Barotrauma.Map.GetPerlinNoise() end

--- Returns the location prior to the final location. The type of this location is hard-coded just as that of the final location.
---@private
---@return CS.Barotrauma.Location
function CS.Barotrauma.Map.GetPreviousToEndLocation() end

---@return fun(): integer
function CS.Barotrauma.Map.GetSelectedMissionIndices() end

---@param location CS.Barotrauma.Location
---@param includeLocationsWithoutOutpost? boolean
---@return integer | nil
function CS.Barotrauma.Map.GetVisitIndex(location, includeLocationsWithoutOutpost) end

---@param xPos number
---@return integer
function CS.Barotrauma.Map.GetZoneIndex(xPos) end

---@private
function CS.Barotrauma.Map.InitProjectSpecific() end

---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.IsDiscovered(location) end

---@private
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.IsInFogOfWar(location) end

---@private
---@param tooltipPos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Map.IsPreferredTooltip(tooltipPos) end

---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.IsVisited(location) end

--- Load a previously saved map from an xml element
---@param campaign CS.Barotrauma.CampaignMode
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Map
function CS.Barotrauma.Map.Load(campaign, element) end

--- Load the state of an existing map from xml (current state of locations, where the crew is now, etc).
---@param campaign CS.Barotrauma.CampaignMode
---@param element CS.System.Xml.Linq.XElement
---@param showNotifications boolean
function CS.Barotrauma.Map.LoadState(campaign, element, showNotifications) end

---@private
---@param prevLocation CS.Barotrauma.Location
---@param newLocation CS.Barotrauma.Location
function CS.Barotrauma.Map.LocationChanged(prevLocation, newLocation) end

---@param startLocation CS.Barotrauma.Location
---@param maxDistance integer
---@param criteria fun(arg: CS.Barotrauma.Location): boolean
---@param connectionCriteria fun(arg: CS.Barotrauma.LocationConnection): boolean
---@return boolean
function CS.Barotrauma.Map.LocationOrConnectionWithinDistance(startLocation, maxDistance, criteria, connectionCriteria) end

---@param teleportDirectlyToSelectedLocation? boolean
function CS.Barotrauma.Map.MoveToNextLocation(teleportDirectlyToSelectedLocation) end

--- Smoothly pan the map view to center on a specific Location.
---@param location CS.Barotrauma.Location
---@param maxDuration? number
function CS.Barotrauma.Map.PanToLocation(location, maxDuration) end

--- The original location type change logic.
---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.ProcessXmlBasedTypeChange(campaign, location) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.Map.ProgressLocationTypeChanges(campaign, location) end

---@param campaign CS.Barotrauma.CampaignMode
---@overload fun(campaign: CS.Barotrauma.CampaignMode, roundLocation: CS.Barotrauma.Location, roundMissions: (fun(): CS.Barotrauma.Mission))
---@overload fun(campaign: CS.Barotrauma.CampaignMode, transitionType: CS.Barotrauma.CampaignMode.TransitionType, roundDuration: number, roundLocation: CS.Barotrauma.Location, roundMissions: (fun(): CS.Barotrauma.Mission))
---@overload fun(campaign: CS.Barotrauma.CampaignMode, transitionType: CS.Barotrauma.CampaignMode.TransitionType, steps: integer, roundLocation: CS.Barotrauma.Location, roundMissions: (fun(): CS.Barotrauma.Mission))
function CS.Barotrauma.Map.ProgressWorld(campaign) end

function CS.Barotrauma.Map.Remove() end

---@private
---@param location CS.Barotrauma.Location
---@param removeFromAdjacentLocations? boolean
function CS.Barotrauma.Map.RemoveFogOfWar(location, removeFromAdjacentLocations) end

---@private
---@param location CS.Barotrauma.Location
function CS.Barotrauma.Map.RemoveFogOfWarProjSpecific(location) end

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.Map.RemoveMissionIcon(mission) end

--- Resets pendingSubInfo and forces crush depth to be calculated again for icon displaying purposes
function CS.Barotrauma.Map.ResetPendingSub() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Map.Save(element) end

---@param index integer
---@overload fun(location: CS.Barotrauma.Location)
function CS.Barotrauma.Map.SelectLocation(index) end

---@param missionIndices fun(): integer
function CS.Barotrauma.Map.SelectMission(missionIndices) end

---@param preferUndiscovered boolean
function CS.Barotrauma.Map.SelectRandomLocation(preferUndiscovered) end

---@param index integer
function CS.Barotrauma.Map.SetLocation(index) end

--- Snap the map view quickly to a given position. Can be used with eg. Location.MapPosition or stored Map.DrawOffset.
---@param mapPosition CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Map.SnapToPosition(mapPosition) end

---@param prevLocation CS.Barotrauma.Location
---@param destination CS.Barotrauma.Location
---@param campaign CS.Barotrauma.CampaignMode
---@param loadNewLevel boolean
function CS.Barotrauma.Map.Teleport(prevLocation, destination, campaign, loadNewLevel) end

---@param campaign CS.Barotrauma.CampaignMode
---@param deltaTime number
---@param mapContainer CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Map.Update(campaign, deltaTime, mapContainer) end

---@private
---@param anim CS.Barotrauma.Map.MapAnim
---@param deltaTime number
---@param mapContainer CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Map.UpdateMapAnim(anim, deltaTime, mapContainer) end

---@private
---@param deltaTime number
---@param mapContainer CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Map.UpdateNotifications(deltaTime, mapContainer) end

---@private
---@param location CS.Barotrauma.Location
function CS.Barotrauma.Map.UpdateProximityTimers(location) end

---@param location CS.Barotrauma.Location
---@param resetTimeSinceVisited? boolean
---@param incrementTimesVisited? boolean
---@param visitedRemotely? boolean
---@param checkTalents? boolean
function CS.Barotrauma.Map.Visit(location, resetTimeSinceVisited, incrementTimesVisited, visitedRemotely, checkTalents) end

---@class CS.Barotrauma.Map.LocationChangeInfo
---@field NewLocation CS.Barotrauma.Location
---@field PrevLocation CS.Barotrauma.Location
---@overload fun(prevLocation: CS.Barotrauma.Location, newLocation: CS.Barotrauma.Location): CS.Barotrauma.Map.LocationChangeInfo
CS.Barotrauma.Map.LocationChangeInfo = {}

---@class CS.Barotrauma.Map.MapAnim
---@field StartDelay number
---@field Duration number
---@field EndLocation CS.Barotrauma.Location
---@field EndMessage string
---@field EndZoom number | nil
---@field Finished boolean
---@field StartLocation CS.Barotrauma.Location
---@field StartMessage string
---@field StartPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field StartZoom number | nil
---@field Timer number
---@field UseMovementNoise boolean
---@field private startDelay number
---@overload fun(): CS.Barotrauma.Map.MapAnim
CS.Barotrauma.Map.MapAnim = {}

---@class CS.Barotrauma.Map.MapNotification
---@field Font CS.Barotrauma.GUIFont
---@field IsCurrentlyVisible boolean
---@field Offset number
---@field RelatedLocation CS.Barotrauma.Location
---@field Text CS.Barotrauma.RichString
---@field TextSize CS.Microsoft.Xna.Framework.Vector2
---@field TimesShown integer
---@overload fun(text: string, font: CS.Barotrauma.GUIFont, existingNotifications: CS.Barotrauma.Map.MapNotification[], relatedLocation: CS.Barotrauma.Location): CS.Barotrauma.Map.MapNotification
CS.Barotrauma.Map.MapNotification = {}

---@class CS.Barotrauma.Map.MissionIcon
---@field AnimationDone boolean
---@field ShouldAnimateIcon boolean
---@field TargetPositionBetweenLocations number
---@field Mission CS.Barotrauma.Mission
---@field PositionBetweenLocations number
---@overload fun(mission: CS.Barotrauma.Mission, positionBetweenLocations: number): CS.Barotrauma.Map.MissionIcon
CS.Barotrauma.Map.MissionIcon = {}

---@class CS.Barotrauma.MapEntity: CS.Barotrauma.Entity
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field DisableSelect boolean
---@field DisallowedUpgrades string
---@field DrawBelowWater boolean
---@field DrawOverWater boolean
---@field EditingHUD CS.Barotrauma.GUIComponent
---@field ExternalHighlight boolean
---@field FilteredSelectedList CS.Barotrauma.MapEntity[]
---@field FlippedX boolean
---@field FlippedY boolean
--- The entity will be invisible in-game. Note that this differs from IsDisabled: the entity is still updated, and e.g. items' effects will still be executed.
---@field HiddenInGame boolean
---@field HighlightedEntities fun(): CS.Barotrauma.MapEntity
---@field HighlightedListBox CS.Barotrauma.GUIListBox
--- Disabled entities are invisible and don't do anything. Used e.g. to hide faction-specific layers and unused doors at the sides of outpost modules.
---@field IsDisabled boolean
--- Is the entity hidden due to HiddenInGame (invisible) or IsDisabled (entirely disabled, not doing anything) or IsHiddenByLinkedEntity (temporarily hidden by another entity?)
---@field IsHidden boolean
---@field IsHighlighted boolean
---@field IsIncludedInSelection boolean
---@field IsSelected boolean
---@field Layer string
---@field Linkable boolean
---@field Name string
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field RectHeight integer
---@field RectWidth integer
---@field RemoveIfLinkedOutpostDoorInUse boolean
---@field private ResizeHandleHighlightDistance number
---@field private ResizeHandleSize number
---@field ResizeHorizontal boolean
---@field ResizeVertical boolean
---@field Resizing boolean
---@field RotationRad number
--- Rotation taking into account flipping: if the entity is flipped on either axis, the rotation is negated (but not if it's flipped on both axes, two flips is essentially double negation).
---@field RotationRadWithFlipping number
---@field RotationWithFlipping number
---@field Scale number
---@field SelectableInEditor boolean
---@field SelectedAny boolean
---@field SelectedList fun(): CS.Barotrauma.MapEntity
---@field SelectionPos CS.Microsoft.Xna.Framework.Vector2
---@field SightRange number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SoundRange number
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteDepth number
---@field SpriteDepthOverrideIsSet boolean
---@field SpriteOverrideDepth number
---@field StartMovingPos CS.Microsoft.Xna.Framework.Vector2
---@field WorldRect CS.Microsoft.Xna.Framework.Rectangle
---@field DisallowedUpgradeSet fun(): CS.Barotrauma.Identifier
---@field IsHiddenByLinkedEntity boolean
---@field OriginalContainerIndex integer
--- The index of the outpost module this entity was originally a part of. -1 if not an outpost item, 0 if the outpost is fully pre-built and not generated from individual modules. Needed for the logic that handles removing taken items from the outpost Item}).
---@field OriginalModuleIndex integer
---@field Prefab CS.Barotrauma.MapEntityPrefab
--- Used for undo/redo to determine what this item has been replaced with
---@field ReplacedBy CS.Barotrauma.MapEntity
---@field ShouldBeSaved boolean
--- List of upgrades this item has
---@field protected Upgrades CS.Barotrauma.Upgrade[]
---@field private _spriteOverrideDepth number
---@field private externalHighlight boolean
---@field protected flippedX boolean
---@field protected flippedY boolean
---@field private isHighlighted boolean
---@field linkedTo CS.Barotrauma.MapEntity[]
---@field protected linkedToID integer[]
--- Update the linkedTo-lists of the entities based on the linkedToID-lists Has to be done after all the entities have been loaded (an entity can't be linked to some other entity that hasn't been loaded yet)
---@field private mapLoadedCalled boolean
---@field private prevRect CS.Microsoft.Xna.Framework.Rectangle | nil
---@field protected rect CS.Microsoft.Xna.Framework.Rectangle
---@field private resizeDirX integer
---@field private resizeDirY integer
---@field unresolvedLinkedToID integer[]
---@field CopiedList CS.Barotrauma.MapEntity[]
---@field MapEntityList CS.Barotrauma.MapEntity[]
---@field SelectionChanged boolean
---@field ShowLinks boolean
---@field private disableSelect boolean
---@field protected editingHUD CS.Barotrauma.GUIComponent
---@field private entityMovementNudge CS.Microsoft.Xna.Framework.Vector2
--- List used for shuffling the gaps in UpdateAll without having to instantiate a new collection
---@field private gapUpdateList CS.Barotrauma.Gap[]
---@field private highlightTimer number
---@field protected highlightedEntities fun(): CS.Barotrauma.MapEntity
---@field private highlightedInEditorList CS.Barotrauma.MapEntity[]
---@field private highlightedListBox CS.Barotrauma.GUIListBox
---@field private keyDelay number
---@field private oldRects CS.Microsoft.Xna.Framework.Rectangle[]
---@field protected selectionPos CS.Microsoft.Xna.Framework.Vector2
---@field protected selectionSize CS.Microsoft.Xna.Framework.Vector2
---@field private startMovingPos CS.Microsoft.Xna.Framework.Vector2
---@field private tempHighlightedEntities CS.Barotrauma.MapEntity[]
CS.Barotrauma.MapEntity = {}

---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.AddSelection(entity) end

---@param order? integer
function CS.Barotrauma.MapEntity.AddToGUIUpdateList(order) end

--- Adds a new upgrade to the item
---@param upgrade CS.Barotrauma.Upgrade
---@param createNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.MapEntity.AddUpgrade(upgrade, createNetworkEvent) end

---@protected
function CS.Barotrauma.MapEntity.CheckIsHighlighted() end

function CS.Barotrauma.MapEntity.CleanUpStaticReferences() end

function CS.Barotrauma.MapEntity.ClearEditingHUD() end

function CS.Barotrauma.MapEntity.ClearHighlightedEntities() end

---@return CS.Barotrauma.MapEntity
---@overload fun(entitiesToClone: CS.Barotrauma.MapEntity[]): CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.Clone() end

---@protected
---@param btn CS.Barotrauma.GUIButton
---@param flip boolean
function CS.Barotrauma.MapEntity.ColorFlipButton(btn, flip) end

---@param entities CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.Copy(entities) end

---@param entities CS.Barotrauma.MapEntity[]
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.CopyEntities(entities) end

---@private
---@param entities CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.CreateDroppedStacks(entities) end

---@param entities CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.Cut(entities) end

function CS.Barotrauma.MapEntity.DeselectAll() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param back? boolean
function CS.Barotrauma.MapEntity.Draw(spriteBatch, editing, back) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.DrawEditor(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.MapEntity.DrawLinks(spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.DrawResizing(spriteBatch, cam) end

--- Draw the "selection rectangle" and outlines of entities that are being dragged (if any)
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.DrawSelecting(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.MapEntity.DrawSelectionRect(spriteBatch, pos, size, color) end

--- Find entities whose rect intersects with the "selection rect"
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@return fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.FindSelectedEntities(pos, size) end

--- Flip the entity horizontally
---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.MapEntity.FlipX(relativeToSub, force) end

--- Flip the entity vertically
---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.MapEntity.FlipY(relativeToSub, force) end

---@protected
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MapEntity.GetCollapseEffectOffset() end

---@return number
---@overload fun(baseDepth: number, sprite: CS.Barotrauma.Sprite): number
function CS.Barotrauma.MapEntity.GetDrawDepth() end

---@private
---@param x integer
---@param y integer
---@param cam CS.Barotrauma.Camera
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MapEntity.GetEditingHandlePos(x, y, cam) end

---@param doHold? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MapEntity.GetNudgeAmount(doHold) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param entities fun(): CS.Barotrauma.MapEntity
---@return CS.Barotrauma.Item
function CS.Barotrauma.MapEntity.GetPotentialContainer(position, entities) end

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.GetReplacementOrThis() end

---@return CS.Barotrauma.Quad2D
function CS.Barotrauma.MapEntity.GetTransformedQuad() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.Upgrade
function CS.Barotrauma.MapEntity.GetUpgrade(identifier) end

---@return CS.Barotrauma.Upgrade[]
function CS.Barotrauma.MapEntity.GetUpgrades() end

---@private
---@param entity CS.Barotrauma.MapEntity
---@param onGapFound fun(arg1: CS.Barotrauma.Items.Components.Door, arg2: CS.Barotrauma.Gap)
---@param onDoorFound fun(arg1: CS.Barotrauma.Items.Components.Door, arg2: CS.Barotrauma.Gap)
function CS.Barotrauma.MapEntity.HandleDoorGapLinks(entity, onGapFound, onDoorFound) end

---@param linkedEntity CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.HandleHidingLinkedEntity(linkedEntity) end

---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.MapEntity.HasUpgrade(identifier) end

---@param entities fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.InitializeLoadedLinks(entities) end

---@protected
function CS.Barotrauma.MapEntity.InsertToList() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.MapEntity.IsMouseOn(position) end

---@param worldView CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.MapEntity.IsVisible(worldView) end

---@param submarine CS.Barotrauma.Submarine
---@param parentElement CS.System.Xml.Linq.XElement
---@param filePath string
---@param idOffset integer
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.MapEntity.LoadAll(submarine, parentElement, filePath, idOffset) end

---@param entities CS.Barotrauma.MapEntity[]
---@param updateHulls boolean
function CS.Barotrauma.MapEntity.MapLoaded(entities, updateHulls) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.MapEntity.Move(amount, ignoreContacts) end

function CS.Barotrauma.MapEntity.OnMapLoaded() end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@param idRemap CS.Barotrauma.IdRemap
function CS.Barotrauma.MapEntity.ParseLinks(element, idRemap) end

---@param position CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MapEntity.Paste(position) end

---@protected
function CS.Barotrauma.MapEntity.PositionEditingHUD() end

function CS.Barotrauma.MapEntity.Remove() end

---@param e CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.RemoveLinked(e) end

---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.RemoveSelection(entity) end

function CS.Barotrauma.MapEntity.ResetEditingHUD() end

---@param childRemap CS.Barotrauma.IdRemap
function CS.Barotrauma.MapEntity.ResolveLinks(childRemap) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.MapEntity.Save(parentElement) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.MapEntity.SaveLinkedEntities(element) end

---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntity.SelectEntity(entity) end

---@param disabled boolean
function CS.Barotrauma.MapEntity.SetDisabled(disabled) end

---@param upgrade CS.Barotrauma.Upgrade
---@param createNetworkEvent? boolean
function CS.Barotrauma.MapEntity.SetUpgrade(upgrade, createNetworkEvent) end

--- Remove the entity from the entity list without removing links to other entities
function CS.Barotrauma.MapEntity.ShallowRemove() end

function CS.Barotrauma.MapEntity.StopSelection() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.Update(deltaTime, cam) end

--- Call Update() on every object in Entity.list
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.UpdateAll(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.MapEntity.UpdateAllProjSpecific(deltaTime) end

---@param cam CS.Barotrauma.Camera
---@param deltaTime number
function CS.Barotrauma.MapEntity.UpdateEditing(cam, deltaTime) end

---@param cam CS.Barotrauma.Camera
---@param deltaTime number
function CS.Barotrauma.MapEntity.UpdateEditor(cam, deltaTime) end

---@private
---@param highlightedEntities CS.Barotrauma.MapEntity[]
---@param wiringMode boolean
function CS.Barotrauma.MapEntity.UpdateHighlightedListBox(highlightedEntities, wiringMode) end

---@param highlightedEntities CS.Barotrauma.MapEntity[]
---@param wiringMode? boolean
function CS.Barotrauma.MapEntity.UpdateHighlighting(highlightedEntities, wiringMode) end

---@private
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.UpdateResizing(cam) end

--- Update the selection logic in submarine editor
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntity.UpdateSelecting(cam) end

---@generic T
---@param generic0 userdata
---@param list fun(): T
---@param maxDepth integer | nil
---@param filter fun(arg: T): boolean
---@return fun(): T
function CS.Barotrauma.MapEntity.GetLinkedEntities(generic0, list, maxDepth, filter) end

---@private
---@generic T
---@param generic0 userdata
---@param mapEntity CS.Barotrauma.MapEntity
---@param linkedTargets fun(): T
---@param depth integer
---@param maxDepth integer | nil
---@param filter fun(arg: T): boolean
---@return nil
---@return integer
function CS.Barotrauma.MapEntity.GetLinkedEntitiesRecursive(generic0, mapEntity, linkedTargets, depth, maxDepth, filter) end

---@enum CS.Barotrauma.MapEntityCategory
CS.Barotrauma.MapEntityCategory = {
    None = 0,
    Structure = 1,
    Decorative = 2,
    Machine = 4,
    Medical = 8,
    Weapon = 16,
    Diving = 32,
    Equipment = 64,
    Fuel = 128,
    Electrical = 256,
    Material = 1024,
    Alien = 2048,
    Wrecked = 4096,
    ItemAssembly = 8192,
    Legacy = 16384,
    Misc = 32768,
}

---@class CS.Barotrauma.MapEntityExtensions
CS.Barotrauma.MapEntityExtensions = {}

---@param entity CS.Barotrauma.MapEntity
---@param other CS.Barotrauma.MapEntity
function CS.Barotrauma.MapEntityExtensions.AddLinked(entity, other) end

---@class CS.Barotrauma.MapEntityPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field Aliases fun(): string
--- Links defined to identifiers.
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field AllowedUpgrades string
---@field CanSpriteFlipX boolean
---@field CanSpriteFlipY boolean
---@field Category CS.Barotrauma.MapEntityCategory
---@field Description CS.Barotrauma.LocalizedString
---@field HideInEditors boolean
---@field HideInMenus boolean
---@field IsModded boolean
---@field Linkable boolean
---@field List fun(): CS.Barotrauma.MapEntityPrefab
---@field Name CS.Barotrauma.LocalizedString
---@field OriginalName string
---@field ResizeHorizontal boolean
---@field ResizeVertical boolean
---@field Scale number
---@field Selected CS.Barotrauma.MapEntityPrefab
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field Subcategory string
---@field Tags fun(): CS.Barotrauma.Identifier
---@field private allowedUpgradeSet fun(): CS.Barotrauma.Identifier
---@field private cachedAllowedUpgrades string
---@field private hideLinkedEntities CS.Barotrauma.Identifier[]
---@field protected placePosition CS.Microsoft.Xna.Framework.Vector2
CS.Barotrauma.MapEntityPrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.MapEntityPrefab.CreateInstance(rect) end

---@return CS.Barotrauma.RichString
function CS.Barotrauma.MapEntityPrefab.CreateTooltipText() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.MapEntityPrefab.DrawListLine(spriteBatch, pos, color) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, drawRect: CS.Microsoft.Xna.Framework.Rectangle, scale?: number, rotation?: number, spriteEffects?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects)
function CS.Barotrauma.MapEntityPrefab.DrawPlacing(spriteBatch, cam) end

--- Find a matching map entity prefab
---@param predicate fun(obj: CS.Barotrauma.MapEntityPrefab): boolean
---@return CS.Barotrauma.MapEntityPrefab
---@overload fun(name: string, identifier: string, showErrorMessages?: boolean): CS.Barotrauma.MapEntityPrefab
---@overload fun(name: string, identifier: CS.Barotrauma.Identifier, showErrorMessages?: boolean): CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.MapEntityPrefab.Find(predicate) end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.MapEntityPrefab.FindByIdentifier(identifier) end

---@param name string
---@return CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.MapEntityPrefab.FindByName(name) end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.MapEntityPrefab.GetAllowedUpgrades() end

---@return string
function CS.Barotrauma.MapEntityPrefab.GetHullNameTextId() end

---@return string
function CS.Barotrauma.MapEntityPrefab.GetItemNameTextId() end

---@param predicate fun(obj: CS.Barotrauma.MapEntityPrefab): boolean
---@param sync CS.Barotrauma.Rand.RandSync
---@return CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.MapEntityPrefab.GetRandom(predicate, sync) end

---@return any
function CS.Barotrauma.MapEntityPrefab.GetSelected() end

---@param subcategory string
---@return boolean
function CS.Barotrauma.MapEntityPrefab.HasSubCategory(subcategory) end

---@param target CS.Barotrauma.MapEntityPrefab
---@return boolean
function CS.Barotrauma.MapEntityPrefab.IsLinkAllowed(target) end

---@protected
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.MapEntityPrefab.LoadDescription(element) end

--- Check if the name or any of the aliases of this prefab match the given name.
---@param name string
---@param comparisonType CS.System.StringComparison
---@return boolean
---@overload fun(allowedNames: (fun(): string), comparisonType: CS.System.StringComparison): boolean
function CS.Barotrauma.MapEntityPrefab.NameMatches(name, comparisonType) end

---@param selection any
---@return boolean
function CS.Barotrauma.MapEntityPrefab.SelectPrefab(selection) end

---@param linkedEntity CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.MapEntityPrefab.ShouldHideLinkedEntity(linkedEntity) end

---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.MapEntityPrefab.UpdatePlacing(cam) end

---@class CS.Barotrauma.MapGenerationParametersFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.MapGenerationParametersFile
CS.Barotrauma.MapGenerationParametersFile = {}

function CS.Barotrauma.MapGenerationParametersFile.LoadFile() end

function CS.Barotrauma.MapGenerationParametersFile.Sort() end

function CS.Barotrauma.MapGenerationParametersFile.UnloadFile() end

---@class CS.Barotrauma.MapGenerationParams: CS.Barotrauma.Prefab
---@field ConnectionColor CS.Microsoft.Xna.Framework.Color
---@field ConnectionIndicatorDisplacementMultiplier number
---@field ConnectionIndicatorIterationMultiplier number
---@field ConnectionSprite CS.Barotrauma.Sprite
---@field CurrentLocationIndicator CS.Barotrauma.Sprite
---@field DecorativeGraphSprite CS.Barotrauma.SpriteSheet
---@field DifficultyZones integer
---@field FogOfWarSprite CS.Barotrauma.Sprite
---@field Height integer
---@field HighlightedConnectionColor CS.Microsoft.Xna.Framework.Color
---@field HuntingGroundsDifficultyThreshold number
---@field IndicatorColor CS.Microsoft.Xna.Framework.Color
---@field Instance CS.Barotrauma.MapGenerationParams
---@field LargeLevelConnectionLength number
---@field LocationConnectionWidth number
---@field LocationIconSize number
---@field MapPixelsPerKilometer integer
---@field MapTileColor CS.Microsoft.Xna.Framework.Color
---@field MapTileScale number
---@field MaxHuntingGroundsProbability number
---@field MaxZoom number
---@field MinConnectionDistance number
---@field MinLocationDistance number
---@field MinZoom number
---@field MissionIcon CS.Barotrauma.Sprite
---@field Name string
---@field PassedConnectionSprite CS.Barotrauma.Sprite
---@field SelectedLocationIndicator CS.Barotrauma.Sprite
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SmallLevelConnectionLength number
---@field TypeChangeIcon CS.Barotrauma.Sprite
---@field UnvisitedConnectionColor CS.Microsoft.Xna.Framework.Color
---@field VoronoiSiteInterval CS.Microsoft.Xna.Framework.Point
---@field VoronoiSiteVariance CS.Microsoft.Xna.Framework.Point
---@field Width integer
---@field GateCount integer[]
---@field MapTiles table<CS.Barotrauma.Identifier, CS.Barotrauma.Sprite[]>
---@field RadiationParams CS.Barotrauma.RadiationParams
---@field ShowLevelTypeNames boolean
---@field ShowLocations boolean
---@field ShowOverlay boolean
---@field Params fun(): CS.Barotrauma.MapGenerationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.MapGenerationParametersFile): CS.Barotrauma.MapGenerationParams
CS.Barotrauma.MapGenerationParams = {}

function CS.Barotrauma.MapGenerationParams.Dispose() end

---@class CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount
---@field AmountToAssign integer
---@field BiomeId CS.Barotrauma.Identifier | nil
---@field DifficultyZone integer | nil
---@overload fun(amountToAssign: integer, difficultyZone: integer): CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount
---@overload fun(amountToAssign: integer, biomeId: CS.Barotrauma.Identifier): CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount
CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount = {}

---@return string
function CS.Barotrauma.MapLocationTypeGenerator.LocationTypeCount.ToDebugString() end

---@class CS.Barotrauma.MathUtils
CS.Barotrauma.MathUtils = {}

---@param angle number
---@return integer
function CS.Barotrauma.MathUtils.AngleToByte(angle) end

--- Returns a position in a curve.
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param control CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param t number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.Bezier(start, control, __end__, t) end

---@param b integer
---@return number
function CS.Barotrauma.MathUtils.ByteToAngle(b) end

---@param circlePos CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.MathUtils.CircleIntersectsRectangle(circlePos, radius, rect) end

---@param v CS.Microsoft.Xna.Framework.Vector2
---@param length number
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(v: CS.Microsoft.Xna.Framework.Vector3, length: number): CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.MathUtils.ClampLength(v, length) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param x number
---@param y number
---@return boolean
function CS.Barotrauma.MathUtils.Contains(rect, x, y) end

---@param from number
---@param to number
---@param step number
---@return number
function CS.Barotrauma.MathUtils.CurveAngle(from, to, step) end

---@param vector CS.Microsoft.Xna.Framework.Vector3
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.DiscardZ(vector) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
function CS.Barotrauma.MathUtils.Distance(x1, y1, x2, y2) end

---@param x1 number
---@param y1 number
---@param x2 number
---@param y2 number
---@return number
---@overload fun(x1: integer, y1: integer, x2: integer, y2: integer): integer
function CS.Barotrauma.MathUtils.DistanceSquared(x1, y1, x2, y2) end

---@param t number
---@return number
function CS.Barotrauma.MathUtils.EaseIn(t) end

---@param t number
---@return number
function CS.Barotrauma.MathUtils.EaseOut(t) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param amount integer
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.MathUtils.ExpandRect(rect, amount) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.FlipX(vector) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(point: CS.Microsoft.Xna.Framework.Point): CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.MathUtils.FlipY(vector) end

---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param iterations integer
---@param offsetAmount number
---@param rng CS.System.Random
---@param bounds CS.Microsoft.Xna.Framework.Rectangle | nil
---@return CS.Microsoft.Xna.Framework.Vector2[][]
function CS.Barotrauma.MathUtils.GenerateJaggedLine(start, __end__, iterations, offsetAmount, rng, bounds) end

---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param axisAligned1 CS.Microsoft.Xna.Framework.Vector2
---@param axisAligned2 CS.Microsoft.Xna.Framework.Vector2
---@param isHorizontal boolean
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetAxisAlignedLineIntersection(a1, a2, axisAligned1, axisAligned2, isHorizontal) end

---@param i integer
---@return string
function CS.Barotrauma.MathUtils.GetBytesReadable(i) end

---@param lineA CS.Microsoft.Xna.Framework.Vector2
---@param lineB CS.Microsoft.Xna.Framework.Vector2
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetClosestPointOnLineSegment(lineA, lineB, point) end

--- Returns the corners of an imaginary rectangle. Unlike the XNA rectangle, this can be rotated with the up parameter.
---@param up CS.Microsoft.Xna.Framework.Vector2
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(corners: CS.Microsoft.Xna.Framework.Vector2[], up: CS.Microsoft.Xna.Framework.Vector2, center: CS.Microsoft.Xna.Framework.Vector2, size: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.GetImaginaryRect(up, center, size) end

---@param circlePos CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@param isLineSegment boolean
---@return integer
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.MathUtils.GetLineCircleIntersections(circlePos, radius, point1, point2, isLineSegment) end

--- Find where the lines intersect. Use the areLinesInfinite argument to specify whether the lines should be finite segments or inifinite
---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param b1 CS.Microsoft.Xna.Framework.Vector2
---@param b2 CS.Microsoft.Xna.Framework.Vector2
---@param areLinesInfinite boolean
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetLineIntersection(a1, a2, b1, b2, areLinesInfinite) end

--- Get the point where the line segment between a1 and a2 intersects the rectangle. Note that the rectangle's y-coordinate is handled so that up is lower and bottom is higher (the way rectangles work by default in XNA).
---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetLineRectangleIntersection(a1, a2, rect) end

--- Find where the line segments (i.e. non-infinite lines between the points) intersect
---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param b1 CS.Microsoft.Xna.Framework.Vector2
---@param b2 CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetLineSegmentIntersection(a1, a2, b1, b2) end

--- Get the point where the line segment between a1 and a2 intersects the rectangle. Note that the rectangle's y-coordinate is handled so that up is greater and down is lower (the way e.g. MapEntity rects are defined).
---@param a1 CS.Microsoft.Xna.Framework.Vector2
---@param a2 CS.Microsoft.Xna.Framework.Vector2
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetLineWorldRectangleIntersection(a1, a2, rect) end

--- Returns the angle between the two angles, where the direction matters.
---@param from number
---@param to number
---@return number
function CS.Barotrauma.MathUtils.GetMidAngle(from, to) end

--- Get a point on a circle's circumference
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param angle number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.GetPointOnCircumference(center, radius, angle) end

--- Get a specific number of evenly distributed points on a circle's circumference
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param points integer
---@param firstAngle? number
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.GetPointsOnCircumference(center, radius, points, firstAngle) end

---@param from number
---@param to number
---@return number
function CS.Barotrauma.MathUtils.GetShortestAngle(from, to) end

---@param points CS.Microsoft.Xna.Framework.Vector2[]
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.GiftWrap(points) end

--- Returns a scalar t from a value v between a range from min to max. Clamped between 0 and 1.
---@param min number
---@param max number
---@param v number
---@return number
function CS.Barotrauma.MathUtils.InverseLerp(min, max, v) end

---@param value number
---@return boolean
---@overload fun(vector: CS.Microsoft.Xna.Framework.Vector2): boolean
function CS.Barotrauma.MathUtils.IsValid(value) end

---@param lineA CS.Microsoft.Xna.Framework.Point
---@param lineB CS.Microsoft.Xna.Framework.Point
---@param point CS.Microsoft.Xna.Framework.Point
---@return number
---@overload fun(lineA: CS.Microsoft.Xna.Framework.Vector2, lineB: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2): number
---@overload fun(line1X: number, line1Y: number, line2X: number, line2Y: number, pointX: number, pointY: number): number
function CS.Barotrauma.MathUtils.LineSegmentToPointDistanceSquared(lineA, lineB, point) end

--- Check whether a line segment from a to b is intersecting with a line segment from c to d
---@param a CS.Microsoft.Xna.Framework.Vector2
---@param b CS.Microsoft.Xna.Framework.Vector2
---@param c CS.Microsoft.Xna.Framework.Vector2
---@param d CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.MathUtils.LineSegmentsIntersect(a, b, c, d) end

---@param lineA CS.Microsoft.Xna.Framework.Vector2
---@param lineB CS.Microsoft.Xna.Framework.Vector2
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.MathUtils.LineToPointDistance(lineA, lineB, point) end

---@param lineA CS.Microsoft.Xna.Framework.Vector2
---@param lineB CS.Microsoft.Xna.Framework.Vector2
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.MathUtils.LineToPointDistanceSquared(lineA, lineB, point) end

---@param ... number
---@return number
function CS.Barotrauma.MathUtils.Max(...) end

---@param ... number
---@return number
function CS.Barotrauma.MathUtils.Min(...) end

---@param current number
---@param target number
---@param maxStep number
---@return number
---@overload fun(current: CS.Microsoft.Xna.Framework.Vector2, target: CS.Microsoft.Xna.Framework.Vector2, maxStep: number): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.MoveTowards(current, target, maxStep) end

--- Float comparison. Note that may still fail in some cases.
---@param a number
---@param b number
---@param epsilon? number
---@return boolean
---@overload fun(a: CS.Microsoft.Xna.Framework.Vector2, b: CS.Microsoft.Xna.Framework.Vector2, epsilon?: number): boolean
function CS.Barotrauma.MathUtils.NearlyEqual(a, b, epsilon) end

---@param portion number
---@param total number
---@return number
function CS.Barotrauma.MathUtils.Percentage(portion, total) end

---@param i integer
---@param n integer
---@return integer
---@overload fun(i: number, n: number): number
function CS.Barotrauma.MathUtils.PositiveModulo(i, n) end

---@param f number
---@param p number
---@return number
function CS.Barotrauma.MathUtils.Pow(f, p) end

---@param f number
---@return number
function CS.Barotrauma.MathUtils.Pow2(f) end

--- Check if a point is inside a rectangle. Unlike the XNA Rectangle, this rectangle might have been rotated. For XNA Rectangles, use the Contains instance method.
---@param corners CS.Microsoft.Xna.Framework.Vector2[]
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@overload fun(c1: CS.Microsoft.Xna.Framework.Vector2, c2: CS.Microsoft.Xna.Framework.Vector2, c3: CS.Microsoft.Xna.Framework.Vector2, c4: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2): boolean
function CS.Barotrauma.MathUtils.RectangleContainsPoint(corners, point) end

---@param sourceArray CS.Microsoft.Xna.Framework.Vector2[]
---@param newWidth integer
---@param newHeight integer
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.MathUtils.ResizeVector2Array(sourceArray, newWidth, newHeight) end

--- Rotates a point in 2d space around the origin
---@param point CS.Microsoft.Xna.Framework.Vector2
---@param radians number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatePoint(point, radians) end

--- Rotates a point in 2d space around another point. Modified from: http://www.gamefromscratch.com/post/2012/11/24/GameDev-math-recipes-Rotating-one-point-around-another-point.aspx
---@param point CS.Microsoft.Xna.Framework.Vector2
---@param target CS.Microsoft.Xna.Framework.Vector2
---@param radians number
---@param clockWise? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatePointAroundTarget(point, target, radians, clockWise) end

--- Returns a unit vector rotated by the given angle in radians, where 0 radians points along the positive X-axis (to the right).
---@param radians number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatedUnitXRadians(radians) end

--- Returns a unit vector rotated by the given angle in radians, where 0 radians points along the positive Y-axis (up).
---@param radians number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.RotatedUnitYRadians(radians) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(value: number, div: number): number
function CS.Barotrauma.MathUtils.Round(vector) end

---@param v number
---@return integer
function CS.Barotrauma.MathUtils.RoundToInt(v) end

---@param value number
---@param div number
---@return number
function CS.Barotrauma.MathUtils.RoundTowardsClosest(value, div) end

---@param val integer
---@return integer
function CS.Barotrauma.MathUtils.RoundUpToPowerOfTwo(val) end

--- Simplified copy of Unity's Mathf.SmoothDamp: smoothly eases "current" toward "target" over roughly "smoothTime" seconds. Useful for smoothing a value that changes erratically towards some target, eg. a value jittered by network sync.
---@param current number
---@param target number
---@param velocity number
---@param smoothTime number
---@param deltaTime number
---@return number
---@return number
function CS.Barotrauma.MathUtils.SmoothDamp(current, target, velocity, smoothTime, deltaTime) end

---@param t number
---@return number
---@overload fun(v1: CS.Microsoft.Xna.Framework.Vector2, v2: CS.Microsoft.Xna.Framework.Vector2, amount: number): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.SmoothStep(t) end

---@param t number
---@return number
function CS.Barotrauma.MathUtils.SmootherStep(t) end

--- solves the angle opposite to side a (parameters: lengths of each side)
---@param a number
---@param b number
---@param c number
---@return number
function CS.Barotrauma.MathUtils.SolveTriangleSSS(a, b, c) end

---@param rects CS.Microsoft.Xna.Framework.Rectangle[]
---@param point CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.SplitRectanglesHorizontal(rects, point) end

---@param rects CS.Microsoft.Xna.Framework.Rectangle[]
---@param point CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.SplitRectanglesVertical(rects, point) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.MathUtils.ToPoint(vector) end

--- Converts the alignment to a vector where -1,-1 is the top-left corner, 0,0 the center and 1,1 bottom-right
---@param alignment CS.Barotrauma.Alignment
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.MathUtils.ToVector2(alignment) end

--- Slightly modified from https://gamedev.stackexchange.com/questions/110229/how-do-i-efficiently-check-if-a-point-is-inside-a-rotated-rectangle
---@param c1 CS.Microsoft.Xna.Framework.Vector2
---@param c2 CS.Microsoft.Xna.Framework.Vector2
---@param c3 CS.Microsoft.Xna.Framework.Vector2
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.MathUtils.TriangleContainsPoint(c1, c2, c3, point) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param center CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2[][]
function CS.Barotrauma.MathUtils.TriangulateConvexHull(vertices, center) end

--- Given three points A, B and C, returns 1 if AC is oriented clockwise relative to AB, -1 if AC is oriented counter-clockwise relative to AB, or 0 if A, B and C are collinear.
---@param pointA CS.Microsoft.Xna.Framework.Vector2
---@param pointB CS.Microsoft.Xna.Framework.Vector2
---@param pointC CS.Microsoft.Xna.Framework.Vector2
---@return integer
function CS.Barotrauma.MathUtils.VectorOrientation(pointA, pointB, pointC) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.MathUtils.VectorToAngle(vector) end

--- wrap the angle between -pi and pi
---@param angle number
---@return number
function CS.Barotrauma.MathUtils.WrapAnglePi(angle) end

--- wrap the angle between 0.0f and 2pi
---@param angle number
---@return number
function CS.Barotrauma.MathUtils.WrapAngleTwoPi(angle) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(point: CS.Microsoft.Xna.Framework.Point): CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.MathUtils.YX(vector) end

---@class CS.Barotrauma.Md5Hash
---@field ByteRepresentation integer[]
---@field ShortRepresentation string
---@field StringRepresentation string
---@field Blank CS.Barotrauma.Md5Hash
---@field MaxHashLength integer
---@field private stringHashRegex CS.System.Text.RegularExpressions.Regex
---@overload fun(md5Hash: string): CS.Barotrauma.Md5Hash
---@overload fun(bytes: integer[], calculate: boolean): CS.Barotrauma.Md5Hash
CS.Barotrauma.Md5Hash = {}

---@private
---@param byteHash integer[]
---@return string
function CS.Barotrauma.Md5Hash.ByteRepresentationToStringRepresentation(byteHash) end

---@param bytes integer[]
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.BytesAsHash(bytes) end

---@param bytes integer[]
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.CalculateForBytes(bytes) end

---@param path string
---@param options CS.Barotrauma.Md5Hash.StringHashOptions
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.CalculateForFile(path, options) end

---@param str string
---@param options CS.Barotrauma.Md5Hash.StringHashOptions
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.CalculateForString(str, options) end

---@private
---@param bytes integer[]
---@return nil
---@return string
---@return integer[]
function CS.Barotrauma.Md5Hash.CalculateHash(bytes) end

---@param obj any
---@return boolean
function CS.Barotrauma.Md5Hash.Equals(obj) end

---@return integer
function CS.Barotrauma.Md5Hash.GetHashCode() end

---@param fullHash string
---@return string
function CS.Barotrauma.Md5Hash.GetShortHash(fullHash) end

---@param hashes fun(): CS.Barotrauma.Md5Hash
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.MergeHashes(hashes) end

---@private
---@param s string
---@return string
function CS.Barotrauma.Md5Hash.RemoveWhitespace(s) end

---@param hash string
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.Md5Hash.StringAsHash(hash) end

---@private
---@param strHash string
---@return integer[]
function CS.Barotrauma.Md5Hash.StringRepresentationToByteRepresentation(strHash) end

---@return string
function CS.Barotrauma.Md5Hash.ToString() end

---@enum CS.Barotrauma.Md5Hash.StringHashOptions
CS.Barotrauma.Md5Hash.StringHashOptions = {
    BytePerfect = 0,
    IgnoreCase = 1,
    IgnoreWhitespace = 2,
}

---@class CS.Barotrauma.MedicalClinic
---@field private ui CS.Barotrauma.MedicalClinicUI
---@field OnUpdate fun()
---@field PendingHeals CS.Barotrauma.MedicalClinic.NetCrewMember[]
---@field private addRequests CS.Barotrauma.MedicalClinic.RequestAction<CS.Barotrauma.MedicalClinic.CallbackOnlyRequest>[]
---@field private afflictionRequests CS.Barotrauma.MedicalClinic.RequestAction<CS.Barotrauma.MedicalClinic.AfflictionRequest>[]
---@field private campaign CS.Barotrauma.CampaignMode
--- Characters whose afflictions have changed (processed periodically, refreshing the UI client-side, sending updates to clients server-side
---@field private charactersWithAfflictionChanges fun(): CS.Barotrauma.Character
---@field private clearAllRequests CS.Barotrauma.MedicalClinic.RequestAction<CS.Barotrauma.MedicalClinic.CallbackOnlyRequest>[]
---@field private healAllRequests CS.Barotrauma.MedicalClinic.RequestAction<CS.Barotrauma.MedicalClinic.HealRequest>[]
---@field private pendingHealRequests CS.Barotrauma.MedicalClinic.RequestAction<CS.Barotrauma.MedicalClinic.PendingRequest>[]
---@field private processAfflictionChangesTimer number
---@field private removeRequests CS.Barotrauma.MedicalClinic.RequestAction<CS.Barotrauma.MedicalClinic.CallbackOnlyRequest>[]
---@field private ProcessAfflictionChangesInterval number
---@field private RateLimitExpiry integer
---@field private RateLimitMaxRequests integer
---@field private requestBucket CS.Barotrauma.LeakyBucket
---@overload fun(campaign: CS.Barotrauma.CampaignMode): CS.Barotrauma.MedicalClinic
CS.Barotrauma.MedicalClinic = {}

---@private
function CS.Barotrauma.MedicalClinic.AddEverythingToPending() end

---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param onReceived fun(obj: CS.Barotrauma.MedicalClinic.CallbackOnlyRequest)
---@return boolean
function CS.Barotrauma.MedicalClinic.AddPendingButtonAction(crewMember, onReceived) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MedicalClinic.AfflictionRequestReceived(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MedicalClinic.AfflictionUpdateReceived(inc) end

---@param onReceived fun(obj: CS.Barotrauma.MedicalClinic.CallbackOnlyRequest)
---@return boolean
function CS.Barotrauma.MedicalClinic.ClearAllButtonAction(onReceived) end

---@private
function CS.Barotrauma.MedicalClinic.ClearPendingHeals() end

---@private
function CS.Barotrauma.MedicalClinic.ClearRequestReceived() end

---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MedicalClinic.ClientRead(inc) end

---@private
---@param netStruct CS.Barotrauma.INetSerializableStruct
---@param header CS.Barotrauma.MedicalClinic.NetworkHeader
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.MedicalClinic.ClientSend(netStruct, header, deliveryMethod) end

---@private
---@param price integer
---@return integer
function CS.Barotrauma.MedicalClinic.GetAdjustedPrice(price) end

---@private
---@param health CS.Barotrauma.CharacterHealth
---@return CS.Barotrauma.MedicalClinic.NetAffliction[]
function CS.Barotrauma.MedicalClinic.GetAllAfflictions(health) end

---@return integer
function CS.Barotrauma.MedicalClinic.GetBalance() end

---@return CS.Barotrauma.CharacterInfo[]
function CS.Barotrauma.MedicalClinic.GetCrewCharacters() end

---@private
---@return integer
function CS.Barotrauma.MedicalClinic.GetPing() end

---@private
---@return CS.System.DateTimeOffset
function CS.Barotrauma.MedicalClinic.GetTimeout() end

---@return integer
function CS.Barotrauma.MedicalClinic.GetTotalCost() end

---@param onReceived fun(obj: CS.Barotrauma.MedicalClinic.HealRequest)
---@return boolean
function CS.Barotrauma.MedicalClinic.HealAllButtonAction(onReceived) end

---@private
---@param force? boolean
---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.MedicalClinic.HealRequestResult
function CS.Barotrauma.MedicalClinic.HealAllPending(force, client) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MedicalClinic.HealRequestReceived(inc) end

---@private
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
function CS.Barotrauma.MedicalClinic.InsertPendingCrewMember(crewMember) end

---@param character CS.Barotrauma.MedicalClinic.NetCrewMember
---@param affliction CS.Barotrauma.MedicalClinic.NetAffliction
---@return boolean
function CS.Barotrauma.MedicalClinic.IsAfflictionPending(character, affliction) end

---@param affliction CS.Barotrauma.Affliction
---@return boolean
function CS.Barotrauma.MedicalClinic.IsHealable(affliction) end

---@private
---@return boolean
function CS.Barotrauma.MedicalClinic.IsOutpostInCombat() end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param flag CS.Barotrauma.MedicalClinic.MessageFlag
function CS.Barotrauma.MedicalClinic.NewAdditionReceived(inc, flag) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param flag CS.Barotrauma.MedicalClinic.MessageFlag
function CS.Barotrauma.MedicalClinic.NewRemovalReceived(inc, flag) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.MedicalClinic.OnAfflictionCountChanged(character) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.MedicalClinic.OnAfflictionCountChangedPrivate(character) end

---@private
---@param e CS.Barotrauma.WalletChangedEvent
function CS.Barotrauma.MedicalClinic.OnMoneyChanged(e) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.MedicalClinic.PendingRequestReceived(inc) end

---@private
---@return boolean
function CS.Barotrauma.MedicalClinic.RemoveInvalidPendingHeals() end

---@private
---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param affliction CS.Barotrauma.MedicalClinic.NetAffliction
function CS.Barotrauma.MedicalClinic.RemovePendingAffliction(crewMember, affliction) end

---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@param affliction CS.Barotrauma.MedicalClinic.NetAffliction
---@param onReceived fun(obj: CS.Barotrauma.MedicalClinic.CallbackOnlyRequest)
---@return boolean
function CS.Barotrauma.MedicalClinic.RemovePendingButtonAction(crewMember, affliction, onReceived) end

---@param info CS.Barotrauma.CharacterInfo
---@param onReceived fun(obj: CS.Barotrauma.MedicalClinic.AfflictionRequest)
---@return boolean
function CS.Barotrauma.MedicalClinic.RequestAfflictions(info, onReceived) end

---@param onReceived fun(obj: CS.Barotrauma.MedicalClinic.PendingRequest)
function CS.Barotrauma.MedicalClinic.RequestLatestPending(onReceived) end

---@private
---@param info CS.Barotrauma.CharacterInfo
function CS.Barotrauma.MedicalClinic.SendAfflictionRequest(info) end

---@private
function CS.Barotrauma.MedicalClinic.SendPendingRequest() end

function CS.Barotrauma.MedicalClinic.SendUnsubscribeRequest() end

---@private
---@return CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.MedicalClinic.StartSending() end

---@param onReceived fun(obj: CS.Barotrauma.MedicalClinic.CallbackOnlyRequest)
---@return boolean
function CS.Barotrauma.MedicalClinic.TreatAllButtonAction(onReceived) end

---@param deltaTime number
function CS.Barotrauma.MedicalClinic.Update(deltaTime) end

---@private
---@generic T
---@param generic0 userdata
---@param requestQueue CS.Barotrauma.MedicalClinic.RequestAction<T>[]
---@return boolean
---@return fun(obj: T)
function CS.Barotrauma.MedicalClinic.TryDequeue(generic0, requestQueue) end

---@private
---@generic T
---@param generic0 userdata
---@param requestQueue CS.Barotrauma.MedicalClinic.RequestAction<T>[]
---@param now CS.System.DateTimeOffset
---@param onTimeout fun(obj: (fun(obj: T)))
function CS.Barotrauma.MedicalClinic.UpdateQueue(generic0, requestQueue, now, onTimeout) end

---@class CS.Barotrauma.MedicalClinic.AfflictionRequest
---@field Afflictions CS.Barotrauma.MedicalClinic.NetAffliction[]
---@field Result CS.Barotrauma.MedicalClinic.RequestResult
---@overload fun(Result: CS.Barotrauma.MedicalClinic.RequestResult, Afflictions: CS.Barotrauma.MedicalClinic.NetAffliction[]): CS.Barotrauma.MedicalClinic.AfflictionRequest
CS.Barotrauma.MedicalClinic.AfflictionRequest = {}

---@class CS.Barotrauma.MedicalClinic.CallbackOnlyRequest
---@field Result CS.Barotrauma.MedicalClinic.RequestResult
---@overload fun(Result: CS.Barotrauma.MedicalClinic.RequestResult): CS.Barotrauma.MedicalClinic.CallbackOnlyRequest
CS.Barotrauma.MedicalClinic.CallbackOnlyRequest = {}

---@class CS.Barotrauma.MedicalClinic.HealRequest
---@field HealResult CS.Barotrauma.MedicalClinic.HealRequestResult
---@field Result CS.Barotrauma.MedicalClinic.RequestResult
---@overload fun(Result: CS.Barotrauma.MedicalClinic.RequestResult, HealResult: CS.Barotrauma.MedicalClinic.HealRequestResult): CS.Barotrauma.MedicalClinic.HealRequest
CS.Barotrauma.MedicalClinic.HealRequest = {}

---@enum CS.Barotrauma.MedicalClinic.HealRequestResult
CS.Barotrauma.MedicalClinic.HealRequestResult = {
    Unknown = 0,
    Success = 1,
    InsufficientFunds = 2,
    Refused = 3,
}

---@enum CS.Barotrauma.MedicalClinic.MessageFlag
CS.Barotrauma.MedicalClinic.MessageFlag = {
    Response = 0,
    Announce = 1,
}

---@class CS.Barotrauma.MedicalClinic.NetAffliction
---@field Prefab CS.Barotrauma.AfflictionPrefab
---@field Identifier CS.Barotrauma.Identifier
---@field Price integer
---@field Strength integer
---@field VitalityDecrease integer
---@field private cachedPrefab CS.Barotrauma.AfflictionPrefab
---@overload fun(): CS.Barotrauma.MedicalClinic.NetAffliction
CS.Barotrauma.MedicalClinic.NetAffliction = {}

---@param prefab CS.Barotrauma.AfflictionPrefab
---@return boolean
---@overload fun(affliction: CS.Barotrauma.MedicalClinic.NetAffliction): boolean
function CS.Barotrauma.MedicalClinic.NetAffliction.AfflictionEquals(prefab) end

---@param affliction CS.Barotrauma.Affliction
---@param characterHealth CS.Barotrauma.CharacterHealth
function CS.Barotrauma.MedicalClinic.NetAffliction.SetAffliction(affliction, characterHealth) end

---@class CS.Barotrauma.MedicalClinic.NetCrewMember
---@field Afflictions CS.Barotrauma.MedicalClinic.NetAffliction[]
---@field CharacterInfoID integer
---@overload fun(info: CS.Barotrauma.CharacterInfo): CS.Barotrauma.MedicalClinic.NetCrewMember
---@overload fun(info: CS.Barotrauma.CharacterInfo, afflictions: CS.Barotrauma.MedicalClinic.NetAffliction[]): CS.Barotrauma.MedicalClinic.NetCrewMember
CS.Barotrauma.MedicalClinic.NetCrewMember = {}

---@param crewMember CS.Barotrauma.MedicalClinic.NetCrewMember
---@return boolean
function CS.Barotrauma.MedicalClinic.NetCrewMember.CharacterEquals(crewMember) end

---@param crew CS.Barotrauma.CharacterInfo[]
---@return CS.Barotrauma.CharacterInfo
function CS.Barotrauma.MedicalClinic.NetCrewMember.FindCharacterInfo(crew) end

---@enum CS.Barotrauma.MedicalClinic.NetworkHeader
CS.Barotrauma.MedicalClinic.NetworkHeader = {
    REQUEST_AFFLICTIONS = 0,
    AFFLICTION_UPDATE = 1,
    UNSUBSCRIBE_ME = 2,
    REQUEST_PENDING = 3,
    ADD_PENDING = 4,
    REMOVE_PENDING = 5,
    CLEAR_PENDING = 6,
    HEAL_PENDING = 7,
    ADD_EVERYTHING_TO_PENDING = 8,
}

---@class CS.Barotrauma.MedicalClinic.PendingRequest
---@field CrewMembers fun(): CS.Barotrauma.MedicalClinic.NetCrewMember
---@field Result CS.Barotrauma.MedicalClinic.RequestResult
---@overload fun(Result: CS.Barotrauma.MedicalClinic.RequestResult, CrewMembers: (fun(): CS.Barotrauma.MedicalClinic.NetCrewMember)): CS.Barotrauma.MedicalClinic.PendingRequest
CS.Barotrauma.MedicalClinic.PendingRequest = {}

---@class CS.Barotrauma.MedicalClinic.RequestAction<T>
---@field Callback fun(obj: T)
---@field Timeout CS.System.DateTimeOffset
---@overload fun(Callback: (fun(obj: T)), Timeout: CS.System.DateTimeOffset): CS.Barotrauma.MedicalClinic.RequestAction<T>
CS.Barotrauma.MedicalClinic.RequestAction = {}

---@enum CS.Barotrauma.MedicalClinic.RequestResult
CS.Barotrauma.MedicalClinic.RequestResult = {
    Undecided = 0,
    Success = 1,
    CharacterInfoMissing = 2,
    CharacterNotFound = 3,
    Timeout = 4,
}
