---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.SpriteDeformations

---@class Barotrauma.SpriteDeformations.CustomDeformationParams: Barotrauma.SpriteDeformations.SpriteDeformationParams, Barotrauma.ISerializableEntity
---@field Frequency System.Single
---@field Amplitude System.Single
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.CustomDeformationParams
CS.Barotrauma.SpriteDeformations.CustomDeformationParams = {}

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.CustomDeformationParams
function CS.Barotrauma.SpriteDeformations.CustomDeformationParams.__new(element) end

---@class Barotrauma.SpriteDeformations.CustomDeformation: Barotrauma.SpriteDeformations.SpriteDeformation
---@field private CustomDeformationParams Barotrauma.SpriteDeformations.CustomDeformationParams
---@field Phase System.Single
---@field private deformRows System.Collections.Generic.List<Microsoft.Xna.Framework.Vector2[]>
---@field private flippedDeformation Microsoft.Xna.Framework.Vector2[]
---@field private phase System.Single
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.CustomDeformation
CS.Barotrauma.SpriteDeformations.CustomDeformation = {}

---@protected
---@param flippedHorizontally System.Boolean
---@param inverseY System.Boolean
---@return nil
---@return Microsoft.Xna.Framework.Vector2[] # deformation
---@return System.Single # multiplier
function CS.Barotrauma.SpriteDeformations.CustomDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param deltaTime System.Single
function CS.Barotrauma.SpriteDeformations.CustomDeformation.Update(deltaTime) end

---@param element System.Xml.Linq.XElement
function CS.Barotrauma.SpriteDeformations.CustomDeformation.Save(element) end

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.CustomDeformation
function CS.Barotrauma.SpriteDeformations.CustomDeformation.__new(element) end

---@class Barotrauma.SpriteDeformations.InflateParams: Barotrauma.SpriteDeformations.SpriteDeformationParams, Barotrauma.ISerializableEntity
---@field Frequency System.Single
---@field Scale System.Single
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.InflateParams
CS.Barotrauma.SpriteDeformations.InflateParams = {}

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.InflateParams
function CS.Barotrauma.SpriteDeformations.InflateParams.__new(element) end

---@class Barotrauma.SpriteDeformations.Inflate: Barotrauma.SpriteDeformations.SpriteDeformation
---@field Phase System.Single
---@field private InflateParams Barotrauma.SpriteDeformations.InflateParams
---@field private phase System.Single
---@field private deformation Microsoft.Xna.Framework.Vector2[]
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.Inflate
CS.Barotrauma.SpriteDeformations.Inflate = {}

---@protected
---@param flippedHorizontally System.Boolean
---@param inverseY? System.Boolean
---@return nil
---@return Microsoft.Xna.Framework.Vector2[] # deformation
---@return System.Single # multiplier
function CS.Barotrauma.SpriteDeformations.Inflate.GetDeformation(flippedHorizontally, inverseY) end

---@param deltaTime System.Single
function CS.Barotrauma.SpriteDeformations.Inflate.Update(deltaTime) end

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.Inflate
function CS.Barotrauma.SpriteDeformations.Inflate.__new(element) end

---@class Barotrauma.SpriteDeformations.JointBendDeformationParams: Barotrauma.SpriteDeformations.SpriteDeformationParams, Barotrauma.ISerializableEntity
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.JointBendDeformationParams
CS.Barotrauma.SpriteDeformations.JointBendDeformationParams = {}

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.JointBendDeformationParams
function CS.Barotrauma.SpriteDeformations.JointBendDeformationParams.__new(element) end

---@class Barotrauma.SpriteDeformations.JointBendDeformation: Barotrauma.SpriteDeformations.SpriteDeformation
---@field BendRight System.Single
---@field BendLeft System.Single
---@field BendUp System.Single
---@field BendDown System.Single
---@field private MaxRotationInRadians System.Single
---@field private bendRight System.Single
---@field BendRightRefPos Microsoft.Xna.Framework.Vector2
---@field private bendLeft System.Single
---@field BendLeftRefPos Microsoft.Xna.Framework.Vector2
---@field private bendUp System.Single
---@field BendUpRefPos Microsoft.Xna.Framework.Vector2
---@field private bendDown System.Single
---@field BendDownRefPos Microsoft.Xna.Framework.Vector2
---@field Scale Microsoft.Xna.Framework.Vector2
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.JointBendDeformation
CS.Barotrauma.SpriteDeformations.JointBendDeformation = {}

