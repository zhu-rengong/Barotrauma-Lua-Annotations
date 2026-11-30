---@meta

--- Auto-generated from DedicatedServer
--- Namespace: Voronoi2

---@enum CS.Voronoi2.CellType
CS.Voronoi2.CellType = {
    Solid = 0,
    Empty = 1,
    Path = 2,
    Removed = 3,
}

---@class CS.Voronoi2.DoubleVector2
---@field X number
---@field Y number
---@overload fun(): CS.Voronoi2.DoubleVector2
---@overload fun(x: number, y: number): CS.Voronoi2.DoubleVector2
CS.Voronoi2.DoubleVector2 = {}

function CS.Voronoi2.DoubleVector2.Normalize() end

---@param x number
---@param y number
function CS.Voronoi2.DoubleVector2.SetPoint(x, y) end

---@class CS.Voronoi2.Edge
---@field a number
---@field b number
---@field c number
---@field edgenbr integer
---@field ep CS.Voronoi2.Site[]
---@field reg CS.Voronoi2.Site[]
---@overload fun(): CS.Voronoi2.Edge
CS.Voronoi2.Edge = {}

---@class CS.Voronoi2.GraphEdge
---@field Center CS.Microsoft.Xna.Framework.Vector2
---@field Length number
---@field Cell1 CS.Voronoi2.VoronoiCell
---@field Cell2 CS.Voronoi2.VoronoiCell
---@field IsSolid boolean
---@field NextToCave boolean
---@field NextToMainPath boolean
---@field NextToSidePath boolean
---@field OutsideLevel boolean
---@field Point1 CS.Microsoft.Xna.Framework.Vector2
---@field Point2 CS.Microsoft.Xna.Framework.Vector2
---@field Site1 CS.Voronoi2.Site
---@field Site2 CS.Voronoi2.Site
---@overload fun(point1: CS.Microsoft.Xna.Framework.Vector2, point2: CS.Microsoft.Xna.Framework.Vector2): CS.Voronoi2.GraphEdge
CS.Voronoi2.GraphEdge = {}

---@param cell CS.Voronoi2.VoronoiCell
---@return CS.Voronoi2.VoronoiCell
function CS.Voronoi2.GraphEdge.AdjacentCell(cell) end

--- Returns the normal of the edge that points outwards from the specified cell
---@param cell CS.Voronoi2.VoronoiCell
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(cell: CS.Voronoi2.VoronoiCell, point1: CS.Microsoft.Xna.Framework.Vector2, point2: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
function CS.Voronoi2.GraphEdge.GetNormal(cell) end

---@return string
function CS.Voronoi2.GraphEdge.ToString() end

---@class CS.Voronoi2.Halfedge
---@field ELedge CS.Voronoi2.Edge
---@field ELleft CS.Voronoi2.Halfedge
---@field ELpm integer
---@field ELright CS.Voronoi2.Halfedge
---@field PQnext CS.Voronoi2.Halfedge
---@field deleted boolean
---@field vertex CS.Voronoi2.Site
---@field ystar number
---@overload fun(): CS.Voronoi2.Halfedge
CS.Voronoi2.Halfedge = {}

---@class CS.Voronoi2.Site
---@field Coord CS.Voronoi2.DoubleVector2
---@field SiteNbr integer
---@overload fun(): CS.Voronoi2.Site
CS.Voronoi2.Site = {}

---@param point CS.Microsoft.Xna.Framework.Vector2
function CS.Voronoi2.Site.SetPoint(point) end

---@class CS.Voronoi2.VoronoiCell
---@field Center CS.Microsoft.Xna.Framework.Vector2
---@field Body CS.FarseerPhysics.Dynamics.Body
---@field BodyVertices CS.Microsoft.Xna.Framework.Vector2[]
---@field CellType CS.Voronoi2.CellType
---@field DoesDamage boolean
---@field Edges CS.Voronoi2.GraphEdge[]
---@field IsDestructible boolean
---@field Island boolean
--- Executed when the cell is destroyed (only applies to destructible level walls)
---@field OnDestroyed fun()
---@field Site CS.Voronoi2.Site
---@field Translation CS.Microsoft.Xna.Framework.Vector2
---@overload fun(vertices: CS.Microsoft.Xna.Framework.Vector2[]): CS.Voronoi2.VoronoiCell
---@overload fun(site: CS.Voronoi2.Site): CS.Voronoi2.VoronoiCell
CS.Voronoi2.VoronoiCell = {}

---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Voronoi2.VoronoiCell.GetBounds() end

---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Voronoi2.VoronoiCell.IsPointInside(point) end

---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@param margin number
---@return boolean
function CS.Voronoi2.VoronoiCell.IsPointInsideAABB(point2, margin) end
