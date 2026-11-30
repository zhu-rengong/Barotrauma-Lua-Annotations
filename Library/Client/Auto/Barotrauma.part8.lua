---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.Ragdoll
--- Controls the sleeping state of this character
---@field BodyInRest boolean
---@field CanEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field Character CS.Barotrauma.Character
---@field Collider CS.Barotrauma.PhysicsBody
--- When the character is alive/conscious, the collider drives the character's movement and is used to sync the character's position in MP. When unconscious, the ragdoll controls the movement and the collider just sticks to the main limb.
---@field ColliderControlsMovement boolean
--- In sim units. Joint scale applied.
---@field ColliderHeightFromFloor number
---@field ColliderIndex integer
---@field CurrentHull CS.Barotrauma.Hull
---@field Dir number
---@field Direction CS.Barotrauma.Direction
---@field Draggable boolean
---@field FloorY number
---@field Frozen boolean
--- Number of functional hands the character has, natural or prosthetic, doesn't matter as long as it works as a hand.
---@field FunctionalHandCount integer
---@field HasMultipleLimbsOfSameType boolean
---@field HeadAngle number | nil
---@field HeadInWater boolean
---@field HeadPosition number | nil
---@field IgnorePlatforms boolean
---@field ImpactTolerance number
---@field InWater boolean
---@field Invalid boolean
--- Has someone attached to the character with a rope?
---@field IsDraggedWithRope boolean
---@field IsFlipped boolean
---@field IsFlyingWithItem boolean
--- Is hanging to something with a rope, so that can reel towards it. Currently only possible in water.
---@field IsHangingWithRope boolean
--- Is attached to something with a rope.
---@field IsHoldingToRope boolean
---@field IsStuck boolean
---@field LimbBodies fun(): CS.FarseerPhysics.Dynamics.Body
---@field Limbs CS.Barotrauma.Limb[]
---@field MainLimb CS.Barotrauma.Limb
---@field Mass number
---@field OnGround boolean
---@field RagdollParams CS.Barotrauma.RagdollParams
---@field SimplePhysicsEnabled boolean
---@field SpriteDeformations fun(): CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@field TargetMovement CS.Microsoft.Xna.Framework.Vector2
---@field TorsoAngle number | nil
---@field TorsoPosition number | nil
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field private BodyInRestDelay number
---@field LimbJoints CS.Barotrauma.LimbJoint[]
---@field Stairs CS.Barotrauma.Structure
---@field TargetDir CS.Barotrauma.Direction
---@field private accessRemovedCharacterErrorShown boolean
--- How long has the ragdoll stayed motionless
---@field private bodyInRestTimer number
---@field protected character CS.Barotrauma.Character
---@field private checkedJoints fun(): CS.Barotrauma.LimbJoint
---@field protected collider CS.Barotrauma.PhysicsBody[]
---@field protected colliderIndex integer
---@field private collisionsDisabled boolean
---@field private connectedLimbs fun(): CS.Barotrauma.Limb
---@field protected currentHull CS.Barotrauma.Hull
---@field protected dir CS.Barotrauma.Direction
---@field protected floorFixture CS.FarseerPhysics.Dynamics.Fixture
---@field protected floorNormal CS.Microsoft.Xna.Framework.Vector2
---@field protected floorY number
---@field private floorYCheckTimer number
---@field private flowForceTolerance number
---@field private flowStunTolerance number
---@field forceNotStanding boolean
---@field forceStanding boolean
---@field private frozen boolean
---@field protected headInWater boolean
---@field private impactQueue fun(): CS.Barotrauma.Ragdoll.Impact
---@field private impactTolerance number | nil
---@field protected inWater boolean
--- Inversed draw order, which is used for drawing the limbs in 3d (deformable sprites).
---@field protected inversedLimbDrawOrder CS.Barotrauma.Limb[]
---@field private lastFloorCheckIgnorePlatforms boolean
---@field private lastFloorCheckIgnoreStairs boolean
---@field private lastFloorCheckPos CS.Microsoft.Xna.Framework.Vector2
---@field private lastFlyingTime number
---@field private lastObstacleRayCastTime number
---@field protected levitatingCollider boolean
---@field private limbBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private limbDictionary table<CS.Barotrauma.LimbType, CS.Barotrauma.Limb>
---@field private limbs CS.Barotrauma.Limb[]
---@field movement CS.Microsoft.Xna.Framework.Vector2
---@field protected onGround boolean
---@field protected overrideTargetMovement CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private prevCollisionCategory CS.FarseerPhysics.Dynamics.Category
---@field protected shouldBeDraggedWithRope boolean
---@field protected shouldHangWithRope boolean
---@field protected shouldHoldToRope boolean
---@field private simplePhysicsEnabled boolean
---@field private splashSoundTimer number
---@field protected standOnFloorY number
---@field protected strongestImpact number
---@field protected surfaceY number
---@field protected targetMovement CS.Microsoft.Xna.Framework.Vector2
---@field private validityResets integer
---@field private FloorYStaleTime number
--- When enabled, all characters are forced to stay in the SimplePhysicsEnabled. Useful for debugging.
---@field ForceSimplePhysics boolean
---@field private ImpactDamageMultiplayer number
---@field MAX_SPEED number
--- Maximum damage per impact (0.1 = 10% of the character's maximum health)
---@field private MaxImpactDamage number
---@field private list CS.Barotrauma.Ragdoll[]
CS.Barotrauma.Ragdoll = {}

---@param jointParams CS.Barotrauma.RagdollParams.JointParams
function CS.Barotrauma.Ragdoll.AddJoint(jointParams) end

---@protected
---@param limbParams CS.Barotrauma.RagdollParams.LimbParams
---@overload fun(limb: CS.Barotrauma.Limb)
function CS.Barotrauma.Ragdoll.AddLimb(limbParams) end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param worldNormal CS.Microsoft.Xna.Framework.Vector2
---@param impactPos CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Ragdoll.ApplyImpact(f1, f2, worldNormal, impactPos, velocity) end

---@private
---@param deltaTime number
function CS.Barotrauma.Ragdoll.CheckBodyInRest(deltaTime) end

---@protected
function CS.Barotrauma.Ragdoll.CheckDistFromCollider() end

---@private
---@return boolean
---@overload fun(body: CS.Barotrauma.PhysicsBody): boolean
function CS.Barotrauma.Ragdoll.CheckValidity() end

---@protected
function CS.Barotrauma.Ragdoll.CreateColliders() end

---@protected
function CS.Barotrauma.Ragdoll.CreateJoints() end

---@protected
function CS.Barotrauma.Ragdoll.CreateLimbs() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Ragdoll.DebugDraw(spriteBatch) end

function CS.Barotrauma.Ragdoll.DragWithRope() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param onlyDrawSeveredLimbs boolean
function CS.Barotrauma.Ragdoll.Draw(spriteBatch, cam, onlyDrawSeveredLimbs) end

---@return CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.FindHighestLimb() end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@param setSubmarine? boolean
---@param setInWater? boolean
function CS.Barotrauma.Ragdoll.FindHull(worldPosition, setSubmarine, setInWater) end

---@return CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.FindLowestLimb() end

function CS.Barotrauma.Ragdoll.Flip() end

function CS.Barotrauma.Ragdoll.ForceRefreshFloorY() end

--- Returns the physics bodies of all the limbs and all the colliders of the ragdoll (not just the active collider, e.g. both standing and crouching colliders of humans). Server-side, the limbs' lag-compensated bodies are included too. Useful e.g. for making projectiles and raycasts ignore the character.
---@param includeSeveredLimbs? boolean
---@return fun(): CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Ragdoll.GetAllPhysicsBodies(includeSeveredLimbs) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Ragdoll.GetCenterOfMass() end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Ragdoll.GetColliderBottom() end

--- Finds all the limbs connected to the specified limb by unsevered joints. For example, if a character's entire arm was severed, calling this method on the hand would return the hand, forearm and upper arm.
---@param limb CS.Barotrauma.Limb
---@return fun(): CS.Barotrauma.Limb
---@overload fun(connectedLimbs: (fun(): CS.Barotrauma.Limb), checkedJoints: (fun(): CS.Barotrauma.LimbJoint), limb: CS.Barotrauma.Limb, ignoreSeverance?: boolean)
function CS.Barotrauma.Ragdoll.GetConnectedLimbs(limb) end

--- Finds all the limbs connected to the specified limb, that are further away from the main limb. For example, if this was called on the right upper arm, it would return the right hand, forearm and upper arm.
---@param limb CS.Barotrauma.Limb
---@return CS.Barotrauma.Limb[]
function CS.Barotrauma.Ragdoll.GetConnectedLimbsFurtherFromMainLimb(limb) end

--- Offset added to the default draw depth of the character's limbs. For example, climbing on ladders affects the depth of the character to get it to render behind the ladders.
---@return number
function CS.Barotrauma.Ragdoll.GetDepthOffset() end

---@private
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param ignoreStairs? boolean
---@return number
function CS.Barotrauma.Ragdoll.GetFloorY(simPosition, ignoreStairs) end

---@param impact number
---@param impactTolerance number | nil
---@return number
function CS.Barotrauma.Ragdoll.GetImpactDamage(impact, impactTolerance) end

--- Note that if there are multiple limbs of the same type, only the first (valid) limb is returned.
---@param limbType CS.Barotrauma.LimbType
---@param excludeSevered? boolean
---@param excludeLimbsWithSecondaryType? boolean
---@param useSecondaryType? boolean
---@return CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.GetLimb(limbType, excludeSevered, excludeLimbsWithSecondaryType, useSecondaryType) end

---@param mouthLimb CS.Barotrauma.Limb
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Ragdoll.GetMouthPosition(mouthLimb) end

--- Get the position of the surface of water at the position of the character, in display units (taking into account connected hulls above the hull the character is in)
---@return number
function CS.Barotrauma.Ragdoll.GetSurfaceY() end

--- Get the position of the surface of water and the ceiling (= upper edge of the hull) at the position of the character, in display units (taking into account connected hulls above the hull the character is in).
---@private
---@return CS.System.ValueTuple<number, number>
function CS.Barotrauma.Ragdoll.GetWaterSurfaceAndCeilingY() end

function CS.Barotrauma.Ragdoll.HangWithRope() end

--- Returns true if the limb of the given type exists and is not severed.
---@param limbType CS.Barotrauma.LimbType
---@param acceptProsthetics? boolean
---@return boolean
function CS.Barotrauma.Ragdoll.HasFunctionalLimb(limbType, acceptProsthetics) end

--- Returns true if the natural limb of the given type is still intact: present, not severed, and not replaced by a prosthesis.
---@param limbType CS.Barotrauma.LimbType
---@return boolean
function CS.Barotrauma.Ragdoll.HasIntactLimb(limbType) end

---@param limbType CS.Barotrauma.LimbType
---@param duration? number
---@param ignoreCollisions? boolean
function CS.Barotrauma.Ragdoll.HideAndDisable(limbType, duration, ignoreCollisions) end

function CS.Barotrauma.Ragdoll.HoldToRope() end

---@private
---@param impact number
---@param body CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Ragdoll.ImpactProjSpecific(impact, body) end

---@protected
function CS.Barotrauma.Ragdoll.LogAccessedRemovedCharacterError() end

---@param limb CS.Barotrauma.Limb
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param amount number
---@param pullFromCenter? boolean
function CS.Barotrauma.Ragdoll.MoveLimb(limb, pos, amount, pullFromCenter) end

---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Ragdoll.OnLimbCollision(f1, f2, contact) end

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.PlayImpactSound(limb) end

---@private
function CS.Barotrauma.Ragdoll.PreventOutsideCollision() end

--- Call this to create the ragdoll from the RagdollParams.
---@param ragdollParams CS.Barotrauma.RagdollParams
function CS.Barotrauma.Ragdoll.Recreate(ragdollParams) end

---@private
---@param deltaTime number
---@param ignoreStairs? boolean
function CS.Barotrauma.Ragdoll.RefreshFloorY(deltaTime, ignoreStairs) end

function CS.Barotrauma.Ragdoll.ReleaseStuckLimbs() end

function CS.Barotrauma.Ragdoll.Remove() end

function CS.Barotrauma.Ragdoll.RemoveAll() end

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.RemoveLimb(limb) end

--- Resets the current joint values to the serialized joint params.
function CS.Barotrauma.Ragdoll.ResetJoints() end

--- Resets the position of the limb so it's in a neutral position and rotation relative to the joint. For example, setting the forearm to extend out from the elbow joint, midway between the rotation limits of the joint.
---@param joint CS.Barotrauma.LimbJoint
---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.ResetLimbPositionRelativeToJoint(joint, limb) end

--- Resets the current limb values to the serialized limb params.
function CS.Barotrauma.Ragdoll.ResetLimbs() end

---@param condition fun(arg: CS.Barotrauma.Limb): boolean
function CS.Barotrauma.Ragdoll.ResetPullJoints(condition) end

--- Resets the serializable data to the currently selected ragdoll params. Always loads the xml stored on the disk.
function CS.Barotrauma.Ragdoll.ResetRagdoll() end

function CS.Barotrauma.Ragdoll.RestoreTemporarilyDisabled() end

--- Saves all serializable data in the currently selected ragdoll params. This method should properly handle character flipping.
---@param fileNameWithoutExtension string
function CS.Barotrauma.Ragdoll.SaveRagdoll(fileNameWithoutExtension) end

---@private
function CS.Barotrauma.Ragdoll.SetInitialLimbPositions() end

---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param lerp? boolean
---@param ignorePlatforms? boolean
---@param forceMainLimbToCollider? boolean
---@param moveLatchers? boolean
function CS.Barotrauma.Ragdoll.SetPosition(simPosition, lerp, ignorePlatforms, forceMainLimbToCollider, moveLatchers) end

---@private
function CS.Barotrauma.Ragdoll.SetupDrawOrder() end

---@param limbJoint CS.Barotrauma.LimbJoint
---@param showHints? boolean
---@param disableSeverEffects? boolean
---@param dropProstheses? boolean
---@return boolean
function CS.Barotrauma.Ragdoll.SeverLimbJoint(limbJoint, showHints, disableSeverEffects, dropProstheses) end

---@private
---@param limbJoint CS.Barotrauma.LimbJoint
---@param showHints boolean
---@param disableSeverEffects boolean
function CS.Barotrauma.Ragdoll.SeverLimbJointProjSpecific(limbJoint, showHints, disableSeverEffects) end

---@private
---@param limb CS.Barotrauma.Limb
---@param limbHull CS.Barotrauma.Hull
function CS.Barotrauma.Ragdoll.Splash(limb, limbHull) end

---@protected
function CS.Barotrauma.Ragdoll.StopGettingDraggedWithRope() end

---@protected
function CS.Barotrauma.Ragdoll.StopHangingWithRope() end

---@protected
function CS.Barotrauma.Ragdoll.StopHoldingToRope() end

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.Ragdoll.SubtractMass(limb) end

---@param moveAmount CS.Microsoft.Xna.Framework.Vector2
---@param velocityChange CS.Microsoft.Xna.Framework.Vector2
---@param detachProjectiles? boolean
function CS.Barotrauma.Ragdoll.Teleport(moveAmount, velocityChange, detachProjectiles) end

---@param index integer
---@return boolean
---@return CS.Barotrauma.PhysicsBody
function CS.Barotrauma.Ragdoll.TryGetCollider(index) end

--- Attempts to correct the ragdoll to the correct side of a platform if the server position is above the platform and some of the ragdoll's limbs below it client-side, or vice versa.
---@private
---@param serverPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Ragdoll.TryPlatformCorrection(serverPos) end

---@protected
---@param limb CS.Barotrauma.Limb
---@param original CS.Microsoft.Xna.Framework.Vector2
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param lerp? boolean
---@param ignorePlatforms? boolean
function CS.Barotrauma.Ragdoll.TrySetLimbPosition(limb, original, simPosition, rotation, lerp, ignorePlatforms) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Ragdoll.UpdateAll(deltaTime, cam) end

---@private
function CS.Barotrauma.Ragdoll.UpdateCollisionCategories() end

---@private
---@param deltaTime number
function CS.Barotrauma.Ragdoll.UpdateHullFlowForces(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.Ragdoll.UpdateNetPlayerPosition(deltaTime) end

---@private
---@param deltaTime number
---@param lowestSubPos number
function CS.Barotrauma.Ragdoll.UpdateNetPlayerPositionProjSpecific(deltaTime, lowestSubPos) end

---@private
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Ragdoll.UpdateProjSpecific(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Ragdoll.UpdateRagdoll(deltaTime, cam) end

--- Update the logic that needs to run when the ragdoll is what controls the character's movement instead of the collider ColliderControlsMovement (making the collider stick to the ragdoll's main limb).
---@protected
function CS.Barotrauma.Ragdoll.UpdateRagdollControlsMovement() end

---@class CS.Barotrauma.Ragdoll.Impact
---@field F1 CS.FarseerPhysics.Dynamics.Fixture
---@field F2 CS.FarseerPhysics.Dynamics.Fixture
---@field ImpactPos CS.Microsoft.Xna.Framework.Vector2
---@field LocalNormal CS.Microsoft.Xna.Framework.Vector2
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@field WorldNormal CS.Microsoft.Xna.Framework.Vector2
---@overload fun(f1: CS.FarseerPhysics.Dynamics.Fixture, f2: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact, velocity: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Ragdoll.Impact
CS.Barotrauma.Ragdoll.Impact = {}

---@class CS.Barotrauma.RagdollParams: CS.Barotrauma.EditableParams
---@field CanEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field CanWalk boolean
---@field ColliderHeightFromFloor number
---@field Colliders CS.Barotrauma.RagdollParams.ColliderParams[]
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Draggable boolean
---@field ImpactTolerance number
---@field IsSpritesheetOrientationHorizontal boolean
---@field JointScale number
---@field Joints CS.Barotrauma.RagdollParams.JointParams[]
---@field LimbScale number
---@field Limbs CS.Barotrauma.RagdollParams.LimbParams[]
---@field MainLimb CS.Barotrauma.LimbType
---@field Memento CS.Barotrauma.Memento<CS.Barotrauma.RagdollParams>
--- Multiplies both the position and the size of the source rects. Used for scaling the textures when we cannot/don't want to touch the source rect definitions (e.g. on variants).
---@field SourceRectScale number
---@field SpeciesName CS.Barotrauma.Identifier
---@field SpritesheetOrientation number
---@field Texture string
--- Can be used for scaling the textures without having to readjust the entire ragdoll. Note that we'll still have to readjust the source rects and the colliders sizes, unless we also adjust SourceRectScale. E.g. for upscaling the textures 2x, set TextureScale to 0.5 and SourceRectScale to 2.
---@field TextureScale number
---@field private isVariantScaleApplied boolean
---@field private jointScale number
---@field private limbScale number
---@field MAX_SCALE number
---@field MIN_SCALE number
--- key1: Species name key2: File path value: Ragdoll parameters
---@field private allRagdolls table<CS.Barotrauma.Identifier, table<string, CS.Barotrauma.RagdollParams>>
---@overload fun(): CS.Barotrauma.RagdollParams
CS.Barotrauma.RagdollParams = {}

---@param editor CS.Barotrauma.ParamsEditor
---@param alsoChildren? boolean
---@param space? integer
function CS.Barotrauma.RagdollParams.AddToEditor(editor, alsoChildren, space) end

--- Applies the current properties to the xml definition without saving to file.
function CS.Barotrauma.RagdollParams.Apply() end

function CS.Barotrauma.RagdollParams.ClearCache() end

function CS.Barotrauma.RagdollParams.ClearHistory() end

---@protected
function CS.Barotrauma.RagdollParams.CreateColliders() end

---@protected
function CS.Barotrauma.RagdollParams.CreateJoints() end

---@protected
function CS.Barotrauma.RagdollParams.CreateLimbs() end

---@param element CS.System.Xml.Linq.XElement
---@param alsoChildren? boolean
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.Deserialize(element, alsoChildren, recursive) end

---@protected
---@return fun(): CS.Barotrauma.RagdollParams.SubParam
function CS.Barotrauma.RagdollParams.GetAllSubParams() end

---@param speciesName CS.Barotrauma.Identifier
---@return string
function CS.Barotrauma.RagdollParams.GetDefaultFile(speciesName) end

---@param speciesName CS.Barotrauma.Identifier
---@return string
function CS.Barotrauma.RagdollParams.GetDefaultFileName(speciesName) end

---@param speciesName CS.Barotrauma.Identifier
---@return string
---@overload fun(root: CS.Barotrauma.ContentXElement, filePath: string): string
function CS.Barotrauma.RagdollParams.GetFolder(speciesName) end

---@protected
---@param file CS.Barotrauma.ContentPath
---@param speciesName CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.RagdollParams.Load(file, speciesName) end

function CS.Barotrauma.RagdollParams.Redo() end

--- Resets the current properties to the xml (stored in memory). Force reload reloads the file from disk.
---@param forceReload? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.Reset(forceReload) end

---@private
---@param source CS.Barotrauma.RagdollParams
function CS.Barotrauma.RagdollParams.RevertTo(source) end

---@param fileNameWithoutExtension string
---@return boolean
function CS.Barotrauma.RagdollParams.Save(fileNameWithoutExtension) end

---@param element CS.System.Xml.Linq.XElement
---@param alsoChildren? boolean
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.Serialize(element, alsoChildren, recursive) end

function CS.Barotrauma.RagdollParams.StoreSnapshot() end

---@param variantFile CS.System.Xml.Linq.XDocument
function CS.Barotrauma.RagdollParams.TryApplyVariantScale(variantFile) end

function CS.Barotrauma.RagdollParams.Undo() end

---@protected
---@param fullPath CS.Barotrauma.ContentPath
function CS.Barotrauma.RagdollParams.UpdatePath(fullPath) end

--- Creates a default ragdoll for the species using a predefined configuration. Note: Use only to create ragdolls for new characters, because this overrides the old ragdoll!
---@generic T
---@param generic0 userdata
---@param fullPath string
---@param speciesName CS.Barotrauma.Identifier
---@param mainElement CS.System.Xml.Linq.XElement
---@return T
function CS.Barotrauma.RagdollParams.CreateDefault(generic0, fullPath, speciesName, mainElement) end

---@generic T
---@param generic0 userdata
---@param character CS.Barotrauma.Character
---@return T
---@overload fun(generic0: userdata, speciesName: CS.Barotrauma.Identifier, characterParams: CS.Barotrauma.CharacterParams, contentPackage: CS.Barotrauma.ContentPackage): T
---@overload fun(generic0: userdata, speciesName: CS.Barotrauma.Identifier, characterRootElement: CS.System.Xml.Linq.XElement, contentPackage: CS.Barotrauma.ContentPackage): T
function CS.Barotrauma.RagdollParams.GetDefaultRagdollParams(generic0, character) end

---@generic T
---@param generic0 userdata
---@param speciesName CS.Barotrauma.Identifier
---@param ragdollSpecies CS.Barotrauma.Identifier
---@param file CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@param contentPackage CS.Barotrauma.ContentPackage
---@return T
function CS.Barotrauma.RagdollParams.GetRagdollParams(generic0, speciesName, ragdollSpecies, file, contentPackage) end

---@class CS.Barotrauma.RagdollParams.AttackParams: CS.Barotrauma.RagdollParams.SubParam
---@field Attack CS.Barotrauma.Attack
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.AttackParams
CS.Barotrauma.RagdollParams.AttackParams = {}

---@return boolean
function CS.Barotrauma.RagdollParams.AttackParams.AddNewAffliction() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.AttackParams.Deserialize(element, recursive) end

---@param affliction CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.RagdollParams.AttackParams.RemoveAffliction(affliction) end

function CS.Barotrauma.RagdollParams.AttackParams.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.AttackParams.Serialize(element, recursive) end

---@class CS.Barotrauma.RagdollParams.ColliderParams: CS.Barotrauma.RagdollParams.SubParam
---@field BodyType CS.FarseerPhysics.BodyType
---@field Height number
---@field Name string
---@field Radius number
---@field Width number
---@field private name string
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams, name: string): CS.Barotrauma.RagdollParams.ColliderParams
CS.Barotrauma.RagdollParams.ColliderParams = {}

---@class CS.Barotrauma.RagdollParams.DamageModifierParams: CS.Barotrauma.RagdollParams.SubParam
---@field DamageModifier CS.Barotrauma.DamageModifier
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.DamageModifierParams
CS.Barotrauma.RagdollParams.DamageModifierParams = {}

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.DamageModifierParams.Deserialize(element, recursive) end

function CS.Barotrauma.RagdollParams.DamageModifierParams.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.DamageModifierParams.Serialize(element, recursive) end

---@class CS.Barotrauma.RagdollParams.DecorativeSpriteParams: CS.Barotrauma.RagdollParams.SpriteParams
---@field DecorativeSprite CS.Barotrauma.DecorativeSprite
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.DecorativeSpriteParams
CS.Barotrauma.RagdollParams.DecorativeSpriteParams = {}

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.DecorativeSpriteParams.Deserialize(element, recursive) end

function CS.Barotrauma.RagdollParams.DecorativeSpriteParams.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.DecorativeSpriteParams.Serialize(element, recursive) end

---@class CS.Barotrauma.RagdollParams.DeformSpriteParams: CS.Barotrauma.RagdollParams.SpriteParams
---@field Deformation CS.Barotrauma.RagdollParams.DeformationParams
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.DeformSpriteParams
CS.Barotrauma.RagdollParams.DeformSpriteParams = {}

---@class CS.Barotrauma.RagdollParams.DeformationParams: CS.Barotrauma.RagdollParams.SubParam
---@field Deformations table<CS.Barotrauma.SpriteDeformations.SpriteDeformationParams, CS.System.Xml.Linq.XElement>
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.DeformationParams
CS.Barotrauma.RagdollParams.DeformationParams = {}

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.DeformationParams.Deserialize(element, recursive) end

function CS.Barotrauma.RagdollParams.DeformationParams.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.DeformationParams.Serialize(element, recursive) end

---@class CS.Barotrauma.RagdollParams.JointParams: CS.Barotrauma.RagdollParams.SubParam
---@field BreakSound string
---@field CanBeSevered boolean
---@field CanBeSeveredAlive boolean
---@field ClockWiseRotation boolean
---@field Limb1 integer
---@field Limb1Anchor CS.Microsoft.Xna.Framework.Vector2
---@field Limb2 integer
---@field Limb2Anchor CS.Microsoft.Xna.Framework.Vector2
---@field LimitEnabled boolean
---@field LowerLimit number
---@field Name string
---@field Scale number
---@field SeveranceProbabilityModifier number
---@field Stiffness number
---@field UpperLimit number
---@field WeldJoint boolean
---@field private name string
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.JointParams
CS.Barotrauma.RagdollParams.JointParams = {}

---@return string
function CS.Barotrauma.RagdollParams.JointParams.GenerateName() end

---@class CS.Barotrauma.RagdollParams.LightSourceParams: CS.Barotrauma.RagdollParams.SubParam
---@field LightSource CS.Barotrauma.Lights.LightSourceParams
---@field Texture CS.Barotrauma.RagdollParams.LightSourceParams.LightTexture
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.LightSourceParams
CS.Barotrauma.RagdollParams.LightSourceParams = {}

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.LightSourceParams.Deserialize(element, recursive) end

function CS.Barotrauma.RagdollParams.LightSourceParams.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.LightSourceParams.Serialize(element, recursive) end

---@class CS.Barotrauma.RagdollParams.LightSourceParams.LightTexture: CS.Barotrauma.RagdollParams.SubParam
---@field Name string
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Texture string
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.LightSourceParams.LightTexture
CS.Barotrauma.RagdollParams.LightSourceParams.LightTexture = {}

---@class CS.Barotrauma.RagdollParams.LimbParams: CS.Barotrauma.RagdollParams.SubParam
---@field AngularDamping number
---@field ApplySineMovement boolean
---@field ApplyTailAngle boolean
---@field Attack CS.Barotrauma.RagdollParams.AttackParams
---@field AttackForceMultiplier number
---@field AttackPriority number
---@field BlinkDurationIn number
---@field BlinkDurationOut number
---@field BlinkForce number
---@field BlinkFrequency number
---@field BlinkHoldTime number
---@field BlinkRotationIn number
---@field BlinkRotationOut number
---@field BlinkTextureOffsetIn CS.Microsoft.Xna.Framework.Vector2
---@field BlinkTextureOffsetOut CS.Microsoft.Xna.Framework.Vector2
---@field BlinkTransitionIn CS.Barotrauma.TransitionMode
---@field BlinkTransitionOut CS.Barotrauma.TransitionMode
---@field CanBeSeveredAlive boolean
---@field CanEnterSubmarine boolean
---@field ConstantAngle number
---@field ConstantTorque number
---@field DamageModifiers CS.Barotrauma.RagdollParams.DamageModifierParams[]
---@field Density number
---@field EatImpulse number
---@field EatTorque number
---@field Flip boolean
---@field Friction number
---@field HealthIndex integer
---@field Height number
---@field Hide boolean
---@field ID integer
---@field IgnoreCollisions boolean
---@field IgnoreConstantAngle boolean
---@field InheritHiding CS.Barotrauma.LimbType
---@field InheritLimbDepth CS.Barotrauma.LimbType
---@field IsAmputable boolean
---@field LightSource CS.Barotrauma.RagdollParams.LightSourceParams
---@field MinSeveranceDamage number
---@field MinSeveranceDamageBelowZeroVitality number
---@field MirrorHorizontally boolean
---@field MirrorVertically boolean
---@field MouthPos CS.Microsoft.Xna.Framework.Vector2
---@field Name string
---@field Notes string
---@field OnlyApplyConstantTorqueWhenMoving boolean
---@field OnlyBlinkInWater boolean
---@field PullPos CS.Microsoft.Xna.Framework.Vector2
---@field Radius number
---@field RefJoint integer
---@field Restitution number
---@field Scale number
---@field SecondaryType CS.Barotrauma.LimbType
---@field SeveredFadeOutTime number
---@field SineAmplitudeMultiplier number
---@field SineFrequencyMultiplier number
---@field Sound CS.Barotrauma.RagdollParams.SoundParams
---@field SpriteOrientation number
---@field SteerForce number
---@field StepOffset CS.Microsoft.Xna.Framework.Vector2
---@field Type CS.Barotrauma.LimbType
---@field UseTextureOffsetForBlinking boolean
---@field Width number
---@field damagedSpriteParams CS.Barotrauma.RagdollParams.SpriteParams
---@field decorativeSpriteParams CS.Barotrauma.RagdollParams.DecorativeSpriteParams[]
---@field deformSpriteParams CS.Barotrauma.RagdollParams.DeformSpriteParams
---@field private name string
---@field normalSpriteParams CS.Barotrauma.RagdollParams.SpriteParams
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.LimbParams
CS.Barotrauma.RagdollParams.LimbParams = {}

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.AddAttack() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.AddDamageModifier() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.AddLight() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.AddSound() end

---@return string
function CS.Barotrauma.RagdollParams.LimbParams.GenerateName() end

---@return CS.Barotrauma.RagdollParams.SpriteParams
function CS.Barotrauma.RagdollParams.LimbParams.GetSprite() end

---@return number
function CS.Barotrauma.RagdollParams.LimbParams.GetSpriteOrientation() end

---@return number
function CS.Barotrauma.RagdollParams.LimbParams.GetSpriteOrientationInDegrees() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveAttack() end

---@param damageModifier CS.Barotrauma.RagdollParams.DamageModifierParams
---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveDamageModifier(damageModifier) end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveLight() end

---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveSound() end

---@protected
---@generic T
---@param generic0 userdata
---@param subParam T
---@param collection T[]
---@return boolean
function CS.Barotrauma.RagdollParams.LimbParams.RemoveSubParam(generic0, subParam, collection) end

---@protected
---@generic T
---@param generic0 userdata
---@param element CS.Barotrauma.ContentXElement
---@param constructor fun(arg1: CS.Barotrauma.ContentXElement, arg2: CS.Barotrauma.RagdollParams): T
---@param collection T[]
---@param filter fun(arg: T[]): boolean
---@return boolean
---@return T
function CS.Barotrauma.RagdollParams.LimbParams.TryAddSubParam(generic0, element, constructor, collection, filter) end

---@class CS.Barotrauma.RagdollParams.SoundParams: CS.Barotrauma.RagdollParams.SubParam
---@field Name string
---@field Tag string
---@field Volume number
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.SoundParams
CS.Barotrauma.RagdollParams.SoundParams = {}

---@class CS.Barotrauma.RagdollParams.SpriteParams: CS.Barotrauma.RagdollParams.SubParam
---@field Color CS.Microsoft.Xna.Framework.Color
---@field DeadColor CS.Microsoft.Xna.Framework.Color
---@field DeadColorTime number
---@field Depth number
---@field IgnoreTint boolean
---@field Name string
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field SourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field Texture string
---@overload fun(element: CS.Barotrauma.ContentXElement, ragdoll: CS.Barotrauma.RagdollParams): CS.Barotrauma.RagdollParams.SpriteParams
CS.Barotrauma.RagdollParams.SpriteParams = {}

---@return string
function CS.Barotrauma.RagdollParams.SpriteParams.GetTexturePath() end

---@class CS.Barotrauma.RagdollParams.SubParam
---@field AfflictionEditors table<CS.Barotrauma.Affliction, CS.Barotrauma.SerializableEntityEditor>
---@field Element CS.Barotrauma.ContentXElement
---@field Name string
---@field OriginalElement CS.Barotrauma.ContentXElement
---@field Ragdoll CS.Barotrauma.RagdollParams
---@field SerializableEntityEditor CS.Barotrauma.SerializableEntityEditor
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SubParams CS.Barotrauma.RagdollParams.SubParam[]
CS.Barotrauma.RagdollParams.SubParam = {}

---@param editor CS.Barotrauma.ParamsEditor
---@param recursive? boolean
---@param space? integer
function CS.Barotrauma.RagdollParams.SubParam.AddToEditor(editor, recursive, space) end

---@protected
---@param name string
---@param ... any
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.RagdollParams.SubParam.CreateElement(name, ...) end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.SubParam.Deserialize(element, recursive) end

---@return string
function CS.Barotrauma.RagdollParams.SubParam.GenerateName() end

function CS.Barotrauma.RagdollParams.SubParam.Reset() end

---@param element CS.Barotrauma.ContentXElement
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RagdollParams.SubParam.Serialize(element, recursive) end

function CS.Barotrauma.RagdollParams.SubParam.SetCurrentElementAsOriginalElement() end

---@class CS.Barotrauma.Rand
---@field ThreadId integer
---@field private localRandom CS.System.Random
---@field private syncedRandom table<CS.Barotrauma.Rand.RandSync, CS.System.Random>
CS.Barotrauma.Rand = {}

---@private
---@param sync CS.Barotrauma.Rand.RandSync
function CS.Barotrauma.Rand.CheckRandThreadSafety(sync) end

---@param randomAlpha? boolean
---@param sync? CS.Barotrauma.Rand.RandSync
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Rand.Color(randomAlpha, sync) end

---@param randSync CS.Barotrauma.Rand.RandSync
---@return CS.System.Random
function CS.Barotrauma.Rand.GetRNG(randSync) end

---@param max integer
---@param sync? CS.Barotrauma.Rand.RandSync
---@return integer
function CS.Barotrauma.Rand.Int(max, sync) end

---@param minimum number
---@param maximum number
---@param sync? CS.Barotrauma.Rand.RandSync
---@return number
---@overload fun(minimum: number, maximum: number, sync?: CS.Barotrauma.Rand.RandSync): number
---@overload fun(minimum: integer, maximum: integer, sync?: CS.Barotrauma.Rand.RandSync): integer
function CS.Barotrauma.Rand.Range(minimum, maximum, sync) end

---@param seed integer
function CS.Barotrauma.Rand.SetLocalRandom(seed) end

---@param seed integer
function CS.Barotrauma.Rand.SetSyncedSeed(seed) end

---@param sync? CS.Barotrauma.Rand.RandSync
---@return number
function CS.Barotrauma.Rand.Value(sync) end

---@param length number
---@param sync? CS.Barotrauma.Rand.RandSync
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(length: number, sync?: CS.Barotrauma.Rand.RandSync): CS.Voronoi2.DoubleVector2
function CS.Barotrauma.Rand.Vector(length, sync) end

---@enum CS.Barotrauma.Rand.RandSync
CS.Barotrauma.Rand.RandSync = {
    Unsynced = 0,
    ServerAndClient = 1,
    ClientOnly = 2,
}

---@class CS.Barotrauma.RandomEventsFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.RandomEventsFile
CS.Barotrauma.RandomEventsFile = {}

function CS.Barotrauma.RandomEventsFile.LoadFile() end

---@param parentElement CS.Barotrauma.ContentXElement
---@param overriding boolean
function CS.Barotrauma.RandomEventsFile.LoadFromXElement(parentElement, overriding) end

function CS.Barotrauma.RandomEventsFile.Sort() end

function CS.Barotrauma.RandomEventsFile.UnloadFile() end

---@class CS.Barotrauma.Range<T>
---@field End T
---@field Start T
---@field private ["end"] T
---@field private start T
---@overload fun(start: T, end: T): CS.Barotrauma.Range<T>
CS.Barotrauma.Range = {}

---@class CS.Barotrauma.RawLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@operator len: integer
---@overload fun(value: string): CS.Barotrauma.RawLString
CS.Barotrauma.RawLString = {}

---@protected
---@return boolean
function CS.Barotrauma.RawLString.MustRetrieveValue() end

function CS.Barotrauma.RawLString.RetrieveValue() end

--- Hit information for a raycast.
---@class CS.Barotrauma.RaycastHit
--- The distance between the start of the ray and the hit point.
---@field Distance number
--- The fixture that was hit.
---@field Fixture CS.FarseerPhysics.Dynamics.Fixture
--- The normal of the edge that was hit.
---@field Normal CS.Microsoft.Xna.Framework.Vector2
--- The location of the hit.
---@field Point CS.Microsoft.Xna.Framework.Vector2
---@overload fun(Fixture: CS.FarseerPhysics.Dynamics.Fixture, Point: CS.Microsoft.Xna.Framework.Vector2, Normal: CS.Microsoft.Xna.Framework.Vector2, Distance: number): CS.Barotrauma.RaycastHit
CS.Barotrauma.RaycastHit = {}

---@class CS.Barotrauma.ReadOnlyBitField
---@field private buffer integer[]
---@field private index integer
---@field private AmountOfBoolsInByte integer
---@overload fun(inc: CS.Barotrauma.Networking.IReadMessage): CS.Barotrauma.ReadOnlyBitField
CS.Barotrauma.ReadOnlyBitField = {}

---@private
---@param b integer
---@param bitIndex integer
---@return boolean
function CS.Barotrauma.ReadOnlyBitField.IsBitSet(b, bitIndex) end

---@return boolean
function CS.Barotrauma.ReadOnlyBitField.ReadBoolean() end

---@param min number
---@param max number
---@param numberOfBits integer
---@return number
function CS.Barotrauma.ReadOnlyBitField.ReadFloat(min, max, numberOfBits) end

---@param min integer
---@param max integer
---@return integer
function CS.Barotrauma.ReadOnlyBitField.ReadInteger(min, max) end

---@class CS.Barotrauma.ReadyCheck
---@field Clients table<integer, CS.Barotrauma.ReadyStatus>
---@field IsFinished boolean
---@field private endTime CS.System.DateTime
---@field private lastSecond integer
---@field private msgBox CS.Barotrauma.GUIMessageBox
---@field private resultsBox CS.Barotrauma.GUIMessageBox
---@field private startTime CS.System.DateTime
---@field private PromptData string
---@field ReadyCheckCooldown CS.System.DateTime
---@field private ReadySpriteData string
---@field private ResultData string
---@field private TimerData string
---@field private UserListData string
---@field private closeButton CS.Barotrauma.LocalizedString
---@field private noButton CS.Barotrauma.LocalizedString
---@field private readyCheckHeader CS.Barotrauma.LocalizedString
---@field private yesButton CS.Barotrauma.LocalizedString
---@overload fun(clients: integer[]): CS.Barotrauma.ReadyCheck
---@overload fun(clients: integer[], duration: number): CS.Barotrauma.ReadyCheck
---@overload fun(clients: integer[], startTime: CS.System.DateTime, endTime: CS.System.DateTime): CS.Barotrauma.ReadyCheck
CS.Barotrauma.ReadyCheck = {}

---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.ReadyCheck.ClientRead(inc) end

---@private
function CS.Barotrauma.ReadyCheck.CloseLingeringPopups() end

---@private
---@param author string
function CS.Barotrauma.ReadyCheck.CreateMessageBox(author) end

function CS.Barotrauma.ReadyCheck.CreateReadyCheck() end

---@private
function CS.Barotrauma.ReadyCheck.CreateResultsMessage() end

---@private
function CS.Barotrauma.ReadyCheck.EndReadyCheck() end

---@param msgBox CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.ReadyCheck.IsReadyCheck(msgBox) end

---@private
---@param name string
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ReadyCheck.ReadyCheckBody(name) end

---@private
---@param seconds integer
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ReadyCheck.ReadyCheckPleaseWait(seconds) end

---@private
---@param ready integer
---@param total integer
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ReadyCheck.ReadyCheckStatus(ready, total) end

---@private
---@param status CS.Barotrauma.ReadyStatus
function CS.Barotrauma.ReadyCheck.SendState(status) end

---@param deltaTime number
function CS.Barotrauma.ReadyCheck.Update(deltaTime) end

---@private
function CS.Barotrauma.ReadyCheck.UpdateBar() end

---@private
---@param id integer
---@param status CS.Barotrauma.ReadyStatus
function CS.Barotrauma.ReadyCheck.UpdateState(id, status) end

---@private
---@param image CS.Barotrauma.GUIImage
---@param status CS.Barotrauma.ReadyStatus
function CS.Barotrauma.ReadyCheck.UpdateStatusIcon(image, status) end

---@enum CS.Barotrauma.ReadyStatus
CS.Barotrauma.ReadyStatus = {
    Unanswered = 0,
    Yes = 1,
    No = 2,
}

---@class CS.Barotrauma.RectTransform
--- Absolute in pixels but relative to the anchor point. Calculated away from the anchor point, like a padding. Use RelativeOffset to set an amount relative to the parent size.
---@field AbsoluteOffset CS.Microsoft.Xna.Framework.Point
--- Does not automatically calculate children. Note also that if you change the anchor point with this property, the pivot does not automatically match the anchor. You can use SetPosition to change everything automatically or MatchPivotToAnchor to match the pivot to anchor.
---@field Anchor CS.Barotrauma.Anchor
--- Screen space point in pixels.
---@field AnchorPoint CS.Microsoft.Xna.Framework.Point
---@field AnimTargetPos CS.Microsoft.Xna.Framework.Point
---@field Children fun(): CS.Barotrauma.RectTransform
---@field CountChildren integer
--- Should be assigned only by GUIComponent. Note that RectTransform is created first and the GUIComponent after that. This means the GUIComponent is not set before the GUIComponent is initialized.
---@field GUIComponent CS.Barotrauma.GUIComponent
---@field IsFirstChild boolean
--- If false, the element will resize if the parent is resized (with the children). If true, the element will resize only when explicitly resized. Note that scaling always affects the elements.
---@field IsFixedSize boolean
---@field IsLastChild boolean
---@field LocalScale CS.Microsoft.Xna.Framework.Vector2
--- Max size in pixels. Does not affect scaling.
---@field MaxSize CS.Microsoft.Xna.Framework.Point
--- Min size in pixels. Does not affect scaling.
---@field MinSize CS.Microsoft.Xna.Framework.Point
---@field protected NonScaledParentRect CS.Microsoft.Xna.Framework.Rectangle
---@field protected NonScaledParentSize CS.Microsoft.Xna.Framework.Point
---@field protected NonScaledParentUIRect CS.Microsoft.Xna.Framework.Rectangle
---@field protected NonScaledRect CS.Microsoft.Xna.Framework.Rectangle
--- Size before scale multiplications.
---@field NonScaledSize CS.Microsoft.Xna.Framework.Point
---@field protected NonScaledTopLeft CS.Microsoft.Xna.Framework.Point
---@field protected NonScaledUIRect CS.Microsoft.Xna.Framework.Rectangle
---@field Parent CS.Barotrauma.RectTransform
---@field ParentRect CS.Microsoft.Xna.Framework.Rectangle
--- Does not automatically calculate children. Note also that if you change the pivot point with this property, the pivot does not automatically match the anchor. You can use SetPosition to change everything automatcally or MatchPivotToAnchor to match the pivot to anchor.
---@field Pivot CS.Barotrauma.Pivot
--- Calculated from the selected pivot. In pixels.
---@field PivotOffset CS.Microsoft.Xna.Framework.Point
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
--- Defined as portions of the parent size. Also the direction of the offset is relative, calculated away from the anchor point.
---@field RelativeOffset CS.Microsoft.Xna.Framework.Vector2
--- Relative to the parent rect.
---@field RelativeSize CS.Microsoft.Xna.Framework.Vector2
---@field Scale CS.Microsoft.Xna.Framework.Vector2
---@field ScaleBasis CS.Barotrauma.ScaleBasis
--- Size after scale multiplications.
---@field ScaledSize CS.Microsoft.Xna.Framework.Point
--- Screen space offset. From top left corner. In pixels.
---@field ScreenSpaceOffset CS.Microsoft.Xna.Framework.Point
---@field TopLeft CS.Microsoft.Xna.Framework.Point
---@field protected UIRect CS.Microsoft.Xna.Framework.Rectangle
---@field private _rect CS.Microsoft.Xna.Framework.Rectangle
---@field private _scaleBasis CS.Barotrauma.ScaleBasis
---@field private absoluteOffset CS.Microsoft.Xna.Framework.Point
---@field private anchor CS.Barotrauma.Anchor
---@field private animTargetPos CS.Microsoft.Xna.Framework.Point | nil
---@field protected children CS.Barotrauma.RectTransform[]
---@field private localScale CS.Microsoft.Xna.Framework.Vector2
---@field private maxSize CS.Microsoft.Xna.Framework.Point | nil
---@field private minSize CS.Microsoft.Xna.Framework.Point | nil
---@field private nonScaledSize CS.Microsoft.Xna.Framework.Point
---@field private parent CS.Barotrauma.RectTransform
---@field private pivot CS.Barotrauma.Pivot
---@field private recalculateRect boolean
---@field private relativeOffset CS.Microsoft.Xna.Framework.Vector2
---@field private relativeSize CS.Microsoft.Xna.Framework.Vector2
---@field private screenSpaceOffset CS.Microsoft.Xna.Framework.Point
---@field MaxPoint CS.Microsoft.Xna.Framework.Point
--- Applied to all RectTransforms. The elements are not automatically resized, if the global scale changes. You have to manually call RecalculateScale() for all elements after changing the global scale. This is because there is currently no easy way to inform all the elements without having a reference to them. Having a reference (static list, or event) is problematic, because deconstructing the elements is not handled manually. This means that the uncleared references would bloat the memory. We could recalculate the scale each time it's needed, but in that case the calculation would need to be very lightweight and garbage free, which it currently is not.
---@field globalScale CS.Microsoft.Xna.Framework.Vector2
--- The element provided as the argument is the changed child. It may be new in the hierarchy or just repositioned.
---@field ChildrenChanged CS.EventFacade<fun(obj: CS.Barotrauma.RectTransform)>
---@field ParentChanged CS.EventFacade<fun(obj: CS.Barotrauma.RectTransform)>
---@field ScaleChanged CS.EventFacade<fun()>
---@field SizeChanged CS.EventFacade<fun()>
---@overload fun(absoluteSize: CS.Microsoft.Xna.Framework.Point, parent: CS.Barotrauma.RectTransform, anchor?: CS.Barotrauma.Anchor, pivot: (CS.Barotrauma.Pivot | nil), scaleBasis?: CS.Barotrauma.ScaleBasis, isFixedSize?: boolean): CS.Barotrauma.RectTransform
---@overload fun(relativeSize: CS.Microsoft.Xna.Framework.Vector2, parent: CS.Barotrauma.RectTransform, anchor?: CS.Barotrauma.Anchor, pivot: (CS.Barotrauma.Pivot | nil), minSize: (CS.Microsoft.Xna.Framework.Point | nil), maxSize: (CS.Microsoft.Xna.Framework.Point | nil), scaleBasis?: CS.Barotrauma.ScaleBasis): CS.Barotrauma.RectTransform
CS.Barotrauma.RectTransform = {}

---@param ignoreChildren? boolean
---@param order? integer
function CS.Barotrauma.RectTransform.AddChildrenToGUIUpdateList(ignoreChildren, order) end

---@param anchor CS.Barotrauma.Anchor
---@param parent CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.RectTransform.CalculateAnchorPoint(anchor, parent) end

---@param anchor CS.Barotrauma.Pivot
---@param size CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.RectTransform.CalculatePivotOffset(anchor, size) end

---@param newScale CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.RectTransform.ChangeScale(newScale) end

function CS.Barotrauma.RectTransform.ClearChildren() end

--- Converts the offset so that the direction is always away from the anchor point.
---@param offset CS.Microsoft.Xna.Framework.Point
---@param anchor CS.Barotrauma.Anchor
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.RectTransform.ConvertOffsetRelativeToAnchor(offset, anchor) end

---@private
---@param targetPos CS.Microsoft.Xna.Framework.Point
---@param duration number
---@param onDoneMoving fun()
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.RectTransform.DoMoveAnimation(targetPos, duration, onDoneMoving) end

---@private
---@param targetSize CS.Microsoft.Xna.Framework.Point
---@param duration number
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.RectTransform.DoScaleAnimation(targetSize, duration) end

--- Returns all child elements in the hierarchy.
---@return fun(): CS.Barotrauma.RectTransform
function CS.Barotrauma.RectTransform.GetAllChildren() end

---@param index integer
---@return CS.Barotrauma.RectTransform
function CS.Barotrauma.RectTransform.GetChild(index) end

---@param rectT CS.Barotrauma.RectTransform
---@return integer
function CS.Barotrauma.RectTransform.GetChildIndex(rectT) end

--- Returns all parent elements in the hierarchy.
---@return fun(): CS.Barotrauma.RectTransform
function CS.Barotrauma.RectTransform.GetParents() end

--- Sets the minimum height of the transfrom to equal to the largest of the children's minimum heights (i.e. makes the rect at least large enough to fit the largest element in it vertically)
---@param additionalHeight? integer
function CS.Barotrauma.RectTransform.InheritChildrenMinHeight(additionalHeight) end

--- Sets the minimum height of the transfrom to equal to the sum of the heights of the children (i.e. makes the rect at least large enough to fit all the children vertically)
---@param additionalHeight? integer
function CS.Barotrauma.RectTransform.InheritTotalChildrenHeight(additionalHeight) end

--- Sets the minimum height of the transfrom to equal to the sum of the minimum heights of the children (i.e. makes the rect at least large enough to fit all the children vertically)
---@param additionalHeight? integer
function CS.Barotrauma.RectTransform.InheritTotalChildrenMinHeight(additionalHeight) end

---@private
---@param parent CS.Barotrauma.RectTransform
---@param anchor? CS.Barotrauma.Anchor
---@param pivot CS.Barotrauma.Pivot | nil
function CS.Barotrauma.RectTransform.Init(parent, anchor, pivot) end

---@param rectT CS.Barotrauma.RectTransform
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RectTransform.IsChildOf(rectT, recursive) end

---@param rectT CS.Barotrauma.RectTransform
---@param recursive? boolean
---@return boolean
function CS.Barotrauma.RectTransform.IsParentOf(rectT, recursive) end

---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.RectTransform
---@param defaultAnchor? CS.Barotrauma.Anchor
---@return CS.Barotrauma.RectTransform
function CS.Barotrauma.RectTransform.Load(element, parent, defaultAnchor) end

---@param pivot CS.Barotrauma.Pivot
---@return CS.Barotrauma.Anchor
function CS.Barotrauma.RectTransform.MatchAnchorToPivot(pivot) end

---@overload fun(anchor: CS.Barotrauma.Anchor): CS.Barotrauma.Pivot
function CS.Barotrauma.RectTransform.MatchPivotToAnchor() end

---@private
---@param parent CS.Barotrauma.RectTransform
---@param modify fun(obj: CS.Barotrauma.RectTransform[])
function CS.Barotrauma.RectTransform.ModifyChildList(parent, modify) end

--- Moves the anchor to the bottom, keeping the horizontal position unchanged (e.g. TopCenter -> BottomCenter)
---@param anchor CS.Barotrauma.Anchor
---@return CS.Barotrauma.Anchor
function CS.Barotrauma.RectTransform.MoveAnchorBottom(anchor) end

--- Moves the anchor to the left, keeping the vertical position unchanged (e.g. CenterRight -> CenterLeft)
---@param anchor CS.Barotrauma.Anchor
---@return CS.Barotrauma.Anchor
function CS.Barotrauma.RectTransform.MoveAnchorLeft(anchor) end

--- Moves the anchor to the right, keeping the vertical position unchanged (e.g. CenterLeft -> CenterRight)
---@param anchor CS.Barotrauma.Anchor
---@return CS.Barotrauma.Anchor
function CS.Barotrauma.RectTransform.MoveAnchorRight(anchor) end

--- Moves the anchor to the top, keeping the horizontal position unchanged (e.g. BottomCenter -> TopCenter)
---@param anchor CS.Barotrauma.Anchor
---@return CS.Barotrauma.Anchor
function CS.Barotrauma.RectTransform.MoveAnchorTop(anchor) end

---@param targetPos CS.Microsoft.Xna.Framework.Point
---@param duration number
---@param onDoneMoving fun()
function CS.Barotrauma.RectTransform.MoveOverTime(targetPos, duration, onDoneMoving) end

---@protected
function CS.Barotrauma.RectTransform.RecalculateAbsoluteSize() end

---@protected
---@param resize boolean
---@param scale? boolean
---@param withChildren? boolean
function CS.Barotrauma.RectTransform.RecalculateAll(resize, scale, withChildren) end

---@protected
function CS.Barotrauma.RectTransform.RecalculateAnchorPoint() end

---@param resize boolean
---@param scale? boolean
function CS.Barotrauma.RectTransform.RecalculateChildren(resize, scale) end

---@protected
function CS.Barotrauma.RectTransform.RecalculatePivotOffset() end

---@protected
function CS.Barotrauma.RectTransform.RecalculateRelativeSize() end

---@protected
---@overload fun(withChildren: boolean)
function CS.Barotrauma.RectTransform.RecalculateScale() end

---@private
---@param displayErrors? boolean
---@return boolean
function CS.Barotrauma.RectTransform.RemoveFromHierarchy(displayErrors) end

---@param index integer
---@return boolean
function CS.Barotrauma.RectTransform.RepositionChildInHierarchy(index) end

--- The elements are not automatically resized, if the global scale changes. You have to manually call RecalculateScale() for all elements after changing the global scale. This is because there is currently no easy way to inform all the elements without having a reference to them. Having a reference (static list, or event) is problematic, because deconstructing the elements is not handled manually. This means that the uncleared references would bloat the memory. We could recalculate the scale each time it's needed, but in that case the calculation would need to be very lightweight and garbage free, which it currently is not.
function CS.Barotrauma.RectTransform.ResetGlobalScale() end

function CS.Barotrauma.RectTransform.ResetScale() end

function CS.Barotrauma.RectTransform.ResetSizeChanged() end

---@param absoluteSize CS.Microsoft.Xna.Framework.Point
---@param resizeChildren? boolean
---@overload fun(relativeSize: CS.Microsoft.Xna.Framework.Vector2, resizeChildren?: boolean)
function CS.Barotrauma.RectTransform.Resize(absoluteSize, resizeChildren) end

function CS.Barotrauma.RectTransform.ReverseChildren() end

---@param targetSize CS.Microsoft.Xna.Framework.Point
---@param duration number
function CS.Barotrauma.RectTransform.ScaleOverTime(targetSize, duration) end

function CS.Barotrauma.RectTransform.SetAsFirstChild() end

function CS.Barotrauma.RectTransform.SetAsLastChild() end

---@param anchor CS.Barotrauma.Anchor
---@param pivot CS.Barotrauma.Pivot | nil
function CS.Barotrauma.RectTransform.SetPosition(anchor, pivot) end

---@param comparison fun(x: CS.Barotrauma.RectTransform, y: CS.Barotrauma.RectTransform): integer
function CS.Barotrauma.RectTransform.SortChildren(comparison) end

--- Manipulates ScreenSpaceOffset. If you want to manipulate some other offset, access the property setters directly.
---@param translation CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.RectTransform.Translate(translation) end

---@class CS.Barotrauma.RegexReplaceLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@field private regex CS.System.Text.RegularExpressions.Regex
---@field private replaceStr string
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString, regex: CS.System.Text.RegularExpressions.Regex, replaceStr: string): CS.Barotrauma.RegexReplaceLString
CS.Barotrauma.RegexReplaceLString = {}

function CS.Barotrauma.RegexReplaceLString.RetrieveValue() end

---@class CS.Barotrauma.RegularPackage: CS.Barotrauma.ContentPackage
---@overload fun(doc: CS.System.Xml.Linq.XDocument, path: string): CS.Barotrauma.RegularPackage
CS.Barotrauma.RegularPackage = {}

--- Used by various features to define different kinds of relations between items: for example, which item a character must have equipped to interact with some item in some way, which items can go inside a container, or which kind of item the target of a status effect must have for the effect to execute.
---@class CS.Barotrauma.RelatedItem
--- Are item variants considered valid?
---@field AllowVariants boolean
--- Should broken (0 condition) items be excluded?
---@field ExcludeBroken boolean
--- Should full condition (100%) items be excluded?
---@field ExcludeFullCondition boolean
--- Identifier(s) or tag(s) of the items that are NOT considered valid. Can be used to, for example, exclude some specific items when using tags that apply to multiple items.
---@field ExcludedIdentifiers fun(): CS.Barotrauma.Identifier
--- Identifier(s) or tag(s) of the items that are considered valid.
---@field Identifiers fun(): CS.Barotrauma.Identifier
--- Only valid for the RequiredItems of an ItemComponent. Can be used to ignore the requirement in the submarine editor, making it easier to for example make rewire things that require some special tool to rewire.
---@field IgnoreInEditor boolean
--- Only valid for the RequiredItems of an ItemComponent. Can be used to make the requirement optional, meaning that you don't need to have the item to interact with something, but having it may still affect what the interaction does (such as using a crowbar on a door).
---@field IsOptional boolean
---@field JoinedExcludedIdentifiers string
---@field JoinedIdentifiers string
--- Should an empty inventory (or an empty inventory slot if TargetSlot is set) be considered valid? Can be used to, for example, make an item do something if there's a specific item, or nothing, inside it.
---@field MatchOnEmpty boolean
--- Should only an empty inventory (or an empty inventory slot if TargetSlot is set) be considered valid? Can be used to, for example, make an item do something when there's nothing inside it.
---@field RequireEmpty boolean
---@field private RequireOrMatchOnEmpty boolean
---@field Type CS.Barotrauma.RelatedItem.RelationType
--- Only valid when used in the Containable definitions of an ItemContainer. Should bots be allowed to refill these types of items in the container if the container is something they try to refill?
---@field AllowBotRefills boolean
--- Only valid when used in the Containable definitions of an ItemContainer. Should the character who equipped the item be blamed if the wearer / character who's inventory the item is in dies?
---@field BlameEquipperForDeath boolean
--- The slot type the target must be in when targeting an item contained inside a character's inventory.
---@field CharacterInventorySlotType CS.Barotrauma.InvSlotType
--- Only valid when used in the Containable definitions of an ItemContainer. Only affects when ItemContainer.hideItems is false. Doesn't override the value.
---@field Hide boolean
--- Overrides the position defined in ItemContainer. Only valid when used in the Containable definitions of an ItemContainer.
---@field ItemPos CS.Microsoft.Xna.Framework.Vector2 | nil
--- Only valid for the RequiredItems of an ItemComponent. A message displayed if the required item isn't found (e.g. a notification about lack of ammo or fuel).
---@field Msg CS.Barotrauma.LocalizedString
--- Only valid for the RequiredItems of an ItemComponent. The localization tag of a message displayed if the required item isn't found (e.g. a notification about lack of ammo or fuel).
---@field MsgTag CS.Barotrauma.Identifier
--- Only valid when used in the Containable definitions of an ItemContainer. Can be used to override the rotation of specific items in the container.
---@field Rotation number
--- Only valid when used in the Containable definitions of an ItemContainer. Can be used to force specific items to stay active inside the container (such as flashlights attached to a gun).
---@field SetActive boolean
---@field StatusEffects CS.Barotrauma.StatusEffect[]
--- Index of the slot the target must be in when targeting a Contained item or a character inventory.
---@field TargetSlot integer
---@field private type CS.Barotrauma.RelatedItem.RelationType
---@overload fun(identifiers: CS.Barotrauma.Identifier[], excludedIdentifiers: CS.Barotrauma.Identifier[]): CS.Barotrauma.RelatedItem
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.RelatedItem
CS.Barotrauma.RelatedItem = {}

---@private
---@param parentItem CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.RelatedItem.CheckContained(parentItem) end

---@param character CS.Barotrauma.Character
---@param parentItem CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.RelatedItem.CheckRequirements(character, parentItem) end

---@param element CS.Barotrauma.ContentXElement
---@param returnEmpty boolean
---@param parentDebugName string
---@return CS.Barotrauma.RelatedItem
function CS.Barotrauma.RelatedItem.Load(element, returnEmpty, parentDebugName) end

---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab): boolean
function CS.Barotrauma.RelatedItem.MatchesItem(item) end

