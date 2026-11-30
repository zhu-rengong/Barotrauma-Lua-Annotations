---@meta

--- Auto-generated from Farseer.NetStandard
--- Namespace: FarseerPhysics.Dynamics

---@class CS.FarseerPhysics.Dynamics.Body
---@field AngularDamping number
---@field AngularVelocity number
---@field Awake boolean
---@field BodyType CS.FarseerPhysics.BodyType
---@field CollidesWith CS.FarseerPhysics.Dynamics.Category
---@field CollidesWithMatchesBetweenFixtures boolean
---@field CollisionCategories CS.FarseerPhysics.Dynamics.Category
---@field CollisionCategoriesMatchBetweenFixtures boolean
---@field ContactList CS.FarseerPhysics.Dynamics.Contacts.ContactEdge
---@field Enabled boolean
---@field FixedRotation boolean
---@field Friction number
---@field GravityScale number
---@field IgnoreCCD boolean
---@field IgnoreGravity boolean
---@field Inertia number
---@field IsBullet boolean
---@field IslandIndex integer
---@field JointList CS.FarseerPhysics.Dynamics.Joints.JointEdge
---@field LinearDamping number
---@field LinearVelocity CS.Microsoft.Xna.Framework.Vector2
---@field LocalCenter CS.Microsoft.Xna.Framework.Vector2
---@field Mass number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Restitution number
---@field Revolutions number
---@field Rotation number
---@field SleepingAllowed boolean
---@field World CS.FarseerPhysics.Dynamics.World
---@field WorldCenter CS.Microsoft.Xna.Framework.Vector2
---@field ControllerFilter CS.FarseerPhysics.Common.PhysicsLogic.ControllerFilter
---@field FixtureList CS.FarseerPhysics.Dynamics.Fixture[]
---@field OnDisabled fun()
---@field OnEnabled fun()
---@field UserData any
---@field private _angularDamping number
---@field package _angularVelocity number
---@field private _awake boolean
---@field private _bodyType CS.FarseerPhysics.BodyType
---@field private _collidesWith CS.FarseerPhysics.Dynamics.Category
---@field private _collisionCategories CS.FarseerPhysics.Dynamics.Category
---@field package _enabled boolean
---@field private _fixedRotation boolean
---@field package _force CS.Microsoft.Xna.Framework.Vector2
---@field private _inertia number
---@field package _invI number
---@field package _invMass number
---@field package _island boolean
---@field private _linearDamping number
---@field package _linearVelocity CS.Microsoft.Xna.Framework.Vector2
---@field package _lock integer
---@field package _lockOrder integer
---@field private _mass number
---@field package _sleepTime number
---@field private _sleepingAllowed boolean
---@field package _sweep CS.FarseerPhysics.Common.Sweep
---@field package _torque number
---@field package _world CS.FarseerPhysics.Dynamics.World
---@field package _xf CS.FarseerPhysics.Common.Transform
---@field private gravityScale number
---@field package onCollisionEventHandler fun(sender: CS.FarseerPhysics.Dynamics.Fixture, other: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact): boolean
---@field package onSeparationEventHandler fun(sender: CS.FarseerPhysics.Dynamics.Fixture, other: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact)
---@field OnSeparation CS.EventFacade<fun(sender: CS.FarseerPhysics.Dynamics.Fixture, other: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact)>
---@overload fun(): CS.FarseerPhysics.Dynamics.Body
CS.FarseerPhysics.Dynamics.Body = {}

---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@param resetMassData? boolean
function CS.FarseerPhysics.Dynamics.Body.Add(fixture, resetMassData) end

---@package
---@param alpha number
function CS.FarseerPhysics.Dynamics.Body.Advance(alpha) end

---@param impulse number
function CS.FarseerPhysics.Dynamics.Body.ApplyAngularImpulse(impulse) end

---@param force CS.Microsoft.Xna.Framework.Vector2
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(force: CS.Microsoft.Xna.Framework.Vector2)
---@overload fun(force: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2)
---@overload fun(force: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2): nil, CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.ApplyForce(force) end

---@param impulse CS.Microsoft.Xna.Framework.Vector2
---@overload fun(impulse: CS.Microsoft.Xna.Framework.Vector2): nil, CS.Microsoft.Xna.Framework.Vector2
---@overload fun(impulse: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2)
---@overload fun(impulse: CS.Microsoft.Xna.Framework.Vector2, point: CS.Microsoft.Xna.Framework.Vector2): nil, CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.ApplyLinearImpulse(impulse) end

