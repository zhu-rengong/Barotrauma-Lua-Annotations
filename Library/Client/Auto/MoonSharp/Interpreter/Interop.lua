---@meta

--- Auto-generated from MoonSharp.Interpreter
--- Namespace: MoonSharp.Interpreter.Interop

---@class CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor
---@field Name string
---@field Type CS.System.Type
CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor = {}

---@param obj any
---@return string
function CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor.AsString(obj) end

---@param obj any
---@param index CS.MoonSharp.Interpreter.DynValue
---@param isDirectIndexing boolean
---@return CS.MoonSharp.Interpreter.DynValue
function CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor.Index(obj, index, isDirectIndexing) end

---@param type CS.System.Type
---@param obj any
---@return boolean
function CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor.IsTypeCompatible(type, obj) end

---@param obj any
---@param metaname string
---@return CS.MoonSharp.Interpreter.DynValue
function CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor.MetaIndex(obj, metaname) end

---@param obj any
---@param index CS.MoonSharp.Interpreter.DynValue
---@param value CS.MoonSharp.Interpreter.DynValue
---@param isDirectIndexing boolean
---@return boolean
function CS.MoonSharp.Interpreter.Interop.IUserDataDescriptor.SetIndex(obj, index, value, isDirectIndexing) end