---@param identifier CS.Barotrauma.Identifier
---@param newIdentifier CS.Barotrauma.Identifier
function CS.Barotrauma.RelatedItem.ReplaceIdentifier(identifier, newIdentifier) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.RelatedItem.Save(element) end

---@enum CS.Barotrauma.RelatedItem.RelationType
CS.Barotrauma.RelatedItem.RelationType = {
    None = 0,
    Contained = 1,
    Equipped = 2,
    Picked = 3,
    Container = 4,
    Invalid = 5,
}

---@class CS.Barotrauma.ReplaceLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@field private replacements table<CS.Barotrauma.LocalizedString, CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Barotrauma.FormatCapitals>>
---@field private stringComparison CS.System.StringComparison
---@operator len: integer
---@overload fun(nStr: CS.Barotrauma.LocalizedString, sc: CS.System.StringComparison, r: (fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Barotrauma.LocalizedString, CS.Barotrauma.FormatCapitals>)): CS.Barotrauma.ReplaceLString
---@overload fun(nStr: CS.Barotrauma.LocalizedString, sc: CS.System.StringComparison, ...: CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Barotrauma.LocalizedString>): CS.Barotrauma.ReplaceLString
---@overload fun(nStr: CS.Barotrauma.LocalizedString, sc: CS.System.StringComparison, r: (fun(): CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.LocalizedString, CS.Barotrauma.FormatCapitals>)): CS.Barotrauma.ReplaceLString
---@overload fun(nStr: CS.Barotrauma.LocalizedString, sc: CS.System.StringComparison, ...: CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.LocalizedString>): CS.Barotrauma.ReplaceLString
CS.Barotrauma.ReplaceLString = {}