---@param torque number
function CS.FarseerPhysics.Dynamics.Body.ApplyTorque(torque) end

---@param world CS.FarseerPhysics.Dynamics.World
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.Body.Clone(world) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreateChainShape(vertices, collisionCategory, collidesWith) end

---@param radius number
---@param density number
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
---@overload fun(radius: number, density: number, offset: CS.Microsoft.Xna.Framework.Vector2, collisionCategory: CS.FarseerPhysics.Dynamics.Category, collidesWith: CS.FarseerPhysics.Dynamics.Category): CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreateCircle(radius, density, collisionCategory, collidesWith) end

---@param list CS.Microsoft.Xna.Framework.Vector2[][]
---@param density number
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture[]
function CS.FarseerPhysics.Dynamics.Body.CreateCompoundPolygon(list, density, collisionCategory, collidesWith) end

---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreateEdge(start, __end__, collisionCategory, collidesWith) end

---@param xRadius number
---@param yRadius number
---@param edges integer
---@param density number
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreateEllipse(xRadius, yRadius, edges, density, collisionCategory, collidesWith) end

---@param shape CS.FarseerPhysics.Collision.Shapes.Shape
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreateFixture(shape, collisionCategory, collidesWith) end

---@param radians number
---@param sides integer
---@param radius number
---@param closed boolean
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreateLineArc(radians, sides, radius, closed, collisionCategory, collidesWith) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreateLoopShape(vertices, collisionCategory, collidesWith) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param density number
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreatePolygon(vertices, density, collisionCategory, collidesWith) end

---@package
function CS.FarseerPhysics.Dynamics.Body.CreateProxies() end

---@param width number
---@param height number
---@param density number
---@param offset CS.Microsoft.Xna.Framework.Vector2
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture
---@overload fun(width: number, height: number, density: number, rotation: number, offset: CS.Microsoft.Xna.Framework.Vector2, collisionCategory: CS.FarseerPhysics.Dynamics.Category, collidesWith: CS.FarseerPhysics.Dynamics.Category): CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.CreateRectangle(width, height, density, offset, collisionCategory, collidesWith) end

---@param density number
---@param radians number
---@param sides integer
---@param radius number
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
---@param collidesWith CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Fixture[]
function CS.FarseerPhysics.Dynamics.Body.CreateSolidArc(density, radians, sides, radius, collisionCategory, collidesWith) end

---@param world CS.FarseerPhysics.Dynamics.World
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.Body.DeepClone(world) end

---@private
function CS.FarseerPhysics.Dynamics.Body.DestroyContacts() end

---@package
function CS.FarseerPhysics.Dynamics.Body.DestroyProxies() end

