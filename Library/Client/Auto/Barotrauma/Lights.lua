---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Lights

---@class CS.Barotrauma.Lights.ConvexHull
---@field BoundingBox CS.Microsoft.Xna.Framework.Rectangle
---@field Enabled boolean
---@field IsInvalid boolean
--- The elapsed gametime when the vertices of this hull last changed
---@field LastVertexChangeTime number
---@field ParentEntity CS.Barotrauma.MapEntity
---@field PenumbraVertexCount integer
---@field PenumbraVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionTexture[]
---@field ShadowVertexCount integer
---@field ShadowVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColor[]
--- Overrides the maximum distance a LOS vertex can be moved to make it align with a nearby LOS segment
---@field MaxMergeLosVerticesDist number | nil
---@field private enabled boolean
---@field private isHorizontal boolean
---@field private losOffsets CS.Microsoft.Xna.Framework.Vector2[]
---@field private losVertices CS.Barotrauma.Lights.SegmentPoint[]
---@field private overlappingHulls fun(): CS.Barotrauma.Lights.ConvexHull
---@field private segments CS.Barotrauma.Lights.Segment[]
---@field private thickness integer
---@field private vertices CS.Barotrauma.Lights.SegmentPoint[]
---@field HullLists CS.Barotrauma.Lights.ConvexHullList[]
---@field penumbraEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@field shadowEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@overload fun(rect: CS.Microsoft.Xna.Framework.Rectangle, isHorizontal: boolean, parent: CS.Barotrauma.MapEntity): CS.Barotrauma.Lights.ConvexHull
CS.Barotrauma.Lights.ConvexHull = {}

---@private
function CS.Barotrauma.Lights.ConvexHull.CalculateDimensions() end

---@private
---@param lightSourcePos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.ConvexHull.CalculateLosPenumbraVertices(lightSourcePos) end

---@param lightSourcePos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.ConvexHull.CalculateLosVertices(lightSourcePos) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Lights.ConvexHull.DebugDraw(spriteBatch) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param range number
---@param ParentSub CS.Barotrauma.Submarine
---@return CS.Barotrauma.Lights.ConvexHull[]
function CS.Barotrauma.Lights.ConvexHull.GetHullsInRange(position, range, ParentSub) end

---@param viewPosition CS.Microsoft.Xna.Framework.Vector2
---@param visibleSegments CS.Barotrauma.Lights.Segment[]
function CS.Barotrauma.Lights.ConvexHull.GetVisibleSegments(viewPosition, visibleSegments) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.Lights.ConvexHull.Intersects(rect) end

---@private
---@param segmentPos1 CS.Microsoft.Xna.Framework.Vector2
---@param segmentPos2 CS.Microsoft.Xna.Framework.Vector2
---@param viewPosition CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Lights.ConvexHull.IsSegmentFacing(segmentPos1, segmentPos2, viewPosition) end

---@param pos1 CS.Microsoft.Xna.Framework.Vector2
---@param pos2 CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Lights.ConvexHull.LosIntersects(pos1, pos2) end

---@private
---@param ch CS.Barotrauma.Lights.ConvexHull
---@param refreshOtherOverlappingHulls? boolean
function CS.Barotrauma.Lights.ConvexHull.MergeLosVertices(ch, refreshOtherOverlappingHulls) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.ConvexHull.Move(amount) end

---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.Lights.ConvexHull.RecalculateAll(sub) end

function CS.Barotrauma.Lights.ConvexHull.RefreshWorldPositions() end

function CS.Barotrauma.Lights.ConvexHull.Remove() end

---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param amount number
function CS.Barotrauma.Lights.ConvexHull.Rotate(origin, amount) end

---@param points CS.Microsoft.Xna.Framework.Vector2[]
---@param losPoints CS.Microsoft.Xna.Framework.Vector2[]
---@param mergeOverlappingSegments? boolean
---@param rotationMatrix CS.Microsoft.Xna.Framework.Matrix | nil
function CS.Barotrauma.Lights.ConvexHull.SetVertices(points, losPoints, mergeOverlappingSegments, rotationMatrix) end