---@private
---@param text string
---@param variableTag string
---@param variableValue string
---@return string
function CS.Barotrauma.ReplaceLString.HandleVariableCapitalization(text, variableTag, variableValue) end

function CS.Barotrauma.ReplaceLString.RetrieveValue() end

---@class CS.Barotrauma.Reputation
---@field Identifier CS.Barotrauma.Identifier
---@field InitialReputation integer
---@field MaxReputation integer
---@field Metadata CS.Barotrauma.CampaignMetadata
---@field MinReputation integer
--- Reputation value normalized to the range of 0-1
---@field NormalizedValue number
---@field ReputationAtRoundStart number
---@field Value number
---@field Faction CS.Barotrauma.Faction
---@field Location CS.Barotrauma.Location
---@field OnReputationValueChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Reputation>
---@field private metaDataIdentifier CS.Barotrauma.Identifier
---@field HostileThreshold number
--- Maximum amount of reputation you can gain by defending another sub against monsters
---@field MaxReputationGainFromDamageToAttackingMonster number
--- Maximum amount of reputation loss you can get from damaging outpost NPCs per round
---@field MaxReputationLossFromNPCDamage number
--- Maximum amount of reputation loss you can get from damaging outpost walls per round
---@field MaxReputationLossFromWallDamage number
---@field MaxReputationLossPerStolenItem number
---@field MinReputationLossPerStolenItem number
---@field MinReputationLossPerUprootedPlant number
---@field OnAnyReputationValueChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Reputation>
--- Reputation gain from damaging a monster that's attacking someone else's sub (e.g. a friendly sub in a SubmarineEncounterMission
---@field ReputationGainPerDamageToAttackingMonster number
---@field ReputationLossPerNPCDamage number
---@field ReputationLossPerStolenItemPrice number
---@field ReputationLossPerWallDamage number
---@overload fun(metadata: CS.Barotrauma.CampaignMetadata, faction: CS.Barotrauma.Faction, minReputation: integer, maxReputation: integer, initialReputation: integer): CS.Barotrauma.Reputation
---@overload fun(metadata: CS.Barotrauma.CampaignMetadata, location: CS.Barotrauma.Location, identifier: CS.Barotrauma.Identifier, minReputation: integer, maxReputation: integer, initialReputation: integer): CS.Barotrauma.Reputation
---@overload fun(metadata: CS.Barotrauma.CampaignMetadata, faction: CS.Barotrauma.Faction, location: CS.Barotrauma.Location, identifier: CS.Barotrauma.Identifier, minReputation: integer, maxReputation: integer, initialReputation: integer): CS.Barotrauma.Reputation
CS.Barotrauma.Reputation = {}

---@param reputationChange number
---@param maxReputationChangePerRound? number
function CS.Barotrauma.Reputation.AddReputation(reputationChange, maxReputationChangePerRound) end

---@param addColorTags? boolean
---@return CS.Barotrauma.LocalizedString
---@overload fun(normalizedValue: number, value: number, addColorTags?: boolean): CS.Barotrauma.LocalizedString
function CS.Barotrauma.Reputation.GetFormattedReputationText(addColorTags) end

---@param reputationChange number
---@return number
function CS.Barotrauma.Reputation.GetReputationChangeMultiplier(reputationChange) end

---@param normalizedValue number
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Reputation.GetReputationColor(normalizedValue) end

---@return CS.Barotrauma.LocalizedString
---@overload fun(normalizedValue: number): CS.Barotrauma.LocalizedString
function CS.Barotrauma.Reputation.GetReputationName() end

--- Sets the reputation directly to the specified value, ignoring any reputation gain multipliers or per-round reputation change limits.
---@param newReputation number
function CS.Barotrauma.Reputation.SetReputation(newReputation) end

---@class CS.Barotrauma.RequiredByCorePackage: CS.System.Attribute
---@field AlternativeTypes fun(): CS.System.Type
---@overload fun(...: CS.System.Type): CS.Barotrauma.RequiredByCorePackage
CS.Barotrauma.RequiredByCorePackage = {}

---@class CS.Barotrauma.Result
CS.Barotrauma.Result = {}

--- return type 'UnspecifiedFailure`1' is a ref struct and cannot be returned to Lua
---@generic TFailure
---@param generic0 userdata
---@param value TFailure
function CS.Barotrauma.Result.Failure(generic0, value) end

--- return type 'UnspecifiedSuccess`1' is a ref struct and cannot be returned to Lua
---@generic TSuccess
---@param generic0 userdata
---@param value TSuccess
function CS.Barotrauma.Result.Success(generic0, value) end

---@deprecated
---@class CS.Barotrauma.Result.UnspecifiedFailure<TFailure>
---@field package Value TFailure
---@overload fun(value: TFailure): userdata
CS.Barotrauma.Result.UnspecifiedFailure = {}

---@deprecated
---@class CS.Barotrauma.Result.UnspecifiedSuccess<TSuccess>
---@field package Value TSuccess
---@overload fun(value: TSuccess): userdata
CS.Barotrauma.Result.UnspecifiedSuccess = {}

---@class CS.Barotrauma.RichString
---@field private FontOrStyleForceUpperCase boolean
---@field Length integer
---@field Loaded boolean
---@field NestedStr CS.Barotrauma.LocalizedString
---@field RichTextData CS.Barotrauma.RichTextData[] | nil
---@field SanitizedValue string
---@field SanitizedString CS.Barotrauma.LocalizedString
---@field protected cachedSanitizedValue string
---@field private componentStyle CS.Barotrauma.GUIComponentStyle
---@field private font CS.Barotrauma.GUIFont
---@field private forceUpperCase boolean
---@field protected language CS.Barotrauma.LanguageIdentifier
---@field private languageVersion integer
---@field protected loaded boolean
---@field private originalStr CS.Barotrauma.LocalizedString
---@field private postProcess fun(arg: string): string
---@field private shouldParseRichTextData boolean
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString, shouldParseRichTextData: boolean, postProcess: (fun(arg: string): string)): CS.Barotrauma.RichString
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString, shouldParseRichTextData: boolean, postProcess: (fun(arg: string): string), font: CS.Barotrauma.GUIFont, componentStyle: CS.Barotrauma.GUIComponentStyle): CS.Barotrauma.RichString
CS.Barotrauma.RichString = {}

---@param font CS.Barotrauma.GUIFont
---@param componentStyle CS.Barotrauma.GUIComponentStyle
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.CaseTiedToFontAndStyle(font, componentStyle) end

---@param text CS.Barotrauma.LocalizedString
---@param color CS.Microsoft.Xna.Framework.Color
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.ColorizeText(text, color) end

---@param str string
---@param stringComparison? CS.System.StringComparison
---@return boolean
---@overload fun(chr: string, stringComparison?: CS.System.StringComparison): boolean
function CS.Barotrauma.RichString.Contains(str, stringComparison) end

---@protected
---@return boolean
function CS.Barotrauma.RichString.MustRetrieveValue() end

---@param str CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.Plain(str) end

---@param from string
---@param to string
---@param stringComparison? CS.System.StringComparison
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.Replace(from, to, stringComparison) end

function CS.Barotrauma.RichString.RetrieveValue() end

---@param str CS.Barotrauma.LocalizedString
---@param postProcess fun(arg: string): string
---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.Rich(str, postProcess) end

---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.ToLower() end

---@return string
function CS.Barotrauma.RichString.ToString() end

---@return CS.Barotrauma.RichString
function CS.Barotrauma.RichString.ToUpper() end

---@class CS.Barotrauma.RichTextData
---@field Alpha number
---@field Color CS.Microsoft.Xna.Framework.Color | nil
---@field EndIndex integer
---@field Metadata string
---@field StartIndex integer
---@field private attributeSeparator string
---@field private colorDefinition string
---@field private definitionIndicator string
---@field private endDefinition string
---@field private iconDefinition string
---@field private keyValueSeparator string
---@field private metadataDefinition string
---@overload fun(): CS.Barotrauma.RichTextData
CS.Barotrauma.RichTextData = {}

---@param text string
---@return CS.Barotrauma.RichTextData[] | nil
---@return string
function CS.Barotrauma.RichTextData.GetRichTextData(text) end

---@class CS.Barotrauma.RoundSound
---@field Filename string
---@field FrequencyMultiplierRange CS.Microsoft.Xna.Framework.Vector2
---@field IgnoreMuffling boolean
---@field LastStreamSeekPos integer
---@field MuteBackgroundMusic boolean
---@field Range number
---@field Sound CS.Barotrauma.Sounds.Sound
---@field Stream boolean
--- Determines which of the item's components the VolumeProperty is checked on. Only relevant if VolumeProperty is set.
---@field TargetItemComponent string
---@field Volume number
---@field VolumeProperty CS.Barotrauma.Identifier
---@field private roundSoundByPath table<string, CS.Barotrauma.RoundSound>
---@field private roundSounds CS.Barotrauma.RoundSound[]
---@overload fun(element: CS.Barotrauma.ContentXElement, sound: CS.Barotrauma.Sounds.Sound): CS.Barotrauma.RoundSound
CS.Barotrauma.RoundSound = {}

---@return number
function CS.Barotrauma.RoundSound.GetRandomFrequencyMultiplier() end

---@param targetEntity CS.Barotrauma.ISerializableEntity
---@return number
function CS.Barotrauma.RoundSound.GetSoundVolume(targetEntity) end

---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.RoundSound
function CS.Barotrauma.RoundSound.Load(element) end

---@param worldPos CS.Microsoft.Xna.Framework.Vector2
---@param volume number | nil
---@param hullGuess CS.Barotrauma.Hull
function CS.Barotrauma.RoundSound.Play(worldPos, volume, hullGuess) end

---@param roundSound CS.Barotrauma.RoundSound
function CS.Barotrauma.RoundSound.Reload(roundSound) end

function CS.Barotrauma.RoundSound.RemoveAllRoundSounds() end

---@class CS.Barotrauma.RoundSummary
---@field ButtonArea CS.Barotrauma.GUILayoutGroup
---@field ContinueButton CS.Barotrauma.GUIButton
---@field Frame CS.Barotrauma.GUIComponent
---@field private characterColumnWidth integer
---@field private crewListAnimDelay number
---@field private deathColumnWidth integer
---@field private deathCounts table<CS.Barotrauma.CharacterInfo, integer>
---@field private endLocation CS.Barotrauma.Location
---@field private gameMode CS.Barotrauma.GameMode
---@field private initialFactionReputations table<CS.Barotrauma.Identifier, number>
---@field private jobColumnWidth integer
---@field private killColumnWidth integer
---@field private killCounts table<CS.Barotrauma.CharacterInfo, integer>
---@field private missionIconAnimDelay number
---@field private selectedMissions CS.Barotrauma.Mission[]
---@field private startLocation CS.Barotrauma.Location
---@field private statusColumnWidth integer
---@field private CharacterColumnWidthPercentage number
---@field private DeathColumnWidthPercentage number
---@field private JobColumnWidthPercentage number
---@field private KillColumnWidthPercentage number
---@field private StatusColumnWidthPercentage number
---@overload fun(gameMode: CS.Barotrauma.GameMode, selectedMissions: (fun(): CS.Barotrauma.Mission), startLocation: CS.Barotrauma.Location, endLocation: CS.Barotrauma.Location): CS.Barotrauma.RoundSummary
CS.Barotrauma.RoundSummary = {}

---@param container CS.Barotrauma.GUIComponent
function CS.Barotrauma.RoundSummary.AddSeparators(container) end

---@private
---@param characterInfo CS.Barotrauma.CharacterInfo
---@param listBox CS.Barotrauma.GUIListBox
---@param traitorResults CS.Barotrauma.TraitorManager.TraitorResults | nil
---@param animDelay number
function CS.Barotrauma.RoundSummary.CreateCharacterElement(characterInfo, listBox, traitorResults, animDelay) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param characterInfos fun(): CS.Barotrauma.CharacterInfo
---@param traitorResults CS.Barotrauma.TraitorManager.TraitorResults | nil
---@return CS.Barotrauma.GUIListBox
function CS.Barotrauma.RoundSummary.CreateCrewList(parent, characterInfos, traitorResults) end

---@param parent CS.Barotrauma.GUIComponent
---@param header CS.Barotrauma.LocalizedString
---@param textContent CS.Barotrauma.LocalizedString[]
---@param difficultyIconCount integer
---@param icon CS.Barotrauma.Sprite
---@param iconColor CS.Microsoft.Xna.Framework.Color
---@param difficultyTooltipText CS.Barotrauma.RichString
---@return CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIImage
function CS.Barotrauma.RoundSummary.CreateMissionEntry(parent, header, textContent, difficultyIconCount, icon, iconColor, difficultyTooltipText) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param name CS.Barotrauma.LocalizedString
---@param reputation CS.Barotrauma.Reputation
---@param initialReputation number
---@param shortDescription CS.Barotrauma.LocalizedString
---@param fullDescription CS.Barotrauma.LocalizedString
---@param icon CS.Barotrauma.Sprite
---@param backgroundPortrait CS.Barotrauma.Sprite
---@param iconColor CS.Microsoft.Xna.Framework.Color
---@return CS.Barotrauma.GUIFrame
function CS.Barotrauma.RoundSummary.CreateReputationElement(parent, name, reputation, initialReputation, shortDescription, fullDescription, icon, backgroundPortrait, iconColor) end

---@param parent CS.Barotrauma.GUIComponent
---@param campaignMode CS.Barotrauma.CampaignMode
function CS.Barotrauma.RoundSummary.CreateReputationInfoPanel(parent, campaignMode) end

---@param gameSession CS.Barotrauma.GameSession
---@param endMessage string
---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
---@param traitorResults CS.Barotrauma.TraitorManager.TraitorResults | nil
---@return CS.Barotrauma.GUIFrame
function CS.Barotrauma.RoundSummary.CreateSummaryFrame(gameSession, endMessage, transitionType, traitorResults) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param traitorResults CS.Barotrauma.TraitorManager.TraitorResults
---@param iconAnimDelay number
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.RoundSummary.CreateTraitorInfoPanel(parent, traitorResults, iconAnimDelay) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param normalizedReputation number
---@param minReputation number
---@param maxReputation number
function CS.Barotrauma.RoundSummary.DrawReputationBar(sb, rect, normalizedReputation, minReputation, maxReputation) end

---@private
---@param gameOver boolean
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@param elapsedWorldSteps integer
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.RoundSummary.GetHeaderText(gameOver, transitionType, elapsedWorldSteps) end

---@param success boolean
---@param missionIcon CS.Barotrauma.GUIImage
---@param delay? number
function CS.Barotrauma.RoundSummary.UpdateMissionStateIcon(success, missionIcon, delay) end

---@class CS.Barotrauma.RoundSummaryScreen: CS.Barotrauma.Screen
---@field LoadException CS.System.Exception
---@field private backgroundSprite CS.Barotrauma.Sprite
---@field private loadText CS.Barotrauma.LocalizedString
---@field private prevGuiElementParent CS.Barotrauma.RectTransform
---@field private roundSummary CS.Barotrauma.RoundSummary
---@overload fun(): CS.Barotrauma.RoundSummaryScreen
CS.Barotrauma.RoundSummaryScreen = {}

function CS.Barotrauma.RoundSummaryScreen.Deselect() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.RoundSummaryScreen.Draw(deltaTime, graphics, spriteBatch) end

---@param backgroundSprite CS.Barotrauma.Sprite
---@param roundSummary CS.Barotrauma.RoundSummary
---@return CS.Barotrauma.RoundSummaryScreen
function CS.Barotrauma.RoundSummaryScreen.Select(backgroundSprite, roundSummary) end

---@param deltaTime number
function CS.Barotrauma.RoundSummaryScreen.Update(deltaTime) end

---@class CS.Barotrauma.RuinConfigFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.RuinGeneration.RuinGenerationParams>
---@field protected Prefabs fun(): CS.Barotrauma.RuinGeneration.RuinGenerationParams
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.RuinConfigFile
CS.Barotrauma.RuinConfigFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.RuinGeneration.RuinGenerationParams
function CS.Barotrauma.RuinConfigFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.RuinConfigFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.RuinConfigFile.MatchesSingular(identifier) end

---@deprecated
---@class CS.Barotrauma.RunConfig
---@field AutoGenerated boolean
---@field Client string
---@field Dependencies CS.Barotrauma.RunConfig.Dependency[]
---@field Server string
---@field UseInternalAssemblyName boolean
---@field UseNonPublicizedAssemblies boolean
---@overload fun(): CS.Barotrauma.RunConfig
---@overload fun(autoGenerated: boolean): CS.Barotrauma.RunConfig
CS.Barotrauma.RunConfig = {}

---@return boolean
function CS.Barotrauma.RunConfig.IsForced() end

---@return boolean
function CS.Barotrauma.RunConfig.IsForcedOrStandard() end

---@return boolean
function CS.Barotrauma.RunConfig.IsStandard() end

---@return CS.Barotrauma.RunConfig
function CS.Barotrauma.RunConfig.Sanitize() end

---@class CS.Barotrauma.RunConfig.Dependency
---@field PackageName string
---@field SteamWorkshopId string
---@overload fun(): CS.Barotrauma.RunConfig.Dependency
CS.Barotrauma.RunConfig.Dependency = {}

---@enum CS.Barotrauma.RunState
CS.Barotrauma.RunState = {
    Unloaded = 0,
    LoadedNoExec = 1,
    Running = 2,
}

---@class CS.Barotrauma.SalvageMission: CS.Barotrauma.Mission
---@field AnyTargetNeedsToBeRetrievedToSub boolean
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field HudIconTargets fun(): CS.Barotrauma.Entity
---@field RequiresSpecificWreck boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
--- Message displayed when all targets have been retrieved.
---@field private allRetrievedMessage CS.Barotrauma.LocalizedString
--- Message displayed when at least one of the targets is retrieved, but the mission is not complete yet.
---@field private partiallyRetrievedMessage CS.Barotrauma.LocalizedString
---@field private pickedUpMessage CS.Barotrauma.LocalizedString
--- What percentage of targets need to be retrieved for the mission to complete (0.0 - 1.0). Defaults to 0.98.
---@field private requiredDeliveryAmount number
---@field private rng CS.Barotrauma.MTRandom
---@field private targets CS.Barotrauma.SalvageMission.Target[]
---@field private wreckTags CS.Barotrauma.Identifier[]
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.SalvageMission
CS.Barotrauma.SalvageMission = {}

---@param levelData CS.Barotrauma.LevelData
function CS.Barotrauma.SalvageMission.AdjustLevelData(levelData) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.SalvageMission.ClientRead(msg) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.SalvageMission.ClientReadInitial(msg) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.SalvageMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.SalvageMission.EndMissionSpecific(completed) end

---@private
---@param targetElement CS.Barotrauma.ContentXElement
---@return integer
function CS.Barotrauma.SalvageMission.GetAmount(targetElement) end

---@private
---@param tags CS.Barotrauma.Identifier[]
---@param levelData CS.Barotrauma.LevelData
---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SalvageMission.GetRandomWreckByTags(tags, levelData) end

---@private
---@param message CS.Barotrauma.LocalizedString
---@return nil
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.SalvageMission.HandleMessage(message) end

---@private
---@param sub CS.Barotrauma.Submarine
---@param spawnPosType CS.Barotrauma.Level.PositionType
---@return boolean
function CS.Barotrauma.SalvageMission.IsValidSubmarine(sub, spawnPosType) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parentTarget CS.Barotrauma.SalvageMission.Target
function CS.Barotrauma.SalvageMission.LoadTarget(element, parentTarget) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.SalvageMission.StartMissionSpecific(level) end

---@private
function CS.Barotrauma.SalvageMission.TryShowPickedUpMessage() end

---@private
function CS.Barotrauma.SalvageMission.TryShowRetrievedMessage() end

---@protected
---@param deltaTime number
function CS.Barotrauma.SalvageMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.SalvageMission.Target
---@field Retrieved boolean
---@field State CS.Barotrauma.SalvageMission.Target.RetrievalState
---@field AllowContinueBeforeRetrieved boolean
---@field ContainerTag CS.Barotrauma.Identifier
---@field ExistingItemTag CS.Barotrauma.Identifier
---@field HideLabelAfterRetrieved boolean
---@field HideLabelWhenFound boolean
---@field HideLabelWhenNotFound boolean
---@field Interacted boolean
---@field Item CS.Barotrauma.Item
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field OriginalContainer CS.Barotrauma.Item
---@field ParentTarget CS.Barotrauma.SalvageMission.Target
---@field PlacingInsideParentTargetFailed boolean
---@field PointToSub boolean
---@field RemoveItem boolean
---@field RequireInsideOriginalContainer boolean
---@field RequiredRetrievalState CS.Barotrauma.SalvageMission.Target.RetrievalState
---@field SonarLabel CS.Barotrauma.LocalizedString
---@field SpawnPositionType CS.Barotrauma.Level.PositionType
---@field StatusEffects CS.Barotrauma.StatusEffect[][]
---@field private mission CS.Barotrauma.SalvageMission
---@field private state CS.Barotrauma.SalvageMission.Target.RetrievalState
---@overload fun(element: CS.Barotrauma.ContentXElement, mission: CS.Barotrauma.SalvageMission, parentTarget: CS.Barotrauma.SalvageMission.Target): CS.Barotrauma.SalvageMission.Target
CS.Barotrauma.SalvageMission.Target = {}

---@private
function CS.Barotrauma.SalvageMission.Target.OnTargetPickedUp() end

---@private
function CS.Barotrauma.SalvageMission.Target.OnTargetRetrieved() end

function CS.Barotrauma.SalvageMission.Target.Reset() end

---@enum CS.Barotrauma.SalvageMission.Target.RetrievalState
CS.Barotrauma.SalvageMission.Target.RetrievalState = {
    None = 0,
    Interact = 1,
    PickedUp = 2,
    RetrievedToSub = 3,
}

---@class CS.Barotrauma.SaveUtil.BackupIndexData
---@field Index integer
---@field LevelType CS.Barotrauma.LevelData.LevelType
---@field LocationNameFormatIndex integer
---@field LocationNameIdentifier CS.Barotrauma.Identifier
---@field LocationType CS.Barotrauma.Identifier
---@field SaveTime CS.Barotrauma.SerializableDateTime
---@overload fun(Index: integer, LocationNameIdentifier: CS.Barotrauma.Identifier, LocationNameFormatIndex: integer, LocationType: CS.Barotrauma.Identifier, LevelType: CS.Barotrauma.LevelData.LevelType, SaveTime: CS.Barotrauma.SerializableDateTime): CS.Barotrauma.SaveUtil.BackupIndexData
CS.Barotrauma.SaveUtil.BackupIndexData = {}

---@class CS.Barotrauma.SavedStatValue
---@field RemoveOnDeath boolean
---@field StatIdentifier CS.Barotrauma.Identifier
---@field StatValue number
---@overload fun(statIdentifier: CS.Barotrauma.Identifier, value: number, removeOnDeath: boolean): CS.Barotrauma.SavedStatValue
CS.Barotrauma.SavedStatValue = {}

---@class CS.Barotrauma.ScalableFont
---@field DynamicLoading boolean
---@field LineHeight number
---@field Size integer
---@field SpeciallyHandledCharCategory CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
---@field ForceUpperCase boolean
--- Base character used to shift all other characters downwards when rendering. Defaults to T.
---@field private baseChar integer
---@field private baseHeight integer
--- Character ranges between each even element with their corresponding odd element. Default is 0x20 to 0xFFFF.
---@field private charRanges integer[]
---@field private currentDynamicAtlasCoords CS.Microsoft.Xna.Framework.Vector2
---@field private currentDynamicAtlasNextY integer
---@field private currentDynamicPixelBuffer integer[]
---@field private face CS.SharpFont.Face
---@field private filename string
---@field private graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@field private iconFont CS.Barotrauma.ScalableFont
---@field private rwl CS.System.Threading.ReaderWriterLockSlim
---@field private size integer
---@field private texCoords table<integer, CS.Barotrauma.ScalableFont.GlyphData>
--- Texture dimensions. Default is 1024x1024.
---@field private texDims integer
---@field private textures CS.Microsoft.Xna.Framework.Graphics.Texture2D[]
---@field private FontList CS.Barotrauma.ScalableFont[]
---@field private Lib CS.SharpFont.Library
---@field private globalMutex any
---@field private quadVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@overload fun(element: CS.Barotrauma.ContentXElement, defaultSize?: integer, gd: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, charRanges: integer[], baseChar?: integer): CS.Barotrauma.ScalableFont
---@overload fun(filename: string, size: integer, gd: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, dynamicLoading?: boolean, iconFont: CS.Barotrauma.ScalableFont, charRanges: integer[], baseChar?: integer, speciallyHandledCharCategory?: CS.Barotrauma.TextManager.SpeciallyHandledCharCategory): CS.Barotrauma.ScalableFont
CS.Barotrauma.ScalableFont = {}

