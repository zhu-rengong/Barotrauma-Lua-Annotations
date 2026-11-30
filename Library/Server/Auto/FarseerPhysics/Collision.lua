---@meta

--- Auto-generated from Farseer.NetStandard
--- Namespace: FarseerPhysics.Collision

---@class CS.FarseerPhysics.Collision.AABB
---@field Center CS.Microsoft.Xna.Framework.Vector2
---@field Extents CS.Microsoft.Xna.Framework.Vector2
---@field Height number
---@field Perimeter number
---@field Q1 CS.FarseerPhysics.Collision.AABB
---@field Q2 CS.FarseerPhysics.Collision.AABB
---@field Q3 CS.FarseerPhysics.Collision.AABB
---@field Q4 CS.FarseerPhysics.Collision.AABB
---@field Vertices CS.Microsoft.Xna.Framework.Vector2[]
---@field Width number
---@field LowerBound CS.Microsoft.Xna.Framework.Vector2
---@field UpperBound CS.Microsoft.Xna.Framework.Vector2
---@overload fun(min: CS.Microsoft.Xna.Framework.Vector2, max: CS.Microsoft.Xna.Framework.Vector2): CS.FarseerPhysics.Collision.AABB
---@overload fun(min: CS.Microsoft.Xna.Framework.Vector2, max: CS.Microsoft.Xna.Framework.Vector2): CS.FarseerPhysics.Collision.AABB
---@overload fun(center: CS.Microsoft.Xna.Framework.Vector2, width: number, height: number): CS.FarseerPhysics.Collision.AABB
CS.FarseerPhysics.Collision.AABB = {}

---@param aabb CS.FarseerPhysics.Collision.AABB
---@return nil
---@return CS.FarseerPhysics.Collision.AABB
---@overload fun(aabb1: CS.FarseerPhysics.Collision.AABB, aabb2: CS.FarseerPhysics.Collision.AABB): nil, CS.FarseerPhysics.Collision.AABB, CS.FarseerPhysics.Collision.AABB
function CS.FarseerPhysics.Collision.AABB.Combine(aabb) end

---@param aabb CS.FarseerPhysics.Collision.AABB
---@return boolean
---@return CS.FarseerPhysics.Collision.AABB
---@overload fun(point: CS.Microsoft.Xna.Framework.Vector2): boolean, CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Collision.AABB.Contains(aabb) end

---@return boolean
function CS.FarseerPhysics.Collision.AABB.IsValid() end

---@param input CS.FarseerPhysics.Collision.RayCastInput
---@param doInteriorCheck? boolean
---@return boolean
---@return CS.FarseerPhysics.Collision.RayCastOutput
---@return CS.FarseerPhysics.Collision.RayCastInput
function CS.FarseerPhysics.Collision.AABB.RayCast(input, doInteriorCheck) end

---@param a CS.FarseerPhysics.Collision.AABB
---@param b CS.FarseerPhysics.Collision.AABB
---@return boolean
---@return CS.FarseerPhysics.Collision.AABB
---@return CS.FarseerPhysics.Collision.AABB
function CS.FarseerPhysics.Collision.AABB.TestOverlap(a, b) end

---@class CS.FarseerPhysics.Collision.ClipVertex
---@field ID CS.FarseerPhysics.Collision.ContactID
---@field V CS.Microsoft.Xna.Framework.Vector2
---@overload fun(): CS.FarseerPhysics.Collision.ClipVertex
CS.FarseerPhysics.Collision.ClipVertex = {}

---@class CS.FarseerPhysics.Collision.Collision
CS.FarseerPhysics.Collision.Collision = {}

---@private
---@param vIn CS.FarseerPhysics.Common.FixedArray2<CS.FarseerPhysics.Collision.ClipVertex>
---@param normal CS.Microsoft.Xna.Framework.Vector2
---@param offset number
---@param vertexIndexA integer
---@return integer
---@return CS.FarseerPhysics.Common.FixedArray2<CS.FarseerPhysics.Collision.ClipVertex>
---@return CS.FarseerPhysics.Common.FixedArray2<CS.FarseerPhysics.Collision.ClipVertex>
function CS.FarseerPhysics.Collision.Collision.ClipSegmentToLine(vIn, normal, offset, vertexIndexA) end

