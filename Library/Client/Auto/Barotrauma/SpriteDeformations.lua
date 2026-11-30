---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.SpriteDeformations

---@class CS.Barotrauma.SpriteDeformations.CustomDeformation: CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@field private CustomDeformationParams CS.Barotrauma.SpriteDeformations.CustomDeformationParams
---@field Phase number
---@field private deformRows CS.Microsoft.Xna.Framework.Vector2[][]
---@field private flippedDeformation CS.Microsoft.Xna.Framework.Vector2[]
---@field private phase number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.CustomDeformation
CS.Barotrauma.SpriteDeformations.CustomDeformation = {}

---@protected
---@param flippedHorizontally boolean
---@param inverseY boolean
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2[]
---@return number
function CS.Barotrauma.SpriteDeformations.CustomDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SpriteDeformations.CustomDeformation.Save(element) end

---@param deltaTime number
function CS.Barotrauma.SpriteDeformations.CustomDeformation.Update(deltaTime) end

---@class CS.Barotrauma.SpriteDeformations.CustomDeformationParams: CS.Barotrauma.SpriteDeformations.SpriteDeformationParams
---@field Amplitude number
---@field Frequency number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.CustomDeformationParams
CS.Barotrauma.SpriteDeformations.CustomDeformationParams = {}

---@class CS.Barotrauma.SpriteDeformations.Inflate: CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@field private InflateParams CS.Barotrauma.SpriteDeformations.InflateParams
---@field Phase number
---@field private deformation CS.Microsoft.Xna.Framework.Vector2[]
---@field private phase number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.Inflate
CS.Barotrauma.SpriteDeformations.Inflate = {}

---@protected
---@param flippedHorizontally boolean
---@param inverseY? boolean
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2[]
---@return number
function CS.Barotrauma.SpriteDeformations.Inflate.GetDeformation(flippedHorizontally, inverseY) end

---@param deltaTime number
function CS.Barotrauma.SpriteDeformations.Inflate.Update(deltaTime) end

---@class CS.Barotrauma.SpriteDeformations.InflateParams: CS.Barotrauma.SpriteDeformations.SpriteDeformationParams
---@field Frequency number
---@field Scale number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.InflateParams
CS.Barotrauma.SpriteDeformations.InflateParams = {}

--- Does a rotational deformations around pivot points at the edges of the sprite.
---@class CS.Barotrauma.SpriteDeformations.JointBendDeformation: CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@field BendDown number
---@field BendLeft number
---@field BendRight number
---@field BendUp number
---@field private MaxRotationInRadians number
---@field BendDownRefPos CS.Microsoft.Xna.Framework.Vector2
---@field BendLeftRefPos CS.Microsoft.Xna.Framework.Vector2
---@field BendRightRefPos CS.Microsoft.Xna.Framework.Vector2
---@field BendUpRefPos CS.Microsoft.Xna.Framework.Vector2
---@field Scale CS.Microsoft.Xna.Framework.Vector2
---@field private bendDown number
---@field private bendLeft number
---@field private bendRight number
---@field private bendUp number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.JointBendDeformation
CS.Barotrauma.SpriteDeformations.JointBendDeformation = {}

---@protected
---@param flippedHorizontally boolean
---@param inverseY? boolean
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2[]
---@return number
function CS.Barotrauma.SpriteDeformations.JointBendDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param point CS.Microsoft.Xna.Framework.Vector2
---@param target CS.Microsoft.Xna.Framework.Vector2
---@param angle number
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(point: CS.Microsoft.Xna.Framework.Vector2, target: CS.Microsoft.Xna.Framework.Vector2, sin: number, cos: number): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SpriteDeformations.JointBendDeformation.RotatePointAroundTarget(point, target, angle) end

---@param deltaTime number
function CS.Barotrauma.SpriteDeformations.JointBendDeformation.Update(deltaTime) end

---@class CS.Barotrauma.SpriteDeformations.JointBendDeformationParams: CS.Barotrauma.SpriteDeformations.SpriteDeformationParams
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.JointBendDeformationParams
CS.Barotrauma.SpriteDeformations.JointBendDeformationParams = {}

---@class CS.Barotrauma.SpriteDeformations.NoiseDeformation: CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@field private NoiseDeformationParams CS.Barotrauma.SpriteDeformations.NoiseDeformationParams
---@field private phase number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.NoiseDeformation
CS.Barotrauma.SpriteDeformations.NoiseDeformation = {}

---@protected
---@param flippedHorizontally boolean
---@param inverseY? boolean
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2[]
---@return number
function CS.Barotrauma.SpriteDeformations.NoiseDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param deltaTime number
function CS.Barotrauma.SpriteDeformations.NoiseDeformation.Update(deltaTime) end

---@private
function CS.Barotrauma.SpriteDeformations.NoiseDeformation.UpdateNoise() end

