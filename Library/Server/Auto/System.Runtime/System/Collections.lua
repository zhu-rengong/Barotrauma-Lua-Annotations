---@meta
--- Auto-generated from System.Runtime
--- Namespace: System.Collections

---@class System.Collections.IDictionary: System.Collections.ICollection, System.Collections.IEnumerable
---@field Keys System.Collections.ICollection
---@field Values System.Collections.ICollection
---@field IsReadOnly System.Boolean
---@field IsFixedSize System.Boolean
---@field [System.Object] System.Object
CS.System.Collections.IDictionary = {}

---@nodiscard
---@param key System.Object
---@return System.Boolean
function CS.System.Collections.IDictionary.Contains(key) end

---@param key System.Object
---@param value System.Object
function CS.System.Collections.IDictionary.Add(key, value) end

function CS.System.Collections.IDictionary.Clear() end

---@nodiscard
---@return System.Collections.IDictionaryEnumerator
function CS.System.Collections.IDictionary.GetEnumerator() end

---@param key System.Object
function CS.System.Collections.IDictionary.Remove(key) end

---@class System.Collections.IEnumerable
CS.System.Collections.IEnumerable = {}

---@nodiscard
---@return System.Collections.IEnumerator
function CS.System.Collections.IEnumerable.GetEnumerator() end

---@class System.Collections.IEnumerator
---@field Current System.Object
CS.System.Collections.IEnumerator = {}

---@nodiscard
---@return System.Boolean
function CS.System.Collections.IEnumerator.MoveNext() end

function CS.System.Collections.IEnumerator.Reset() end