---@protected
---@param flippedHorizontally System.Boolean
---@param inverseY? System.Boolean
---@return nil
---@return Microsoft.Xna.Framework.Vector2[] # deformation
---@return System.Single # multiplier
function CS.Barotrauma.SpriteDeformations.JointBendDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param deltaTime System.Single
function CS.Barotrauma.SpriteDeformations.JointBendDeformation.Update(deltaTime) end

---@nodiscard
---@overload fun(point: Microsoft.Xna.Framework.Vector2, target: Microsoft.Xna.Framework.Vector2, sin: System.Single, cos: System.Single): Microsoft.Xna.Framework.Vector2
---@param point Microsoft.Xna.Framework.Vector2
---@param target Microsoft.Xna.Framework.Vector2
---@param angle System.Single
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SpriteDeformations.JointBendDeformation.RotatePointAroundTarget(point, target, angle) end

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.JointBendDeformation
function CS.Barotrauma.SpriteDeformations.JointBendDeformation.__new(element) end

---@class Barotrauma.SpriteDeformations.NoiseDeformationParams: Barotrauma.SpriteDeformations.SpriteDeformationParams, Barotrauma.ISerializableEntity
---@field Frequency System.Single
---@field Amplitude System.Single
---@field ChangeSpeed System.Single
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.NoiseDeformationParams
CS.Barotrauma.SpriteDeformations.NoiseDeformationParams = {}

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.NoiseDeformationParams
function CS.Barotrauma.SpriteDeformations.NoiseDeformationParams.__new(element) end

---@class Barotrauma.SpriteDeformations.NoiseDeformation: Barotrauma.SpriteDeformations.SpriteDeformation
---@field private NoiseDeformationParams Barotrauma.SpriteDeformations.NoiseDeformationParams
---@field private phase System.Single
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.NoiseDeformation
CS.Barotrauma.SpriteDeformations.NoiseDeformation = {}

---@private
function CS.Barotrauma.SpriteDeformations.NoiseDeformation.UpdateNoise() end

---@protected
---@param flippedHorizontally System.Boolean
---@param inverseY? System.Boolean
---@return nil
---@return Microsoft.Xna.Framework.Vector2[] # deformation
---@return System.Single # multiplier
function CS.Barotrauma.SpriteDeformations.NoiseDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param deltaTime System.Single
function CS.Barotrauma.SpriteDeformations.NoiseDeformation.Update(deltaTime) end

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.NoiseDeformation
function CS.Barotrauma.SpriteDeformations.NoiseDeformation.__new(element) end

---@class Barotrauma.SpriteDeformations.PositionalDeformationParams: Barotrauma.SpriteDeformations.SpriteDeformationParams, Barotrauma.ISerializableEntity
---@field Falloff System.Single
---@field MaxDeformation System.Single
---@field ReactionSpeed System.Single
---@field RecoverSpeed System.Single
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.PositionalDeformationParams
CS.Barotrauma.SpriteDeformations.PositionalDeformationParams = {}

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.PositionalDeformationParams
function CS.Barotrauma.SpriteDeformations.PositionalDeformationParams.__new(element) end

---@class Barotrauma.SpriteDeformations.PositionalDeformation: Barotrauma.SpriteDeformations.SpriteDeformation
---@field private positionalDeformationParams Barotrauma.SpriteDeformations.PositionalDeformationParams
---@field Type Barotrauma.SpriteDeformations.PositionalDeformation.ReactionType
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.PositionalDeformation
CS.Barotrauma.SpriteDeformations.PositionalDeformation = {}

---@param deltaTime System.Single
function CS.Barotrauma.SpriteDeformations.PositionalDeformation.Update(deltaTime) end

---@param worldPosition Microsoft.Xna.Framework.Vector2
---@param amount Microsoft.Xna.Framework.Vector2
---@param deltaTime System.Single
---@param transformMatrix Microsoft.Xna.Framework.Matrix
function CS.Barotrauma.SpriteDeformations.PositionalDeformation.Deform(worldPosition, amount, deltaTime, transformMatrix) end