---@private
---@param text string
---@param forceUpperCase CS.Barotrauma.ForceUpperCase
---@return string
function CS.Barotrauma.ScalableFont.ApplyUpperCase(text, forceUpperCase) end

function CS.Barotrauma.ScalableFont.Dispose() end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param italics boolean
---@param gd CS.Barotrauma.ScalableFont.GlyphData
---@param currentPos CS.Microsoft.Xna.Framework.Vector2
---@param scale? number
function CS.Barotrauma.ScalableFont.DrawChar(sb, italics, gd, currentPos, scale) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param text string
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param forceUpperCase? CS.Barotrauma.ForceUpperCase
---@param italics? boolean
---@param strikethrough CS.Barotrauma.Strikethrough | nil
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, se: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil))
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: number, se: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil))
function CS.Barotrauma.ScalableFont.DrawString(sb, text, position, color, forceUpperCase, italics, strikethrough) end

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param text string
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param rotation number
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param scale number
---@param se CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@param layerDepth number
---@param richTextData CS.Barotrauma.RichTextData[] | nil
---@param rtdOffset? integer
---@param alignment? CS.Barotrauma.Alignment
---@param forceUpperCase? CS.Barotrauma.ForceUpperCase
---@param strikethrough CS.Barotrauma.Strikethrough | nil
---@return nil
---@return CS.Barotrauma.RichTextData[] | nil
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, se: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number, richTextData: (CS.Barotrauma.RichTextData[] | nil), rtdOffset?: integer, alignment?: CS.Barotrauma.Alignment, forceUpperCase?: CS.Barotrauma.ForceUpperCase, strikethrough: (CS.Barotrauma.Strikethrough | nil)): nil, CS.Barotrauma.RichTextData[] | nil
function CS.Barotrauma.ScalableFont.DrawStringWithColors(sb, text, position, color, rotation, origin, scale, se, layerDepth, richTextData, rtdOffset, alignment, forceUpperCase, strikethrough) end

---@private
---@param gd CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param character integer
---@overload fun(gd: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, str: string)
---@overload fun(gd: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, characters: (fun(): integer))
function CS.Barotrauma.ScalableFont.DynamicRenderAtlas(gd, character) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
function CS.Barotrauma.ScalableFont.ExtractShccFromXElement(element) end

---@private
---@param charIndex integer
---@return CS.Barotrauma.ScalableFont.GlyphData
function CS.Barotrauma.ScalableFont.GetGlyphData(charIndex) end

---@param c string
---@return CS.System.ValueTuple<CS.Barotrauma.ScalableFont.GlyphData, CS.Microsoft.Xna.Framework.Graphics.Texture2D>
function CS.Barotrauma.ScalableFont.GetGlyphDataAndTextureForChar(c) end

---@param filePath string
---@param charRange CS.Barotrauma.Range<integer>
---@return table<CS.Barotrauma.Identifier, integer>
function CS.Barotrauma.ScalableFont.GetGlyphNamesForFont(filePath, charRange) end

---@private
---@param text string
---@param advanceUnit CS.Microsoft.Xna.Framework.Vector2
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@param alignment CS.Barotrauma.Alignment
---@param i integer
---@param lineWidth number
---@param currentLineOffset CS.Microsoft.Xna.Framework.Vector2
---@param lineNum integer
---@param currentPos CS.Microsoft.Xna.Framework.Vector2
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return number
---@return CS.Microsoft.Xna.Framework.Vector2
---@return integer
---@return CS.Microsoft.Xna.Framework.Vector2
---@return integer
---@return boolean
function CS.Barotrauma.ScalableFont.HandleNewLineAndAlignment(text, advanceUnit, position, scale, alignment, i, lineWidth, currentLineOffset, lineNum, currentPos) end

---@param c string
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ScalableFont.MeasureChar(c) end

---@param str CS.Barotrauma.LocalizedString
---@param removeExtraSpacing? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(text: string, removeExtraSpacing?: boolean): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ScalableFont.MeasureString(str, removeExtraSpacing) end

--- Renders the font into at least one texture atlas, which is simply a collection of all glyphs in the ranges defined by charRanges. Don't call this too often or with very large sizes.
---@private
---@param gd CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
function CS.Barotrauma.ScalableFont.RenderAtlas(gd) end

---@param text string
---@param width number
---@return string
---@overload fun(text: string, width: number): string, CS.Microsoft.Xna.Framework.Vector2[]
---@overload fun(text: string, width: number, requestCharPos: integer): string, CS.Microsoft.Xna.Framework.Vector2
---@overload fun(text: string, width: number, requestCharPos: integer, returnAllCharPositions: boolean): string, CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.ScalableFont.WrapText(text, width) end

---@class CS.Barotrauma.ScalableFont.GlyphData
---@field Advance number
---@field DrawOffset CS.Microsoft.Xna.Framework.Vector2
---@field TexCoords CS.Microsoft.Xna.Framework.Rectangle
---@field TexIndex integer
---@overload fun(TexIndex?: integer, DrawOffset: CS.Microsoft.Xna.Framework.Vector2, Advance?: number, TexCoords: CS.Microsoft.Xna.Framework.Rectangle): CS.Barotrauma.ScalableFont.GlyphData
CS.Barotrauma.ScalableFont.GlyphData = {}

---@enum CS.Barotrauma.ScaleBasis
CS.Barotrauma.ScaleBasis = {
    Normal = 0,
    BothWidth = 1,
    BothHeight = 2,
    Smallest = 3,
    Largest = 4,
}

---@class CS.Barotrauma.ScanMission: CS.Barotrauma.Mission
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field HudIconTargets fun(): CS.Barotrauma.Entity
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field private TargetRuin CS.Barotrauma.RuinGeneration.Ruin
---@field private inventorySlotIndices table<CS.Barotrauma.Item, integer>
---@field private itemConfig CS.Barotrauma.ContentXElement
---@field private minTargetDistance number
---@field private newTargetsScanned fun(): CS.Barotrauma.WayPoint
---@field private parentInventoryIDs table<CS.Barotrauma.Item, integer>
---@field private parentItemContainerIndices table<CS.Barotrauma.Item, integer>
---@field private scanTargets table<CS.Barotrauma.WayPoint, boolean>
---@field private scanners CS.Barotrauma.Items.Components.Scanner[]
---@field private startingItems CS.Barotrauma.Item[]
---@field private totalTargetsToScan integer
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.ScanMission
CS.Barotrauma.ScanMission = {}

---@private
---@return boolean
function CS.Barotrauma.ScanMission.AllTargetsScanned() end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.ScanMission.ClientRead(msg) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.ScanMission.ClientReadInitial(msg) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.ScanMission.ClientReadScanTargetStatus(msg) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.ScanMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.ScanMission.EndMissionSpecific(completed) end

---@private
function CS.Barotrauma.ScanMission.GetScanners() end

---@private
---@param scanner CS.Barotrauma.Items.Components.Scanner
---@param scanStatus CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.WayPoint, boolean>
---@param scanRadiusSquared number
---@return boolean
function CS.Barotrauma.ScanMission.IsValidScanPosition(scanner, scanStatus, scanRadiusSquared) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param parent CS.Barotrauma.Item
function CS.Barotrauma.ScanMission.LoadItem(element, parent) end

---@protected
---@param previousState integer
function CS.Barotrauma.ScanMission.MissionStateChanged(previousState) end

---@private
---@param scanner CS.Barotrauma.Items.Components.Scanner
function CS.Barotrauma.ScanMission.OnScanCompleted(scanner) end

---@private
---@param scanner CS.Barotrauma.Items.Components.Scanner
function CS.Barotrauma.ScanMission.OnScanStarted(scanner) end

---@private
function CS.Barotrauma.ScanMission.Reset() end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.ScanMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.ScanMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.Screen
---@field Cam CS.Barotrauma.Camera
---@field IsEditor boolean
---@field Selected CS.Barotrauma.Screen
---@field Frame CS.Barotrauma.GUIFrame
CS.Barotrauma.Screen = {}

--- By default, submits the screen's main GUIFrame and, if requested upon construction, the social drawer, to the GUI update list.
function CS.Barotrauma.Screen.AddToGUIUpdateList() end

---@param from CS.Microsoft.Xna.Framework.Color
---@param to CS.Microsoft.Xna.Framework.Color
---@param duration number
---@param ignorePausing? boolean
function CS.Barotrauma.Screen.ColorFade(from, to, duration, ignorePausing) end

function CS.Barotrauma.Screen.Deselect() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Screen.Draw(deltaTime, graphics, spriteBatch) end

---@param filePath string
---@param extension string
function CS.Barotrauma.Screen.OnFileDropped(filePath, extension) end

function CS.Barotrauma.Screen.Release() end

function CS.Barotrauma.Screen.Select() end

function CS.Barotrauma.Screen.SelectNull() end

---@param deltaTime number
function CS.Barotrauma.Screen.Update(deltaTime) end

---@private
---@param from CS.Microsoft.Xna.Framework.Color
---@param to CS.Microsoft.Xna.Framework.Color
---@param duration number
---@param ignorePausing? boolean
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Screen.UpdateColorFade(from, to, duration, ignorePausing) end

---@class CS.Barotrauma.ScriptedEvent: CS.Barotrauma.Event
---@field Actions CS.Barotrauma.EventAction[]
---@field CurrentActionIndex integer
---@field CurrentState CS.Barotrauma.ScriptedEvent.State
---@field protected NonActionChildElementNames fun(): CS.Barotrauma.Identifier
---@field Targets table<CS.Barotrauma.Identifier, CS.Barotrauma.Entity[]>
---@field OnRoundEndAction CS.Barotrauma.OnRoundEndAction
---@field OnStateChanged fun()
---@field RequireBeaconStation boolean
---@field RequiredDestinationFaction CS.Barotrauma.Identifier
---@field private cachedTargets table<CS.Barotrauma.Identifier, CS.Barotrauma.Entity[]>
---@field private currentState CS.Barotrauma.ScriptedEvent.State
--- How many targets were there when they were tagged for the first time? Can be used by some EventActions to check how many entities there are still left (e.g. how much of the initial cargo still exists)
---@field private initialAmounts table<CS.Barotrauma.Identifier, integer>
---@field private invalidateTargetCache boolean
---@field private newEntitySpawned boolean
---@field private prevBotCount integer
---@field private prevControlled CS.Barotrauma.Character
---@field private prevPlayerCount integer
---@field private requiredDestinationTypes CS.Barotrauma.Identifier[]
---@field private targetPredicates table<CS.Barotrauma.Identifier, CS.Barotrauma.ScriptedEvent.TargetPredicate[]>
---@field private nonActionChildElementNames fun(): CS.Barotrauma.Identifier
---@overload fun(prefab: CS.Barotrauma.EventPrefab, seed: integer): CS.Barotrauma.ScriptedEvent
CS.Barotrauma.ScriptedEvent = {}

---@param tag CS.Barotrauma.Identifier
---@param target CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.AddTarget(tag, target) end

---@param tag CS.Barotrauma.Identifier
---@param entityType CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType
---@param predicate fun(obj: CS.Barotrauma.Entity): boolean
function CS.Barotrauma.ScriptedEvent.AddTargetPredicate(tag, entityType, predicate) end

---@param entity CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.EntitySpawned(entity) end

function CS.Barotrauma.ScriptedEvent.Finish() end

--- Finds all actions in the ScriptedEvent using a depth-first search (recursively going through the subactions as well). Returns a list of tuples where the first value is the indentation level (or "how deep in the hierarchy") the action is.
---@return CS.System.ValueTuple<integer, CS.Barotrauma.EventAction>[]
function CS.Barotrauma.ScriptedEvent.GetAllActions() end

---@return string
function CS.Barotrauma.ScriptedEvent.GetDebugInfo() end

---@param tag CS.Barotrauma.Identifier
---@return integer
function CS.Barotrauma.ScriptedEvent.GetInitialTargetCount(tag) end

---@param tag CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.GetTargets(tag) end

---@param tag string
---@return string
function CS.Barotrauma.ScriptedEvent.GetTextForReplacementElement(tag) end

---@param originalEntity CS.Barotrauma.Entity
---@param newEntity CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.InheritTags(originalEntity, newEntity) end

function CS.Barotrauma.ScriptedEvent.InvalidateTargetCache() end

---@return boolean
function CS.Barotrauma.ScriptedEvent.LevelMeetsRequirements() end

---@private
---@return boolean
function CS.Barotrauma.ScriptedEvent.NeedsToRefreshCachedTargets() end

---@param tag CS.Barotrauma.Identifier
function CS.Barotrauma.ScriptedEvent.RemoveTag(tag) end

--- Removes a target added with Entity). NOTE: If the entity also matches the tag through a predicate, waypoint tag or outpost NPC tag, it's still found by Identifier).
---@param tag CS.Barotrauma.Identifier
---@param target CS.Barotrauma.Entity
function CS.Barotrauma.ScriptedEvent.RemoveTarget(tag, target) end

---@param str CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ScriptedEvent.ReplaceVariablesInEventText(str) end

---@return string
function CS.Barotrauma.ScriptedEvent.ToString() end

---@param deltaTime number
function CS.Barotrauma.ScriptedEvent.Update(deltaTime) end

---@enum CS.Barotrauma.ScriptedEvent.State
CS.Barotrauma.ScriptedEvent.State = {
    Incomplete = 0,
    Completed = 1,
    Failed = 2,
}

---@class CS.Barotrauma.ScriptedEvent.TargetPredicate
---@field Predicate fun(obj: CS.Barotrauma.Entity): boolean
---@field Type CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType
---@overload fun(original: CS.Barotrauma.ScriptedEvent.TargetPredicate): CS.Barotrauma.ScriptedEvent.TargetPredicate
---@overload fun(Type: CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType, Predicate: (fun(obj: CS.Barotrauma.Entity): boolean)): CS.Barotrauma.ScriptedEvent.TargetPredicate
CS.Barotrauma.ScriptedEvent.TargetPredicate = {}

---@enum CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType
CS.Barotrauma.ScriptedEvent.TargetPredicate.EntityType = {
    Character = 0,
    Hull = 1,
    Item = 2,
    Structure = 3,
    Submarine = 4,
}

---@enum CS.Barotrauma.SelectedSubType
CS.Barotrauma.SelectedSubType = {
    Shuttle = 0,
    Sub = 1,
    EnemySub = 2,
}

--- DateTime wrapper that tries to offer a reliable string representation that's also human-friendly
---@class CS.Barotrauma.SerializableDateTime
---@field LocalNow CS.Barotrauma.SerializableDateTime
---@field Ticks integer
---@field UtcNow CS.Barotrauma.SerializableDateTime
---@field TimeZone CS.Barotrauma.SerializableTimeZone
---@field private value CS.System.DateTime
---@operator add(CS.System.TimeSpan): CS.Barotrauma.SerializableDateTime
---@operator sub(CS.System.TimeSpan): CS.Barotrauma.SerializableDateTime
---@operator sub(CS.Barotrauma.SerializableDateTime): CS.System.TimeSpan
---@overload fun(value: CS.System.DateTime): CS.Barotrauma.SerializableDateTime
---@overload fun(value: CS.System.DateTime, timeZone: CS.Barotrauma.SerializableTimeZone): CS.Barotrauma.SerializableDateTime
CS.Barotrauma.SerializableDateTime = {}

---@param other CS.Barotrauma.SerializableDateTime
---@return integer
function CS.Barotrauma.SerializableDateTime.CompareTo(other) end

---@param other CS.Barotrauma.SerializableDateTime
---@return boolean
---@overload fun(obj: any): boolean
function CS.Barotrauma.SerializableDateTime.Equals(other) end

---@param unixTime integer
---@return CS.Barotrauma.SerializableDateTime
function CS.Barotrauma.SerializableDateTime.FromLocalUnixTime(unixTime) end

---@param unixTime integer
---@return CS.Barotrauma.SerializableDateTime
function CS.Barotrauma.SerializableDateTime.FromUtcUnixTime(unixTime) end

---@return integer
function CS.Barotrauma.SerializableDateTime.GetHashCode() end

---@private
---@param ... CS.System.ValueTuple<integer, string>
---@return string
function CS.Barotrauma.SerializableDateTime.MakeString(...) end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
function CS.Barotrauma.SerializableDateTime.Parse(str) end

---@return CS.Barotrauma.SerializableDateTime
function CS.Barotrauma.SerializableDateTime.ToLocal() end

---@return string
function CS.Barotrauma.SerializableDateTime.ToLocalUserString() end

---@return CS.System.DateTime
function CS.Barotrauma.SerializableDateTime.ToLocalValue() end

---@return string
function CS.Barotrauma.SerializableDateTime.ToString() end

---@return integer
function CS.Barotrauma.SerializableDateTime.ToUnixTime() end

---@return CS.Barotrauma.SerializableDateTime
function CS.Barotrauma.SerializableDateTime.ToUtc() end

---@return CS.System.DateTime
function CS.Barotrauma.SerializableDateTime.ToUtcValue() end

---@private
---@param kind CS.System.DateTimeKind
---@return CS.System.DateTime
function CS.Barotrauma.SerializableDateTime.UnixEpoch(kind) end

---@class CS.Barotrauma.SerializableEntityEditor: CS.Barotrauma.GUIComponent
---@field ContentCount integer
---@field ContentHeight integer
--- Holds the references to the input fields.
---@field Fields table<CS.Barotrauma.Identifier, CS.Barotrauma.GUIComponent[]>
---@field Readonly boolean
---@field private dimOutDefaultValues boolean
---@field private elementHeight integer
---@field private inputFieldWidth number
---@field private isReadonly boolean
---@field private largeInputFieldWidth number
---@field private layoutGroup CS.Barotrauma.GUILayoutGroup
---@field private refresh fun()
---@field CommandBuffer CS.System.Tuple<CS.Barotrauma.SerializableProperty, CS.Barotrauma.PropertyCommand>
---@field LockEditing boolean
---@field NextCommandPush CS.System.DateTime
---@field PropertyChangesActive boolean
---@overload fun(parent: CS.Barotrauma.RectTransform, entity: CS.Barotrauma.ISerializableEntity, inGame: boolean, showName: boolean, style?: string, elementHeight?: integer, titleFont: CS.Barotrauma.GUIFont, dimOutDefaultValues?: boolean): CS.Barotrauma.SerializableEntityEditor
---@overload fun(parent: CS.Barotrauma.RectTransform, entity: CS.Barotrauma.ISerializableEntity, properties: (fun(): CS.Barotrauma.SerializableProperty), showName: boolean, style?: string, elementHeight?: integer, titleFont: CS.Barotrauma.GUIFont, dimOutDefaultValues?: boolean): CS.Barotrauma.SerializableEntityEditor
CS.Barotrauma.SerializableEntityEditor = {}

---@param component CS.Barotrauma.GUIComponent
---@param childIndex integer
function CS.Barotrauma.SerializableEntityEditor.AddCustomContent(component, childIndex) end

