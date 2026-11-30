---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Lights

---@class Barotrauma.Lights.ConvexHullList: System.Object
---@field Submarine Barotrauma.Submarine
---@field IsHidden System.Collections.Generic.HashSet<Barotrauma.Lights.ConvexHull>
---@field HasBeenVisible System.Collections.Generic.HashSet<Barotrauma.Lights.ConvexHull>
---@field List System.Collections.Generic.List<Barotrauma.Lights.ConvexHull>
---@overload fun(submarine: Barotrauma.Submarine): Barotrauma.Lights.ConvexHullList
CS.Barotrauma.Lights.ConvexHullList = {}

---@param submarine Barotrauma.Submarine
---@return Barotrauma.Lights.ConvexHullList
function CS.Barotrauma.Lights.ConvexHullList.__new(submarine) end

---@class Barotrauma.Lights.Segment: System.Object
---@field Start Barotrauma.Lights.SegmentPoint
---@field End Barotrauma.Lights.SegmentPoint
---@field ConvexHull Barotrauma.Lights.ConvexHull
---@field IsHorizontal System.Boolean
---@field IsAxisAligned System.Boolean
---@field SubmarineDrawPos Microsoft.Xna.Framework.Vector2
---@overload fun(start: Barotrauma.Lights.SegmentPoint, __end__: Barotrauma.Lights.SegmentPoint, convexHull: Barotrauma.Lights.ConvexHull): Barotrauma.Lights.Segment
CS.Barotrauma.Lights.Segment = {}

---@param start Barotrauma.Lights.SegmentPoint
---@param __end__ Barotrauma.Lights.SegmentPoint
---@param convexHull Barotrauma.Lights.ConvexHull
---@return Barotrauma.Lights.Segment
function CS.Barotrauma.Lights.Segment.__new(start, __end__, convexHull) end

---@class Barotrauma.Lights.SegmentPoint: System.ValueType
---@field Pos Microsoft.Xna.Framework.Vector2
---@field WorldPos Microsoft.Xna.Framework.Vector2
---@field ConvexHull Barotrauma.Lights.ConvexHull
---@overload fun(pos: Microsoft.Xna.Framework.Vector2, convexHull: Barotrauma.Lights.ConvexHull): Barotrauma.Lights.SegmentPoint
CS.Barotrauma.Lights.SegmentPoint = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.Lights.SegmentPoint.ToString() end

---@param pos Microsoft.Xna.Framework.Vector2
---@param convexHull Barotrauma.Lights.ConvexHull
---@return Barotrauma.Lights.SegmentPoint
function CS.Barotrauma.Lights.SegmentPoint.__new(pos, convexHull) end

---@class Barotrauma.Lights.ConvexHull: System.Object
---@field ShadowVertices Microsoft.Xna.Framework.Graphics.VertexPositionColor[]
---@field PenumbraVertices Microsoft.Xna.Framework.Graphics.VertexPositionTexture[]
---@field ShadowVertexCount System.Int32
---@field PenumbraVertexCount System.Int32
---@field ParentEntity Barotrauma.MapEntity
---@field Enabled System.Boolean
---@field LastVertexChangeTime System.Single
---@field BoundingBox Microsoft.Xna.Framework.Rectangle
---@field IsInvalid System.Boolean
---@field private segments Barotrauma.Lights.Segment[]
---@field private vertices Barotrauma.Lights.SegmentPoint[]
---@field private losVertices Barotrauma.Lights.SegmentPoint[]
---@field private losOffsets Microsoft.Xna.Framework.Vector2[]
---@field private isHorizontal System.Boolean
---@field private thickness System.Int32
---@field MaxMergeLosVerticesDist System.Single | nil
---@field private overlappingHulls System.Collections.Generic.HashSet<Barotrauma.Lights.ConvexHull>
---@field private enabled System.Boolean
---@field HullLists System.Collections.Generic.List<Barotrauma.Lights.ConvexHullList>
---@field shadowEffect Microsoft.Xna.Framework.Graphics.BasicEffect
---@field penumbraEffect Microsoft.Xna.Framework.Graphics.BasicEffect
---@overload fun(rect: Microsoft.Xna.Framework.Rectangle, isHorizontal: System.Boolean, parent: Barotrauma.MapEntity): Barotrauma.Lights.ConvexHull
CS.Barotrauma.Lights.ConvexHull = {}