---@class CS.Barotrauma.SpriteDeformations.NoiseDeformationParams: CS.Barotrauma.SpriteDeformations.SpriteDeformationParams
---@field Amplitude number
---@field ChangeSpeed number
---@field Frequency number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.NoiseDeformationParams
CS.Barotrauma.SpriteDeformations.NoiseDeformationParams = {}

--- Stretch a position in the deformable sprite to some direction
---@class CS.Barotrauma.SpriteDeformations.PositionalDeformation: CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@field private positionalDeformationParams CS.Barotrauma.SpriteDeformations.PositionalDeformationParams
---@field Type CS.Barotrauma.SpriteDeformations.PositionalDeformation.ReactionType
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.PositionalDeformation
CS.Barotrauma.SpriteDeformations.PositionalDeformation = {}

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param transformMatrix CS.Microsoft.Xna.Framework.Matrix
function CS.Barotrauma.SpriteDeformations.PositionalDeformation.Deform(worldPosition, amount, deltaTime, transformMatrix) end

---@protected
---@param flippedHorizontally boolean
---@param inverseY boolean
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2[]
---@return number
function CS.Barotrauma.SpriteDeformations.PositionalDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param deltaTime number
function CS.Barotrauma.SpriteDeformations.PositionalDeformation.Update(deltaTime) end

---@enum CS.Barotrauma.SpriteDeformations.PositionalDeformation.ReactionType
CS.Barotrauma.SpriteDeformations.PositionalDeformation.ReactionType = {
    ReactToTriggerers = 0,
}

---@class CS.Barotrauma.SpriteDeformations.PositionalDeformationParams: CS.Barotrauma.SpriteDeformations.SpriteDeformationParams
--- 0 = no falloff, the entire sprite is stretched 1 = stretching the center of the sprite has no effect at the edges
---@field Falloff number
--- Maximum stretch per vertex (1 = the size of the sprite)
---@field MaxDeformation number
--- How fast the sprite reacts to being stretched
---@field ReactionSpeed number
--- How fast the sprite returns back to normal after stretching ends
---@field RecoverSpeed number
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SpriteDeformations.PositionalDeformationParams
CS.Barotrauma.SpriteDeformations.PositionalDeformationParams = {}

---@class CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@field protected Deformation CS.Microsoft.Xna.Framework.Vector2[]
---@field DeformationTypes fun(): string
---@field Params CS.Barotrauma.SpriteDeformations.SpriteDeformationParams
---@field Phase number
---@field Resolution CS.Microsoft.Xna.Framework.Point
---@field Sync integer
---@field TypeName string
---@field private deformationTypes string[]
---@field private yValues integer[]
CS.Barotrauma.SpriteDeformations.SpriteDeformation = {}

---@protected
---@param flippedHorizontally boolean
---@param inverseY boolean
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2[]
---@return number
---@overload fun(animations: (fun(): CS.Barotrauma.SpriteDeformations.SpriteDeformation), scale: CS.Microsoft.Xna.Framework.Vector2, flippedHorizontally: boolean, inverseY?: boolean): CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param deformationType string
---@param parentDebugName string
---@return CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@overload fun(element: CS.System.Xml.Linq.XElement, parentDebugName: string): CS.Barotrauma.SpriteDeformations.SpriteDeformation
---@overload fun(element: CS.System.Xml.Linq.XElement, deformationType: string, parentDebugName: string): CS.Barotrauma.SpriteDeformations.SpriteDeformation
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.Load(deformationType, parentDebugName) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.Save(element) end

---@param resolution CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.SetResolution(resolution) end

---@param deltaTime number
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.Update(deltaTime) end

---@enum CS.Barotrauma.SpriteDeformations.SpriteDeformation.DeformationBlendMode
CS.Barotrauma.SpriteDeformations.SpriteDeformation.DeformationBlendMode = {
    Add = 0,
    Multiply = 1,
    Override = 2,
}

---@class CS.Barotrauma.SpriteDeformations.SpriteDeformationParams
---@field BlendMode CS.Barotrauma.SpriteDeformations.SpriteDeformation.DeformationBlendMode
---@field Frequency number
---@field MaxRotation number
---@field Name string
---@field OnlyInWater boolean
---@field Resolution CS.Microsoft.Xna.Framework.Point
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
--- Only used if UseMovementSine is enabled. Multiplier for Pi.
---@field SineOffset number
---@field StopWhenHostIsDead boolean
---@field Strength number
--- A negative value means that the deformation is used only by one sprite only (default). A positive value means that this deformation is or could be used for multiple sprites. This behaviour is not automatic, and has to be implemented for any particular case separately (currently only used in Limbs).
---@field Sync integer
---@field Type string
---@field UseMovementSine boolean
---@field private _resolution CS.Microsoft.Xna.Framework.Point
--- Defined in the shader.
---@field ShaderMaxResolution CS.Microsoft.Xna.Framework.Point
CS.Barotrauma.SpriteDeformations.SpriteDeformationParams = {}
