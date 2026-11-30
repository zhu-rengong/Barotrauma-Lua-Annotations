---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.RuinGeneration

---@class Barotrauma.RuinGeneration.Ruin: System.Object
---@field Area Microsoft.Xna.Framework.Rectangle
---@field Submarine Barotrauma.Submarine
---@field private generationParams Barotrauma.RuinGeneration.RuinGenerationParams
---@field PathCells System.Collections.Generic.List<Voronoi2.VoronoiCell>
---@overload fun(level: Barotrauma.Level, generationParams: Barotrauma.RuinGeneration.RuinGenerationParams, location: Barotrauma.Location, position: Microsoft.Xna.Framework.Point, mirror?: System.Boolean): Barotrauma.RuinGeneration.Ruin
---@overload fun(level: Barotrauma.Level, generationParams: Barotrauma.RuinGeneration.RuinGenerationParams, locationType: Barotrauma.LocationType, position: Microsoft.Xna.Framework.Point, mirror?: System.Boolean): Barotrauma.RuinGeneration.Ruin
CS.Barotrauma.RuinGeneration.Ruin = {}

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.RuinGeneration.Ruin.DebugDraw(spriteBatch) end

---@param level Barotrauma.Level
---@param locationType Barotrauma.LocationType
---@param position Microsoft.Xna.Framework.Point
---@param mirror? System.Boolean
function CS.Barotrauma.RuinGeneration.Ruin.Generate(level, locationType, position, mirror) end

---@overload fun(level: Barotrauma.Level, generationParams: Barotrauma.RuinGeneration.RuinGenerationParams, locationType: Barotrauma.LocationType, position: Microsoft.Xna.Framework.Point, mirror?: System.Boolean): Barotrauma.RuinGeneration.Ruin
---@param level Barotrauma.Level
---@param generationParams Barotrauma.RuinGeneration.RuinGenerationParams
---@param location Barotrauma.Location
---@param position Microsoft.Xna.Framework.Point
---@param mirror? System.Boolean
---@return Barotrauma.RuinGeneration.Ruin
function CS.Barotrauma.RuinGeneration.Ruin.__new(level, generationParams, location, position, mirror) end

---@class Barotrauma.RuinGeneration.RuinGenerationParams: Barotrauma.OutpostGenerationParams, Barotrauma.ISerializableEntity
---@field Name System.String
---@field IsMissionReady System.Boolean
---@field RuinParams Barotrauma.PrefabCollection<Barotrauma.RuinGeneration.RuinGenerationParams>
---@overload fun(element: Barotrauma.ContentXElement, file: Barotrauma.RuinConfigFile): Barotrauma.RuinGeneration.RuinGenerationParams
CS.Barotrauma.RuinGeneration.RuinGenerationParams = {}

function CS.Barotrauma.RuinGeneration.RuinGenerationParams.SaveAll() end

function CS.Barotrauma.RuinGeneration.RuinGenerationParams.Dispose() end

---@param element Barotrauma.ContentXElement
---@param file Barotrauma.RuinConfigFile
---@return Barotrauma.RuinGeneration.RuinGenerationParams
function CS.Barotrauma.RuinGeneration.RuinGenerationParams.__new(element, file) end