---@private
---@param ch Barotrauma.Lights.ConvexHull
---@param refreshOtherOverlappingHulls? System.Boolean
function CS.Barotrauma.Lights.ConvexHull.MergeLosVertices(ch, refreshOtherOverlappingHulls) end

---@nodiscard
---@param pos1 Microsoft.Xna.Framework.Vector2
---@param pos2 Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.Lights.ConvexHull.LosIntersects(pos1, pos2) end

---@param origin Microsoft.Xna.Framework.Vector2
---@param amount System.Single
function CS.Barotrauma.Lights.ConvexHull.Rotate(origin, amount) end

---@private
function CS.Barotrauma.Lights.ConvexHull.CalculateDimensions() end

---@param amount Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.ConvexHull.Move(amount) end

---@param sub Barotrauma.Submarine
function CS.Barotrauma.Lights.ConvexHull.RecalculateAll(sub) end

---@param points Microsoft.Xna.Framework.Vector2[]
---@param losPoints Microsoft.Xna.Framework.Vector2[]
---@param mergeOverlappingSegments? System.Boolean
---@param rotationMatrix? Microsoft.Xna.Framework.Matrix | nil
function CS.Barotrauma.Lights.ConvexHull.SetVertices(points, losPoints, mergeOverlappingSegments, rotationMatrix) end

---@nodiscard
---@param rect Microsoft.Xna.Framework.Rectangle
---@return System.Boolean
function CS.Barotrauma.Lights.ConvexHull.Intersects(rect) end

---@param viewPosition Microsoft.Xna.Framework.Vector2
---@param visibleSegments System.Collections.Generic.List<Barotrauma.Lights.Segment>
function CS.Barotrauma.Lights.ConvexHull.GetVisibleSegments(viewPosition, visibleSegments) end

function CS.Barotrauma.Lights.ConvexHull.RefreshWorldPositions() end

---@param lightSourcePos Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.ConvexHull.CalculateLosVertices(lightSourcePos) end

---@private
---@nodiscard
---@param segmentPos1 Microsoft.Xna.Framework.Vector2
---@param segmentPos2 Microsoft.Xna.Framework.Vector2
---@param viewPosition Microsoft.Xna.Framework.Vector2
---@return System.Boolean
function CS.Barotrauma.Lights.ConvexHull.IsSegmentFacing(segmentPos1, segmentPos2, viewPosition) end

---@private
---@param lightSourcePos Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.ConvexHull.CalculateLosPenumbraVertices(lightSourcePos) end

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Lights.ConvexHull.DebugDraw(spriteBatch) end

---@nodiscard
---@param position Microsoft.Xna.Framework.Vector2
---@param range System.Single
---@param ParentSub Barotrauma.Submarine
---@return System.Collections.Generic.List<Barotrauma.Lights.ConvexHull>
function CS.Barotrauma.Lights.ConvexHull.GetHullsInRange(position, range, ParentSub) end

function CS.Barotrauma.Lights.ConvexHull.Remove() end

---@param rect Microsoft.Xna.Framework.Rectangle
---@param isHorizontal System.Boolean
---@param parent Barotrauma.MapEntity
---@return Barotrauma.Lights.ConvexHull
function CS.Barotrauma.Lights.ConvexHull.__new(rect, isHorizontal, parent) end