---@param localPoint CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(localPoint: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.GetLinearVelocityFromLocalPoint(localPoint) end

---@param worldPoint CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(worldPoint: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.GetLinearVelocityFromWorldPoint(worldPoint) end

---@param worldPoint CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(worldPoint: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.GetLocalPoint(worldPoint) end

---@param worldVector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(worldVector: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.GetLocalVector(worldVector) end

---@return CS.FarseerPhysics.Common.Transform
---@overload fun(): nil, CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Dynamics.Body.GetTransform() end

---@param localPoint CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(localPoint: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.GetWorldPoint(localPoint) end

---@param localVector CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(localVector: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.GetWorldVector(localVector) end

function CS.FarseerPhysics.Dynamics.Body.RefreshCollidesWithMatchesBetweenFixtures() end

function CS.FarseerPhysics.Dynamics.Body.RefreshCollisionCategoriesMatchBetweenFixtures() end

---@param fixture CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Body.Remove(fixture) end

function CS.FarseerPhysics.Dynamics.Body.ResetDynamics() end

function CS.FarseerPhysics.Dynamics.Body.ResetMassData() end

---@param category CS.FarseerPhysics.Dynamics.Category
function CS.FarseerPhysics.Dynamics.Body.SetCollidesWith(category) end

---@param category CS.FarseerPhysics.Dynamics.Category
function CS.FarseerPhysics.Dynamics.Body.SetCollisionCategories(category) end

---@param collisionGroup integer
function CS.FarseerPhysics.Dynamics.Body.SetCollisionGroup(collisionGroup) end

---@param friction number
function CS.FarseerPhysics.Dynamics.Body.SetFriction(friction) end

---@param isSensor boolean
function CS.FarseerPhysics.Dynamics.Body.SetIsSensor(isSensor) end

---@param restitution number
function CS.FarseerPhysics.Dynamics.Body.SetRestitution(restitution) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, rotation: number)
function CS.FarseerPhysics.Dynamics.Body.SetTransform(position, rotation) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param angle number
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Body.SetTransformIgnoreContacts(position, angle) end

---@package
---@param other CS.FarseerPhysics.Dynamics.Body
---@return boolean
function CS.FarseerPhysics.Dynamics.Body.ShouldCollide(other) end

---@package
function CS.FarseerPhysics.Dynamics.Body.SynchronizeFixtures() end

---@package
function CS.FarseerPhysics.Dynamics.Body.SynchronizeTransform() end

---@class CS.FarseerPhysics.Dynamics.Fixture
---@field Body CS.FarseerPhysics.Dynamics.Body
---@field CollidesWith CS.FarseerPhysics.Dynamics.Category
---@field CollisionCategories CS.FarseerPhysics.Dynamics.Category
---@field CollisionGroup integer
---@field Friction number
---@field IsSensor boolean
---@field Proxies CS.FarseerPhysics.Dynamics.FixtureProxy[]
---@field ProxyCount integer
---@field Restitution number
---@field Shape CS.FarseerPhysics.Collision.Shapes.Shape
---@field AfterCollision fun(sender: CS.FarseerPhysics.Dynamics.Fixture, other: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact, impulse: CS.FarseerPhysics.Dynamics.Contacts.ContactVelocityConstraint)
---@field BeforeCollision fun(sender: CS.FarseerPhysics.Dynamics.Fixture, other: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@field OnCollision fun(sender: CS.FarseerPhysics.Dynamics.Fixture, other: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact): boolean
---@field OnSeparation fun(sender: CS.FarseerPhysics.Dynamics.Fixture, other: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact)
---@field UserData any
---@field package _collidesWith CS.FarseerPhysics.Dynamics.Category
---@field package _collisionCategories CS.FarseerPhysics.Dynamics.Category
---@field package _collisionGroup integer
---@field private _friction number
---@field private _isSensor boolean
---@field private _restitution number
---@overload fun(collisionCategory: CS.FarseerPhysics.Dynamics.Category, collidesWith: CS.FarseerPhysics.Dynamics.Category): CS.FarseerPhysics.Dynamics.Fixture
---@overload fun(shape: CS.FarseerPhysics.Collision.Shapes.Shape, collisionCategory: CS.FarseerPhysics.Dynamics.Category, collidesWith: CS.FarseerPhysics.Dynamics.Category): CS.FarseerPhysics.Dynamics.Fixture
CS.FarseerPhysics.Dynamics.Fixture = {}

---@param body CS.FarseerPhysics.Dynamics.Body
---@return CS.FarseerPhysics.Dynamics.Fixture
---@overload fun(body: CS.FarseerPhysics.Dynamics.Body, shape: CS.FarseerPhysics.Collision.Shapes.Shape): CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.Fixture.CloneOnto(body) end

---@package
---@param broadPhase CS.FarseerPhysics.Collision.IBroadPhase
---@param xf CS.FarseerPhysics.Common.Transform
---@return nil
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Dynamics.Fixture.CreateProxies(broadPhase, xf) end

---@package
---@param broadPhase CS.FarseerPhysics.Collision.IBroadPhase
function CS.FarseerPhysics.Dynamics.Fixture.DestroyProxies(broadPhase) end

---@param childIndex integer
---@return nil
---@return CS.FarseerPhysics.Collision.AABB
function CS.FarseerPhysics.Dynamics.Fixture.GetAABB(childIndex) end

---@param input CS.FarseerPhysics.Collision.RayCastInput
---@param childIndex integer
---@return boolean
---@return CS.FarseerPhysics.Collision.RayCastOutput
---@return CS.FarseerPhysics.Collision.RayCastInput
function CS.FarseerPhysics.Dynamics.Fixture.RayCast(input, childIndex) end

---@private
function CS.FarseerPhysics.Dynamics.Fixture.Refilter() end

---@package
---@param broadPhase CS.FarseerPhysics.Collision.IBroadPhase
---@param transform1 CS.FarseerPhysics.Common.Transform
---@param transform2 CS.FarseerPhysics.Common.Transform
---@return nil
---@return CS.FarseerPhysics.Common.Transform
---@return CS.FarseerPhysics.Common.Transform
function CS.FarseerPhysics.Dynamics.Fixture.Synchronize(broadPhase, transform1, transform2) end

---@param point CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.Fixture.TestPoint(point) end

---@package
---@param broadPhase CS.FarseerPhysics.Collision.IBroadPhase
function CS.FarseerPhysics.Dynamics.Fixture.TouchProxies(broadPhase) end

---@class CS.FarseerPhysics.Dynamics.World
---@field AddRemoveTime CS.System.TimeSpan
---@field ContactCount integer
---@field ContactList fun(): CS.FarseerPhysics.Dynamics.Contacts.Contact
---@field ContactsUpdateTime CS.System.TimeSpan
---@field ContinuousPhysicsTime CS.System.TimeSpan
---@field ControllersUpdateTime CS.System.TimeSpan
---@field Enabled boolean
---@field Fluid CS.FarseerPhysics.Fluids.FluidSystem2
---@field IsLocked boolean
---@field Island CS.FarseerPhysics.Dynamics.Island
---@field NewContactsTime CS.System.TimeSpan
---@field ProxyCount integer
---@field SolveUpdateTime CS.System.TimeSpan
---@field UpdateTime CS.System.TimeSpan
---@field BodyAdded fun(sender: CS.FarseerPhysics.Dynamics.World, body: CS.FarseerPhysics.Dynamics.Body)
---@field BodyList CS.FarseerPhysics.Dynamics.Body[]
---@field BodyRemoved fun(sender: CS.FarseerPhysics.Dynamics.World, body: CS.FarseerPhysics.Dynamics.Body)
---@field ContactManager CS.FarseerPhysics.Dynamics.ContactManager
---@field ControllerAdded fun(sender: CS.FarseerPhysics.Dynamics.World, controller: CS.FarseerPhysics.Controllers.Controller)
---@field ControllerList CS.FarseerPhysics.Controllers.Controller[]
---@field ControllerRemoved fun(sender: CS.FarseerPhysics.Dynamics.World, controller: CS.FarseerPhysics.Controllers.Controller)
---@field FixtureAdded fun(sender: CS.FarseerPhysics.Dynamics.World, body: CS.FarseerPhysics.Dynamics.Body, fixture: CS.FarseerPhysics.Dynamics.Fixture)
---@field FixtureRemoved fun(sender: CS.FarseerPhysics.Dynamics.World, body: CS.FarseerPhysics.Dynamics.Body, fixture: CS.FarseerPhysics.Dynamics.Fixture)
---@field Gravity CS.Microsoft.Xna.Framework.Vector2
---@field JointAdded fun(sender: CS.FarseerPhysics.Dynamics.World, joint: CS.FarseerPhysics.Dynamics.Joints.Joint)
---@field JointList CS.FarseerPhysics.Dynamics.Joints.Joint[]
---@field JointRemoved fun(sender: CS.FarseerPhysics.Dynamics.World, joint: CS.FarseerPhysics.Dynamics.Joints.Joint)
---@field Tag any
---@field private _bodyAddList fun(): CS.FarseerPhysics.Dynamics.Body
---@field private _bodyRemoveList fun(): CS.FarseerPhysics.Dynamics.Body
---@field private _input CS.FarseerPhysics.Collision.TOIInput
---@field private _invDt0 number
---@field private _jointAddList fun(): CS.FarseerPhysics.Dynamics.Joints.Joint
---@field private _jointRemoveList fun(): CS.FarseerPhysics.Dynamics.Joints.Joint
---@field private _myFixture CS.FarseerPhysics.Dynamics.Fixture
---@field private _point1 CS.Microsoft.Xna.Framework.Vector2
---@field private _point2 CS.Microsoft.Xna.Framework.Vector2
---@field private _queryAABBCallback fun(arg: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@field private _queryAABBCallbackWrapper fun(arg: integer): boolean
---@field private _rayCastCallback fun(arg1: CS.FarseerPhysics.Dynamics.Fixture, arg2: CS.Microsoft.Xna.Framework.Vector2, arg3: CS.Microsoft.Xna.Framework.Vector2, arg4: number): number
---@field private _rayCastCallbackWrapper fun(arg1: CS.FarseerPhysics.Collision.RayCastInput, arg2: CS.FarseerPhysics.Dynamics.FixtureProxy): number
---@field private _stack CS.FarseerPhysics.Dynamics.Body[]
---@field private _stepComplete boolean
---@field private _testPointAllFixtures CS.FarseerPhysics.Dynamics.Fixture[]
---@field private _watch CS.System.Diagnostics.Stopwatch
---@field package _worldHasNewFixture boolean
---@field private _subStepping boolean
---@field private _warmStarting boolean
---@overload fun(): CS.FarseerPhysics.Dynamics.World
---@overload fun(gravity: CS.Microsoft.Xna.Framework.Vector2): CS.FarseerPhysics.Dynamics.World
---@overload fun(broadPhase: CS.FarseerPhysics.Collision.IBroadPhase): CS.FarseerPhysics.Dynamics.World
CS.FarseerPhysics.Dynamics.World = {}

---@param joint CS.FarseerPhysics.Dynamics.Joints.Joint
---@overload fun(controller: CS.FarseerPhysics.Controllers.Controller)
---@overload fun(body: CS.FarseerPhysics.Dynamics.Body, findNewContacts: boolean)
function CS.FarseerPhysics.Dynamics.World.Add(joint) end

---@param joint CS.FarseerPhysics.Dynamics.Joints.Joint
---@overload fun(body: CS.FarseerPhysics.Dynamics.Body, findNewContacts: boolean)
function CS.FarseerPhysics.Dynamics.World.AddAsync(joint) end

function CS.FarseerPhysics.Dynamics.World.Clear() end

function CS.FarseerPhysics.Dynamics.World.ClearForces() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateBody(position, rotation, bodyType, findNewContacts) end

---@param height number
---@param endRadius number
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
---@overload fun(height: number, topRadius: number, topEdges: integer, bottomRadius: number, bottomEdges: integer, density: number, position: CS.Microsoft.Xna.Framework.Vector2, rotation?: number, bodyType?: CS.FarseerPhysics.BodyType, collisionCategory?: CS.FarseerPhysics.Dynamics.Category, collidesWith?: CS.FarseerPhysics.Dynamics.Category, findNewContacts?: boolean): CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateCapsule(height, endRadius, density, position, rotation, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param width number
---@param endRadius number
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateCapsuleHorizontal(width, endRadius, density, position, rotation, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param linkWidth number
---@param linkHeight number
---@param numberOfLinks integer
---@param linkDensity number
---@param attachRopeJoint boolean
---@return CS.FarseerPhysics.Common.Path
function CS.FarseerPhysics.Dynamics.World.CreateChain(start, __end__, linkWidth, linkHeight, numberOfLinks, linkDensity, attachRopeJoint) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateChainShape(vertices, position, collisionCategory, collidesWith, findNewContacts) end

---@param radius number
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateCircle(radius, density, position, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param list CS.Microsoft.Xna.Framework.Vector2[][]
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateCompoundPolygon(list, density, position, rotation, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateEdge(start, __end__, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param xRadius number
---@param yRadius number
---@param edges integer
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateEllipse(xRadius, yRadius, edges, density, position, rotation, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param radius number
---@param numberOfTeeth integer
---@param tipPercentage number
---@param toothHeight number
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateGear(radius, numberOfTeeth, tipPercentage, toothHeight, density, position, rotation, bodyType, collisionCategory, collidesWith) end

---@param radians number
---@param sides integer
---@param radius number
---@param closed? boolean
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateLineArc(radians, sides, radius, closed, position, rotation, bodyType, collisionCategory, collidesWith) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateLoopShape(vertices, position, collisionCategory, collidesWith, findNewContacts) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreatePolygon(vertices, density, position, rotation, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param width number
---@param height number
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@param findNewContacts? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateRectangle(width, height, density, position, rotation, bodyType, collisionCategory, collidesWith, findNewContacts) end

---@param width number
---@param height number
---@param xRadius number
---@param yRadius number
---@param segments integer
---@param density number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateRoundedRectangle(width, height, xRadius, yRadius, segments, density, position, rotation, bodyType, collisionCategory, collidesWith) end

---@param density number
---@param radians number
---@param sides integer
---@param radius number
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@param bodyType? CS.FarseerPhysics.BodyType
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@param collidesWith? CS.FarseerPhysics.Dynamics.Category
---@return CS.FarseerPhysics.Dynamics.Body
function CS.FarseerPhysics.Dynamics.World.CreateSolidArc(density, radians, sides, radius, position, rotation, bodyType, collisionCategory, collidesWith) end

function CS.FarseerPhysics.Dynamics.World.ProcessChanges() end

---@param aabb CS.FarseerPhysics.Collision.AABB
---@return CS.FarseerPhysics.Dynamics.Fixture[]
---@return CS.FarseerPhysics.Collision.AABB
---@overload fun(callback: (fun(arg: CS.FarseerPhysics.Dynamics.Fixture): boolean), aabb: CS.FarseerPhysics.Collision.AABB): nil, CS.FarseerPhysics.Collision.AABB
function CS.FarseerPhysics.Dynamics.World.QueryAABB(aabb) end

---@private
---@param proxyId integer
---@return boolean
function CS.FarseerPhysics.Dynamics.World.QueryAABBCallbackWrapper(proxyId) end

---@param point1 CS.Microsoft.Xna.Framework.Vector2
---@param point2 CS.Microsoft.Xna.Framework.Vector2
---@return CS.FarseerPhysics.Dynamics.Fixture[]
---@overload fun(callback: (fun(arg1: CS.FarseerPhysics.Dynamics.Fixture, arg2: CS.Microsoft.Xna.Framework.Vector2, arg3: CS.Microsoft.Xna.Framework.Vector2, arg4: number): number), point1: CS.Microsoft.Xna.Framework.Vector2, point2: CS.Microsoft.Xna.Framework.Vector2, collisionCategory?: CS.FarseerPhysics.Dynamics.Category)
function CS.FarseerPhysics.Dynamics.World.RayCast(point1, point2) end

---@private
---@param rayCastInput CS.FarseerPhysics.Collision.RayCastInput
---@param proxy CS.FarseerPhysics.Dynamics.FixtureProxy
---@return number
function CS.FarseerPhysics.Dynamics.World.RayCastCallbackWrapper(rayCastInput, proxy) end

---@param body CS.FarseerPhysics.Dynamics.Body
---@overload fun(joint: CS.FarseerPhysics.Dynamics.Joints.Joint)
---@overload fun(controller: CS.FarseerPhysics.Controllers.Controller)
function CS.FarseerPhysics.Dynamics.World.Remove(body) end

---@param body CS.FarseerPhysics.Dynamics.Body
---@overload fun(joint: CS.FarseerPhysics.Dynamics.Joints.Joint)
function CS.FarseerPhysics.Dynamics.World.RemoveAsync(body) end

---@param newOrigin CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.Dynamics.World.ShiftOrigin(newOrigin) end

---@private
---@param step CS.FarseerPhysics.Dynamics.TimeStep
---@return nil
---@return CS.FarseerPhysics.Dynamics.TimeStep
function CS.FarseerPhysics.Dynamics.World.Solve(step) end

---@private
---@param step CS.FarseerPhysics.Dynamics.TimeStep
---@param iterations CS.FarseerPhysics.Dynamics.SolverIterations
---@return nil
---@return CS.FarseerPhysics.Dynamics.TimeStep
---@return CS.FarseerPhysics.Dynamics.SolverIterations
function CS.FarseerPhysics.Dynamics.World.SolveTOI(step, iterations) end

---@param dt CS.System.TimeSpan
---@overload fun(dt: number)
---@overload fun(dt: CS.System.TimeSpan, iterations: CS.FarseerPhysics.Dynamics.SolverIterations): nil, CS.FarseerPhysics.Dynamics.SolverIterations
---@overload fun(dt: number, iterations: CS.FarseerPhysics.Dynamics.SolverIterations): nil, CS.FarseerPhysics.Dynamics.SolverIterations
function CS.FarseerPhysics.Dynamics.World.Step(dt) end

---@param point CS.Microsoft.Xna.Framework.Vector2
---@return CS.FarseerPhysics.Dynamics.Fixture
function CS.FarseerPhysics.Dynamics.World.TestPoint(point) end

---@param point CS.Microsoft.Xna.Framework.Vector2
---@return CS.FarseerPhysics.Dynamics.Fixture[]
function CS.FarseerPhysics.Dynamics.World.TestPointAll(point) end

---@private
---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@return boolean
function CS.FarseerPhysics.Dynamics.World.TestPointAllCallback(fixture) end

---@private
---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@return boolean
function CS.FarseerPhysics.Dynamics.World.TestPointCallback(fixture) end