function CS.Barotrauma.SerializableEntityEditor.CommitCommandBuffer() end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value boolean
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateBoolField(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value CS.Microsoft.Xna.Framework.Color
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateColorField(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value any
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateEnumField(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value any
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateEnumFlagField(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value number
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateFloatField(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value integer
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateIntField(entity, property, value, displayName, toolTip) end

---@param property CS.Barotrauma.SerializableProperty
---@param entity CS.Barotrauma.ISerializableEntity
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateNewField(property, entity) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value CS.Microsoft.Xna.Framework.Point
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreatePointField(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value CS.Microsoft.Xna.Framework.Rectangle
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateRectangleField(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value string[]
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateStringArrayField(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value string
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateStringField(entity, property, value, displayName, toolTip) end

---@param textTag string
---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param textBox CS.Barotrauma.GUITextBox
function CS.Barotrauma.SerializableEntityEditor.CreateTextPicker(textTag, entity, property, textBox) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value CS.Microsoft.Xna.Framework.Vector2
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateVector2Field(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value CS.Microsoft.Xna.Framework.Vector3
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateVector3Field(entity, property, value, displayName, toolTip) end

---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value CS.Microsoft.Xna.Framework.Vector4
---@param displayName CS.Barotrauma.LocalizedString
---@param toolTip CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.SerializableEntityEditor.CreateVector4Field(entity, property, value, displayName, toolTip) end

---@private
---@param numberInput CS.Barotrauma.GUINumberInput
---@param getter fun(): number
function CS.Barotrauma.SerializableEntityEditor.HandleSetterValueTampering(numberInput, getter) end

---@param entity any
---@return boolean
function CS.Barotrauma.SerializableEntityEditor.IsEntityRemoved(entity) end

--- Sets common shared properties to all selected map entities in sub editor. Only works client side while in the sub editor and when parentObject is ItemComponent, Item or Structure.
---@private
---@param property CS.Barotrauma.SerializableProperty
---@param parentObject any
---@param value any
---@return table<CS.Barotrauma.ISerializableEntity, any>
function CS.Barotrauma.SerializableEntityEditor.MultiSetProperties(property, parentObject, value) end

function CS.Barotrauma.SerializableEntityEditor.Recalculate() end

function CS.Barotrauma.SerializableEntityEditor.RefreshValues() end

---@private
---@param property CS.Barotrauma.SerializableProperty
---@param entity any
---@param value any
---@return boolean
function CS.Barotrauma.SerializableEntityEditor.SetPropertyValue(property, entity, value) end

---@private
---@param entity CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
function CS.Barotrauma.SerializableEntityEditor.TrySendNetworkUpdate(entity, property) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param isSetToDefaultValue boolean
---@overload fun(property: CS.Barotrauma.SerializableProperty, parentObject: any, parentElement: CS.Barotrauma.GUIComponent)
function CS.Barotrauma.SerializableEntityEditor.UpdateTextColors(component, isSetToDefaultValue) end

---@param property CS.Barotrauma.SerializableProperty
---@param newValue any
---@param flash? boolean
function CS.Barotrauma.SerializableEntityEditor.UpdateValue(property, newValue, flash) end

---@class CS.Barotrauma.SerializableProperty
---@field Attributes CS.System.Attribute[]
---@field Name string
---@field OverridePrefabValues boolean
---@field PropertyInfo CS.System.Reflection.PropertyInfo
---@field PropertyType CS.System.Type
---@field private cachedProperties table<CS.System.Type, table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>>
---@field private supportedTypes table<CS.System.Type, string>
---@overload fun(property: CS.System.Reflection.PropertyInfo): CS.Barotrauma.SerializableProperty
CS.Barotrauma.SerializableProperty = {}

---@param obj any
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SerializableProperty.AdditionalDeserializeProperties(obj, element) end

---@param obj any
---@param element CS.System.Xml.Linq.XElement
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
function CS.Barotrauma.SerializableProperty.DeserializeProperties(obj, element) end

--- Deserializes a single named property on the given object from the XML element if a matching attribute exists, otherwise resets it to the default. Basically a singular version of XElement).
---@param obj any
---@param propertyName string
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SerializableProperty.DeserializeProperty(obj, propertyName, element) end

---@param parentObject any
---@return boolean
function CS.Barotrauma.SerializableProperty.GetBoolValue(parentObject) end

---@param parentObject any
---@return number
function CS.Barotrauma.SerializableProperty.GetFloatValue(parentObject) end

---@param obj any
---@return table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
function CS.Barotrauma.SerializableProperty.GetProperties(obj) end

---@param type CS.System.Type
---@return string
function CS.Barotrauma.SerializableProperty.GetSupportedTypeName(type) end

---@param parentObject any
---@return any
function CS.Barotrauma.SerializableProperty.GetValue(parentObject) end

---@private
---@param stringArrayValues string
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.SerializableProperty.ParseIdentifierArray(stringArrayValues) end

---@private
---@param stringArrayValues string
---@return string[]
function CS.Barotrauma.SerializableProperty.ParseStringArray(stringArrayValues) end

function CS.Barotrauma.SerializableProperty.PurgeCache() end

---@param obj CS.Barotrauma.ISerializableEntity
---@param element CS.System.Xml.Linq.XElement
---@param saveIfDefault? boolean
---@param ignoreEditable? boolean
function CS.Barotrauma.SerializableProperty.SerializeProperties(obj, element, saveIfDefault, ignoreEditable) end

---@param parentObject any
---@param val any
function CS.Barotrauma.SerializableProperty.SetValue(parentObject, val) end

--- Try getting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@return boolean
---@return boolean
function CS.Barotrauma.SerializableProperty.TryGetBoolValueWithoutReflection(parentObject) end

--- Try getting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@return boolean
---@return number
function CS.Barotrauma.SerializableProperty.TryGetFloatValueWithoutReflection(parentObject) end

--- Try getting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@return boolean
---@return string
function CS.Barotrauma.SerializableProperty.TryGetStringValueWithoutReflection(parentObject) end

--- Try getting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@return any
function CS.Barotrauma.SerializableProperty.TryGetValueWithoutReflection(parentObject) end

--- Try setting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@param value boolean
---@return boolean
function CS.Barotrauma.SerializableProperty.TrySetBoolValueWithoutReflection(parentObject, value) end

--- Try setting the values of some commonly used properties directly without reflection
---@private
---@param parentObject any
---@param value number
---@return boolean
function CS.Barotrauma.SerializableProperty.TrySetFloatValueWithoutReflection(parentObject, value) end

---@param parentObject any
---@param value string
---@return boolean
---@overload fun(parentObject: any, value: any): boolean
---@overload fun(parentObject: any, value: number): boolean
---@overload fun(parentObject: any, value: boolean): boolean
---@overload fun(parentObject: any, value: integer): boolean
function CS.Barotrauma.SerializableProperty.TrySetValue(parentObject, value) end

--- Upgrade the properties of an entity saved with an older version of the game. Properties that should be upgraded are defined using "Upgrade" elements in the config file. for example, would force the scale of the entity to 0.5 if it was saved with a version prior to 0.9.2.0. An upgrade can also target a specific component of an item, either by defining it inside the component: eg. or by naming the component inside the Upgrade element: eg. NOTE (especially for Holdable): Upgrades inside a component are applied while the component is loading, item-level ones only after all the components have loaded. Holdable caches the message and the required items while loading and then restores them when attached, so it has to be upgraded from inside the component.
---@param entity CS.Barotrauma.ISerializableEntity
---@param configElement CS.Barotrauma.ContentXElement
---@param savedVersion CS.System.Version
function CS.Barotrauma.SerializableProperty.UpgradeGameVersion(entity, configElement, savedVersion) end

---@generic T
---@param generic0 userdata
---@return T
function CS.Barotrauma.SerializableProperty.GetAttribute(generic0) end

---@class CS.Barotrauma.SerializableTimeZone
---@field LocalTimeZone CS.Barotrauma.SerializableTimeZone
--- Diff from UTC
---@field Value CS.System.TimeSpan
---@field private hours integer
---@field private minutes integer
---@field private sign string
---@overload fun(value: CS.System.TimeSpan): CS.Barotrauma.SerializableTimeZone
CS.Barotrauma.SerializableTimeZone = {}

---@param dateTime CS.System.DateTime
---@return CS.Barotrauma.SerializableTimeZone
function CS.Barotrauma.SerializableTimeZone.FromDateTime(dateTime) end

---@return integer
function CS.Barotrauma.SerializableTimeZone.GetHashCode() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.SerializableTimeZone>
function CS.Barotrauma.SerializableTimeZone.Parse(str) end

---@return string
function CS.Barotrauma.SerializableTimeZone.ToString() end

---@class CS.Barotrauma.ServerExecutableFile: CS.Barotrauma.OtherFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.ServerExecutableFile
CS.Barotrauma.ServerExecutableFile = {}

---@param path CS.Barotrauma.ContentPath
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.ServerExecutableFile.MutateContentPath(path) end

---@class CS.Barotrauma.ServerListScreen: CS.Barotrauma.Screen
---@field private AllLanguagesVisible boolean
---@field ClientNameBox CS.Barotrauma.GUITextBox
---@field private selectedTab CS.Barotrauma.ServerListScreen.TabEnum
---@field private _selectedTabBackingField CS.Barotrauma.ServerListScreen.TabEnum
---@field private currentServerDataRecvCallbackObj any
---@field private filterEmpty CS.Barotrauma.GUITickBox
---@field private filterFriendlyFireValue CS.Barotrauma.ServerListScreen.TernaryOption
---@field private filterFull CS.Barotrauma.GUITickBox
---@field private filterKarmaValue CS.Barotrauma.ServerListScreen.TernaryOption
---@field private filterModdedValue CS.Barotrauma.ServerListScreen.TernaryOption
---@field private filterOffensive CS.Barotrauma.GUITickBox
---@field private filterPassword CS.Barotrauma.GUITickBox
---@field private filterSameVersion CS.Barotrauma.GUITickBox
---@field private filterTickBoxes table<CS.Barotrauma.Identifier, CS.Barotrauma.GUITickBox>
---@field private filterTraitorValue CS.Barotrauma.ServerListScreen.TernaryOption
---@field private filterVoipValue CS.Barotrauma.ServerListScreen.TernaryOption
---@field private gameModeTickBoxes table<CS.Barotrauma.Identifier, CS.Barotrauma.GUITickBox>
---@field private joinButton CS.Barotrauma.GUIButton
---@field private labelHolder CS.Barotrauma.GUILayoutGroup
---@field private labelTexts CS.Barotrauma.GUITextBlock[]
---@field private languageDropdown CS.Barotrauma.GUIDropDown
---@field private lastRefreshTime CS.System.DateTime
---@field private loadingServerFilters boolean
---@field private menu CS.Barotrauma.GUIFrame
---@field private panelAnimator CS.Barotrauma.PanelAnimator
---@field private playStyleTickBoxes table<CS.Barotrauma.Identifier, CS.Barotrauma.GUITickBox>
---@field private scanServersButton CS.Barotrauma.GUIButton
---@field private searchBox CS.Barotrauma.GUITextBox
---@field private selectedServer CS.Barotrauma.Option<CS.Barotrauma.Networking.ServerInfo>
---@field private serverInfoStringCache table<string, string>
---@field private serverList CS.Barotrauma.GUIListBox
---@field private serverPreview CS.Barotrauma.GUIListBox
---@field private serverPreviewContainer CS.Barotrauma.GUIFrame
---@field private serverProvider CS.Barotrauma.ServerProvider
---@field private sortedAscending boolean
---@field private sortedBy CS.Barotrauma.ServerListScreen.ColumnLabel
---@field private spamServerCache fun(): string
---@field private tabs table<CS.Barotrauma.ServerListScreen.TabEnum, CS.Barotrauma.ServerListScreen.Tab>
---@field private ternaryFilters table<CS.Barotrauma.Identifier, CS.Barotrauma.GUIDropDown>
---@field private AllowedRefreshInterval CS.System.TimeSpan
---@field private columns table<CS.Barotrauma.ServerListScreen.ColumnLabel, CS.Barotrauma.ServerListScreen.Column>
---@field private confirmPopupMinSize CS.Microsoft.Xna.Framework.Point
---@field private confirmPopupSize CS.Microsoft.Xna.Framework.Vector2
---@field private sidebarWidth number
---@overload fun(): CS.Barotrauma.ServerListScreen
CS.Barotrauma.ServerListScreen = {}

---@private
---@param parent CS.Barotrauma.RectTransform
---@param elementHeight number
---@param tag CS.Barotrauma.Identifier
---@param valueSetter fun(obj: CS.Barotrauma.ServerListScreen.TernaryOption)
function CS.Barotrauma.ServerListScreen.AddTernaryFilter(parent, elementHeight, tag, valueSetter) end

---@param info CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.AddToFavoriteServers(info) end

function CS.Barotrauma.ServerListScreen.AddToGUIUpdateList() end

---@param info CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.AddToRecentServers(info) end

---@private
---@param serverInfo CS.Barotrauma.Networking.ServerInfo
---@param skipPing? boolean
function CS.Barotrauma.ServerListScreen.AddToServerList(serverInfo, skipPing) end

---@private
---@param sortBy CS.Barotrauma.ServerListScreen.ColumnLabel
---@param s1 CS.Barotrauma.Networking.ServerInfo
---@param s2 CS.Barotrauma.Networking.ServerInfo
---@param ascending boolean
---@return integer
function CS.Barotrauma.ServerListScreen.CompareServer(sortBy, s1, s2, ascending) end

---@private
---@param info CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.CreateContextMenu(info) end

---@param info CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.CreateFilterServerPrompt(info) end

---@param info CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.CreateReportPrompt(info) end

---@private
function CS.Barotrauma.ServerListScreen.CreateUI() end

function CS.Barotrauma.ServerListScreen.Deselect() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.ServerListScreen.Draw(deltaTime, graphics, spriteBatch) end

function CS.Barotrauma.ServerListScreen.FilterServers() end

---@private
---@param serverInfo CS.Barotrauma.Networking.ServerInfo
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.ServerListScreen.FindFrameMatchingServerInfo(serverInfo) end

---@private
---@async
---@return CS.System.Threading.Tasks.Task<string>
function CS.Barotrauma.ServerListScreen.GetDefaultUserName() end

---@private
---@param ping integer
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.ServerListScreen.GetPingTextColor(ping) end

function CS.Barotrauma.ServerListScreen.HideServerPreview() end

---@private
---@param serverInfo CS.Barotrauma.Networking.ServerInfo
---@param component CS.Barotrauma.GUIComponent
function CS.Barotrauma.ServerListScreen.InsertServer(serverInfo, component) end

---@param info CS.Barotrauma.Networking.ServerInfo
---@return boolean
function CS.Barotrauma.ServerListScreen.IsFavorite(info) end

---@param endpoints CS.Barotrauma.Networking.Endpoint[]
---@param serverName string
function CS.Barotrauma.ServerListScreen.JoinServer(endpoints, serverName) end

function CS.Barotrauma.ServerListScreen.LoadServerFilters() end

---@private
---@return CS.System.ValueTuple<fun(obj: CS.Barotrauma.Networking.ServerInfo), fun()>
function CS.Barotrauma.ServerListScreen.MakeServerQueryCallbacks() end

---@private
---@param userData CS.Barotrauma.ServerListScreen.MsgUserData
function CS.Barotrauma.ServerListScreen.PutMsgInServerList(userData) end

---@private
function CS.Barotrauma.ServerListScreen.RefreshServers() end

---@param info CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.RemoveFromFavoriteServers(info) end

---@private
---@overload fun(userData: CS.Barotrauma.ServerListScreen.MsgUserData)
function CS.Barotrauma.ServerListScreen.RemoveMsgFromServerList() end

---@private
---@param info CS.Barotrauma.Networking.ServerInfo
---@param reasons fun(): CS.Barotrauma.ServerListScreen.ReportReason
function CS.Barotrauma.ServerListScreen.ReportServer(info, reasons) end

function CS.Barotrauma.ServerListScreen.Select() end

---@private
function CS.Barotrauma.ServerListScreen.ServerQueryFinished() end

---@private
---@param serverInfo CS.Barotrauma.Networking.ServerInfo
---@return boolean
function CS.Barotrauma.ServerListScreen.ShouldShowServer(serverInfo) end

---@private
function CS.Barotrauma.ServerListScreen.ShowDirectJoinPrompt() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
---@overload fun(sortBy: CS.Barotrauma.ServerListScreen.ColumnLabel, toggle: boolean)
function CS.Barotrauma.ServerListScreen.SortList(button, obj) end

function CS.Barotrauma.ServerListScreen.StoreServerFilters() end

---@param deltaTime number
function CS.Barotrauma.ServerListScreen.Update(deltaTime) end

---@param serverInfo CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.UpdateOrAddServerInfo(serverInfo) end

---@private
---@param serverInfo CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.UpdateServerInfoUI(serverInfo) end

---@class CS.Barotrauma.ServerListScreen.Column
---@field Label CS.Barotrauma.ServerListScreen.ColumnLabel
---@field RelativeWidth number
---@overload fun(): CS.Barotrauma.ServerListScreen.Column
CS.Barotrauma.ServerListScreen.Column = {}

---@param ... CS.Barotrauma.ServerListScreen.Column
---@return CS.Barotrauma.ServerListScreen.Column[]
function CS.Barotrauma.ServerListScreen.Column.Normalize(...) end

---@enum CS.Barotrauma.ServerListScreen.ColumnLabel
CS.Barotrauma.ServerListScreen.ColumnLabel = {
    ServerListCompatible = 0,
    ServerListHasPassword = 1,
    ServerListName = 2,
    ServerListRoundStarted = 3,
    ServerListPlayers = 4,
    ServerListPing = 5,
}

---@enum CS.Barotrauma.ServerListScreen.MsgUserData
CS.Barotrauma.ServerListScreen.MsgUserData = {
    RefreshingServerList = 0,
    NoServers = 1,
    NoMatchingServers = 2,
}

---@enum CS.Barotrauma.ServerListScreen.ReportReason
CS.Barotrauma.ServerListScreen.ReportReason = {
    Spam = 0,
    Advertising = 1,
    Inappropriate = 2,
}

---@class CS.Barotrauma.ServerListScreen.Tab
---@field Servers fun(): CS.Barotrauma.Networking.ServerInfo
---@field Button CS.Barotrauma.GUIButton
---@field Storage string
---@field private servers CS.Barotrauma.Networking.ServerInfo[]
---@overload fun(tabEnum: CS.Barotrauma.ServerListScreen.TabEnum, serverListScreen: CS.Barotrauma.ServerListScreen, tabber: CS.Barotrauma.GUILayoutGroup, storage: string): CS.Barotrauma.ServerListScreen.Tab
CS.Barotrauma.ServerListScreen.Tab = {}

---@param info CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.ServerListScreen.Tab.AddOrUpdate(info) end

function CS.Barotrauma.ServerListScreen.Tab.Clear() end

---@param info CS.Barotrauma.Networking.ServerInfo
---@return boolean
function CS.Barotrauma.ServerListScreen.Tab.Contains(info) end

function CS.Barotrauma.ServerListScreen.Tab.Reload() end

---@param info CS.Barotrauma.Networking.ServerInfo
---@return boolean
function CS.Barotrauma.ServerListScreen.Tab.Remove(info) end

function CS.Barotrauma.ServerListScreen.Tab.Save() end

---@enum CS.Barotrauma.ServerListScreen.TabEnum
CS.Barotrauma.ServerListScreen.TabEnum = {
    All = 0,
    Favorites = 1,
    Recent = 2,
}

---@enum CS.Barotrauma.ServerListScreen.TernaryOption
CS.Barotrauma.ServerListScreen.TernaryOption = {
    Any = 0,
    Enabled = 1,
    Disabled = 2,
}

---@class CS.Barotrauma.ServerMsgLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private loadedSuccessfully CS.Barotrauma.LocalizedString.LoadedSuccessfully
---@field private messageSplit string[]
---@field private serverMessage string
---@field private messageFormatters table<CS.Barotrauma.Identifier, fun(arg: string): string>
---@field private reFormattedMessage CS.System.Text.RegularExpressions.Regex
---@field private reReplacedMessage CS.System.Text.RegularExpressions.Regex
---@field private serverMessageCharacters fun(): string
---@operator len: integer
---@overload fun(serverMsg: string): CS.Barotrauma.ServerMsgLString
CS.Barotrauma.ServerMsgLString = {}

---@private
---@param message string
---@return boolean
function CS.Barotrauma.ServerMsgLString.IsServerMessageWithVariables(message) end

function CS.Barotrauma.ServerMsgLString.RetrieveValue() end

---@class CS.Barotrauma.ServerProvider
CS.Barotrauma.ServerProvider = {}

function CS.Barotrauma.ServerProvider.Cancel() end

---@param onServerDataReceived fun(obj: CS.Barotrauma.Networking.ServerInfo)
---@param onQueryCompleted fun()
function CS.Barotrauma.ServerProvider.RetrieveServers(onServerDataReceived, onQueryCompleted) end

---@protected
---@param action fun(obj: CS.Barotrauma.Networking.ServerInfo)
---@param onQueryCompleted fun()
function CS.Barotrauma.ServerProvider.RetrieveServersImpl(action, onQueryCompleted) end

---@enum CS.Barotrauma.SetDataAction.OperationType
CS.Barotrauma.SetDataAction.OperationType = {
    Set = 0,
    Multiply = 1,
    Add = 2,
}

--- Sets the state of the event.
---@class CS.Barotrauma.SetEventStateAction: CS.Barotrauma.EventAction
---@field State CS.Barotrauma.ScriptedEvent.State
---@field TargetTag CS.Barotrauma.Identifier
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SetEventStateAction
CS.Barotrauma.SetEventStateAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.SetEventStateAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.SetEventStateAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.SetEventStateAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.SetEventStateAction.Update(deltaTime) end

---@class CS.Barotrauma.SettingsMenu
---@field CurrentTab CS.Barotrauma.SettingsMenu.Tab
---@field Instance CS.Barotrauma.SettingsMenu
---@field WorkshopMenu CS.Barotrauma.Steam.WorkshopMenu
---@field private bottom CS.Barotrauma.GUILayoutGroup
---@field private contentFrame CS.Barotrauma.GUIFrame
---@field private inputBoxSelectedThisFrame boolean
---@field private inputButtonValueNameGetters table<CS.Barotrauma.GUIButton, fun(): CS.Barotrauma.LocalizedString>
---@field private mainFrame CS.Barotrauma.GUIFrame
---@field private tabContents table<CS.Barotrauma.SettingsMenu.Tab, CS.System.ValueTuple<CS.Barotrauma.GUIButton, CS.Barotrauma.GUIFrame>>
---@field private tabber CS.Barotrauma.GUILayoutGroup
---@field private unsavedConfig CS.Barotrauma.GameSettings.Config
---@field private LegacyInputTypes fun(): CS.Barotrauma.InputType
---@overload fun(mainParent: CS.Barotrauma.RectTransform, setConfig: CS.Barotrauma.GameSettings.Config): CS.Barotrauma.SettingsMenu
CS.Barotrauma.SettingsMenu = {}

---@private
---@param tab CS.Barotrauma.SettingsMenu.Tab
---@param content CS.Barotrauma.GUIFrame
function CS.Barotrauma.SettingsMenu.AddButtonToTabber(tab, content) end

function CS.Barotrauma.SettingsMenu.ApplyInstalledModChanges() end

function CS.Barotrauma.SettingsMenu.Close() end

---@param mainParent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.SettingsMenu
function CS.Barotrauma.SettingsMenu.Create(mainParent) end

---@param refresh? boolean
function CS.Barotrauma.SettingsMenu.CreateAudioAndVCTab(refresh) end

---@private
function CS.Barotrauma.SettingsMenu.CreateBottomButtons() end

---@private
---@param parent CS.Barotrauma.GUIFrame
---@return CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.SettingsMenu.CreateCenterLayout(parent) end

---@private
function CS.Barotrauma.SettingsMenu.CreateControlsTab() end

---@private
function CS.Barotrauma.SettingsMenu.CreateDlcTab() end

---@private
function CS.Barotrauma.SettingsMenu.CreateGameplayTab() end

---@private
function CS.Barotrauma.SettingsMenu.CreateGraphicsTab() end

---@private
---@return nil
---@return CS.Barotrauma.Steam.WorkshopMenu
function CS.Barotrauma.SettingsMenu.CreateModsTab() end

---@private
---@param tab CS.Barotrauma.SettingsMenu.Tab
---@return CS.Barotrauma.GUIFrame
function CS.Barotrauma.SettingsMenu.CreateNewContentFrame(tab) end

---@private
---@param parent CS.Barotrauma.GUIFrame
---@param split? boolean
---@return CS.System.ValueTuple<CS.Barotrauma.GUILayoutGroup, CS.Barotrauma.GUILayoutGroup>
function CS.Barotrauma.SettingsMenu.CreateSidebars(parent, split) end

---@private
---@return boolean
function CS.Barotrauma.SettingsMenu.CurrentDeviceMismatchesDisplayed() end

---@private
---@param listSpecifier integer
---@param defaultSpecifier integer
---@param current string
---@return nil
---@return fun(): string
---@return string
function CS.Barotrauma.SettingsMenu.GetAudioDevices(listSpecifier, defaultSpecifier, current) end

---@private
---@param message string
---@return integer
function CS.Barotrauma.SettingsMenu.HandleAlErrors(message) end

--- Checks if there are any unsaved changes in settings or the mod list.
---@private
---@return boolean
function CS.Barotrauma.SettingsMenu.HasUnsavedChanges() end

---@private
---@param savedDeviceName string
---@param deviceType integer
---@return boolean
function CS.Barotrauma.SettingsMenu.IsCurrentDevice(savedDeviceName, deviceType) end

---@private
---@param parent CS.Barotrauma.GUILayoutGroup
---@param str CS.Barotrauma.LocalizedString
---@param font CS.Barotrauma.GUIFont
---@return CS.Barotrauma.GUITextBlock
function CS.Barotrauma.SettingsMenu.Label(parent, str, font) end

---@private
---@param parent CS.Barotrauma.GUILayoutGroup
---@return CS.Barotrauma.RectTransform
function CS.Barotrauma.SettingsMenu.NewItemRectT(parent) end

---@private
---@param id CS.Steamworks.AppId
function CS.Barotrauma.SettingsMenu.OnDlcInstalled(id) end

---@private
---@param v number
---@return string
function CS.Barotrauma.SettingsMenu.Percentage(v) end

---@param dontAddSettings? boolean
---@param shouldNotifySettings? boolean
function CS.Barotrauma.SettingsMenu.RecreateModSettingsTab(dontAddSettings, shouldNotifySettings) end

function CS.Barotrauma.SettingsMenu.RefreshDlcTab() end

--- Refreshes the settings menu with the current config data, used to prevent the settings menu from overwritting settings applied elsewhere while the settings menu is open, since the settings menu will keep the old values saved until it's opened again.
function CS.Barotrauma.SettingsMenu.RefreshSettings() end

---@private
---@param v number
---@return integer
function CS.Barotrauma.SettingsMenu.Round(v) end

---@param tab CS.Barotrauma.SettingsMenu.Tab
function CS.Barotrauma.SettingsMenu.SelectTab(tab) end

---@param contentPackage CS.Barotrauma.ContentPackage
---@param contentList CS.Barotrauma.GUIFrame
function CS.Barotrauma.SettingsMenu.ShowModSettings(contentPackage, contentList) end

---@private
---@param parent CS.Barotrauma.GUILayoutGroup
---@param range CS.Microsoft.Xna.Framework.Vector2
---@param steps integer
---@param labelFunc fun(arg: number): string
---@param currentValue number
---@param setter fun(obj: number)
---@param tooltip CS.Barotrauma.LocalizedString
---@return CS.System.ValueTuple<CS.Barotrauma.GUIScrollBar, CS.Barotrauma.GUITextBlock>
function CS.Barotrauma.SettingsMenu.Slider(parent, range, steps, labelFunc, currentValue, setter, tooltip) end

---@private
---@param parent CS.Barotrauma.GUILayoutGroup
---@param height? number
function CS.Barotrauma.SettingsMenu.Spacer(parent, height) end

---@private
---@param newContent CS.Barotrauma.GUIFrame
function CS.Barotrauma.SettingsMenu.SwitchContent(newContent) end

---@private
---@param parent CS.Barotrauma.GUILayoutGroup
---@param label CS.Barotrauma.LocalizedString
---@param tooltip CS.Barotrauma.LocalizedString
---@param currentValue boolean
---@param setter fun(obj: boolean)
---@return CS.Barotrauma.GUITickBox
function CS.Barotrauma.SettingsMenu.Tickbox(parent, label, tooltip, currentValue, setter) end

---@private
---@param name string
---@return string
function CS.Barotrauma.SettingsMenu.TrimAudioDeviceName(name) end

---@private
---@generic T
---@param generic0 userdata
---@param parent CS.Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param tooltipFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param values fun(): T
---@param currentValue T
---@param setter fun(obj: T)
---@return CS.Barotrauma.GUIDropDown
function CS.Barotrauma.SettingsMenu.Dropdown(generic0, parent, textFunc, tooltipFunc, values, currentValue, setter) end

---@private
---@generic T
---@param generic0 userdata
---@param parent CS.Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param tooltipFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param currentValue T
---@param setter fun(obj: T)
function CS.Barotrauma.SettingsMenu.DropdownEnum(generic0, parent, textFunc, tooltipFunc, currentValue, setter) end

---@enum CS.Barotrauma.SettingsMenu.Tab
CS.Barotrauma.SettingsMenu.Tab = {
    Graphics = 0,
    AudioAndVC = 1,
    Controls = 2,
    Gameplay = 3,
    Mods = 4,
    ModSettings = 5,
    DLC = 6,
}

--- Sprite batch extensions for drawing primitive shapes Modified from: https://github.com/craftworkgames/MonoGame.Extended/blob/develop/Source/MonoGame.Extended/ShapeExtensions.cs
---@class CS.Barotrauma.ShapeExtensions
---@field private _whitePixelTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
CS.Barotrauma.ShapeExtensions = {}

---@private
---@param radius number
---@param sides integer
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.ShapeExtensions.CreateCircle(radius, sides) end

---@private
---@param radius number
---@param sides integer
---@param radians number
---@param offset? number
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.ShapeExtensions.CreateSector(radius, sides, radians, offset) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param sides integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param thickness? number
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, x: number, y: number, radius: number, sides: integer, color: CS.Microsoft.Xna.Framework.Color, thickness?: number)
function CS.Barotrauma.ShapeExtensions.DrawCircle(spriteBatch, center, radius, sides, color, thickness) end

--- Draws a line from point1 to point2 with an offset
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param thickness? number
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, x1: number, y1: number, x2: number, y2: number, color: CS.Microsoft.Xna.Framework.Color, thickness?: number)
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, tex: CS.Microsoft.Xna.Framework.Graphics.Texture2D, point: CS.Microsoft.Xna.Framework.Vector2, length: number, angle: number, color: CS.Microsoft.Xna.Framework.Color, thickness?: number)
function CS.Barotrauma.ShapeExtensions.DrawLine(spriteBatch, point1, point2, color, thickness) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param tex CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param thickness? number
function CS.Barotrauma.ShapeExtensions.DrawLineWithTexture(spriteBatch, tex, point1, point2, color, thickness) end

--- Draws a point at the specified x, y position. The center of the point will be at the position.
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param size? number
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, x: number, y: number, color: CS.Microsoft.Xna.Framework.Color, size?: number)
function CS.Barotrauma.ShapeExtensions.DrawPoint(spriteBatch, position, color, size) end

--- Draws a closed polygon from a Polygon shape
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param polygon CS.Barotrauma.Polygon
---@param color CS.Microsoft.Xna.Framework.Color
---@param thickness? number
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, offset: CS.Microsoft.Xna.Framework.Vector2, points: (fun(): CS.Microsoft.Xna.Framework.Vector2), color: CS.Microsoft.Xna.Framework.Color, thickness?: number)
function CS.Barotrauma.ShapeExtensions.DrawPolygon(spriteBatch, position, polygon, color, thickness) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param thickness number
function CS.Barotrauma.ShapeExtensions.DrawPolygonEdge(spriteBatch, point1, point2, color, thickness) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param thickness number
function CS.Barotrauma.ShapeExtensions.DrawPolygonEdgeInner(spriteBatch, point1, point2, color, thickness) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param offset CS.Microsoft.Xna.Framework.Vector2
---@param points fun(): CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param thickness? number
function CS.Barotrauma.ShapeExtensions.DrawPolygonInner(spriteBatch, offset, points, color, thickness) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param center CS.Microsoft.Xna.Framework.Vector2
---@param radius number
---@param radians number
---@param sides integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param offset? number
---@param thickness? number
function CS.Barotrauma.ShapeExtensions.DrawSector(spriteBatch, center, radius, radians, sides, color, offset, thickness) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.ShapeExtensions.GetTexture(spriteBatch) end

---@class CS.Barotrauma.ShipCommandManager
---@field CommandedSubmarine CS.Barotrauma.Submarine
---@field Commander CS.Barotrauma.AICharacter
---@field Enabled boolean
---@field NavigationState CS.Barotrauma.ShipCommandManager.NavigationStates
--- Potential enemy submarine.
---@field TargetSubmarines fun(): CS.Barotrauma.Submarine
---@field AllowPatrolling boolean
---@field AllowRamming boolean
---@field private BoardingPodLauncherTag CS.Barotrauma.Identifier
---@field private BoardingPodTag CS.Barotrauma.Identifier
--- How close to a patrol position must the sub be to consider the position reached and to start heading towards the next position.
---@field CloseEnoughToPatrolPosition number
---@field EnemyCharacters CS.Barotrauma.Character[]
--- Positions the ship will navigate through (in order).
---@field PatrolPositions CS.Microsoft.Xna.Framework.Vector2[]
--- Is issuing orders only allowed to characters with an appropriate job (e.g. only engineers operate the reactor, security operates turrets)
---@field RequireJobAppropriateOrders boolean
---@field ShipIssueWorkers CS.Barotrauma.ShipIssueWorker[]
---@field StopObjectivesIfHostilesOnBoard boolean
---@field private activeCharacters CS.Barotrauma.Character[]
---@field private alliedCharacters CS.Barotrauma.Character[]
---@field private attendedIssues CS.Barotrauma.ShipIssueWorker[]
---@field private availableIssues CS.Barotrauma.ShipIssueWorker[]
--- Cooldown during which the crew won't attempt boarding. We start with the cooldown set so the sub doesn't start boarding immediately at the start of the round.
---@field private boardingCooldownTimer number
--- Timer for launching the boarding pod once in position. If launching the pod takes too long for whatever reason (bot can't find a pod or load it into a loader?), the boarding attempt is aborted.
---@field private boardingPodLaunchTimer number
---@field private boardingPodLaunchers CS.Barotrauma.Items.Components.Turret[]
---@field private crew CS.Barotrauma.Character[]
---@field private currentFiringPosition CS.Barotrauma.ShipCommandManager.FiringPosition
---@field private currentPendingBoarders CS.Barotrauma.Character[]
---@field private decisionInterval number
---@field private decisionTimer number
---@field private forceChangeFiringPositionDelay number
---@field private initialAmmoChecked boolean
---@field private navigationInterval number
---@field private navigationState CS.Barotrauma.ShipCommandManager.NavigationStates
---@field private navigationTimer number
---@field private potentialFiringPositions CS.Barotrauma.ShipCommandManager.FiringPosition[]
---@field private previousFiringPositions fun(): CS.Barotrauma.ShipCommandManager.FiringPosition
--- When above zero, the ship won't attempt to ram again (but it will still finish the ongoing ram if any).
---@field private rammingCooldownTimer number
---@field private rammingTarget CS.Barotrauma.Submarine
---@field private refreshFiringPositionsDelay number
---@field private shipGlobalIssues CS.Barotrauma.ShipGlobalIssue[]
---@field private steering CS.Barotrauma.Items.Components.Steering
---@field private targetSubmarines CS.Barotrauma.Submarine[]
---@field private timeSinceLastCommandDecision number
---@field private timeSinceLastNavigation number
---@field private timeUntilRam number
---@field private turrets CS.Barotrauma.Items.Components.Turret[]
---@field private BoardingCooldown number
---@field private CloseEnoughToFiringPosition number
---@field private ForceChangeFiringPositionInterval number
---@field private IssueDevotionBuffer number
---@field private MaxBoardingPodLaunchWaitTime number
---@field MinimumIssueThreshold number
---@field private RamTimerMax number
---@field private RammingCooldown number
---@field private RefreshFiringPositionsInterval number
---@overload fun(commander: CS.Barotrauma.AICharacter): CS.Barotrauma.ShipCommandManager
CS.Barotrauma.ShipCommandManager = {}

--- Can the character keep doing an order they've already been given? Less strict than Character), since the character may be outside (e.g. swimming to repair something) or in a sub connected to the commanded submarine.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.ShipCommandManager.AbleToContinueOrder(character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.ShipCommandManager.AbleToTakeOrder(character) end

--- Finds the best available ammo (based on BotPriority) in the sub and loads it into the turrets' loaders. Simplifies things for AI: even though bots can choose the best ammo when reloading an empty loader, they won't attempt to switch the ammo in an already loaded loader - this takes care of that and allows the AI to start with the best ammo without having to first use up the probably-most-basic ammo that the sub spawned with.
---@private
function CS.Barotrauma.ShipCommandManager.ChooseInitialAmmo() end

---@private
---@return CS.Barotrauma.AICharacter
function CS.Barotrauma.ShipCommandManager.ChooseNewCommander() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.ShipCommandManager.DebugDraw(spriteBatch) end

---@private
function CS.Barotrauma.ShipCommandManager.DecideAttackBehavior() end

---@private
function CS.Barotrauma.ShipCommandManager.EndBoarding() end

---@private
---@param turrets fun(): CS.Barotrauma.Items.Components.Turret
---@param prioritizeOwnTurretFiringCoverage boolean
function CS.Barotrauma.ShipCommandManager.FindFiringPositions(turrets, prioritizeOwnTurretFiringCoverage) end

---@private
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.ShipCommandManager.GetClosestTargetSubmarine() end

---@param potentialEnemySubmarine fun(): CS.Barotrauma.Submarine
---@param crew fun(): CS.Barotrauma.Character
function CS.Barotrauma.ShipCommandManager.InitializeShipCommandManager(potentialEnemySubmarine, crew) end

---@private
function CS.Barotrauma.ShipCommandManager.InitiateBoarding() end

---@private
---@param turret CS.Barotrauma.Items.Components.Turret
---@param checkRange? boolean
---@return boolean
---@return CS.Barotrauma.Hull
function CS.Barotrauma.ShipCommandManager.IsEnemyHullWithinAimingRange(turret, checkRange) end

---@private
---@param otherTeam CS.Barotrauma.CharacterTeamType
---@return boolean
function CS.Barotrauma.ShipCommandManager.IsFriendlyTeam(otherTeam) end

---@private
---@param range number
---@param distanceSquared number
---@return boolean
function CS.Barotrauma.ShipCommandManager.IsWithinRange(range, distanceSquared) end

---@private
---@param selectedLauncher CS.Barotrauma.Items.Components.Turret
---@param boarder CS.Barotrauma.Character
---@param targetSub CS.Barotrauma.Submarine
function CS.Barotrauma.ShipCommandManager.LaunchBoardingPod(selectedLauncher, boarder, targetSub) end

---@param text string
function CS.Barotrauma.ShipCommandManager.LogDebugMessage(text) end

---@private
function CS.Barotrauma.ShipCommandManager.StartNavigateToBoardingPodFiringPosition() end

--- Makes the crew stop fighting against the target submarines, and just remain at their current position.
function CS.Barotrauma.ShipCommandManager.StopFighting() end

---@private
function CS.Barotrauma.ShipCommandManager.StopRamming() end

---@param structure CS.Barotrauma.MapEntity
---@param damageAmount number
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.ShipCommandManager.StructureDamaged(structure, damageAmount, attacker) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.Update(character, deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateCommandDecision(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateNavigateToBoardingPodFiringPosition(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateNavigateToFiringPosition(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateNavigation(deltaTime) end

---@private
function CS.Barotrauma.ShipCommandManager.UpdatePatrol() end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateRamming(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.ShipCommandManager.UpdateReadyToLaunchBoardingPod(deltaTime) end

---@private
function CS.Barotrauma.ShipCommandManager.UpdateStationary() end

---@class CS.Barotrauma.ShipCommandManager.FiringPosition
---@field EnemyTurretDanger number
---@field Identifier CS.Barotrauma.Identifier
---@field MyTurretCoverage number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Priority number
---@overload fun(original: CS.Barotrauma.ShipCommandManager.FiringPosition): CS.Barotrauma.ShipCommandManager.FiringPosition
---@overload fun(Position: CS.Microsoft.Xna.Framework.Vector2, MyTurretCoverage: number, EnemyTurretDanger: number, Identifier: CS.Barotrauma.Identifier): CS.Barotrauma.ShipCommandManager.FiringPosition
CS.Barotrauma.ShipCommandManager.FiringPosition = {}

---@enum CS.Barotrauma.ShipCommandManager.NavigationStates
CS.Barotrauma.ShipCommandManager.NavigationStates = {
    Stationary = 0,
    Patrol = 1,
    Ram = 2,
    NavigateToFiringPosition = 3,
    NavigateToBoardingPodFiringPosition = 4,
    ReadyToLaunchBoardingPod = 5,
}

---@class CS.Barotrauma.ShipGlobalIssue
---@field GlobalImportance number
---@field protected shipCommandManager CS.Barotrauma.ShipCommandManager
CS.Barotrauma.ShipGlobalIssue = {}

function CS.Barotrauma.ShipGlobalIssue.CalculateGlobalIssue() end

---@class CS.Barotrauma.ShipIssueWorker
---@field Active boolean
---@field AllowEasySwitching boolean
---@field protected CommandingCharacter CS.Barotrauma.Character
---@field CurrentOrder CS.Barotrauma.Order
---@field CurrentRedundancy number
---@field Importance number
---@field Option CS.Barotrauma.Identifier
---@field OrderedCharacter CS.Barotrauma.Character
---@field RedundantIssueModifier number
---@field StopIfHostilesOnBoard boolean
---@field SuggestedOrder CS.Barotrauma.Order
---@field TargetItem CS.Barotrauma.Item
---@field TargetItemComponent CS.Barotrauma.Items.Components.ItemComponent
---@field TimeSinceLastAttempt number
---@field private importance number
---@field shipCommandManager CS.Barotrauma.ShipCommandManager
---@field MaxImportance number
---@field MinImportance number
CS.Barotrauma.ShipIssueWorker = {}

---@param hostilesOnBoard boolean
---@return number
function CS.Barotrauma.ShipIssueWorker.CalculateImportance(hostilesOnBoard) end

function CS.Barotrauma.ShipIssueWorker.CalculateImportanceSpecific() end

---@protected
---@return boolean
function CS.Barotrauma.ShipIssueWorker.IsIssueViable() end

---@param timeSinceLastCheck? number
---@return boolean
function CS.Barotrauma.ShipIssueWorker.OrderAttendedTo(timeSinceLastCheck) end

function CS.Barotrauma.ShipIssueWorker.RemoveOrder() end

---@param orderedCharacter CS.Barotrauma.Character
function CS.Barotrauma.ShipIssueWorker.SetOrder(orderedCharacter) end

---@class CS.Barotrauma.SimplePerformanceData
---@field ElapsedTicks integer
---@field Identifier string
---@overload fun(identifier: string, elapsedTicks: integer): CS.Barotrauma.SimplePerformanceData
CS.Barotrauma.SimplePerformanceData = {}

---@class CS.Barotrauma.SinglePlayerCampaign: CS.Barotrauma.CampaignMode
---@field Paused boolean
---@field PurchasedHullRepairs boolean
---@field PurchasedItemRepairs boolean
---@field PurchasedLostShuttles boolean
---@field private endTimer number
---@field private gameOver boolean
---@field private lastControlledCharacter CS.Barotrauma.Character
---@field private savedOnStart boolean
---@field private showCampaignResetText boolean
---@field MinimumInitialMoney integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SinglePlayerCampaign
---@overload fun(mapSeed: string, settings: CS.Barotrauma.CampaignSettings): CS.Barotrauma.SinglePlayerCampaign
CS.Barotrauma.SinglePlayerCampaign = {}

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.SinglePlayerCampaign.DoInitialCameraTransition() end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@param newLevel CS.Barotrauma.LevelData
---@param leavingSub CS.Barotrauma.Submarine
---@param mirror boolean
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.SinglePlayerCampaign.DoLevelTransition(transitionType, newLevel, leavingSub, mirror) end

---@private
---@param level CS.Barotrauma.LevelData
---@param mirror boolean
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.SinglePlayerCampaign.DoLoadInitialLevel(level, mirror) end

---@private
function CS.Barotrauma.SinglePlayerCampaign.EnableRoundSummaryGameOverState() end

---@protected
function CS.Barotrauma.SinglePlayerCampaign.EndCampaignProjSpecific() end

---@private
function CS.Barotrauma.SinglePlayerCampaign.GameOver() end

function CS.Barotrauma.SinglePlayerCampaign.HUDScaleChanged() end

---@private
function CS.Barotrauma.SinglePlayerCampaign.InitUI() end

--- Load a previously saved single player campaign from xml
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.SinglePlayerCampaign
function CS.Barotrauma.SinglePlayerCampaign.Load(element) end

---@protected
function CS.Barotrauma.SinglePlayerCampaign.LoadInitialLevel() end

---@param element CS.System.Xml.Linq.XElement
---@param isSavingOnLoading boolean
function CS.Barotrauma.SinglePlayerCampaign.Save(element, isSavingOnLoading) end

function CS.Barotrauma.SinglePlayerCampaign.Start() end

--- Start a completely new single player campaign
---@param mapSeed string
---@param startingSettings CS.Barotrauma.CampaignSettings
---@return CS.Barotrauma.SinglePlayerCampaign
function CS.Barotrauma.SinglePlayerCampaign.StartNew(mapSeed, startingSettings) end

---@private
---@return boolean
function CS.Barotrauma.SinglePlayerCampaign.TryEndRound() end

---@protected
---@param deltaTime number
function CS.Barotrauma.SinglePlayerCampaign.UpdateGameModeSpecific(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.SinglePlayerCampaign.UpdateWhilePaused(deltaTime) end

---@class CS.Barotrauma.SinglePlayerCampaignSetupUI: CS.Barotrauma.CampaignSetupUI
---@field CharacterMenus CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu[]
---@field private characterInfoColumns CS.Barotrauma.GUIListBox
---@field private currentPage integer
---@field private nextButton CS.Barotrauma.GUIButton
---@field private pageContainer CS.Barotrauma.GUIListBox
---@field private subList CS.Barotrauma.GUIListBox
---@field protected subPreviewContainer CS.Barotrauma.GUILayoutGroup
---@overload fun(newGameContainer: CS.Barotrauma.GUIComponent, loadGameContainer: CS.Barotrauma.GUIComponent): CS.Barotrauma.SinglePlayerCampaignSetupUI
CS.Barotrauma.SinglePlayerCampaignSetupUI = {}

---@private
---@param prevSettings CS.Barotrauma.CampaignSettings
---@param onClosed fun(obj: CS.Barotrauma.CampaignSettings)
function CS.Barotrauma.SinglePlayerCampaignSetupUI.CreateCustomizeWindow(prevSettings, onClosed) end

function CS.Barotrauma.SinglePlayerCampaignSetupUI.CreateDefaultSaveName() end

---@private
---@param firstPageLayout CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.SinglePlayerCampaignSetupUI.CreateFirstPage(firstPageLayout) end

---@param saveFiles fun(): CS.Barotrauma.CampaignMode.SaveInfo
function CS.Barotrauma.SinglePlayerCampaignSetupUI.CreateLoadMenu(saveFiles) end

---@private
function CS.Barotrauma.SinglePlayerCampaignSetupUI.CreateNewGameMenu() end

---@private
---@param secondPageLayout CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.SinglePlayerCampaignSetupUI.CreateSecondPage(secondPageLayout) end

---@private
---@param subList CS.Barotrauma.GUIListBox
---@param filter string
function CS.Barotrauma.SinglePlayerCampaignSetupUI.FilterSubs(subList, filter) end

---@private
---@param btn CS.Barotrauma.GUIButton
---@param userdata any
---@return boolean
function CS.Barotrauma.SinglePlayerCampaignSetupUI.FinishSetup(btn, userdata) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param obj any
---@return boolean
function CS.Barotrauma.SinglePlayerCampaignSetupUI.OnSubSelected(component, obj) end

function CS.Barotrauma.SinglePlayerCampaignSetupUI.RandomizeCrew() end

function CS.Barotrauma.SinglePlayerCampaignSetupUI.RandomizeSeed() end

---@private
function CS.Barotrauma.SinglePlayerCampaignSetupUI.RemoveSaveFrame() end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param obj any
---@return boolean
function CS.Barotrauma.SinglePlayerCampaignSetupUI.SelectSaveFile(component, obj) end

---@param pageIndex integer
function CS.Barotrauma.SinglePlayerCampaignSetupUI.SetPage(pageIndex) end

---@private
---@param menu CS.Barotrauma.CharacterInfo.AppearanceCustomizationMenu
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.SinglePlayerCampaignSetupUI.StealRandomizeButton(menu, parent) end

function CS.Barotrauma.SinglePlayerCampaignSetupUI.Update() end

---@param submarines fun(): CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SinglePlayerCampaignSetupUI.UpdateSubList(submarines) end

---@private
---@param btn CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.SinglePlayerCampaignSetupUI.ViewBackupMenu(btn, obj) end

---@class CS.Barotrauma.Skill
--- Description of the skill, shown e.g. as a tooltip on the skill name. Empty if the skill has no description text.
---@field Description CS.Barotrauma.LocalizedString
---@field DisplayName CS.Barotrauma.LocalizedString
--- The highest skill level during the round (before any death penalties were applied)
---@field HighestLevelDuringRound number
---@field Icon CS.Barotrauma.Sprite
--- Fixed color of the icon, if the skill defines its own SkillIcon style. Null if the UI should pick the color (e.g. based on the job).
---@field IconColor CS.Microsoft.Xna.Framework.Color | nil
---@field private IconStyle CS.Barotrauma.GUIComponentStyle
---@field IsOutpostSkill boolean
---@field Level number
---@field Identifier CS.Barotrauma.Identifier
---@field PriceMultiplier number
---@field private iconJobId CS.Barotrauma.Identifier
---@field private level number
--- The "normal" maximum skill level. It's possible to go above this with certain talents, see MaximumSkillWithTalents.
---@field DefaultMaximumSkill number
---@overload fun(identifier: CS.Barotrauma.Identifier, level: number): CS.Barotrauma.Skill
---@overload fun(prefab: CS.Barotrauma.SkillPrefab, isPvP: boolean, randSync: CS.Barotrauma.Rand.RandSync): CS.Barotrauma.Skill
CS.Barotrauma.Skill = {}

---@private
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Skill.GetIconJobId() end

--- Increase the skill level by a value. Handles clamping the level above the maximum. Note that if the skill level is already above maximum (if it for example has been set by console commands), it's allowed to stay at that level, but not to increase further.
---@param value number
---@param canIncreasePastDefaultMaximumSkill boolean
function CS.Barotrauma.Skill.IncreaseSkill(value, canIncreasePastDefaultMaximumSkill) end

--- Performs a skill check and executes either the Success or Failure child actions depending on whether the check succeeds.
---@class CS.Barotrauma.SkillCheckAction: CS.Barotrauma.BinaryOptionAction
---@field ProbabilityBased boolean
---@field RequiredLevel number
---@field RequiredSkill CS.Barotrauma.Identifier
---@field TargetTag CS.Barotrauma.Identifier
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SkillCheckAction
CS.Barotrauma.SkillCheckAction = {}

---@protected
---@return boolean | nil
function CS.Barotrauma.SkillCheckAction.DetermineSuccess() end

---@return string
function CS.Barotrauma.SkillCheckAction.ToDebugString() end

---@class CS.Barotrauma.SkillPrefab
---@field IsPrimarySkill boolean
---@field Identifier CS.Barotrauma.Identifier
--- How much this skill affects characters' hiring cost
---@field PriceMultiplier number
---@field private levelRange CS.Barotrauma.Range<number>
---@field private levelRangePvP CS.Barotrauma.Range<number>
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SkillPrefab
CS.Barotrauma.SkillPrefab = {}

---@param isPvP boolean
---@return CS.Barotrauma.Range<number>
function CS.Barotrauma.SkillPrefab.GetLevelRange(isPvP) end

---@class CS.Barotrauma.SkillRequirementHint
---@field Level number
---@field Skill CS.Barotrauma.Identifier
---@field SkillName CS.Barotrauma.LocalizedString
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SkillRequirementHint
CS.Barotrauma.SkillRequirementHint = {}

---@param skillLevel integer
---@param levelColorTag string
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.SkillRequirementHint.GetFormattedText(skillLevel, levelColorTag) end

---@class CS.Barotrauma.SkillSettings: CS.Barotrauma.Prefab
---@field AssistantSkillIncreaseMultiplier number
---@field Current CS.Barotrauma.SkillSettings
---@field MaximumSkillWithTalents number
---@field Name string
---@field OutpostSkills CS.Barotrauma.Identifier[]
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SingleRoundSkillGainMultiplier number
---@field SkillIncreaseExponent number
---@field SkillIncreasePerCprRevive number
---@field SkillIncreasePerFabricatorRequiredSkill number
---@field SkillIncreasePerFriendlyHealed number
---@field SkillIncreasePerHostileDamage number
---@field SkillIncreasePerRepair number
---@field SkillIncreasePerRepairedStructureDamage number
---@field SkillIncreasePerSabotage number
---@field SkillIncreasePerSecondWhenOperatingTurret number
---@field SkillIncreasePerSecondWhenSteering number
---@field private skillIncreasePerCprRevive number
---@field private skillIncreasePerFabricatorRequiredSkill number
---@field private skillIncreasePerFriendlyHealed number
---@field private skillIncreasePerHostileDamage number
---@field private skillIncreasePerRepair number
---@field private skillIncreasePerRepairedStructureDamage number
---@field private skillIncreasePerSabotage number
---@field private skillIncreasePerSecondWhenOperatingTurret number
---@field private skillIncreasePerSecondWhenSteering number
---@field Prefabs fun(): CS.Barotrauma.SkillSettings
---@overload fun(element: CS.System.Xml.Linq.XElement, file: CS.Barotrauma.SkillSettingsFile): CS.Barotrauma.SkillSettings
CS.Barotrauma.SkillSettings = {}

function CS.Barotrauma.SkillSettings.Dispose() end

---@private
---@return number
function CS.Barotrauma.SkillSettings.GetCurrentSkillGainMultiplier() end

---@class CS.Barotrauma.SkillSettingsFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.SkillSettingsFile
CS.Barotrauma.SkillSettingsFile = {}

function CS.Barotrauma.SkillSettingsFile.LoadFile() end

function CS.Barotrauma.SkillSettingsFile.Sort() end

function CS.Barotrauma.SkillSettingsFile.UnloadFile() end

---@enum CS.Barotrauma.SlideDirection
CS.Barotrauma.SlideDirection = {
    Up = 0,
    Down = 1,
    Left = 2,
    Right = 3,
}

---@class CS.Barotrauma.SlideshowPlayer: CS.Barotrauma.GUIComponent
---@field Finished boolean
---@field LastTextShown boolean
---@field private currentText CS.Barotrauma.LocalizedString
---@field private overlayColor CS.Microsoft.Xna.Framework.Color
---@field private pressAnyKeyText CS.Barotrauma.LocalizedString
---@field private slideshowPrefab CS.Barotrauma.SlideshowPrefab
---@field private state integer
---@field private textColor CS.Microsoft.Xna.Framework.Color
---@field private timer number
---@overload fun(rectT: CS.Barotrauma.RectTransform, prefab: CS.Barotrauma.SlideshowPrefab): CS.Barotrauma.SlideshowPlayer
CS.Barotrauma.SlideshowPlayer = {}

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.SlideshowPlayer.Draw(spriteBatch) end

function CS.Barotrauma.SlideshowPlayer.Finish() end

---@private
function CS.Barotrauma.SlideshowPlayer.RefreshText() end

function CS.Barotrauma.SlideshowPlayer.Restart() end

---@protected
---@param deltaTime number
function CS.Barotrauma.SlideshowPlayer.Update(deltaTime) end

---@class CS.Barotrauma.SlideshowPrefab: CS.Barotrauma.Prefab
---@field Slides CS.Barotrauma.SlideshowPrefab.Slide[]
---@field Prefabs fun(): CS.Barotrauma.SlideshowPrefab
---@overload fun(file: CS.Barotrauma.ContentFile, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SlideshowPrefab
CS.Barotrauma.SlideshowPrefab = {}

function CS.Barotrauma.SlideshowPrefab.Dispose() end

---@class CS.Barotrauma.SlideshowPrefab.Slide
---@field FadeInDelay number
---@field FadeInDuration number
---@field FadeOutDuration number
---@field Portrait CS.Barotrauma.Sprite
---@field PressAnyKeyDelay number
---@field Text CS.Barotrauma.LocalizedString
---@field TextFadeInDelay number
---@field TextFadeInDuration number
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SlideshowPrefab.Slide
CS.Barotrauma.SlideshowPrefab.Slide = {}

---@class CS.Barotrauma.SlideshowsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.SlideshowPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.SlideshowPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.SlideshowsFile
CS.Barotrauma.SlideshowsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.SlideshowPrefab
function CS.Barotrauma.SlideshowsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.SlideshowsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.SlideshowsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.SoldItem
---@field ID integer
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field Origin CS.Barotrauma.SoldItem.SellOrigin
---@field Removed boolean
---@field SellerID integer
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, id: integer, removed: boolean, sellerId: integer, origin: CS.Barotrauma.SoldItem.SellOrigin): CS.Barotrauma.SoldItem
CS.Barotrauma.SoldItem = {}

---@param id integer
function CS.Barotrauma.SoldItem.SetItemId(id) end

---@enum CS.Barotrauma.SoldItem.SellOrigin
CS.Barotrauma.SoldItem.SellOrigin = {
    Character = 0,
    Submarine = 1,
}

---@class CS.Barotrauma.SoundPlayer
---@field FlowSounds fun(): CS.Barotrauma.SoundPrefab
---@field OverrideMusicType CS.Barotrauma.Identifier
---@field SplashSounds fun(): CS.Barotrauma.SoundPrefab
---@field private damageSounds fun(): CS.Barotrauma.DamageSound
---@field private musicClips fun(): CS.Barotrauma.BackgroundMusic
---@field private startUpSound CS.Barotrauma.Sounds.Sound
---@field private waterAmbienceIn CS.Barotrauma.SoundPrefab
---@field private waterAmbienceMoving CS.Barotrauma.SoundPrefab
---@field private waterAmbienceOut CS.Barotrauma.SoundPrefab
---@field private FireSoundLargeLimit number
---@field private FireSoundMediumLimit number
---@field private FireSoundRange number
---@field private FlowSoundRange number
---@field private MaxFlowStrength number
---@field private MaxMusicChannels integer
---@field MuffleFilterFrequency number
---@field private MusicLerpSpeed number
---@field private MusicLogInterval number
---@field OverrideMusicDuration number | nil
---@field private UpdateMusicInterval number
---@field private ambientSoundInterval CS.Microsoft.Xna.Framework.Vector2
---@field private ambientSoundTimer number
---@field private currentMusic CS.Barotrauma.BackgroundMusic[]
---@field private fireSizes integer
---@field private fireSoundChannels CS.Barotrauma.Sounds.SoundChannel[]
---@field private fireSoundTags string[]
---@field private fireVolumeLeft number[]
---@field private fireVolumeRight number[]
---@field private firstTimeInMainMenu boolean
---@field private flowSoundChannels CS.Barotrauma.Sounds.SoundChannel[]
---@field private flowVolumeLeft number[]
---@field private flowVolumeRight number[]
---@field private hullSoundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private hullSoundInterval CS.Microsoft.Xna.Framework.Vector2
---@field private hullSoundSource CS.Barotrauma.Hull
---@field private hullSoundTimer number
---@field private lastMusicLogTime number
---@field private musicChannel CS.Barotrauma.Sounds.SoundChannel[]
---@field private previousDefaultMusic CS.Barotrauma.BackgroundMusic
---@field private switchMusicImmediately boolean
---@field private targetFlowLeft number[]
---@field private targetFlowRight number[]
---@field private targetMusic CS.Barotrauma.BackgroundMusic[]
---@field private updateMusicTimer number
---@field private waterAmbienceChannels fun(): CS.Barotrauma.Sounds.SoundChannel
CS.Barotrauma.SoundPlayer = {}

function CS.Barotrauma.SoundPlayer.DisposeDisabledMusic() end

---@private
---@param index integer
---@param fadeOut? boolean
function CS.Barotrauma.SoundPlayer.DisposeMusicChannel(index, fadeOut) end

---@param immediate? boolean
function CS.Barotrauma.SoundPlayer.ForceMusicUpdate(immediate) end

---@private
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.SoundPlayer.GetCurrentMusicType() end

---@param soundTag string
---@return CS.Barotrauma.Sounds.Sound
function CS.Barotrauma.SoundPlayer.GetSound(soundTag) end

---@private
---@param musicType CS.Barotrauma.Identifier
---@param currentIntensity number
---@return fun(): CS.Barotrauma.BackgroundMusic
function CS.Barotrauma.SoundPlayer.GetSuitableMusicClips(musicType, currentIntensity) end

---@private
---@param music CS.Barotrauma.BackgroundMusic
---@param musicType CS.Barotrauma.Identifier
---@param currentIntensity number
---@return boolean
function CS.Barotrauma.SoundPlayer.IsSuitableMusicClip(music, musicType, currentIntensity) end

---@private
function CS.Barotrauma.SoundPlayer.LogCurrentMusic() end

---@param damageType string
---@param damage number
---@param body CS.Barotrauma.PhysicsBody
---@overload fun(damageType: string, damage: number, position: CS.Microsoft.Xna.Framework.Vector2, range?: number, tags: (fun(): CS.Barotrauma.Identifier), gain?: number)
function CS.Barotrauma.SoundPlayer.PlayDamageSound(damageType, damage, body) end

--- Play a sound defined in a sound xml file without any positional effects.
---@param soundTag string
---@param volume? number
---@return CS.Barotrauma.Sounds.SoundChannel
---@overload fun(sound: CS.Barotrauma.RoundSound, position: CS.Microsoft.Xna.Framework.Vector2, volume: (number | nil), hullGuess: CS.Barotrauma.Hull): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(soundTag: string, position: CS.Microsoft.Xna.Framework.Vector2, volume: (number | nil), range: (number | nil), hullGuess: CS.Barotrauma.Hull): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(sound: CS.Barotrauma.Sounds.Sound, position: CS.Microsoft.Xna.Framework.Vector2, volume: (number | nil), range: (number | nil), freqMult: (number | nil), hullGuess: CS.Barotrauma.Hull, ignoreMuffling?: boolean, muteBackgroundMusic?: boolean): CS.Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.SoundPlayer.PlaySound(soundTag, volume) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param strength number
function CS.Barotrauma.SoundPlayer.PlaySplashSound(worldPosition, strength) end

---@param soundType CS.Barotrauma.GUISoundType
---@overload fun(soundType: (CS.Barotrauma.GUISoundType | nil))
function CS.Barotrauma.SoundPlayer.PlayUISound(soundType) end

---@param listener CS.Barotrauma.Character
---@param soundWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param range number
---@param hullGuess CS.Barotrauma.Hull
---@return boolean
function CS.Barotrauma.SoundPlayer.ShouldMuffleSound(listener, soundWorldPos, range, hullGuess) end

---@param deltaTime number
function CS.Barotrauma.SoundPlayer.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.SoundPlayer.UpdateFireSounds(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.SoundPlayer.UpdateHullSounds(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.SoundPlayer.UpdateMusic(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.SoundPlayer.UpdateRandomAmbience(deltaTime) end

---@private
---@param ambienceVolume number
---@param deltaTime number
function CS.Barotrauma.SoundPlayer.UpdateWaterAmbience(ambienceVolume, deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.SoundPlayer.UpdateWaterFlowSounds(deltaTime) end

---@class CS.Barotrauma.SoundPrefab: CS.Barotrauma.Prefab
---@field FlowSounds fun(): CS.Barotrauma.SoundPrefab
---@field Sound CS.Barotrauma.Sounds.Sound
---@field SplashSounds fun(): CS.Barotrauma.SoundPrefab
---@field Element CS.Barotrauma.ContentXElement
---@field ElementName CS.Barotrauma.Identifier
---@field SoundPath CS.Barotrauma.ContentPath
---@field Volume number
---@field Prefabs fun(): CS.Barotrauma.SoundPrefab
---@field StartupSound fun(): CS.Barotrauma.SoundPrefab
---@field TagToDerivedPrefab table<CS.Barotrauma.Identifier, CS.System.Type>
---@field WaterAmbienceIn fun(): CS.Barotrauma.SoundPrefab
---@field WaterAmbienceMoving fun(): CS.Barotrauma.SoundPrefab
---@field WaterAmbienceOut fun(): CS.Barotrauma.SoundPrefab
---@field private derivedPrefabCollections table<CS.System.Type, CS.Barotrauma.SoundPrefab.PrefabCollectionHandler>
---@field private flowSounds CS.Barotrauma.SoundPrefab[]
---@field private prefabSelectors table<CS.Barotrauma.Identifier, fun(): CS.Barotrauma.SoundPrefab>
---@field private prefabsWithTag table<CS.Barotrauma.Identifier, CS.Barotrauma.SoundPrefab[]>
---@field private splashSounds CS.Barotrauma.SoundPrefab[]
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.SoundsFile, stream?: boolean): CS.Barotrauma.SoundPrefab
CS.Barotrauma.SoundPrefab = {}

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.SoundPrefab.DetermineIdentifier(element) end

function CS.Barotrauma.SoundPrefab.Dispose() end

---@return boolean
function CS.Barotrauma.SoundPrefab.IsPlaying() end

---@private
function CS.Barotrauma.SoundPrefab.UpdateSoundsWithTag() end

---@class CS.Barotrauma.SoundPrefab.PrefabCollectionHandler
---@field AddMethod CS.System.Reflection.MethodInfo
---@field AddOverrideFileMethod CS.System.Reflection.MethodInfo
---@field Collection any
---@field RemoveMethod CS.System.Reflection.MethodInfo
---@field RemoveOverrideFileMethod CS.System.Reflection.MethodInfo
---@field SortAllMethod CS.System.Reflection.MethodInfo
---@overload fun(type: CS.System.Type): CS.Barotrauma.SoundPrefab.PrefabCollectionHandler
CS.Barotrauma.SoundPrefab.PrefabCollectionHandler = {}

---@param p CS.Barotrauma.SoundPrefab
---@param isOverride boolean
function CS.Barotrauma.SoundPrefab.PrefabCollectionHandler.Add(p, isOverride) end

---@param file CS.Barotrauma.ContentFile
function CS.Barotrauma.SoundPrefab.PrefabCollectionHandler.AddOverrideFile(file) end

---@param p CS.Barotrauma.SoundPrefab
function CS.Barotrauma.SoundPrefab.PrefabCollectionHandler.Remove(p) end

---@param file CS.Barotrauma.ContentFile
function CS.Barotrauma.SoundPrefab.PrefabCollectionHandler.RemoveOverrideFile(file) end

function CS.Barotrauma.SoundPrefab.PrefabCollectionHandler.SortAll() end

---@class CS.Barotrauma.SoundsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.SoundPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.SoundPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.SoundsFile
CS.Barotrauma.SoundsFile = {}

---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.SoundsFile.CalculateHash() end

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.SoundPrefab
function CS.Barotrauma.SoundsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.SoundsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.SoundsFile.MatchesSingular(identifier) end

---@enum CS.Barotrauma.SpawnAction.SpawnLocationType
CS.Barotrauma.SpawnAction.SpawnLocationType = {
    Any = 0,
    MainSub = 1,
    Outpost = 2,
    OutsideOutpost = 3,
    MainPath = 4,
    Cave = 5,
    AbyssCave = 6,
    Ruin = 7,
    Wreck = 8,
    BeaconStation = 9,
    NearMainSub = 10,
}

---@enum CS.Barotrauma.SpawnType
CS.Barotrauma.SpawnType = {
    Path = 0,
    Human = 1,
    Enemy = 2,
    Cargo = 4,
    Corpse = 8,
    Submarine = 16,
    ExitPoint = 32,
    Disabled = 64,
}

---@class CS.Barotrauma.SpeechBubble
---@field RichTextData CS.Barotrauma.RichTextData[] | nil
---@field Color CS.Microsoft.Xna.Framework.Color
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field Entity CS.Barotrauma.ISpatialEntity
---@field LifeTime number
---@field MoveUpAmount number
---@field Moving boolean
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PrevPosition CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field Text CS.Barotrauma.RichString
---@field TextSize CS.Microsoft.Xna.Framework.Vector2
---@overload fun(targetEntity: CS.Barotrauma.ISpatialEntity, lifeTime: number, color: CS.Microsoft.Xna.Framework.Color, text?: string): CS.Barotrauma.SpeechBubble
CS.Barotrauma.SpeechBubble = {}

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SpeechBubble.GetDesiredPosition() end

---@class CS.Barotrauma.SplitLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private index integer
---@field private loaded boolean
---@field private splitter CS.Barotrauma.LStringSplitter
---@operator len: integer
---@overload fun(splitter: CS.Barotrauma.LStringSplitter, index: integer): CS.Barotrauma.SplitLString
CS.Barotrauma.SplitLString = {}

function CS.Barotrauma.SplitLString.RetrieveValue() end

---@class CS.Barotrauma.Sprite
---@field Compress boolean
---@field Depth number
--- Identifier of the Map Entity so that we can link the sprite to its owner.
---@field EntityIdentifier CS.Barotrauma.Identifier
---@field FilePath CS.Barotrauma.ContentPath
---@field FullPath string
---@field Identifier CS.Barotrauma.Identifier
---@field LazyLoad boolean
---@field Loaded boolean
---@field LoadedSprites fun(): CS.Barotrauma.Sprite
---@field Name string
--- In pixels
---@field Origin CS.Microsoft.Xna.Framework.Vector2
--- 0 - 1
---@field RelativeOrigin CS.Microsoft.Xna.Framework.Vector2
---@field RelativeSize CS.Microsoft.Xna.Framework.Vector2
--- Reference to the xml element from where the sprite was created. Can be null if the sprite was not defined in xml!
---@field SourceElement CS.Barotrauma.ContentXElement
---@field SourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field Texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field protected texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private _relativeOrigin CS.Microsoft.Xna.Framework.Vector2
---@field private cannotBeLoaded boolean
---@field protected depth number
---@field effects CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@field private identifier CS.Barotrauma.Identifier
---@field protected loadingAsync boolean
---@field protected offset CS.Microsoft.Xna.Framework.Vector2
---@field protected origin CS.Microsoft.Xna.Framework.Vector2
---@field rotation number
---@field size CS.Microsoft.Xna.Framework.Vector2
---@field private sourceRect CS.Microsoft.Xna.Framework.Rectangle
--- Last version of the game that had broken handling of sprites that were scaled, flipped and offset
---@field LastBrokenTiledSpriteGameVersion CS.System.Version
---@field SpriteElementNames string[]
---@field private list CS.System.WeakReference<CS.Barotrauma.Sprite>[]
---@field private textureRefCounts table<CS.Barotrauma.Identifier, CS.Barotrauma.Sprite.TextureRefCounter>
---@overload fun(other: CS.Barotrauma.Sprite): CS.Barotrauma.Sprite
---@overload fun(newFile: string, newOrigin: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Sprite
---@overload fun(newFile: string, sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), origin: (CS.Microsoft.Xna.Framework.Vector2 | nil), rotation?: number): CS.Barotrauma.Sprite
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), newOffset: (CS.Microsoft.Xna.Framework.Vector2 | nil), newRotation?: number, path: string): CS.Barotrauma.Sprite
---@overload fun(element: CS.Barotrauma.ContentXElement, path?: string, file?: string, lazyLoad?: boolean, sourceRectScale?: number): CS.Barotrauma.Sprite
CS.Barotrauma.Sprite = {}

---@private
---@param sprite CS.Barotrauma.Sprite
function CS.Barotrauma.Sprite.AddToList(sprite) end

---@private
function CS.Barotrauma.Sprite.CalculateSourceRect() end

---@private
function CS.Barotrauma.Sprite.DisposeTexture() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param rotate? number
---@param scale? number
---@param spriteEffect? CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch, pos: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotate?: number, scale?: number, spriteEffect?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, depth: (number | nil))
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch, pos: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, origin: CS.Microsoft.Xna.Framework.Vector2, rotate?: number, scale?: number, spriteEffect?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, depth: (number | nil))
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch, pos: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, origin: CS.Microsoft.Xna.Framework.Vector2, rotate: number, scale: CS.Microsoft.Xna.Framework.Vector2, spriteEffect?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, depth: (number | nil))
function CS.Barotrauma.Sprite.Draw(spriteBatch, pos, rotate, scale, spriteEffect) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param rotate number
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@param spriteEffect? CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@param depth number | nil
function CS.Barotrauma.Sprite.DrawSilhouette(spriteBatch, pos, origin, rotate, scale, spriteEffect, depth) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param targetSize CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param origin CS.Microsoft.Xna.Framework.Vector2 | nil
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param startOffset CS.Microsoft.Xna.Framework.Vector2 | nil
---@param textureScale CS.Microsoft.Xna.Framework.Vector2 | nil
---@param depth number | nil
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch, position: CS.Microsoft.Xna.Framework.Vector2, targetSize: CS.Microsoft.Xna.Framework.Vector2, spriteEffects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, rotation?: number, origin: (CS.Microsoft.Xna.Framework.Vector2 | nil), color: (CS.Microsoft.Xna.Framework.Color | nil), startOffset: (CS.Microsoft.Xna.Framework.Vector2 | nil), textureScale: (CS.Microsoft.Xna.Framework.Vector2 | nil), depth: (number | nil))
function CS.Barotrauma.Sprite.DrawTiled(spriteBatch, position, targetSize, rotation, origin, color, startOffset, textureScale, depth) end

---@param isAsync? boolean
function CS.Barotrauma.Sprite.EnsureLazyLoaded(isAsync) end

---@protected
function CS.Barotrauma.Sprite.Finalize() end

--- Creates a supposedly unique identifier from the parent element. If the parent element is not found, uses the sprite element. TODO: If there are multiple elements with exactly the same data, the ids will fail. -> Is there a better way to identify the sprites? ALSO TODO: delete :)
---@param sourceElement CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Sprite.GetIdentifier(sourceElement) end

---@private
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Sprite.GetLocalizationOverrideElement() end

---@private
---@param newFile string
---@param sourceRectangle CS.Microsoft.Xna.Framework.Rectangle | nil
---@param newOrigin CS.Microsoft.Xna.Framework.Vector2 | nil
---@param newOffset CS.Microsoft.Xna.Framework.Vector2 | nil
---@param newRotation? number
function CS.Barotrauma.Sprite.Init(newFile, sourceRectangle, newOrigin, newOffset, newRotation) end

---@async
---@return CS.System.Threading.Tasks.Task
function CS.Barotrauma.Sprite.LazyLoadAsync() end

---@package
---@param spriteParams CS.Barotrauma.RagdollParams.SpriteParams
---@param isFlipped boolean
function CS.Barotrauma.Sprite.LoadParams(spriteParams, isFlipped) end

---@private
---@param sourceVector CS.Microsoft.Xna.Framework.Vector4
---@param shouldReturn boolean
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector4
---@return boolean
---@overload fun(file: string, compress?: boolean, contentPackage: CS.Barotrauma.ContentPackage): CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.Sprite.LoadTexture(sourceVector, shouldReturn) end

---@param path? string
---@param file? string
---@return boolean
function CS.Barotrauma.Sprite.ParseTexturePath(path, file) end

function CS.Barotrauma.Sprite.ReloadTexture() end

--- Works only if there is a name attribute defined for the sprite. For items and structures, the entity id or name is used if the sprite's name attribute is not defined.
function CS.Barotrauma.Sprite.ReloadXML() end

function CS.Barotrauma.Sprite.Remove() end

---@private
---@param sprite CS.Barotrauma.Sprite
function CS.Barotrauma.Sprite.RemoveFromList(sprite) end

---@return string
function CS.Barotrauma.Sprite.ToString() end

---@class CS.Barotrauma.Sprite.TextureRefCounter
---@field RefCount integer
---@field Texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(): CS.Barotrauma.Sprite.TextureRefCounter
CS.Barotrauma.Sprite.TextureRefCounter = {}

---@class CS.Barotrauma.SpriteEditorScreen: CS.Barotrauma.EditorScreen
---@field Cam CS.Barotrauma.Camera
---@field private ControlDown boolean
---@field private GetViewArea CS.Microsoft.Xna.Framework.Rectangle
---@field private SelectedTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field TopPanel CS.Barotrauma.GUIComponent
---@field private backgroundColor CS.Microsoft.Xna.Framework.Color
---@field private backgroundColorPanel CS.Barotrauma.GUIFrame
---@field private bottomPanel CS.Barotrauma.GUIFrame
---@field private cam CS.Barotrauma.Camera
---@field private dirtySprites CS.Barotrauma.Sprite[]
---@field private drawGrid boolean
---@field private editBackgroundColor boolean
---@field private filterSpritesBox CS.Barotrauma.GUITextBox
---@field private filterSpritesLabel CS.Barotrauma.GUITextBlock
---@field private filterTexturesBox CS.Barotrauma.GUITextBox
---@field private filterTexturesLabel CS.Barotrauma.GUITextBlock
---@field private holdTime number
---@field private holdTimer number
---@field private lastSprite CS.Barotrauma.Sprite
---@field private leftPanel CS.Barotrauma.GUIFrame
---@field private loadedSprites fun(): CS.Barotrauma.Sprite
---@field private originLabel CS.Barotrauma.LocalizedString
---@field private positionLabel CS.Barotrauma.LocalizedString
---@field private rightPanel CS.Barotrauma.GUIFrame
---@field private selectedSprites CS.Barotrauma.Sprite[]
---@field private selectedTexturePath string
---@field private sizeLabel CS.Barotrauma.LocalizedString
---@field private snapToGrid boolean
---@field private spriteList CS.Barotrauma.GUIListBox
---@field private textureList CS.Barotrauma.GUIListBox
---@field private texturePathText CS.Barotrauma.GUITextBlock
---@field private textureRect CS.Microsoft.Xna.Framework.Rectangle
---@field private topPanel CS.Barotrauma.GUIFrame
---@field private topPanelContents CS.Barotrauma.GUIFrame
---@field private viewAreaOffset CS.Microsoft.Xna.Framework.Point
---@field private widgets table<string, CS.Barotrauma.Widget>
---@field private xmlPathText CS.Barotrauma.GUITextBlock
---@field private zoom number
---@field private zoomBar CS.Barotrauma.GUIScrollBar
---@field private MaxZoom number
---@field private MinZoom number
---@overload fun(): CS.Barotrauma.SpriteEditorScreen
CS.Barotrauma.SpriteEditorScreen = {}

function CS.Barotrauma.SpriteEditorScreen.AddToGUIUpdateList() end

---@private
function CS.Barotrauma.SpriteEditorScreen.CreateUI() end

---@protected
function CS.Barotrauma.SpriteEditorScreen.DeselectEditorSpecific() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.SpriteEditorScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param gridArea CS.Microsoft.Xna.Framework.Rectangle
---@param zoom number
---@param gridSize CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SpriteEditorScreen.DrawGrid(spriteBatch, gridArea, zoom, gridSize) end

---@private
---@param text string
function CS.Barotrauma.SpriteEditorScreen.FilterSprites(text) end

---@private
---@param text string
function CS.Barotrauma.SpriteEditorScreen.FilterTextures(text) end

---@private
---@return number
function CS.Barotrauma.SpriteEditorScreen.GetBarScrollValue() end

---@private
---@param sprite CS.Barotrauma.Sprite
---@return string
function CS.Barotrauma.SpriteEditorScreen.GetSpriteName(sprite) end

---@private
---@param id string
---@param sprite CS.Barotrauma.Sprite
---@param size? integer
---@param shape? CS.Barotrauma.WidgetShape
---@param initMethod fun(obj: CS.Barotrauma.Widget)
---@return CS.Barotrauma.Widget
function CS.Barotrauma.SpriteEditorScreen.GetWidget(id, sprite, size, shape, initMethod) end

---@private
function CS.Barotrauma.SpriteEditorScreen.LoadSprites() end

---@private
---@param key CS.Microsoft.Xna.Framework.Input.Keys
function CS.Barotrauma.SpriteEditorScreen.Nudge(key) end

function CS.Barotrauma.SpriteEditorScreen.RefreshLists() end

---@private
function CS.Barotrauma.SpriteEditorScreen.ResetWidgets() end

function CS.Barotrauma.SpriteEditorScreen.ResetZoom() end

---@private
---@param sprites fun(): CS.Barotrauma.Sprite
---@return boolean
function CS.Barotrauma.SpriteEditorScreen.SaveSprites(sprites) end

function CS.Barotrauma.SpriteEditorScreen.Select() end

---@param sprite CS.Barotrauma.Sprite
function CS.Barotrauma.SpriteEditorScreen.SelectSprite(sprite) end

---@private
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param gridArea CS.Microsoft.Xna.Framework.Rectangle
---@param zoom number
---@param gridSize CS.Microsoft.Xna.Framework.Vector2
---@param tolerance number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SpriteEditorScreen.SnapToGrid(position, gridArea, zoom, gridSize, tolerance) end

---@param deltaTime number
function CS.Barotrauma.SpriteEditorScreen.Update(deltaTime) end

---@private
---@param listBox CS.Barotrauma.GUIListBox
function CS.Barotrauma.SpriteEditorScreen.UpdateScrollBar(listBox) end

---@private
---@param sprite CS.Barotrauma.Sprite
---@param newRect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.SpriteEditorScreen.UpdateSourceRect(sprite, newRect) end

---@enum CS.Barotrauma.SpriteFallBackState
CS.Barotrauma.SpriteFallBackState = {
    None = 0,
    Hover = 1,
    Pressed = 2,
    Selected = 3,
    HoverSelected = 4,
    Toggle = 5,
}

---@class CS.Barotrauma.SpriteRecorder
---@field Max CS.Microsoft.Xna.Framework.Vector2
---@field Min CS.Microsoft.Xna.Framework.Vector2
---@field ReadyToRender boolean
---@field private commandList CS.Barotrauma.SpriteRecorder.Command[]
---@field private currentSortMode CS.Microsoft.Xna.Framework.Graphics.SpriteSortMode
---@field private indexBuffer CS.Microsoft.Xna.Framework.Graphics.IndexBuffer
---@field private isDisposed boolean
---@field private maxSpriteCount integer
---@field private recordedBuffers CS.Barotrauma.SpriteRecorder.RecordedBuffer[]
---@field BasicEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@overload fun(): CS.Barotrauma.SpriteRecorder
CS.Barotrauma.SpriteRecorder = {}

---@private
---@param command CS.Barotrauma.SpriteRecorder.Command
function CS.Barotrauma.SpriteRecorder.AppendCommand(command) end

---@param sortMode CS.Microsoft.Xna.Framework.Graphics.SpriteSortMode
function CS.Barotrauma.SpriteRecorder.Begin(sortMode) end

function CS.Barotrauma.SpriteRecorder.Dispose() end

---@param texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@param vertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@param layerDepth number
---@param count integer | nil
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, pos: CS.Microsoft.Xna.Framework.Vector2, srcRect: (CS.Microsoft.Xna.Framework.Rectangle | nil), color: CS.Microsoft.Xna.Framework.Color, rotationRad: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, effects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, depth: number)
function CS.Barotrauma.SpriteRecorder.Draw(texture, vertices, layerDepth, count) end

function CS.Barotrauma.SpriteRecorder.End() end

---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.SpriteRecorder.Render(cam) end

---@class CS.Barotrauma.SpriteRecorder.Command
---@field Depth number
---@field Index integer
---@field Max CS.Microsoft.Xna.Framework.Vector2
---@field Min CS.Microsoft.Xna.Framework.Vector2
---@field Texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field VertexBL CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture
---@field VertexBR CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture
---@field VertexTL CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture
---@field VertexTR CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture
---@overload fun(Texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, VertexBL: CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture, VertexBR: CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture, VertexTL: CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture, VertexTR: CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture, Depth: number, Min: CS.Microsoft.Xna.Framework.Vector2, Max: CS.Microsoft.Xna.Framework.Vector2, Index: integer): CS.Barotrauma.SpriteRecorder.Command
CS.Barotrauma.SpriteRecorder.Command = {}

---@param texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param srcRect CS.Microsoft.Xna.Framework.Rectangle
---@param color CS.Microsoft.Xna.Framework.Color
---@param rotationRad number
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@param effects CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@param depth number
---@param index integer
---@return CS.Barotrauma.SpriteRecorder.Command
function CS.Barotrauma.SpriteRecorder.Command.FromTransform(texture, pos, srcRect, color, rotationRad, origin, scale, effects, depth, index) end

---@param ... CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SpriteRecorder.Command.GetMaxPosition(...) end

---@param ... CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SpriteRecorder.Command.GetMinPosition(...) end

---@param other CS.Barotrauma.SpriteRecorder.Command
---@return boolean
function CS.Barotrauma.SpriteRecorder.Command.Overlaps(other) end

---@class CS.Barotrauma.SpriteRecorder.RecordedBuffer
---@field PolyCount integer
---@field Texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field VertexBuffer CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
---@overload fun(commandList: CS.Barotrauma.SpriteRecorder.Command[], startIndex: integer, count: integer): CS.Barotrauma.SpriteRecorder.RecordedBuffer
CS.Barotrauma.SpriteRecorder.RecordedBuffer = {}

---@class CS.Barotrauma.SpriteSheet: CS.Barotrauma.Sprite
---@field FrameCount integer
---@field FrameSize CS.Microsoft.Xna.Framework.Point
---@field private emptyFrames integer
---@field private sourceRects CS.Microsoft.Xna.Framework.Rectangle[]
---@overload fun(element: CS.Barotrauma.ContentXElement, path?: string, file?: string): CS.Barotrauma.SpriteSheet
---@overload fun(filePath: string, columnCount: integer, rowCount: integer, origin: CS.Microsoft.Xna.Framework.Vector2, sourceRect: (CS.Microsoft.Xna.Framework.Rectangle | nil)): CS.Barotrauma.SpriteSheet
CS.Barotrauma.SpriteSheet = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param rotate number
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@param spriteEffect? CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@param depth number | nil
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch, spriteIndex: integer, pos: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, origin: CS.Microsoft.Xna.Framework.Vector2, rotate: number, scale: CS.Microsoft.Xna.Framework.Vector2, spriteEffect?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, depth: (number | nil))
function CS.Barotrauma.SpriteSheet.Draw(spriteBatch, pos, color, origin, rotate, scale, spriteEffect, depth) end

--- When this spritesheet is used for an animation, returns the current spriteIndex based on the given animation speed.
---@param animationSpeed number
---@param animatePaused? boolean
---@return integer
function CS.Barotrauma.SpriteSheet.GetAnimatedSpriteIndex(animationSpeed, animatePaused) end

---@private
---@param columnCount integer
---@param rowCount integer
function CS.Barotrauma.SpriteSheet.Init(columnCount, rowCount) end

---@class CS.Barotrauma.SquareLine
---@field Points CS.Microsoft.Xna.Framework.Vector2[]
---@field Type CS.Barotrauma.SquareLine.LineType
---@overload fun(Points: CS.Microsoft.Xna.Framework.Vector2[], Type: CS.Barotrauma.SquareLine.LineType): CS.Barotrauma.SquareLine
CS.Barotrauma.SquareLine = {}

---@enum CS.Barotrauma.SquareLine.LineType
CS.Barotrauma.SquareLine.LineType = {
    FourPointForwardsLine = 0,
    SixPointBackwardsLine = 1,
}

---@class CS.Barotrauma.StartItem
---@field Amount integer
---@field Item CS.Barotrauma.Identifier
---@field MultiPlayerOnly boolean
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.StartItem
CS.Barotrauma.StartItem = {}

--- Additive sets of items spawned only at the start of the game.
---@class CS.Barotrauma.StartItemSet: CS.Barotrauma.PrefabWithUintIdentifier
---@field Items CS.Barotrauma.StartItem[]
--- The order in which the sets are displayed in menus
---@field Order integer
---@field Sets fun(): CS.Barotrauma.StartItemSet
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.StartItemsFile): CS.Barotrauma.StartItemSet
CS.Barotrauma.StartItemSet = {}

function CS.Barotrauma.StartItemSet.Dispose() end

---@class CS.Barotrauma.StartItemsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.StartItemSet>
---@field protected Prefabs fun(): CS.Barotrauma.StartItemSet
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.StartItemsFile
CS.Barotrauma.StartItemsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.StartItemSet
function CS.Barotrauma.StartItemsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StartItemsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StartItemsFile.MatchesSingular(identifier) end

---@enum CS.Barotrauma.StartingBalanceAmountOption
CS.Barotrauma.StartingBalanceAmountOption = {
    Low = 0,
    Medium = 1,
    High = 2,
}

--- StatTypes are used to alter several traits of a character. They are mostly used by talents. A lot of StatTypes use a "percentage" value. The way this works is that the value is 0 by default and 1 is added to the value of the stat type to get the final multiplier. For example if the value is set to 0.2 then 1 is added to it making it 1.2 and that is used as a multiplier. This makes it so values between -100% and +100% can be easily represented as -1 and 1 respectively. For example 0.5 would translate to 1.5 for +50% and -0.2 would translate to 0.8 for -20% multiplier.
---@enum CS.Barotrauma.StatTypes
CS.Barotrauma.StatTypes = {
    None = 0,
    ElectricalSkillBonus = 1,
    HelmSkillBonus = 2,
    MechanicalSkillBonus = 3,
    MedicalSkillBonus = 4,
    WeaponsSkillBonus = 5,
    HelmSkillOverride = 6,
    MedicalSkillOverride = 7,
    WeaponsSkillOverride = 8,
    ElectricalSkillOverride = 9,
    MechanicalSkillOverride = 10,
    MaximumHealthMultiplier = 11,
    MovementSpeed = 12,
    WalkingSpeed = 13,
    SwimmingSpeed = 14,
    PropulsionSpeed = 15,
    BuffDurationMultiplier = 16,
    DebuffDurationMultiplier = 17,
    MedicalItemEffectivenessMultiplier = 18,
    FlowResistance = 19,
    AttackMultiplier = 20,
    TeamAttackMultiplier = 21,
    RangedAttackSpeed = 22,
    RangedAttackMultiplier = 23,
    TurretAttackSpeed = 24,
    TurretPowerCostReduction = 25,
    TurretChargeSpeed = 26,
    MeleeAttackSpeed = 27,
    MeleeAttackMultiplier = 28,
    RangedSpreadReduction = 29,
    RepairSpeed = 30,
    MechanicalRepairSpeed = 31,
    ElectricalRepairSpeed = 32,
    DeconstructorSpeedMultiplier = 33,
    RepairToolStructureRepairMultiplier = 34,
    RepairToolStructureDamageMultiplier = 35,
    RepairToolDeattachTimeMultiplier = 36,
    MaxRepairConditionMultiplierMechanical = 37,
    MaxRepairConditionMultiplierElectrical = 38,
    IncreaseFabricationQuality = 39,
    GeneticMaterialRefineBonus = 40,
    GeneticMaterialTaintedProbabilityReductionOnCombine = 41,
    SkillGainSpeed = 42,
    ExtraLevelGain = 43,
    HelmSkillGainSpeed = 44,
    WeaponsSkillGainSpeed = 45,
    MedicalSkillGainSpeed = 46,
    ElectricalSkillGainSpeed = 47,
    MechanicalSkillGainSpeed = 48,
    MedicalItemApplyingMultiplier = 49,
    BuffItemApplyingMultiplier = 50,
    PoisonMultiplier = 51,
    TinkeringDuration = 52,
    TinkeringStrength = 53,
    TinkeringDamage = 54,
    ReputationGainMultiplier = 55,
    ReputationLossMultiplier = 56,
    MissionMoneyGainMultiplier = 57,
    ExperienceGainMultiplier = 58,
    MissionExperienceGainMultiplier = 59,
    ExtraMissionCount = 60,
    ExtraSpecialSalesCount = 61,
    StoreSellMultiplier = 62,
    StoreBuyMultiplierAffiliated = 63,
    StoreBuyMultiplier = 64,
    ShipyardBuyMultiplierAffiliated = 65,
    ShipyardBuyMultiplier = 66,
    MaxAttachableCount = 67,
    ExplosionRadiusMultiplier = 68,
    ExplosionDamageMultiplier = 69,
    FabricationSpeed = 70,
    BallastFloraDamageMultiplier = 71,
    HoldBreathMultiplier = 72,
    Apprenticeship = 73,
    CPRBoost = 74,
    LockedTalents = 75,
    HireCostMultiplier = 76,
    InventoryExtraStackSize = 77,
    SoundRangeMultiplier = 78,
    SightRangeMultiplier = 79,
    DualWieldingPenaltyReduction = 80,
    NaturalMeleeAttackMultiplier = 81,
    NaturalRangedAttackMultiplier = 82,
    AimWobble = 83,
}

--- StatusEffects can be used to execute various kinds of effects: modifying the state of some entity in some way, spawning things, playing sounds, emitting particles, creating fire and explosions, increasing a characters' skill. They are a crucial part of modding Barotrauma: all kinds of custom behaviors of an item or a creature for example are generally created using StatusEffects.
---@class CS.Barotrauma.StatusEffect
---@field Afflictions CS.Barotrauma.Affliction[]
--- Disabled effects will no longer be executed. Used to make oneShot effects only execute once. Also used to disable status effect overrides before the override has been applied.
---@field Disabled boolean
---@field Explosions fun(): CS.Barotrauma.Explosion
---@field HasConditions boolean
--- An offset added to the position of the effect is executed at. Only relevant if the effect does something where position matters, for example emitting particles or explosions, spawning something or playing sounds.
---@field Offset CS.Microsoft.Xna.Framework.Vector2
--- Should Offset be rotated, flipped and scaled based on the entity that this effect is executed by? Currently only supports status effects in items.
---@field OffsetCopiesEntityTransform boolean
--- An random offset (in a random direction) added to the position of the effect is executed at. Only relevant if the effect does something where position matters, for example emitting particles or explosions, spawning something or playing sounds.
---@field RandomOffset number
--- How close to the entity executing the effect the targets must be. Only applicable if targeting NearbyCharacters or NearbyItems.
---@field Range number
---@field Sounds fun(): CS.Barotrauma.RoundSound
---@field SpawnCharacters fun(): CS.Barotrauma.StatusEffect.CharacterSpawnInfo
---@field Tags string
--- Identifier(s), tag(s) or species name(s) of the entity the effect can target. Null if there's no identifiers.
---@field TargetIdentifiers fun(): CS.Barotrauma.Identifier
--- If set to the name of one of the target's ItemComponents, the effect is only applied on that component. Only works on items.
---@field TargetItemComponent CS.Barotrauma.Identifier
--- If set, the effect will only modify particle emitters of the target, defined with this id.
---@field TargetParticleEmitter CS.Barotrauma.Identifier
--- What should this status effect be applied on?
---@field TargetTypes CS.Barotrauma.StatusEffect.TargetType
---@field Type CS.Barotrauma.ActionType
--- Can the StatusEffect be applied when the item applying it is broken?
---@field AllowWhenBroken boolean
---@field AttackMultiplier number
--- Normally using a StatusEffect to heal someone's afflictions gives an amount of medical skill relative to the amount of health the target regained. This can be used to disable that behavior, in case there are items that "heal" someone without being considered medical items or something that should give medical skill.
---@field CanGiveMedicalSkill boolean
--- Only applicable for StatusEffects with a duration or delay. Should the conditional checks only be done when the effect triggers, or for the whole duration it executes / when the delay runs out and the effect executes? In other words, if false, the conditionals are only checked once when the effect triggers, but after that it can keep running for the whole duration, or is guaranteed to execute after the delay.
---@field CheckConditionalAlways boolean
--- How long the effect runs (in seconds). Note that if Stackable is true, there can be multiple instances of the effect running at a time. In other words, if the effect has a duration and executes every frame, you probably want to make it non-stackable or it'll lead to a large number of overlapping effects running at the same time.
---@field Duration number
---@field FireSize number
--- Optional identifier, which can be used for overriding specific status effects. E.g. an ammo box can override some status effects defined for the turret.
---@field Identifier CS.Barotrauma.Identifier
--- The interval at which the effect is executed. The difference between delay and interval is that effects with a delay find the targets, check the conditions, etc immediately when Apply is called, but don't apply the effects until the delay has passed. Effects with an interval check if the interval has passed when Apply is called and apply the effects if it has, otherwise they do nothing. Using this is preferred for performance reasons.
---@field Interval number
--- Is the status effect defined as an override of another status effect? Overriding status effects should be defined for items that can be contained, and they override a specific status effect of the parent (or an item linked to the parent).
---@field IsOverride boolean
--- If enabled, this effect can only execute inside a hull.
---@field OnlyInside boolean
--- If enabled, this effect can only execute outside hulls.
---@field OnlyOutside boolean
--- If enabled, this effect will only affect targets in the same hull. Only works in conjunction with Range.
---@field OnlySameHull boolean
--- If enabled, the effect only executes when the entity receives damage from a player character (a character controlled by a human player). Only valid for characters, and effects of the type OnDamaged.
---@field OnlyWhenDamagedByPlayer boolean
---@field PropertyEffects CS.System.ValueTuple<CS.Barotrauma.Identifier, any>[]
--- Only relevant if Interval is set. If true, the initial interval timer is randomized, meaning it will take 0-Interval seconds for the effect to execute for the first time.
---@field RandomizeInitialInterval boolean
---@field ReduceAffliction CS.System.ValueTuple<CS.Barotrauma.Identifier, number>[]
--- Only valid if the effect is non-stackable and has a duration. If the effect is reapplied while it's already running, should it reset the duration of the existing effect (i.e. keep the existing effect running)?
---@field ResetDurationWhenReapplied boolean
--- How many limbs the status effect can sever when it executes. Relevant for status effects that can target multiple limbs at the same time. If negative, there's no limit. If a SeverLimb element is used on an effect that targets a character without specifying targetLimbs, it attempts to sever any of the character's limbs in a random order.
---@field SeverLimbsCount integer
--- The probability of severing a limb damaged by this status effect. If the effect targets multiple limbs, each limb is severed with this probability until SeverLimbsCount is reached. The effect must either apply afflictions on a limb or use a SeverLimb child element for this property to work. Only valid when targeting characters or limbs.
---@field SeverLimbsProbability number
--- Only valid if the effect has a duration or delay. Can the effect be applied on the same target(s) if the effect is already being applied?
---@field Stackable boolean
--- Makes Contained also target all items within their subcontainers recursively.
---@field TargetContainedRecursively boolean
--- Index of the slot the target must be in. Only valid when targeting a Contained item.
---@field TargetSlot integer
--- Can be used to make the effect unlock a fabrication recipe (or multiple recipes separated by a comma) globally for the entire crew.
---@field UnlockRecipes fun(): CS.Barotrauma.Identifier
---@field private _type CS.Barotrauma.ActionType
--- Tags to add to the targeted item(s) without removing existing tags in that item.
---@field private addTags CS.Barotrauma.Identifier[]
---@field private aiTriggers CS.Barotrauma.StatusEffect.AITrigger[]
--- Can this effect decapitate a living character? Applies to both ways this effect can sever limbs: the damage it deals to the limbs, and any explicit SeverLimb/BreakLimb element. Set with the "allowbeheading" attribute, can be set on both the effect itself or on SeverLimb/BreakLimb. Defaults to true.
---@field private allowBeheading boolean
---@field private animationsToTrigger CS.Barotrauma.StatusEffect.AnimLoadInfo[]
---@field private conditionalLogicalOperator CS.Barotrauma.PropertyConditional.LogicalOperatorType
--- Identifier of a container the character's items should be moved into when the character is removed. Only valid if the effect removes the character.
---@field private containerForItemsOnCharacterRemoval CS.Barotrauma.Identifier
---@field protected currentTargets CS.Barotrauma.ISerializableEntity[]
--- If set to true, the values will not be multiplied by the elapsed time. In other words, the values are treated as an increase per frame, as opposed to an increase per second. Useful for effects that are intended to just run for one frame (e.g. firing a gun, an explosion).
---@field private disableDeltaTime boolean
---@field private dropContainedItems boolean
---@field private dropItem boolean
--- Can be used to tag the target entity/entities as targets in an event.
---@field private eventTargetTags CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>[]
---@field private explosions CS.Barotrauma.Explosion[]
---@field private failedAnimations fun(): CS.System.ValueTuple<CS.Barotrauma.Character, CS.Barotrauma.StatusEffect.AnimLoadInfo>
--- Each new sound overrides the existing sounds that were launched with this status effect, meaning the old sound will be faded out and disposed and the new sound will be played instead of the old. Normally the call to play the sound is ignored if there's an existing sound playing when the effect triggers. Used for example for ensuring that rapid playing sounds restart playing even when the previous clip(s) have not yet stopped. Use with caution.
---@field private forcePlaySounds boolean
--- If set to true, the character targeted by this effect's "forcesay" command will be able to say the line even if they can't normally speak.
---@field private forceSayEvenIfCantSpeak boolean
--- If set, the character targeted by this effect will send the corresponding localized text that has the specified identifier in the chat.
---@field private forceSayIdentifier CS.Barotrauma.Identifier
--- If set to true, the character targeted by this effect's "forcesay" command will send their message in the radio.
---@field private forceSayInRadio boolean
--- When enabled, the elements will consider the owner of the inventory this item is in as the user of the status effect.
---@field private getUserFromParentInventory boolean
---@field private giveExperiences integer[]
---@field private giveSkills CS.Barotrauma.StatusEffect.GiveSkill[]
---@field giveTalentInfos CS.Barotrauma.StatusEffect.GiveTalentInfo[]
---@field private hideLimb boolean
---@field private hideLimbTimer number
---@field private ignoreMuffling boolean
---@field private intervalTimers table<CS.Barotrauma.Entity, number>
---@field private isOverrideInitialized boolean
---@field private lastPlayingSound CS.Barotrauma.RoundSound
--- How long _can_ the event run (in seconds). The difference to duration is that lifetime doesn't force the effect to run for the given amount of time, only restricts how long it can run in total. For example, you could have an effect that makes a projectile emit particles for 1 second when it's active, and not do anything after that.
---@field private lifeTime number
---@field private lifeTimer number
---@field private loopSound boolean
---@field private loopStartTime number
--- Should the affliction strength be directly proportional to the maximum vitality of the character? In other words, when enabled, the strength of the affliction(s) caused by this effect is higher on higher-vitality characters. Can be used to make characters take the same relative amount of damage regardless of their maximum vitality.
---@field private multiplyAfflictionsByMaxVitality boolean
--- Makes the effect only execute once. After it has executed, it'll never execute again (during the same round).
---@field private oneShot boolean
---@field private particleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private playSoundAfterLoadedCoroutine CS.Barotrauma.CoroutineHandle
--- Should the sound(s) configured in the effect be played if the required items aren't found?
---@field private playSoundOnRequiredItemFailure boolean
---@field private propertyConditionals CS.Barotrauma.PropertyConditional[]
---@field private randomCondition CS.Microsoft.Xna.Framework.Vector2
--- If enabled, the effect removes all talents from the target and refunds the talent points.
---@field refundTalents boolean
---@field private removeCharacter boolean
---@field private removeItem boolean
--- Tags to remove from the targeted item(s) without affecting other tags in that item. Note that prefab tags cannot be removed.
---@field private removeTags CS.Barotrauma.Identifier[]
--- Which type of afflictions the target must receive for the StatusEffect to be applied. Only valid when the type of the effect is OnDamaged.
---@field private requiredAfflictions fun(): CS.System.ValueTuple<CS.Barotrauma.Identifier, number>
---@field private requiredItems CS.Barotrauma.RelatedItem[]
--- If set to true, the effect will set the properties of the target to the given values, instead of incrementing them by the given value.
---@field private setValue boolean
---@field private severLimb boolean
---@field private soundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private soundEmitter CS.Barotrauma.Entity
---@field private soundSelectionMode CS.Barotrauma.Items.Components.SoundSelectionMode
---@field private sounds CS.Barotrauma.RoundSound[]
---@field sourceBody CS.Barotrauma.PhysicsBody
--- If enabled, one of the characters this effect is configured to spawn is selected randomly, as opposed to spawning all of them.
---@field private spawnCharacterRandomly boolean
---@field private spawnCharacters CS.Barotrauma.StatusEffect.CharacterSpawnInfo[]
--- If enabled, one of the items this effect is configured to spawn is selected randomly, as opposed to spawning all of them.
---@field private spawnItemRandomly boolean
---@field private spawnItems CS.Barotrauma.StatusEffect.ItemSpawnInfo[]
---@field private statusEffectActions CS.Barotrauma.Plugins.IStatusEffectAction[]
--- Can be used in conditionals to check if a StatusEffect with a specific tag is currently running. Only relevant for effects with a non-zero duration.
---@field private statusEffectTags fun(): CS.Barotrauma.Identifier
---@field private steamTimeLineEventToTrigger CS.Barotrauma.StatusEffect.SteamTimeLineEvent
---@field private talentTriggers CS.Barotrauma.Identifier[]
--- Which types of limbs this effect can target? Only valid when targeting characters or limbs.
---@field targetLimbs CS.Barotrauma.LimbType[]
--- If the effect triggers a scripted event, the entity executing this effect is added as a target for the event using the specified tag. For example, a character could have an effect that executes when the character takes damage, and triggers an event that makes said character say something.
---@field private triggeredEventEntityTag CS.Barotrauma.Identifier
--- If the effect triggers a scripted event, the target of this effect is added as a target for the event using the specified tag. For example, an item could have an effect that executes when used on some character, and triggers an event that makes said character say something.
---@field private triggeredEventTargetTag CS.Barotrauma.Identifier
--- If the effect triggers a scripted event, the user of the StatusEffect (= the character who caused it to happen, e.g. a character who used an item) is added as a target for the event using the specified tag. For example, a gun could have an effect that executes when a character uses it, and triggers an event that makes said character say something.
---@field private triggeredEventUserTag CS.Barotrauma.Identifier
--- A list of events triggered by this status effect. The fields triggeredEventTargetTag, triggeredEventEntityTag, triggeredEventUserTag can be used to mark the target of the effect, the entity executing it, or the user as targets for the scripted event.
---@field private triggeredEvents CS.Barotrauma.EventPrefab[]
--- When an item component is defined, the status effect of type "OnUse" requires a specific type of item component to have been used before this effect can be launched.
---@field private useDependedItemComponent CS.Barotrauma.Identifier
--- When an item component is defined, the status effect targets the Character) method of that specific item component, instead of calling the method for the entire item and all its components, as is the default.
---@field private useItemComponent CS.Barotrauma.Identifier
---@field private useItemCount integer
---@field private user CS.Barotrauma.Character
---@field private ActiveLoopingSounds fun(): CS.Barotrauma.StatusEffect
---@field DurationList CS.Barotrauma.DurationListElement[]
---@field private FieldNames fun(): CS.Barotrauma.Identifier
---@field private LastMuffleCheckTime number
---@field private intervalsToRemove CS.Barotrauma.Entity[]
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.StatusEffect
CS.Barotrauma.StatusEffect = {}

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param targets CS.Barotrauma.ISerializableEntity[]
function CS.Barotrauma.StatusEffect.AddNearbyTargets(worldPosition, targets) end

---@param tag CS.Barotrauma.Identifier
function CS.Barotrauma.StatusEffect.AddTag(tag) end

---@protected
---@param deltaTime number
---@param entity CS.Barotrauma.Entity
---@param targets fun(): CS.Barotrauma.ISerializableEntity
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(type: CS.Barotrauma.ActionType, deltaTime: number, entity: CS.Barotrauma.Entity, target: CS.Barotrauma.ISerializableEntity, worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil))
---@overload fun(type: CS.Barotrauma.ActionType, deltaTime: number, entity: CS.Barotrauma.Entity, targets: (fun(): CS.Barotrauma.ISerializableEntity), worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil))
function CS.Barotrauma.StatusEffect.Apply(deltaTime, entity, targets, worldPosition) end