---@class Barotrauma.Lights.LightManager: System.Object
---@field ViewTarget Barotrauma.Entity
---@field LightMap Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field LimbLightMap Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field LosTexture Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field HighlightMap Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field LosEffect Microsoft.Xna.Framework.Graphics.Effect
---@field SolidColorEffect Microsoft.Xna.Framework.Graphics.Effect
---@field Lights System.Collections.Generic.IEnumerable<Barotrauma.Lights.LightSource>
---@field ActiveLightCount System.Int32
---@field private rayCastThread System.Threading.Thread
---@field private pendingRayCasts System.Collections.Generic.Queue<Barotrauma.Lights.LightManager.RayCastTask>
---@field private currLightMapScale System.Single
---@field AmbientLight Microsoft.Xna.Framework.Color
---@field private highlightRaster Microsoft.Xna.Framework.Graphics.Texture2D
---@field private lightEffect Microsoft.Xna.Framework.Graphics.BasicEffect
---@field private lights System.Collections.Generic.List<Barotrauma.Lights.LightSource>
---@field DebugLos System.Boolean
---@field LosEnabled System.Boolean
---@field LosAlpha System.Single
---@field LosMode Barotrauma.LosMode
---@field LightingEnabled System.Boolean
---@field ObstructVisionAmount System.Single
---@field private visionCircle Microsoft.Xna.Framework.Graphics.Texture2D
---@field private gapGlowTexture Microsoft.Xna.Framework.Graphics.Texture2D
---@field private losOffset Microsoft.Xna.Framework.Vector2
---@field private recalculationCount System.Int32
---@field private time System.Single
---@field private activeLights System.Collections.Generic.List<Barotrauma.Lights.LightSource>
---@field private activeShadowCastingLights System.Collections.Generic.List<Barotrauma.Lights.LightSource>
---@field private highlightedEntities System.Collections.Generic.List<Barotrauma.Entity>
---@field private visibleHulls System.Collections.Generic.Dictionary<Barotrauma.Hull, Microsoft.Xna.Framework.Rectangle>
---@field private MaxLightVolumeRecalculationsPerFrame System.Int32
---@field private ObstructLightsBehindCharactersZoomThreshold System.Single
---@field private mutex System.Object
---@field private ShadowVertices System.Collections.Generic.List<Microsoft.Xna.Framework.Graphics.VertexPositionColor>
---@field private PenumbraVertices System.Collections.Generic.List<Microsoft.Xna.Framework.Graphics.VertexPositionTexture>
---@overload fun(graphics: Microsoft.Xna.Framework.Graphics.GraphicsDevice): Barotrauma.Lights.LightManager
CS.Barotrauma.Lights.LightManager = {}

---@private
---@param graphics Microsoft.Xna.Framework.Graphics.GraphicsDevice
function CS.Barotrauma.Lights.LightManager.CreateRenderTargets(graphics) end

---@param light Barotrauma.Lights.LightSource
function CS.Barotrauma.Lights.LightManager.AddLight(light) end

---@param light Barotrauma.Lights.LightSource
function CS.Barotrauma.Lights.LightManager.RemoveLight(light) end

function CS.Barotrauma.Lights.LightManager.OnMapLoaded() end

---@param deltaTime System.Single
function CS.Barotrauma.Lights.LightManager.Update(deltaTime) end

---@param lightSource Barotrauma.Lights.LightSource
---@param drawPos Microsoft.Xna.Framework.Vector2
---@param rotation System.Single
function CS.Barotrauma.Lights.LightManager.AddRayCastTask(lightSource, drawPos, rotation) end

---@private
function CS.Barotrauma.Lights.LightManager.UpdateRayCasts() end

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Lights.LightManager.DebugDrawVertices(spriteBatch) end

---@param graphics Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam Barotrauma.Camera
---@param backgroundObstructor? Microsoft.Xna.Framework.Graphics.RenderTarget2D
function CS.Barotrauma.Lights.LightManager.RenderLightMap(graphics, spriteBatch, cam, backgroundObstructor) end

---@private
---@nodiscard
---@param graphics Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param spriteBatchTransform Microsoft.Xna.Framework.Matrix
---@param cam Barotrauma.Camera
---@return System.Boolean
function CS.Barotrauma.Lights.LightManager.UpdateHighlights(graphics, spriteBatch, spriteBatchTransform, cam) end

---@param sprite Barotrauma.Sprite
---@param maxBlurDistance System.Single
function CS.Barotrauma.Lights.LightManager.SetHighlightBlurDistance(sprite, maxBlurDistance) end