---@protected
---@param flippedHorizontally System.Boolean
---@param inverseY System.Boolean
---@return nil
---@return Microsoft.Xna.Framework.Vector2[] # deformation
---@return System.Single # multiplier
function CS.Barotrauma.SpriteDeformations.PositionalDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.PositionalDeformation
function CS.Barotrauma.SpriteDeformations.PositionalDeformation.__new(element) end

---@class Barotrauma.SpriteDeformations.SpriteDeformationParams: System.Object, Barotrauma.ISerializableEntity
---@field Sync System.Int32
---@field Type System.String
---@field BlendMode Barotrauma.SpriteDeformations.SpriteDeformation.DeformationBlendMode
---@field Name System.String
---@field Strength System.Single
---@field MaxRotation System.Single
---@field UseMovementSine System.Boolean
---@field StopWhenHostIsDead System.Boolean
---@field OnlyInWater System.Boolean
---@field SineOffset System.Single
---@field Frequency System.Single
---@field SerializableProperties System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.SerializableProperty>
---@field Resolution Microsoft.Xna.Framework.Point
---@field private _resolution Microsoft.Xna.Framework.Point
---@field ShaderMaxResolution Microsoft.Xna.Framework.Point
---@overload fun(element: System.Xml.Linq.XElement): Barotrauma.SpriteDeformations.SpriteDeformationParams
CS.Barotrauma.SpriteDeformations.SpriteDeformationParams = {}

---@param element System.Xml.Linq.XElement
---@return Barotrauma.SpriteDeformations.SpriteDeformationParams
function CS.Barotrauma.SpriteDeformations.SpriteDeformationParams.__new(element) end

---@class Barotrauma.SpriteDeformations.SpriteDeformation: System.Object
---@field Phase System.Single
---@field protected Deformation Microsoft.Xna.Framework.Vector2[]
---@field Params Barotrauma.SpriteDeformations.SpriteDeformationParams
---@field DeformationTypes System.Collections.Generic.IEnumerable<System.String>
---@field Resolution Microsoft.Xna.Framework.Point
---@field TypeName System.String
---@field Sync System.Int32
---@field private deformationTypes System.String[]
---@field private yValues System.Collections.Generic.List<System.Int32>
CS.Barotrauma.SpriteDeformations.SpriteDeformation = {}

---@nodiscard
---@overload fun(element: System.Xml.Linq.XElement, parentDebugName: System.String): Barotrauma.SpriteDeformations.SpriteDeformation
---@param deformationType System.String
---@param parentDebugName System.String
---@return Barotrauma.SpriteDeformations.SpriteDeformation
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.Load(deformationType, parentDebugName) end

---@private
---@nodiscard
---@param element System.Xml.Linq.XElement
---@param deformationType System.String
---@param parentDebugName System.String
---@return Barotrauma.SpriteDeformations.SpriteDeformation
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.Load(element, deformationType, parentDebugName) end

---@param resolution Microsoft.Xna.Framework.Point
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.SetResolution(resolution) end

---@protected
---@param flippedHorizontally System.Boolean
---@param inverseY System.Boolean
---@return nil
---@return Microsoft.Xna.Framework.Vector2[] # deformation
---@return System.Single # multiplier
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.GetDeformation(flippedHorizontally, inverseY) end

---@param deltaTime System.Single
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.Update(deltaTime) end

---@nodiscard
---@param animations System.Collections.Generic.IEnumerable<Barotrauma.SpriteDeformations.SpriteDeformation>
---@param scale Microsoft.Xna.Framework.Vector2
---@param flippedHorizontally System.Boolean
---@param inverseY? System.Boolean
---@return Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.GetDeformation(animations, scale, flippedHorizontally, inverseY) end

---@param element System.Xml.Linq.XElement
function CS.Barotrauma.SpriteDeformations.SpriteDeformation.Save(element) end

---@enum Barotrauma.SpriteDeformations.PositionalDeformation.ReactionType
CS.Barotrauma.SpriteDeformations.PositionalDeformation.ReactionType = {
    ReactToTriggerers = 0,
}

---@enum Barotrauma.SpriteDeformations.SpriteDeformation.DeformationBlendMode
CS.Barotrauma.SpriteDeformations.SpriteDeformation.DeformationBlendMode = {
    Add = 0,
    Multiply = 1,
    Override = 2,
}
