---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Particles

---@class CS.Barotrauma.Particles.Particle
---@field BlendState CS.Barotrauma.Particles.ParticleBlendState
---@field CurrentHull CS.Barotrauma.Hull
---@field DrawOrder CS.Barotrauma.Particles.ParticleDrawOrder
---@field DrawTarget CS.Barotrauma.Particles.ParticlePrefab.DrawTargetType
---@field Prefab CS.Barotrauma.Particles.ParticlePrefab
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field StartDelay number
---@field ColorMultiplier CS.Microsoft.Xna.Framework.Vector4
---@field HighQualityCollisionDetection boolean
---@field OnChangeHull fun(position: CS.Microsoft.Xna.Framework.Vector2, currentHull: CS.Barotrauma.Hull)
---@field OnCollision fun(position: CS.Microsoft.Xna.Framework.Vector2, currentHull: CS.Barotrauma.Hull)
--- If set, the particle follows this entity.
---@field ParentEntity CS.Barotrauma.Entity
---@field private UseMiddleColor boolean
---@field VelocityChangeMultiplier number
---@field private angularVelocity number
---@field private animFrame integer
---@field private animState number
---@field private changeColor boolean
---@field private changesSize boolean
---@field private colliderRadius CS.Microsoft.Xna.Framework.Vector2
---@field private collisionIgnoreTimer number
---@field private collisionUpdateTimer number
---@field private color CS.Microsoft.Xna.Framework.Color
---@field private currentHull CS.Barotrauma.Hull
---@field private debugName string
---@field private drawPosition CS.Microsoft.Xna.Framework.Vector2
---@field private drawRotation number
---@field private hasSubEmitters boolean
---@field private hullGaps CS.Barotrauma.Gap[]
---@field private lifeTime number
---@field private position CS.Microsoft.Xna.Framework.Vector2
---@field private prefab CS.Barotrauma.Particles.ParticlePrefab
---@field private prevPosition CS.Microsoft.Xna.Framework.Vector2
---@field private prevRotation number
---@field private rotation number
---@field private size CS.Microsoft.Xna.Framework.Vector2
---@field private sizeChange CS.Microsoft.Xna.Framework.Vector2
---@field private spriteIndex integer
---@field private startDelay number
---@field private subEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private totalLifeTime number
---@field private velocity CS.Microsoft.Xna.Framework.Vector2
---@field private velocityChange CS.Microsoft.Xna.Framework.Vector2
---@field private velocityChangeWater CS.Microsoft.Xna.Framework.Vector2
---@overload fun(): CS.Barotrauma.Particles.Particle
CS.Barotrauma.Particles.Particle = {}

---@private
---@param dragCoefficient number
---@param deltaTime number
function CS.Barotrauma.Particles.Particle.ApplyDrag(dragCoefficient, deltaTime) end

---@private
---@return CS.Barotrauma.Particles.Particle.UpdateResult
function CS.Barotrauma.Particles.Particle.CollisionUpdate() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Particles.Particle.Draw(spriteBatch) end

---@param prefab CS.Barotrauma.Particles.ParticlePrefab
---@param spawnPosition CS.Microsoft.Xna.Framework.Vector2
---@param speed CS.Microsoft.Xna.Framework.Vector2
---@param spawnRotation number
---@param hullGuess CS.Barotrauma.Hull
---@param drawOrder? CS.Barotrauma.Particles.ParticleDrawOrder
---@param collisionIgnoreTimer? number
---@param lifeTimeMultiplier? number
---@param tracerPoints CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.Particles.Particle.Init(prefab, spawnPosition, speed, spawnRotation, hullGuess, drawOrder, collisionIgnoreTimer, lifeTimeMultiplier, tracerPoints) end

---@private
---@param prevHull CS.Barotrauma.Hull
---@param collisionNormal CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Particles.Particle.OnWallCollisionInside(prevHull, collisionNormal) end

---@private
---@param collisionHull CS.Barotrauma.Hull
function CS.Barotrauma.Particles.Particle.OnWallCollisionOutside(collisionHull) end

---@private
function CS.Barotrauma.Particles.Particle.RefreshColliderSize() end