---@private
---@nodiscard
---@param cam Barotrauma.Camera
---@return System.Collections.Generic.Dictionary<Barotrauma.Hull, Microsoft.Xna.Framework.Rectangle>
function CS.Barotrauma.Lights.LightManager.GetVisibleHulls(cam) end

---@param graphics Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam Barotrauma.Camera
---@param lookAtPosition Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.LightManager.UpdateObstructVision(graphics, spriteBatch, cam, lookAtPosition) end

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam Barotrauma.Camera
function CS.Barotrauma.Lights.LightManager.DebugDrawLos(spriteBatch, cam) end

function CS.Barotrauma.Lights.LightManager.ClearLights() end

function CS.Barotrauma.Lights.LightManager.CleanUpReferences() end

---@param graphics Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@return Barotrauma.Lights.LightManager
function CS.Barotrauma.Lights.LightManager.__new(graphics) end

---@class Barotrauma.Lights.LightSourceParams: System.Object, Barotrauma.ISerializableEntity
---@field Name System.String
---@field SerializableProperties System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.SerializableProperty>
---@field Color Microsoft.Xna.Framework.Color
---@field Range System.Single
---@field Scale System.Single
---@field Offset Microsoft.Xna.Framework.Vector2
---@field RotationRad System.Single
---@field Rotation System.Single
---@field Directional System.Boolean
---@field Flicker System.Single
---@field FlickerSpeed System.Single
---@field PulseFrequency System.Single
---@field PulseAmount System.Single
---@field BlinkFrequency System.Single
---@field TextureRange System.Single
---@field OverrideLightTexture Barotrauma.Sprite
---@field LightSprite Barotrauma.Sprite
---@field DeformableLightSpriteElement Barotrauma.ContentXElement
---@field Persistent System.Boolean
---@field private range System.Single
---@field private flicker System.Single
---@field private pulseFrequency System.Single
---@field private pulseAmount System.Single
---@field private blinkFrequency System.Single
---@field OverrideLightSpriteAlpha System.Single | nil
---@overload fun(element: Barotrauma.ContentXElement): Barotrauma.Lights.LightSourceParams
---@overload fun(range: System.Single, color: Microsoft.Xna.Framework.Color): Barotrauma.Lights.LightSourceParams
CS.Barotrauma.Lights.LightSourceParams = {}

---@nodiscard
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.LightSourceParams.GetOffset() end

---@nodiscard
---@param element System.Xml.Linq.XElement
---@return System.Boolean
function CS.Barotrauma.Lights.LightSourceParams.Deserialize(element) end

---@param element System.Xml.Linq.XElement
function CS.Barotrauma.Lights.LightSourceParams.Serialize(element) end

---@overload fun(range: System.Single, color: Microsoft.Xna.Framework.Color): Barotrauma.Lights.LightSourceParams
---@param element Barotrauma.ContentXElement
---@return Barotrauma.Lights.LightSourceParams
function CS.Barotrauma.Lights.LightSourceParams.__new(element) end