---@class CS.Barotrauma.Lights.ConvexHullList
---@field HasBeenVisible fun(): CS.Barotrauma.Lights.ConvexHull
---@field IsHidden fun(): CS.Barotrauma.Lights.ConvexHull
---@field List CS.Barotrauma.Lights.ConvexHull[]
---@field Submarine CS.Barotrauma.Submarine
---@overload fun(submarine: CS.Barotrauma.Submarine): CS.Barotrauma.Lights.ConvexHullList
CS.Barotrauma.Lights.ConvexHullList = {}

---@class CS.Barotrauma.Lights.LightManager
---@field ActiveLightCount integer
---@field HighlightMap CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field LightMap CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field Lights fun(): CS.Barotrauma.Lights.LightSource
---@field LimbLightMap CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field LosEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field LosTexture CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@field SolidColorEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field ViewTarget CS.Barotrauma.Entity
---@field AmbientLight CS.Microsoft.Xna.Framework.Color
---@field DebugLos boolean
---@field LightingEnabled boolean
---@field LosAlpha number
---@field LosEnabled boolean
---@field LosMode CS.Barotrauma.LosMode
---@field ObstructVisionAmount number
---@field private activeLights CS.Barotrauma.Lights.LightSource[]
---@field private activeShadowCastingLights CS.Barotrauma.Lights.LightSource[]
---@field private currLightMapScale number
---@field private gapGlowTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private highlightRaster CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private highlightedEntities CS.Barotrauma.Entity[]
---@field private lightEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@field private lights CS.Barotrauma.Lights.LightSource[]
---@field private losOffset CS.Microsoft.Xna.Framework.Vector2
---@field private pendingRayCasts fun(): CS.Barotrauma.Lights.LightManager.RayCastTask
---@field private rayCastThread CS.System.Threading.Thread
---@field private recalculationCount integer
---@field private time number
---@field private visibleHulls table<CS.Barotrauma.Hull, CS.Microsoft.Xna.Framework.Rectangle>
---@field private visionCircle CS.Microsoft.Xna.Framework.Graphics.Texture2D
--- How many light sources are allowed to recalculate their light volumes per frame. Pending calculations will be done on subsequent frames, starting from the light sources that have been waiting for a recalculation the longest.
---@field private MaxLightVolumeRecalculationsPerFrame integer
--- If zoomed further out than this, characters no longer obstruct lights behind them. Improves performance, and isn't very noticeable if we do it after zoomed far out enough.
---@field private ObstructLightsBehindCharactersZoomThreshold number
---@field private PenumbraVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionTexture[]
---@field private ShadowVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColor[]
---@field private mutex any
---@overload fun(graphics: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice): CS.Barotrauma.Lights.LightManager
CS.Barotrauma.Lights.LightManager = {}

---@param light CS.Barotrauma.Lights.LightSource
function CS.Barotrauma.Lights.LightManager.AddLight(light) end

---@param lightSource CS.Barotrauma.Lights.LightSource
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
function CS.Barotrauma.Lights.LightManager.AddRayCastTask(lightSource, drawPos, rotation) end

function CS.Barotrauma.Lights.LightManager.CleanUpReferences() end

function CS.Barotrauma.Lights.LightManager.ClearLights() end