--- Can be used to clear references to other objects when the particle is no longer needed (but still exists in the pool).
function CS.Barotrauma.Particles.Particle.Reset() end

--- Sets both lifeTime and totalLifeTime to the same value.
---@param newLifeTime number
function CS.Barotrauma.Particles.Particle.SetLifeTime(newLifeTime) end

---@return string
function CS.Barotrauma.Particles.Particle.ToString() end

---@param deltaTime number
---@return CS.Barotrauma.Particles.Particle.UpdateResult
function CS.Barotrauma.Particles.Particle.Update(deltaTime) end

function CS.Barotrauma.Particles.Particle.UpdateDrawPos() end

---@alias CS.Barotrauma.Particles.Particle.OnChangeHullHandler fun(position: CS.Microsoft.Xna.Framework.Vector2, currentHull: CS.Barotrauma.Hull)

---@enum CS.Barotrauma.Particles.Particle.UpdateResult
CS.Barotrauma.Particles.Particle.UpdateResult = {
    Normal = 0,
    Delete = 1,
}

---@enum CS.Barotrauma.Particles.ParticleBlendState
CS.Barotrauma.Particles.ParticleBlendState = {
    AlphaBlend = 0,
    Additive = 1,
}

---@enum CS.Barotrauma.Particles.ParticleDrawOrder
CS.Barotrauma.Particles.ParticleDrawOrder = {
    Default = 0,
    Foreground = 1,
    Background = 2,
}

---@class CS.Barotrauma.Particles.ParticleEmitter
---@field Prefab CS.Barotrauma.Particles.ParticleEmitterPrefab
---@field private burstEmitTimer number
---@field private emitTimer number
---@field private initialDelay number
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Particles.ParticleEmitter
---@overload fun(prefab: CS.Barotrauma.Particles.ParticleEmitterPrefab): CS.Barotrauma.Particles.ParticleEmitter
CS.Barotrauma.Particles.ParticleEmitter = {}

---@param startPosition CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Particles.ParticleEmitter.CalculateParticleBounds(startPosition) end

---@private
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param hullGuess CS.Barotrauma.Hull
---@param angle number
---@param particleRotation number
---@param velocityMultiplier number
---@param sizeMultiplier number
---@param colorMultiplier CS.Microsoft.Xna.Framework.Color | nil
---@param overrideParticle CS.Barotrauma.Particles.ParticlePrefab
---@param mirrorAngle? boolean
---@param tracerPoints CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>
---@param baseVelocity CS.Microsoft.Xna.Framework.Vector2
---@overload fun(deltaTime: number, position: CS.Microsoft.Xna.Framework.Vector2, hullGuess: CS.Barotrauma.Hull, angle?: number, particleRotation?: number, velocityMultiplier?: number, sizeMultiplier?: number, amountMultiplier?: number, colorMultiplier: (CS.Microsoft.Xna.Framework.Color | nil), overrideParticle: CS.Barotrauma.Particles.ParticlePrefab, mirrorAngle?: boolean, tracerPoints: CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>, baseVelocity: CS.Microsoft.Xna.Framework.Vector2)
function CS.Barotrauma.Particles.ParticleEmitter.Emit(position, hullGuess, angle, particleRotation, velocityMultiplier, sizeMultiplier, colorMultiplier, overrideParticle, mirrorAngle, tracerPoints, baseVelocity) end

---@class CS.Barotrauma.Particles.ParticleEmitterPrefab
---@field DrawOrder CS.Barotrauma.Particles.ParticleDrawOrder
---@field ParticlePrefab CS.Barotrauma.Particles.ParticlePrefab
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field ParticlePrefabName CS.Barotrauma.Identifier
---@field Properties CS.Barotrauma.Particles.ParticleEmitterProperties
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Particles.ParticleEmitterPrefab
---@overload fun(prefab: CS.Barotrauma.Particles.ParticlePrefab, properties: CS.Barotrauma.Particles.ParticleEmitterProperties): CS.Barotrauma.Particles.ParticleEmitterPrefab
CS.Barotrauma.Particles.ParticleEmitterPrefab = {}