---@param manifold CS.FarseerPhysics.Collision.Manifold
---@param circleA CS.FarseerPhysics.Collision.Shapes.CircleShape
---@param xfA CS.FarseerPhysics.Common.Transform
---@param circleB CS.FarseerPhysics.Collision.Shapes.CircleShape
---@param xfB CS.FarseerPhysics.Common.Transform
---@return nil
---@return CS.FarseerPhysics.Collision.Manifold
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.CollideCircles(manifold, circleA, xfA, circleB, xfB) end

---@param manifold CS.FarseerPhysics.Collision.Manifold
---@param edgeA CS.FarseerPhysics.Collision.Shapes.EdgeShape
---@param transformA CS.FarseerPhysics.Common.Transform
---@param circleB CS.FarseerPhysics.Collision.Shapes.CircleShape
---@param transformB CS.FarseerPhysics.Common.Transform
---@return nil
---@return CS.FarseerPhysics.Collision.Manifold
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.CollideEdgeAndCircle(manifold, edgeA, transformA, circleB, transformB) end

---@param manifold CS.FarseerPhysics.Collision.Manifold
---@param edgeA CS.FarseerPhysics.Collision.Shapes.EdgeShape
---@param xfA CS.FarseerPhysics.Common.Transform
---@param polygonB CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param xfB CS.FarseerPhysics.Common.Transform
---@return nil
---@return CS.FarseerPhysics.Collision.Manifold
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.CollideEdgeAndPolygon(manifold, edgeA, xfA, polygonB, xfB) end

---@param manifold CS.FarseerPhysics.Collision.Manifold
---@param polygonA CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param xfA CS.FarseerPhysics.Common.Transform
---@param circleB CS.FarseerPhysics.Collision.Shapes.CircleShape
---@param xfB CS.FarseerPhysics.Common.Transform
---@return nil
---@return CS.FarseerPhysics.Collision.Manifold
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.CollidePolygonAndCircle(manifold, polygonA, xfA, circleB, xfB) end

---@param manifold CS.FarseerPhysics.Collision.Manifold
---@param polyA CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param transformA CS.FarseerPhysics.Common.Transform
---@param polyB CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param transformB CS.FarseerPhysics.Common.Transform
---@return nil
---@return CS.FarseerPhysics.Collision.Manifold
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.CollidePolygons(manifold, polyA, transformA, polyB, transformB) end

---@private
---@param poly1 CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param xf1To2 CS.FarseerPhysics.Common.Transform
---@param edge1 integer
---@param poly2 CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@return number
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.EdgeSeparation(poly1, xf1To2, edge1, poly2) end

---@private
---@param poly1 CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param xf1 CS.FarseerPhysics.Common.Transform
---@param edge1 integer
---@param poly2 CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param xf2 CS.FarseerPhysics.Common.Transform
---@return nil
---@return CS.FarseerPhysics.Common.FixedArray2<CS.FarseerPhysics.Collision.ClipVertex>
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.FindIncidentEdge(poly1, xf1, edge1, poly2, xf2) end

---@private
---@param poly1 CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param xf1 CS.FarseerPhysics.Common.Transform
---@param poly2 CS.FarseerPhysics.Collision.Shapes.PolygonShape
---@param xf2 CS.FarseerPhysics.Common.Transform
---@return number
---@return integer
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.FindMaxSeparation(poly1, xf1, poly2, xf2) end

---@param manifold1 CS.FarseerPhysics.Collision.Manifold
---@param manifold2 CS.FarseerPhysics.Collision.Manifold
---@return nil
---@return CS.FarseerPhysics.Common.FixedArray2<CS.FarseerPhysics.Collision.PointState>
---@return CS.FarseerPhysics.Common.FixedArray2<CS.FarseerPhysics.Collision.PointState>
---@return CS.FarseerPhysics.Collision.Manifold
---@return CS.FarseerPhysics.Collision.Manifold
function CS.FarseerPhysics.Collision.Collision.GetPointStates(manifold1, manifold2) end