---@private
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
function CS.Barotrauma.Lights.LightManager.CreateRenderTargets(graphics) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Lights.LightManager.DebugDrawLos(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Lights.LightManager.DebugDrawVertices(spriteBatch) end

---@private
---@param cam CS.Barotrauma.Camera
---@return table<CS.Barotrauma.Hull, CS.Microsoft.Xna.Framework.Rectangle>
function CS.Barotrauma.Lights.LightManager.GetVisibleHulls(cam) end

function CS.Barotrauma.Lights.LightManager.OnMapLoaded() end

---@param light CS.Barotrauma.Lights.LightSource
function CS.Barotrauma.Lights.LightManager.RemoveLight(light) end

---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param backgroundObstructor CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
function CS.Barotrauma.Lights.LightManager.RenderLightMap(graphics, spriteBatch, cam, backgroundObstructor) end

--- Sets the blur distance of the highlight blur pass for the given sprite. The blur distance is relative to the whole texture, so on a small sprite in a large atlas it can exceed the size of the sprite, making the blur fill the whole sprite rectangle (e.g. rotating squares on the gears of a running deconstructor). Limits the distance to 10% of the sprite's smaller side.
---@param sprite CS.Barotrauma.Sprite
---@param maxBlurDistance number
function CS.Barotrauma.Lights.LightManager.SetHighlightBlurDistance(sprite, maxBlurDistance) end

---@param deltaTime number
function CS.Barotrauma.Lights.LightManager.Update(deltaTime) end

---@private
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param spriteBatchTransform CS.Microsoft.Xna.Framework.Matrix
---@param cam CS.Barotrauma.Camera
---@return boolean
function CS.Barotrauma.Lights.LightManager.UpdateHighlights(graphics, spriteBatch, spriteBatchTransform, cam) end

---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param lookAtPosition CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.LightManager.UpdateObstructVision(graphics, spriteBatch, cam, lookAtPosition) end

---@private
function CS.Barotrauma.Lights.LightManager.UpdateRayCasts() end

---@class CS.Barotrauma.Lights.LightManager.RayCastTask
---@field DrawPos CS.Microsoft.Xna.Framework.Vector2
---@field LightSource CS.Barotrauma.Lights.LightSource
---@field Rotation number
---@overload fun(lightSource: CS.Barotrauma.Lights.LightSource, drawPos: CS.Microsoft.Xna.Framework.Vector2, rotation: number): CS.Barotrauma.Lights.LightManager.RayCastTask
CS.Barotrauma.Lights.LightManager.RayCastTask = {}

function CS.Barotrauma.Lights.LightManager.RayCastTask.Calculate() end

---@class CS.Barotrauma.Lights.LightSource
---@field CastShadows boolean
---@field Color CS.Microsoft.Xna.Framework.Color
---@field CurrentBrightness number
---@field DeformableLightSprite CS.Barotrauma.DeformableSprite
--- Background lights are drawn behind submarines and they don't cast shadows.
---@field IsBackground boolean
---@field LastRecalculationTime number
---@field LightSourceParams CS.Barotrauma.Lights.LightSourceParams
---@field LightSprite CS.Barotrauma.Sprite
---@field LightTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field LightTextureOffset CS.Microsoft.Xna.Framework.Vector2
---@field LightTextureScale CS.Microsoft.Xna.Framework.Vector2
---@field LightTextureTargetSize CS.Microsoft.Xna.Framework.Vector2
---@field NeedsRecalculation boolean
---@field OverrideLightSpriteAlpha number | nil
---@field OverrideLightTexture CS.Barotrauma.Sprite
---@field private OverrideLightTextureOrigin CS.Microsoft.Xna.Framework.Vector2
---@field ParentBody CS.Barotrauma.PhysicsBody
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Range number
--- Current rotation in radians. Note that LightSourceParams.RotationRad also affects the final rotation of the light.
---@field Rotation number
---@field SpriteScale CS.Microsoft.Xna.Framework.Vector2
---@field TextureRange number
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field Enabled boolean
---@field HullsUpToDate fun(): CS.Barotrauma.Submarine
---@field LightSpriteEffect CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@field OffsetFromBody CS.Microsoft.Xna.Framework.Vector2
---@field ParentSub CS.Barotrauma.Submarine
---@field Priority number
---@field PriorityMultiplier number
---@field private _spriteScale CS.Microsoft.Xna.Framework.Vector2
---@field private boundaryCorners CS.Barotrauma.Lights.SegmentPoint[]
---@field private calculatedDrawPos CS.Microsoft.Xna.Framework.Vector2
---@field private castShadows boolean
---@field private conditionalTarget CS.Barotrauma.ISerializableEntity
---@field private conditionals CS.Barotrauma.PropertyConditional[]
---@field private convexHullsInRange CS.Barotrauma.Lights.ConvexHullList[]
---@field private diffToSub table<CS.Barotrauma.Submarine, CS.Microsoft.Xna.Framework.Vector2>
---@field private dir CS.Microsoft.Xna.Framework.Vector2
---@field private indexCount integer
---@field private indices integer[]
---@field private lightSourceParams CS.Barotrauma.Lights.LightSourceParams
---@field private lightTextureTargetSize CS.Microsoft.Xna.Framework.Vector2
---@field private lightVolumeBuffer CS.Microsoft.Xna.Framework.Graphics.DynamicVertexBuffer
---@field private lightVolumeIndexBuffer CS.Microsoft.Xna.Framework.Graphics.DynamicIndexBuffer
---@field private logicalOperator CS.Barotrauma.PropertyConditional.LogicalOperatorType
---@field private needsRecalculation boolean
---@field private needsRecalculationWhenUpToDate boolean
---@field private points CS.Barotrauma.Lights.SegmentPoint[]
---@field private position CS.Microsoft.Xna.Framework.Vector2
---@field private prevCalculatedPosition CS.Microsoft.Xna.Framework.Vector2
---@field private prevCalculatedRange number
---@field private prevCalculatedRotation number
---@field private rotation number
---@field private state CS.Barotrauma.Lights.LightSource.LightVertexState
---@field texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private translateVertices CS.Microsoft.Xna.Framework.Vector2
---@field private vertexCount integer
---@field private vertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@field private verts CS.Microsoft.Xna.Framework.Vector2[]
---@field private visibleConvexHulls fun(): CS.Barotrauma.Lights.ConvexHull
---@field private visibleSegments CS.Barotrauma.Lights.Segment[]
---@field private MinPointDistance number
---@field private MovementRecalculationThreshold number
---@field private RotationRecalculationThreshold number
---@field private lightTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private mutex any
---@overload fun(lightSourceParams: CS.Barotrauma.Lights.LightSourceParams): CS.Barotrauma.Lights.LightSource
---@overload fun(element: CS.Barotrauma.ContentXElement, conditionalTarget: CS.Barotrauma.ISerializableEntity): CS.Barotrauma.Lights.LightSource
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, range: number, color: CS.Microsoft.Xna.Framework.Color, submarine: CS.Barotrauma.Submarine, addLight?: boolean): CS.Barotrauma.Lights.LightSource
CS.Barotrauma.Lights.LightSource = {}