---@class Barotrauma.Lights.LightSource: System.Object
---@field CastShadows System.Boolean
---@field NeedsRecalculation System.Boolean
---@field LastRecalculationTime System.Single
---@field LightSourceParams Barotrauma.Lights.LightSourceParams
---@field Position Microsoft.Xna.Framework.Vector2
---@field Rotation System.Single
---@field SpriteScale Microsoft.Xna.Framework.Vector2
---@field OverrideLightSpriteAlpha System.Single | nil
---@field WorldPosition Microsoft.Xna.Framework.Vector2
---@field LightTexture Microsoft.Xna.Framework.Graphics.Texture2D
---@field OverrideLightTexture Barotrauma.Sprite
---@field LightSprite Barotrauma.Sprite
---@field private OverrideLightTextureOrigin Microsoft.Xna.Framework.Vector2
---@field Color Microsoft.Xna.Framework.Color
---@field CurrentBrightness System.Single
---@field Range System.Single
---@field LightTextureTargetSize Microsoft.Xna.Framework.Vector2
---@field LightTextureOffset Microsoft.Xna.Framework.Vector2
---@field LightTextureScale Microsoft.Xna.Framework.Vector2
---@field TextureRange System.Single
---@field IsBackground System.Boolean
---@field ParentBody Barotrauma.PhysicsBody
---@field DeformableLightSprite Barotrauma.DeformableSprite
---@field private vertices Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@field private indices System.Int16[]
---@field private convexHullsInRange System.Collections.Generic.List<Barotrauma.Lights.ConvexHullList>
---@field private visibleConvexHulls System.Collections.Generic.HashSet<Barotrauma.Lights.ConvexHull>
---@field texture Microsoft.Xna.Framework.Graphics.Texture2D
---@field LightSpriteEffect Microsoft.Xna.Framework.Graphics.SpriteEffects
---@field ParentSub Barotrauma.Submarine
---@field private castShadows System.Boolean
---@field private prevCalculatedRange System.Single
---@field private prevCalculatedPosition Microsoft.Xna.Framework.Vector2
---@field HullsUpToDate System.Collections.Generic.HashSet<Barotrauma.Submarine>
---@field private needsRecalculation System.Boolean
---@field private needsRecalculationWhenUpToDate System.Boolean
---@field private state Barotrauma.Lights.LightSource.LightVertexState
---@field private calculatedDrawPos Microsoft.Xna.Framework.Vector2
---@field private diffToSub System.Collections.Generic.Dictionary<Barotrauma.Submarine, Microsoft.Xna.Framework.Vector2>
---@field private lightVolumeBuffer Microsoft.Xna.Framework.Graphics.DynamicVertexBuffer
---@field private lightVolumeIndexBuffer Microsoft.Xna.Framework.Graphics.DynamicIndexBuffer
---@field private vertexCount System.Int32
---@field private indexCount System.Int32
---@field private translateVertices Microsoft.Xna.Framework.Vector2
---@field private lightSourceParams Barotrauma.Lights.LightSourceParams
---@field private position Microsoft.Xna.Framework.Vector2
---@field private prevCalculatedRotation System.Single
---@field private rotation System.Single
---@field private dir Microsoft.Xna.Framework.Vector2
---@field private _spriteScale Microsoft.Xna.Framework.Vector2
---@field Priority System.Single
---@field PriorityMultiplier System.Single
---@field private lightTextureTargetSize Microsoft.Xna.Framework.Vector2
---@field OffsetFromBody Microsoft.Xna.Framework.Vector2
---@field Enabled System.Boolean
---@field private conditionalTarget Barotrauma.ISerializableEntity
---@field private logicalOperator Barotrauma.PropertyConditional.LogicalOperatorType
---@field private conditionals System.Collections.Generic.List<Barotrauma.PropertyConditional>
---@field private visibleSegments System.Collections.Generic.List<Barotrauma.Lights.Segment>
---@field private points System.Collections.Generic.List<Barotrauma.Lights.SegmentPoint>
---@field private verts System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2>
---@field private boundaryCorners Barotrauma.Lights.SegmentPoint[]
---@field private MovementRecalculationThreshold System.Single
---@field private RotationRecalculationThreshold System.Single
---@field private lightTexture Microsoft.Xna.Framework.Graphics.Texture2D
---@field private mutex System.Object
---@field private MinPointDistance System.Single
---@overload fun(lightSourceParams: Barotrauma.Lights.LightSourceParams): Barotrauma.Lights.LightSource
---@overload fun(element: Barotrauma.ContentXElement, conditionalTarget?: Barotrauma.ISerializableEntity): Barotrauma.Lights.LightSource
---@overload fun(position: Microsoft.Xna.Framework.Vector2, range: System.Single, color: Microsoft.Xna.Framework.Color, submarine: Barotrauma.Submarine, addLight?: System.Boolean): Barotrauma.Lights.LightSource
CS.Barotrauma.Lights.LightSource = {}

---@private
function CS.Barotrauma.Lights.LightSource.RefreshDirection() end

