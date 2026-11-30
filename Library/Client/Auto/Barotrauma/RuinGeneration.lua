---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.RuinGeneration

---@class CS.Barotrauma.RuinGeneration.Ruin
---@field Area CS.Microsoft.Xna.Framework.Rectangle
---@field Submarine CS.Barotrauma.Submarine
---@field PathCells CS.Voronoi2.VoronoiCell[]
---@field private generationParams CS.Barotrauma.RuinGeneration.RuinGenerationParams
---@overload fun(level: CS.Barotrauma.Level, generationParams: CS.Barotrauma.RuinGeneration.RuinGenerationParams, location: CS.Barotrauma.Location, position: CS.Microsoft.Xna.Framework.Point, mirror?: boolean): CS.Barotrauma.RuinGeneration.Ruin
---@overload fun(level: CS.Barotrauma.Level, generationParams: CS.Barotrauma.RuinGeneration.RuinGenerationParams, locationType: CS.Barotrauma.LocationType, position: CS.Microsoft.Xna.Framework.Point, mirror?: boolean): CS.Barotrauma.RuinGeneration.Ruin
CS.Barotrauma.RuinGeneration.Ruin = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.RuinGeneration.Ruin.DebugDraw(spriteBatch) end

---@param level CS.Barotrauma.Level
---@param locationType CS.Barotrauma.LocationType
---@param position CS.Microsoft.Xna.Framework.Point
---@param mirror? boolean
function CS.Barotrauma.RuinGeneration.Ruin.Generate(level, locationType, position, mirror) end

---@class CS.Barotrauma.RuinGeneration.RuinGenerationParams: CS.Barotrauma.OutpostGenerationParams
---@field IsMissionReady boolean
---@field Name string
---@field RuinParams fun(): CS.Barotrauma.RuinGeneration.RuinGenerationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.RuinConfigFile): CS.Barotrauma.RuinGeneration.RuinGenerationParams
CS.Barotrauma.RuinGeneration.RuinGenerationParams = {}

function CS.Barotrauma.RuinGeneration.RuinGenerationParams.Dispose() end

function CS.Barotrauma.RuinGeneration.RuinGenerationParams.SaveAll() end
