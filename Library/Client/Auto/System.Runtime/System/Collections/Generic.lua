---@meta
--- Auto-generated from System.Runtime
--- Namespace: System.Collections.Generic

---@class System.Collections.Generic.ICollection<T>: System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable
---@field Count System.Int32
---@field IsReadOnly System.Boolean
CS.System.Collections.Generic.ICollection = {}

---@generic T
---@param item T
function CS.System.Collections.Generic.ICollection.Add(item) end

---@generic T
function CS.System.Collections.Generic.ICollection.Clear() end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.ICollection.Contains(item) end

---@generic T
---@param array T[]
---@param arrayIndex System.Int32
function CS.System.Collections.Generic.ICollection.CopyTo(array, arrayIndex) end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.ICollection.Remove(item) end

---@class System.Collections.Generic.IComparer<T>
CS.System.Collections.Generic.IComparer = {}

---@nodiscard
---@generic T
---@param x T
---@param y T
---@return System.Int32
function CS.System.Collections.Generic.IComparer.Compare(x, y) end

---@class System.Collections.Generic.IDictionary<TKey, TValue>: System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey, TValue>>, System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, System.Collections.IEnumerable
---@field Keys System.Collections.Generic.ICollection<TKey>
---@field Values System.Collections.Generic.ICollection<TValue>
---@field [TKey] TValue
CS.System.Collections.Generic.IDictionary = {}

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Generic.IDictionary.ContainsKey(key) end

---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
function CS.System.Collections.Generic.IDictionary.Add(key, value) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Generic.IDictionary.Remove(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Generic.IDictionary.TryGetValue(key) end

---@class System.Collections.Generic.IEnumerable<T>: System.Collections.IEnumerable
CS.System.Collections.Generic.IEnumerable = {}

---@nodiscard
---@generic T
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Generic.IEnumerable.GetEnumerator() end

---@class System.Collections.Generic.IEnumerator<T>: System.IDisposable, System.Collections.IEnumerator
---@field Current T
CS.System.Collections.Generic.IEnumerator = {}

---@class System.Collections.Generic.IEqualityComparer<T>
CS.System.Collections.Generic.IEqualityComparer = {}

---@nodiscard
---@generic T
---@param x T
---@param y T
---@return System.Boolean
function CS.System.Collections.Generic.IEqualityComparer.Equals(x, y) end

---@nodiscard
---@generic T
---@param obj T
---@return System.Int32
function CS.System.Collections.Generic.IEqualityComparer.GetHashCode(obj) end

---@class System.Collections.Generic.IList<T>: System.Collections.Generic.ICollection<T>, System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable
---@field [System.Int32] T
CS.System.Collections.Generic.IList = {}

---@nodiscard
---@generic T
---@param item T
---@return System.Int32
function CS.System.Collections.Generic.IList.IndexOf(item) end

---@generic T
---@param index System.Int32
---@param item T
function CS.System.Collections.Generic.IList.Insert(index, item) end

---@generic T
---@param index System.Int32
function CS.System.Collections.Generic.IList.RemoveAt(index) end

---@class System.Collections.Generic.IReadOnlyCollection<T>: System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable
---@field Count System.Int32
CS.System.Collections.Generic.IReadOnlyCollection = {}

---@class System.Collections.Generic.IReadOnlyDictionary<TKey, TValue>: System.Collections.Generic.IReadOnlyCollection<System.Collections.Generic.KeyValuePair<TKey, TValue>>, System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, System.Collections.IEnumerable
---@field Keys System.Collections.Generic.IEnumerable<TKey>
---@field Values System.Collections.Generic.IEnumerable<TValue>
---@field [TKey] TValue
CS.System.Collections.Generic.IReadOnlyDictionary = {}

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Generic.IReadOnlyDictionary.ContainsKey(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Generic.IReadOnlyDictionary.TryGetValue(key) end

---@class System.Collections.Generic.IReadOnlyList<T>: System.Collections.Generic.IReadOnlyCollection<T>, System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable
---@field [System.Int32] T
CS.System.Collections.Generic.IReadOnlyList = {}

---@class System.Collections.Generic.IReadOnlySet<T>: System.Collections.Generic.IReadOnlyCollection<T>, System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable
CS.System.Collections.Generic.IReadOnlySet = {}

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.IReadOnlySet.Contains(item) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.IReadOnlySet.IsProperSubsetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.IReadOnlySet.IsProperSupersetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.IReadOnlySet.IsSubsetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.IReadOnlySet.IsSupersetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.IReadOnlySet.Overlaps(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.IReadOnlySet.SetEquals(other) end

---@class System.Collections.Generic.ISet<T>: System.Collections.Generic.ICollection<T>, System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable
CS.System.Collections.Generic.ISet = {}

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.ISet.Add(item) end

---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.ISet.UnionWith(other) end

---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.ISet.IntersectWith(other) end

---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.ISet.ExceptWith(other) end

---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.ISet.SymmetricExceptWith(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.ISet.IsSubsetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.ISet.IsSupersetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.ISet.IsProperSupersetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.ISet.IsProperSubsetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.ISet.Overlaps(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.ISet.SetEquals(other) end

---@class System.Collections.Generic.KeyValuePair<TKey, TValue>: System.ValueType
---@field Key TKey
---@field Value TValue
---@field private key TKey
---@field private value TValue
---@overload fun(generic0: userdata, generic1: userdata, key: TKey, value: TValue): System.Collections.Generic.KeyValuePair<TKey, TValue>
CS.System.Collections.Generic.KeyValuePair = {}

---@nodiscard
---@generic TKey
---@generic TValue
---@return System.String
function CS.System.Collections.Generic.KeyValuePair.ToString() end

---@generic TKey
---@generic TValue
---@return nil
---@return TKey # key
---@return TValue # value
function CS.System.Collections.Generic.KeyValuePair.Deconstruct() end

---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param key TKey
---@param value TValue
---@return System.Collections.Generic.KeyValuePair<TKey, TValue>
function CS.System.Collections.Generic.KeyValuePair.__new(generic0, generic1, key, value) end