---@class CS.Barotrauma.Particles.ParticleEmitterProperties
---@field Angle number
---@field AngleMax number
---@field AngleMaxRad number
---@field AngleMin number
---@field AngleMinRad number
---@field ColorMultiplier CS.Microsoft.Xna.Framework.Color
---@field CopyEntityAngle boolean
---@field CopyEntityDir boolean
---@field CopyParentParticleScale boolean
---@field CopyTargetAngle boolean
---@field Distance number
---@field DistanceMax number
---@field DistanceMin number
---@field DrawOrder CS.Barotrauma.Particles.ParticleDrawOrder
---@field EmitAcrossRayInterval number
---@field EmitInterval number
---@field HighQualityCollisionDetection boolean
---@field ID CS.Barotrauma.Identifier
---@field InitialDelay number
---@field LifeTimeMultiplier number
---@field Name string
---@field ParticleAmount integer
---@field ParticlesPerSecond number
---@field ScaleMax number
---@field ScaleMin number
---@field ScaleMultiplier CS.Microsoft.Xna.Framework.Vector2
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field UseTracerPoints boolean
---@field Velocity number
---@field VelocityMax number
---@field VelocityMin number
---@field private angleMax number
---@field private angleMin number
---@field private MaxValue number
---@field private MinValue number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Particles.ParticleEmitterProperties
CS.Barotrauma.Particles.ParticleEmitterProperties = {}

---@class CS.Barotrauma.Particles.ParticleManager
---@field Camera CS.Barotrauma.Camera
---@field MaxParticles integer
---@field ParticleCount integer
---@field private cam CS.Barotrauma.Camera
---@field private maxParticles integer
---@field private particleCount integer
---@field private particles CS.Barotrauma.Particles.Particle[]
--- Used for rendering the particles in the order in which they were created (starting from the most recent one) to avoid the order of the particles shuffling around when particles are removed from the pool. Linked list for fast additions and removals at the middle of the list.
---@field private particlesInCreationOrder fun(): CS.Barotrauma.Particles.Particle
---@field private MaxOutOfViewDist integer
---@overload fun(cam: CS.Barotrauma.Camera): CS.Barotrauma.Particles.ParticleManager
CS.Barotrauma.Particles.ParticleManager = {}

---@private
function CS.Barotrauma.Particles.ParticleManager.CleanUpReferences() end

--- Removes all particles and clears the references held by them.
function CS.Barotrauma.Particles.ParticleManager.ClearParticles() end

---@return table<CS.Barotrauma.Particles.ParticlePrefab, integer>
function CS.Barotrauma.Particles.ParticleManager.CountActiveParticles() end

---@param prefabName string
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param angle number
---@param speed number
---@param hullGuess CS.Barotrauma.Hull
---@param collisionIgnoreTimer? number
---@param tracerPoints CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>
---@return CS.Barotrauma.Particles.Particle
---@overload fun(prefabName: string, position: CS.Microsoft.Xna.Framework.Vector2, velocity: CS.Microsoft.Xna.Framework.Vector2, rotation?: number, hullGuess: CS.Barotrauma.Hull, collisionIgnoreTimer?: number, tracerPoints: CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>): CS.Barotrauma.Particles.Particle
---@overload fun(prefab: CS.Barotrauma.Particles.ParticlePrefab, position: CS.Microsoft.Xna.Framework.Vector2, velocity: CS.Microsoft.Xna.Framework.Vector2, rotation?: number, hullGuess: CS.Barotrauma.Hull, drawOrder?: CS.Barotrauma.Particles.ParticleDrawOrder, collisionIgnoreTimer?: number, lifeTimeMultiplier?: number, tracerPoints: CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>): CS.Barotrauma.Particles.Particle
function CS.Barotrauma.Particles.ParticleManager.CreateParticle(prefabName, position, angle, speed, hullGuess, collisionIgnoreTimer, tracerPoints) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param inWater boolean
---@param inSub boolean | nil
---@param blendState CS.Barotrauma.Particles.ParticleBlendState
---@param background? boolean | nil
function CS.Barotrauma.Particles.ParticleManager.Draw(spriteBatch, inWater, inSub, blendState, background) end

