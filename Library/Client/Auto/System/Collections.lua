---@meta

--- Auto-generated from System.Runtime
--- Namespace: System.Collections

---@class CS.System.Collections.IDictionary: CS.System.Collections.ICollection
---@field IsFixedSize boolean
---@field IsReadOnly boolean
---@field Keys CS.System.Collections.ICollection
---@field Values CS.System.Collections.ICollection
---@field [any] any
CS.System.Collections.IDictionary = {}

---@param key any
---@param value any
function CS.System.Collections.IDictionary.Add(key, value) end

function CS.System.Collections.IDictionary.Clear() end

---@param key any
---@return boolean
function CS.System.Collections.IDictionary.Contains(key) end

---@return CS.System.Collections.IDictionaryEnumerator
function CS.System.Collections.IDictionary.GetEnumerator() end

---@param key any
function CS.System.Collections.IDictionary.Remove(key) end

---@class CS.System.Collections.IEnumerable
CS.System.Collections.IEnumerable = {}

---@return CS.System.Collections.IEnumerator
function CS.System.Collections.IEnumerable.GetEnumerator() end

---@class CS.System.Collections.IEnumerator
---@field Current any
CS.System.Collections.IEnumerator = {}

---@return boolean
function CS.System.Collections.IEnumerator.MoveNext() end

function CS.System.Collections.IEnumerator.Reset() end