---@param shapeA CS.FarseerPhysics.Collision.Shapes.Shape
---@param indexA integer
---@param shapeB CS.FarseerPhysics.Collision.Shapes.Shape
---@param indexB integer
---@param xfA CS.FarseerPhysics.Common.Transform
---@param xfB CS.FarseerPhysics.Common.Transform
---@return boolean
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Collision.Collision.TestOverlap(shapeA, indexA, shapeB, indexB, xfA, xfB) end

---@class CS.FarseerPhysics.Collision.ContactFeature
---@field IndexA integer
---@field IndexB integer
---@field TypeA integer
---@field TypeB integer
---@overload fun(): CS.FarseerPhysics.Collision.ContactFeature
CS.FarseerPhysics.Collision.ContactFeature = {}

---@class CS.FarseerPhysics.Collision.ContactID
---@field Features CS.FarseerPhysics.Collision.ContactFeature
---@field Key integer
---@overload fun(): CS.FarseerPhysics.Collision.ContactID
CS.FarseerPhysics.Collision.ContactID = {}

---@class CS.FarseerPhysics.Collision.EPAxis
---@field Index integer
---@field Separation number
---@field Type CS.FarseerPhysics.Collision.EPAxisType
---@overload fun(): CS.FarseerPhysics.Collision.EPAxis
CS.FarseerPhysics.Collision.EPAxis = {}

---@class CS.FarseerPhysics.Collision.Manifold
---@field LocalNormal CS.Microsoft.Xna.Framework.Vector2
---@field LocalPoint CS.Microsoft.Xna.Framework.Vector2
---@field PointCount integer
---@field Points CS.FarseerPhysics.Common.FixedArray2<CS.FarseerPhysics.Collision.ManifoldPoint>
---@field Type CS.FarseerPhysics.Collision.ManifoldType
---@overload fun(): CS.FarseerPhysics.Collision.Manifold
CS.FarseerPhysics.Collision.Manifold = {}

---@class CS.FarseerPhysics.Collision.ManifoldPoint
---@field Id CS.FarseerPhysics.Collision.ContactID
---@field LocalPoint CS.Microsoft.Xna.Framework.Vector2
---@field NormalImpulse number
---@field TangentImpulse number
---@overload fun(): CS.FarseerPhysics.Collision.ManifoldPoint
CS.FarseerPhysics.Collision.ManifoldPoint = {}

---@class CS.FarseerPhysics.Collision.RayCastInput
---@field MaxFraction number
---@field Point1 CS.Microsoft.Xna.Framework.Vector2
---@field Point2 CS.Microsoft.Xna.Framework.Vector2
---@overload fun(): CS.FarseerPhysics.Collision.RayCastInput
CS.FarseerPhysics.Collision.RayCastInput = {}

---@class CS.FarseerPhysics.Collision.RayCastOutput
---@field Fraction number
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@overload fun(): CS.FarseerPhysics.Collision.RayCastOutput
CS.FarseerPhysics.Collision.RayCastOutput = {}

---@class CS.FarseerPhysics.Collision.ReferenceFace
---@field i1 integer
---@field i2 integer
---@field normal CS.Microsoft.Xna.Framework.Vector2
---@field sideNormal1 CS.Microsoft.Xna.Framework.Vector2
---@field sideNormal2 CS.Microsoft.Xna.Framework.Vector2
---@field sideOffset1 number
---@field sideOffset2 number
---@field v1 CS.Microsoft.Xna.Framework.Vector2
---@field v2 CS.Microsoft.Xna.Framework.Vector2
---@overload fun(): CS.FarseerPhysics.Collision.ReferenceFace
CS.FarseerPhysics.Collision.ReferenceFace = {}