---@param prefabName string
---@return CS.Barotrauma.Particles.ParticlePrefab
---@overload fun(prefabIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.Particles.ParticlePrefab
function CS.Barotrauma.Particles.ParticleManager.FindPrefab(prefabName) end

---@return CS.Barotrauma.Particles.ParticlePrefab[]
function CS.Barotrauma.Particles.ParticleManager.GetPrefabList() end

---@param prefab CS.Barotrauma.Particles.ParticlePrefab
function CS.Barotrauma.Particles.ParticleManager.RemoveByPrefab(prefab) end

---@private
---@param index integer
---@overload fun(particle: CS.Barotrauma.Particles.Particle)
function CS.Barotrauma.Particles.ParticleManager.RemoveParticle(index) end

---@param deltaTime number
function CS.Barotrauma.Particles.ParticleManager.Update(deltaTime) end

function CS.Barotrauma.Particles.ParticleManager.UpdateTransforms() end

---@class CS.Barotrauma.Particles.ParticlePrefab: CS.Barotrauma.Prefab
---@field AngularVelocityMax number
---@field AngularVelocityMaxRad number
---@field AngularVelocityMin number
---@field AngularVelocityMinRad number
---@field AnimDuration number
---@field BlendState CS.Barotrauma.Particles.ParticleBlendState
---@field CanEnterSubs boolean
---@field CollisionRadius number
---@field DeleteOnCollision boolean
---@field Drag number
---@field DrawAlways boolean
---@field DrawOrder CS.Barotrauma.Particles.ParticleDrawOrder
---@field DrawTarget CS.Barotrauma.Particles.ParticlePrefab.DrawTargetType
---@field EndColor CS.Microsoft.Xna.Framework.Color
---@field Friction number
---@field GrowTime number
---@field InvariantCollisionSize boolean
---@field LifeTime number
---@field LifeTimeMin number
---@field LoopAnim boolean
---@field MiddleColor CS.Microsoft.Xna.Framework.Color
---@field Name string
---@field Priority integer
---@field Restitution number
---@field RotateToDirection boolean
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SizeChangeMax CS.Microsoft.Xna.Framework.Vector2
---@field SizeChangeMin CS.Microsoft.Xna.Framework.Vector2
---@field StartColor CS.Microsoft.Xna.Framework.Color
---@field StartDelayMax number
---@field StartDelayMin number
---@field StartRotationMax number
---@field StartRotationMaxRad number
---@field StartRotationMin number
---@field StartRotationMinRad number
---@field StartSizeMax CS.Microsoft.Xna.Framework.Vector2
---@field StartSizeMin CS.Microsoft.Xna.Framework.Vector2
---@field UseCollision boolean
---@field UseMiddleColor boolean
---@field VelocityChange CS.Microsoft.Xna.Framework.Vector2
---@field VelocityChangeDisplay CS.Microsoft.Xna.Framework.Vector2
---@field VelocityChangeWater CS.Microsoft.Xna.Framework.Vector2
---@field VelocityChangeWaterDisplay CS.Microsoft.Xna.Framework.Vector2
---@field WaterDrag number
---@field Sprites CS.Barotrauma.Sprite[]
---@field SubEmitters CS.Barotrauma.Particles.ParticleEmitterPrefab[]
---@field private angularVelocityMax number
---@field private angularVelocityMin number
---@field private startRotationMax number
---@field private startRotationMin number
---@field private velocityChange CS.Microsoft.Xna.Framework.Vector2
---@field private velocityChangeWater CS.Microsoft.Xna.Framework.Vector2
---@field Prefabs fun(): CS.Barotrauma.Particles.ParticlePrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.ContentFile): CS.Barotrauma.Particles.ParticlePrefab
CS.Barotrauma.Particles.ParticlePrefab = {}

---@param startPosition CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Particles.ParticlePrefab.CalculateEndPosition(startPosition, velocity) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Particles.ParticlePrefab.CalculateEndSize() end

function CS.Barotrauma.Particles.ParticlePrefab.Dispose() end

---@enum CS.Barotrauma.Particles.ParticlePrefab.DrawTargetType
CS.Barotrauma.Particles.ParticlePrefab.DrawTargetType = {
    Air = 1,
    Water = 2,
    Both = 3,
}