---@private
---@param rayCastHits CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.Lights.LightSource.CalculateLightVertices(rayCastHits) end

function CS.Barotrauma.Lights.LightSource.CheckConditionals() end

--- Recheck which convex hulls are in range (if needed), and check if we need to recalculate vertices due to changes in the convex hulls
---@private
function CS.Barotrauma.Lights.LightSource.CheckConvexHullsInRange() end

---@private
---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.Lights.LightSource.CheckHullsInRange(sub) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Lights.LightSource.DebugDrawVertices(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param lightEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@param transform CS.Microsoft.Xna.Framework.Matrix
---@param allowRecalculation boolean
---@param recalculationCount integer
---@return nil
---@return integer
function CS.Barotrauma.Lights.LightSource.DrawLightVolume(spriteBatch, lightEffect, transform, allowRecalculation, recalculationCount) end

--- Draws the optional "light sprite", just a simple sprite with no shadows
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Lights.LightSource.DrawSprite(spriteBatch, cam) end

---@private
function CS.Barotrauma.Lights.LightSource.FindRaycastHits() end

---@private
---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param segments CS.Barotrauma.Lights.Segment[]
---@return CS.System.ValueTuple<integer, CS.Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.Lights.LightSource.RayCast(rayStart, rayEnd, segments) end

---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
function CS.Barotrauma.Lights.LightSource.RayCastTask(drawPos, rotation) end

--- Update the contents of ConvexHullList and check if we need to recalculate vertices
---@private
---@param chList CS.Barotrauma.Lights.ConvexHullList
---@param lightPos CS.Microsoft.Xna.Framework.Vector2
---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.Lights.LightSource.RefreshConvexHullList(chList, lightPos, sub) end

--- Refresh the direction vector of the light (which is used for calculating shadows) based on the rotation and RotationRad
---@private
function CS.Barotrauma.Lights.LightSource.RefreshDirection() end

function CS.Barotrauma.Lights.LightSource.Remove() end

function CS.Barotrauma.Lights.LightSource.Reset() end

---@param time number
function CS.Barotrauma.Lights.LightSource.Update(time) end

---@enum CS.Barotrauma.Lights.LightSource.LightVertexState
CS.Barotrauma.Lights.LightSource.LightVertexState = {
    UpToDate = 0,
    PendingRayCasts = 1,
    PendingVertexRecalculation = 2,
}

---@class CS.Barotrauma.Lights.LightSourceParams
---@field BlinkFrequency number
---@field Color CS.Microsoft.Xna.Framework.Color
---@field DeformableLightSpriteElement CS.Barotrauma.ContentXElement
---@field Directional boolean
---@field Flicker number
---@field FlickerSpeed number
---@field LightSprite CS.Barotrauma.Sprite
---@field Name string
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field OverrideLightTexture CS.Barotrauma.Sprite
---@field PulseAmount number
---@field PulseFrequency number
---@field Range number
---@field Rotation number
---@field RotationRad number
---@field Scale number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field TextureRange number
---@field OverrideLightSpriteAlpha number | nil
---@field Persistent boolean
---@field private blinkFrequency number
---@field private flicker number
---@field private pulseAmount number
---@field private pulseFrequency number
---@field private range number
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Lights.LightSourceParams
---@overload fun(range: number, color: CS.Microsoft.Xna.Framework.Color): CS.Barotrauma.Lights.LightSourceParams
CS.Barotrauma.Lights.LightSourceParams = {}

---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.Lights.LightSourceParams.Deserialize(element) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Lights.LightSourceParams.GetOffset() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Lights.LightSourceParams.Serialize(element) end

---@class CS.Barotrauma.Lights.Segment
---@field ConvexHull CS.Barotrauma.Lights.ConvexHull
---@field End CS.Barotrauma.Lights.SegmentPoint
---@field IsAxisAligned boolean
---@field IsHorizontal boolean
---@field Start CS.Barotrauma.Lights.SegmentPoint
---@field SubmarineDrawPos CS.Microsoft.Xna.Framework.Vector2
---@overload fun(start: CS.Barotrauma.Lights.SegmentPoint, end: CS.Barotrauma.Lights.SegmentPoint, convexHull: CS.Barotrauma.Lights.ConvexHull): CS.Barotrauma.Lights.Segment
CS.Barotrauma.Lights.Segment = {}

---@class CS.Barotrauma.Lights.SegmentPoint
---@field ConvexHull CS.Barotrauma.Lights.ConvexHull
---@field Pos CS.Microsoft.Xna.Framework.Vector2
---@field WorldPos CS.Microsoft.Xna.Framework.Vector2
---@overload fun(pos: CS.Microsoft.Xna.Framework.Vector2, convexHull: CS.Barotrauma.Lights.ConvexHull): CS.Barotrauma.Lights.SegmentPoint
CS.Barotrauma.Lights.SegmentPoint = {}

---@return string
function CS.Barotrauma.Lights.SegmentPoint.ToString() end
