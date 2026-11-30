---@meta

--- Auto-generated from Farseer.NetStandard
--- Namespace: FarseerPhysics

---@class CS.FarseerPhysics.ConvertUnits
---@field private _displayUnitsToSimUnitsRatio number
---@field private _simUnitsToDisplayUnitsRatio number
CS.FarseerPhysics.ConvertUnits = {}

---@param displayUnitsPerSimUnit number
function CS.FarseerPhysics.ConvertUnits.SetDisplayUnitToSimUnitRatio(displayUnitsPerSimUnit) end

---@param simUnits number
---@return number
---@overload fun(simUnits: integer): number
---@overload fun(simUnits: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
---@overload fun(simUnits: CS.Microsoft.Xna.Framework.Vector3): CS.Microsoft.Xna.Framework.Vector3
---@overload fun(simUnits: CS.Microsoft.Xna.Framework.Vector2): nil, CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2
---@overload fun(x: number, y: number): CS.Microsoft.Xna.Framework.Vector2
---@overload fun(x: number, y: number): nil, CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.ConvertUnits.ToDisplayUnits(simUnits) end

---@param displayUnits number
---@return number
---@overload fun(displayUnits: number): number
---@overload fun(displayUnits: integer): number
---@overload fun(displayUnits: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
---@overload fun(displayUnits: CS.Microsoft.Xna.Framework.Vector3): CS.Microsoft.Xna.Framework.Vector3
---@overload fun(displayUnits: CS.Microsoft.Xna.Framework.Vector2): nil, CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2
---@overload fun(x: number, y: number): CS.Microsoft.Xna.Framework.Vector2
---@overload fun(x: number, y: number): CS.Microsoft.Xna.Framework.Vector2
---@overload fun(x: number, y: number): nil, CS.Microsoft.Xna.Framework.Vector2
function CS.FarseerPhysics.ConvertUnits.ToSimUnits(displayUnits) end