---@private
---@param deltaTime number
---@param entity CS.Barotrauma.Entity
---@param targets fun(): CS.Barotrauma.ISerializableEntity
---@param currentHull CS.Barotrauma.Hull
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param playSound boolean
function CS.Barotrauma.StatusEffect.ApplyProjSpecific(deltaTime, entity, targets, currentHull, worldPosition, playSound) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@param property CS.Barotrauma.SerializableProperty
---@param value any
---@param deltaTime number
function CS.Barotrauma.StatusEffect.ApplyToProperty(target, property, value, deltaTime) end

---@private
---@param propertyName CS.Barotrauma.Identifier
---@param value any
---@return boolean
---@return number
function CS.Barotrauma.StatusEffect.ChangesItemCondition(propertyName, value) end

---@private
---@param entity CS.Barotrauma.Entity
---@param targetCharacter CS.Barotrauma.Character
---@param deltaTime number
---@return number
function CS.Barotrauma.StatusEffect.GetAfflictionMultiplier(entity, targetCharacter, deltaTime) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@return CS.Barotrauma.Character
function CS.Barotrauma.StatusEffect.GetCharacterFromTarget(target) end

--- Returns the first non-removed limb of the character matching targetLimbs, or null if there's none.
---@protected
---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.Limb
function CS.Barotrauma.StatusEffect.GetFirstTargetLimb(character) end