---@param time System.Single
function CS.Barotrauma.Lights.LightSource.Update(time) end

---@private
---@param chList Barotrauma.Lights.ConvexHullList
---@param lightPos Microsoft.Xna.Framework.Vector2
---@param sub Barotrauma.Submarine
function CS.Barotrauma.Lights.LightSource.RefreshConvexHullList(chList, lightPos, sub) end

---@private
function CS.Barotrauma.Lights.LightSource.CheckConvexHullsInRange() end

---@private
---@param sub Barotrauma.Submarine
function CS.Barotrauma.Lights.LightSource.CheckHullsInRange(sub) end

---@private
function CS.Barotrauma.Lights.LightSource.FindRaycastHits() end

---@param drawPos Microsoft.Xna.Framework.Vector2
---@param rotation System.Single
function CS.Barotrauma.Lights.LightSource.RayCastTask(drawPos, rotation) end

---@private
---@nodiscard
---@param rayStart Microsoft.Xna.Framework.Vector2
---@param rayEnd Microsoft.Xna.Framework.Vector2
---@param segments System.Collections.Generic.List<Barotrauma.Lights.Segment>
---@return System.ValueTuple<System.Int32, Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.Lights.LightSource.RayCast(rayStart, rayEnd, segments) end

---@private
---@param rayCastHits System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.Lights.LightSource.CalculateLightVertices(rayCastHits) end

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam Barotrauma.Camera
function CS.Barotrauma.Lights.LightSource.DrawSprite(spriteBatch, cam) end

function CS.Barotrauma.Lights.LightSource.CheckConditionals() end

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Lights.LightSource.DebugDrawVertices(spriteBatch) end

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param lightEffect Microsoft.Xna.Framework.Graphics.BasicEffect
---@param transform Microsoft.Xna.Framework.Matrix
---@param allowRecalculation System.Boolean
---@param recalculationCount System.Int32
---@return nil
---@return System.Int32 # recalculationCount
function CS.Barotrauma.Lights.LightSource.DrawLightVolume(spriteBatch, lightEffect, transform, allowRecalculation, recalculationCount) end

function CS.Barotrauma.Lights.LightSource.Reset() end

function CS.Barotrauma.Lights.LightSource.Remove() end

---@overload fun(element: Barotrauma.ContentXElement, conditionalTarget?: Barotrauma.ISerializableEntity): Barotrauma.Lights.LightSource
---@overload fun(position: Microsoft.Xna.Framework.Vector2, range: System.Single, color: Microsoft.Xna.Framework.Color, submarine: Barotrauma.Submarine, addLight?: System.Boolean): Barotrauma.Lights.LightSource
---@param lightSourceParams Barotrauma.Lights.LightSourceParams
---@return Barotrauma.Lights.LightSource
function CS.Barotrauma.Lights.LightSource.__new(lightSourceParams) end

---@class Barotrauma.Lights.LightManager.RayCastTask: System.Object
---@field LightSource Barotrauma.Lights.LightSource
---@field DrawPos Microsoft.Xna.Framework.Vector2
---@field Rotation System.Single
---@overload fun(lightSource: Barotrauma.Lights.LightSource, drawPos: Microsoft.Xna.Framework.Vector2, rotation: System.Single): Barotrauma.Lights.LightManager.RayCastTask
CS.Barotrauma.Lights.LightManager.RayCastTask = {}

function CS.Barotrauma.Lights.LightManager.RayCastTask.Calculate() end

---@param lightSource Barotrauma.Lights.LightSource
---@param drawPos Microsoft.Xna.Framework.Vector2
---@param rotation System.Single
---@return Barotrauma.Lights.LightManager.RayCastTask
function CS.Barotrauma.Lights.LightManager.RayCastTask.__new(lightSource, drawPos, rotation) end

---@enum Barotrauma.Lights.LightSource.LightVertexState
CS.Barotrauma.Lights.LightSource.LightVertexState = {
    UpToDate = 0,
    PendingRayCasts = 1,
    PendingVertexRecalculation = 2,
}
