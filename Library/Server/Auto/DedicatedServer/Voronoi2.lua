---@meta
--- Auto-generated from DedicatedServer
--- Namespace: Voronoi2

---@class Voronoi2.DoubleVector2: System.Object
---@field X System.Double
---@field Y System.Double
---@overload fun(): Voronoi2.DoubleVector2
---@overload fun(x: System.Double, y: System.Double): Voronoi2.DoubleVector2
CS.Voronoi2.DoubleVector2 = {}

---@param x System.Double
---@param y System.Double
function CS.Voronoi2.DoubleVector2.SetPoint(x, y) end

function CS.Voronoi2.DoubleVector2.Normalize() end

---@overload fun(x: System.Double, y: System.Double): Voronoi2.DoubleVector2
---@return Voronoi2.DoubleVector2
function CS.Voronoi2.DoubleVector2.__new() end

---@class Voronoi2.Site: System.Object
---@field Coord Voronoi2.DoubleVector2
---@field SiteNbr System.Int32
---@overload fun(): Voronoi2.Site
CS.Voronoi2.Site = {}

---@param point Microsoft.Xna.Framework.Vector2
function CS.Voronoi2.Site.SetPoint(point) end

---@return Voronoi2.Site
function CS.Voronoi2.Site.__new() end

---@class Voronoi2.Edge: System.Object
---@field a System.Double
---@field b System.Double
---@field c System.Double
---@field ep Voronoi2.Site[]
---@field reg Voronoi2.Site[]
---@field edgenbr System.Int32
---@overload fun(): Voronoi2.Edge
CS.Voronoi2.Edge = {}

---@return Voronoi2.Edge
function CS.Voronoi2.Edge.__new() end

---@class Voronoi2.Halfedge: System.Object
---@field ELleft Voronoi2.Halfedge
---@field ELright Voronoi2.Halfedge
---@field ELedge Voronoi2.Edge
---@field deleted System.Boolean
---@field ELpm System.Int32
---@field vertex Voronoi2.Site
---@field ystar System.Double
---@field PQnext Voronoi2.Halfedge
---@overload fun(): Voronoi2.Halfedge
CS.Voronoi2.Halfedge = {}

---@return Voronoi2.Halfedge
function CS.Voronoi2.Halfedge.__new() end

---@enum Voronoi2.CellType
CS.Voronoi2.CellType = {
    Solid = 0,
    Empty = 1,
    Path = 2,
    Removed = 3,
}

---@class Voronoi2.VoronoiCell: System.Object
---@field Center Microsoft.Xna.Framework.Vector2
---@field Edges System.Collections.Generic.List<Voronoi2.GraphEdge>
---@field Site Voronoi2.Site
---@field BodyVertices System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2>
---@field Body FarseerPhysics.Dynamics.Body
---@field CellType Voronoi2.CellType
---@field Translation Microsoft.Xna.Framework.Vector2
---@field Island System.Boolean
---@field IsDestructible System.Boolean
---@field DoesDamage System.Boolean
---@field OnDestroyed fun()
---@overload fun(vertices: Microsoft.Xna.Framework.Vector2[]): Voronoi2.VoronoiCell
---@overload fun(site: Voronoi2.Site): Voronoi2.VoronoiCell
CS.Voronoi2.VoronoiCell = {}

---@nodiscard
---@param point Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Voronoi2.VoronoiCell.IsPointInside(point) end

---@nodiscard
---@param point2 Microsoft.Xna.Framework.Vector2
---@param margin System.Single
---@return System.Boolean
function CS.Voronoi2.VoronoiCell.IsPointInsideAABB(point2, margin) end

---@return nil
---@return Microsoft.Xna.Framework.Vector2 # min
---@return Microsoft.Xna.Framework.Vector2 # max
function CS.Voronoi2.VoronoiCell.GetBounds() end

---@overload fun(site: Voronoi2.Site): Voronoi2.VoronoiCell
---@param vertices Microsoft.Xna.Framework.Vector2[]
---@return Voronoi2.VoronoiCell
function CS.Voronoi2.VoronoiCell.__new(vertices) end

---@class Voronoi2.GraphEdge: System.Object
---@field Center Microsoft.Xna.Framework.Vector2
---@field Length System.Single
---@field Point1 Microsoft.Xna.Framework.Vector2
---@field Point2 Microsoft.Xna.Framework.Vector2
---@field Site1 Voronoi2.Site
---@field Site2 Voronoi2.Site
---@field Cell1 Voronoi2.VoronoiCell
---@field Cell2 Voronoi2.VoronoiCell
---@field IsSolid System.Boolean
---@field OutsideLevel System.Boolean
---@field NextToCave System.Boolean
---@field NextToMainPath System.Boolean
---@field NextToSidePath System.Boolean
---@overload fun(point1: Microsoft.Xna.Framework.Vector2, point2: Microsoft.Xna.Framework.Vector2): Voronoi2.GraphEdge
CS.Voronoi2.GraphEdge = {}

---@nodiscard
---@param cell Voronoi2.VoronoiCell
---@return Voronoi2.VoronoiCell
function CS.Voronoi2.GraphEdge.AdjacentCell(cell) end

---@nodiscard
---@overload fun(cell: Voronoi2.VoronoiCell, point1: Microsoft.Xna.Framework.Vector2, point2: Microsoft.Xna.Framework.Vector2): Microsoft.Xna.Framework.Vector2
---@param cell Voronoi2.VoronoiCell
---@return Microsoft.Xna.Framework.Vector2
function CS.Voronoi2.GraphEdge.GetNormal(cell) end

---@nodiscard
---@return System.String
function CS.Voronoi2.GraphEdge.ToString() end

---@param point1 Microsoft.Xna.Framework.Vector2
---@param point2 Microsoft.Xna.Framework.Vector2
---@return Voronoi2.GraphEdge
function CS.Voronoi2.GraphEdge.__new(point1, point2) end