---@private
---@param entity CS.Barotrauma.Entity
---@return CS.Barotrauma.Hull
function CS.Barotrauma.StatusEffect.GetHull(entity) end

---@private
---@param currValue number
---@param newValue number
---@param deltaTime number
---@return number
function CS.Barotrauma.StatusEffect.GetModifiedValue(currValue, newValue, deltaTime) end

---@private
---@param affliction CS.Barotrauma.Affliction
---@param entity CS.Barotrauma.Entity
---@param targetCharacter CS.Barotrauma.Character
---@param deltaTime number
---@param multiplyByMaxVitality boolean
---@return CS.Barotrauma.Affliction
function CS.Barotrauma.StatusEffect.GetMultipliedAffliction(affliction, entity, targetCharacter, deltaTime, multiplyByMaxVitality) end

---@protected
---@param entity CS.Barotrauma.Entity
---@param targets fun(): CS.Barotrauma.ISerializableEntity
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.StatusEffect.GetPosition(entity, targets, worldPosition) end

---@param attackResult CS.Barotrauma.AttackResult
---@return boolean
function CS.Barotrauma.StatusEffect.HasRequiredAfflictions(attackResult) end

---@param targets fun(): CS.Barotrauma.ISerializableEntity
---@return boolean
---@overload fun(targets: (fun(): CS.Barotrauma.ISerializableEntity), conditionals: (fun(): CS.Barotrauma.PropertyConditional), targetingContainer?: boolean): boolean
function CS.Barotrauma.StatusEffect.HasRequiredConditions(targets) end

---@param entity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.StatusEffect.HasRequiredItems(entity) end

---@param tag CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StatusEffect.HasTag(tag) end

---@param targetType CS.Barotrauma.StatusEffect.TargetType
---@return boolean
function CS.Barotrauma.StatusEffect.HasTargetType(targetType) end

---@return boolean
function CS.Barotrauma.StatusEffect.IncreasesItemCondition() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
function CS.Barotrauma.StatusEffect.InitProjSpecific(element, parentDebugName) end

---@param targetStatusEffect CS.Barotrauma.StatusEffect
function CS.Barotrauma.StatusEffect.InitializeOverride(targetStatusEffect) end

---@protected
---@param entity CS.Barotrauma.ISerializableEntity
---@return boolean
---@overload fun(itemComponent: CS.Barotrauma.Items.Components.ItemComponent): boolean
---@overload fun(item: CS.Barotrauma.Item): boolean
---@overload fun(character: CS.Barotrauma.Character): boolean
function CS.Barotrauma.StatusEffect.IsValidTarget(entity) end

---@private
---@param limb CS.Barotrauma.Limb
---@return boolean
function CS.Barotrauma.StatusEffect.IsValidTargetLimb(limb) end

---@param element CS.Barotrauma.ContentXElement
---@param parentDebugName string
---@return CS.Barotrauma.StatusEffect
function CS.Barotrauma.StatusEffect.Load(element, parentDebugName) end

--- Does the item match the conditionals that require some specific item tags? NOTE: returns true if there are no such conditionals.
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.StatusEffect.MatchesTagConditionals(itemPrefab) end

---@private
---@param entity CS.Barotrauma.Entity
---@param hull CS.Barotrauma.Hull
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.StatusEffect.PlaySound(entity, hull, worldPosition) end

---@return boolean
function CS.Barotrauma.StatusEffect.ReducesItemCondition() end

--- Register results of the afflictions that the status effect applied on the target (e.g. buffs), giving the user medical skill and indicating the treatment in the UI. The effects of reducing afflictions are handled when going through the ReduceAffliction.
---@private
---@param user CS.Barotrauma.Character
---@param item CS.Barotrauma.Item
---@param limb CS.Barotrauma.Limb
---@param affliction CS.Barotrauma.Affliction
---@param result CS.Barotrauma.AttackResult
function CS.Barotrauma.StatusEffect.RegisterTreatmentResults(user, item, limb, affliction, result) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.StatusEffect.RemoveCharacter(character) end

function CS.Barotrauma.StatusEffect.ResetOverride() end

---@param user CS.Barotrauma.Character
function CS.Barotrauma.StatusEffect.SetUser(user) end

--- Indicates that the And operator should short-circuit when a condition is false
---@private
---@param condition boolean
---@return boolean
---@return boolean
function CS.Barotrauma.StatusEffect.ShouldShortCircuitLogicalAndOperator(condition) end

--- Indicates that the Or operator should short-circuit when a condition is true
---@private
---@param condition boolean
---@return boolean
---@return boolean
function CS.Barotrauma.StatusEffect.ShouldShortCircuitLogicalOrOperator(condition) end

---@param entity CS.Barotrauma.Entity
---@param deltaTime number
---@return boolean
function CS.Barotrauma.StatusEffect.ShouldWaitForInterval(entity, deltaTime) end

---@private
---@param chosenItemSpawnInfo CS.Barotrauma.StatusEffect.ItemSpawnInfo
---@param entity CS.Barotrauma.Entity
---@param sourceBody CS.Barotrauma.PhysicsBody
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param targetEntity CS.Barotrauma.Entity
function CS.Barotrauma.StatusEffect.SpawnItem(chosenItemSpawnInfo, entity, sourceBody, position, targetEntity) end

function CS.Barotrauma.StatusEffect.StopAll() end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@param entity CS.Barotrauma.Entity
function CS.Barotrauma.StatusEffect.TryTriggerAnimation(target, entity) end

---@param deltaTime number
function CS.Barotrauma.StatusEffect.UpdateAll(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.StatusEffect.UpdateAllProjSpecific(deltaTime) end

---@class CS.Barotrauma.StatusEffect.AITrigger
---@field AllowToBeOverridden boolean
---@field AllowToOverride boolean
---@field Duration number
---@field IsActive boolean
---@field IsPermanent boolean
---@field IsTriggered boolean
---@field MinDamage number
---@field Name string
---@field Probability number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field State CS.Barotrauma.AIState
---@field Timer number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.StatusEffect.AITrigger
CS.Barotrauma.StatusEffect.AITrigger = {}

function CS.Barotrauma.StatusEffect.AITrigger.Launch() end

function CS.Barotrauma.StatusEffect.AITrigger.Reset() end

---@param deltaTime number
function CS.Barotrauma.StatusEffect.AITrigger.UpdateTimer(deltaTime) end

---@class CS.Barotrauma.StatusEffect.AbilityStatusEffectIdentifier: CS.Barotrauma.Abilities.AbilityObject
---@field EffectIdentifier CS.Barotrauma.Identifier
---@overload fun(effectIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.StatusEffect.AbilityStatusEffectIdentifier
CS.Barotrauma.StatusEffect.AbilityStatusEffectIdentifier = {}

---@class CS.Barotrauma.StatusEffect.AnimLoadInfo
---@field ExpectedSpeciesNames CS.Barotrauma.Identifier[]
---@field File CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>
---@field Priority number
---@field Type CS.Barotrauma.AnimationType
---@overload fun(Type: CS.Barotrauma.AnimationType, File: CS.Barotrauma.Either<string, CS.Barotrauma.ContentPath>, Priority: number, ExpectedSpeciesNames: CS.Barotrauma.Identifier[]): CS.Barotrauma.StatusEffect.AnimLoadInfo
CS.Barotrauma.StatusEffect.AnimLoadInfo = {}

---@class CS.Barotrauma.StatusEffect.CharacterSpawnInfo
---@field AfflictionOnSpawn CS.Barotrauma.Identifier
---@field AfflictionStrength integer
---@field Count integer
---@field ForceFriendlyWithGroup CS.Barotrauma.Identifier
---@field InheritEventTags boolean
---@field InheritTeam boolean
---@field Name string
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field RemovePreviousCharacter boolean
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SpeciesName CS.Barotrauma.Identifier
---@field Spread number
---@field Stun integer
---@field TotalMaxCount integer
---@field TransferAfflictions boolean
---@field TransferBuffs boolean
---@field TransferControl boolean
---@field TransferInventory boolean
---@operator len: integer
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.StatusEffect.CharacterSpawnInfo
CS.Barotrauma.StatusEffect.CharacterSpawnInfo = {}

---@class CS.Barotrauma.StatusEffect.GiveSkill
---@field AlwayShowNotification boolean
---@field Amount number
---@field Proportional boolean
---@field SkillIdentifier CS.Barotrauma.Identifier
---@field TriggerTalents boolean
---@field UseDeltaTime boolean
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.StatusEffect.GiveSkill
CS.Barotrauma.StatusEffect.GiveSkill = {}

---@class CS.Barotrauma.StatusEffect.GiveTalentInfo
---@field GiveRandom boolean
---@field TalentIdentifiers CS.Barotrauma.Identifier[]
---@overload fun(element: CS.System.Xml.Linq.XElement, _: string): CS.Barotrauma.StatusEffect.GiveTalentInfo
CS.Barotrauma.StatusEffect.GiveTalentInfo = {}

---@class CS.Barotrauma.StatusEffect.ItemSpawnInfo
---@field InheritEventTags boolean
---@field AimSpreadRad number
---@field Condition number
---@field Equip boolean
---@field Impulse number
---@field InheritCondition boolean
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field MaxCount integer
---@field MinCount integer
---@field Probability number
---@field RotationRad number
---@field RotationType CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnRotationType
---@field SpawnIfCantBeContained boolean
---@field SpawnIfInventoryFull boolean
---@field SpawnIfNotInInventory boolean
---@field SpawnPosition CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnPositionType
---@field Spread number
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.StatusEffect.ItemSpawnInfo
CS.Barotrauma.StatusEffect.ItemSpawnInfo = {}

---@param randSync CS.Barotrauma.Rand.RandSync
---@return integer
function CS.Barotrauma.StatusEffect.ItemSpawnInfo.GetCount(randSync) end

---@enum CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnPositionType
CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnPositionType = {
    This = 0,
    ThisInventory = 1,
    SameInventory = 2,
    ContainedInventory = 3,
    Target = 4,
}

---@enum CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnRotationType
CS.Barotrauma.StatusEffect.ItemSpawnInfo.SpawnRotationType = {
    None = 0,
    This = 1,
    Target = 2,
    Limb = 3,
    MainLimb = 4,
    Collider = 5,
    Random = 6,
}

---@alias CS.Barotrauma.StatusEffect.ShouldShortCircuit fun(condition: boolean, valueToReturn: boolean): boolean

---@class CS.Barotrauma.StatusEffect.SteamTimeLineEvent
---@field description string
---@field icon string
---@field title string
---@overload fun(title: string, description: string, icon: string): CS.Barotrauma.StatusEffect.SteamTimeLineEvent
CS.Barotrauma.StatusEffect.SteamTimeLineEvent = {}

---@enum CS.Barotrauma.StatusEffect.TargetType
CS.Barotrauma.StatusEffect.TargetType = {
    This = 1,
    Parent = 2,
    Character = 4,
    Contained = 8,
    NearbyCharacters = 16,
    NearbyItems = 32,
    UseTarget = 64,
    Hull = 128,
    Limb = 256,
    AllLimbs = 512,
    LastLimb = 1024,
    LinkedEntities = 2048,
    LinkedItemComponent = 4096,
    ParentLinkedItemComponent = 8192,
    Undefined = 16384,
}

--- Executes all the StatusEffects defined as child elements of the action.
---@class CS.Barotrauma.StatusEffectAction: CS.Barotrauma.EventAction
---@field TargetTag CS.Barotrauma.Identifier
---@field private actionIndex integer
---@field private effects CS.Barotrauma.StatusEffect[]
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.StatusEffectAction
CS.Barotrauma.StatusEffectAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.StatusEffectAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.StatusEffectAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.StatusEffectAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.StatusEffectAction.Update(deltaTime) end

---@enum CS.Barotrauma.SteamTimelineManager.TimelineGameMode
CS.Barotrauma.SteamTimelineManager.TimelineGameMode = {
    Playing = 0,
    Staging = 1,
    Menus = 2,
    LoadingScreen = 3,
}

---@class CS.Barotrauma.SteamWorkshopId: CS.Barotrauma.ContentPackageId
---@field StringRepresentation string
---@field Value string
---@field private Prefix string
---@overload fun(value: string): CS.Barotrauma.SteamWorkshopId
CS.Barotrauma.SteamWorkshopId = {}

---@param obj any
---@return boolean
function CS.Barotrauma.SteamWorkshopId.Equals(obj) end

---@return integer
function CS.Barotrauma.SteamWorkshopId.GetHashCode() end

---@param s string
---@return CS.Barotrauma.Option<CS.Barotrauma.SteamWorkshopId>
function CS.Barotrauma.SteamWorkshopId.Parse(s) end

---@return string
---@overload fun(id: string): string
function CS.Barotrauma.SteamWorkshopId.ToWorkshopURL() end

---@class CS.Barotrauma.SteeringManager
---@field AvoidDir CS.Microsoft.Xna.Framework.Vector2
---@field AvoidLookAheadPos CS.Microsoft.Xna.Framework.Vector2
---@field AvoidRayCastHitPosition CS.Microsoft.Xna.Framework.Vector2
---@field WanderAngle number
---@field avoidDirStrength number
---@field private avoidRayCastHit boolean
---@field private desiredAvoidDirection CS.Microsoft.Xna.Framework.Vector2
---@field protected host CS.Barotrauma.ISteerable
---@field private lastRayCastTime number
--- Previous known direction the target was seeking towards, used in the avoidance behavior to see which direction we should look for obstacles in
---@field private lastSeekDir CS.Microsoft.Xna.Framework.Vector2 | nil
---@field protected steering CS.Microsoft.Xna.Framework.Vector2
---@field private wanderAngle number
---@field protected CircleDistance number
---@field protected CircleRadius number
---@field protected RayCastInterval number
--- Half-width for "shoulder" raycasts that check if the character's full width can pass (only while swimming). This will help avoid trying to go through too narrow gaps, and hugging too close to a hull and ending up getting stuck on turrets and other protrusions that have no static body.
---@field ShoulderRaycastWidth number
---@overload fun(host: CS.Barotrauma.ISteerable): CS.Barotrauma.SteeringManager
CS.Barotrauma.SteeringManager = {}

---@protected
---@param deltaTime number
---@param lookAheadDistance number
---@param weight number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.DoSteeringAvoid(deltaTime, lookAheadDistance, weight) end

---@protected
---@param target CS.Microsoft.Xna.Framework.Vector2
---@param weight number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.DoSteeringSeek(target, weight) end

---@protected
---@param weight number
---@param avoidWanderingOutsideLevel boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.DoSteeringWander(weight, avoidWanderingOutsideLevel) end

---@private
---@param lookAheadDir CS.Microsoft.Xna.Framework.Vector2
---@param maxDistance number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.GetDesiredAvoidDirection(lookAheadDir, maxDistance) end

function CS.Barotrauma.SteeringManager.Reset() end

function CS.Barotrauma.SteeringManager.ResetX() end

function CS.Barotrauma.SteeringManager.ResetY() end

--- Steer away from any obstacles in the direction the character is heading in. Can be used to make the character go around obstacles (although not very reliably, as there's no proper pathfinding involved here).
---@param deltaTime number
---@param lookAheadDistance number
---@param weight? number
function CS.Barotrauma.SteeringManager.SteeringAvoid(deltaTime, lookAheadDistance, weight) end

---@param deltaTime number
---@param velocity CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SteeringManager.SteeringManual(deltaTime, velocity) end

---@param targetSimPos CS.Microsoft.Xna.Framework.Vector2
---@param weight? number
function CS.Barotrauma.SteeringManager.SteeringSeek(targetSimPos, weight) end

---@param weight? number
---@param avoidWanderingOutsideLevel? boolean
function CS.Barotrauma.SteeringManager.SteeringWander(weight, avoidWanderingOutsideLevel) end

---@param speed number
function CS.Barotrauma.SteeringManager.Update(speed) end
