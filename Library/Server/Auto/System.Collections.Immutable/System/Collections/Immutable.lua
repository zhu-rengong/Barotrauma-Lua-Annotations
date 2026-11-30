---@meta
--- Auto-generated from System.Collections.Immutable
--- Namespace: System.Collections.Immutable

---@class System.Collections.Immutable.ImmutableHashSet<T>: System.Object, System.Collections.Immutable.IImmutableSet<T>, System.Collections.Generic.IHashKeyCollection<T>, System.Collections.Immutable.IStrongEnumerable<T, System.Collections.Immutable.ImmutableHashSet.Enumerator<T>>
---@field Count System.Int32
---@field IsEmpty System.Boolean
---@field KeyComparer System.Collections.Generic.IEqualityComparer<T>
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field package Root System.Collections.Immutable.IBinaryTree
---@field private Origin System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] System.Boolean
---@field private _equalityComparer System.Collections.Generic.IEqualityComparer<T>
---@field private _count System.Int32
---@field private _root System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
---@field private _hashBucketEqualityComparer System.Collections.Generic.IEqualityComparer<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
---@field Empty System.Collections.Immutable.ImmutableHashSet<T>
---@field private s_FreezeBucketAction fun(obj: System.Collections.Generic.KeyValuePair<System.Int32, System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>)
CS.System.Collections.Immutable.ImmutableHashSet = {}

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Clear() end

---@private
---@nodiscard
---@generic T
---@overload fun()
---@return System.Collections.Immutable.IImmutableSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Clear() end

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableHashSet.Builder<T>
function CS.System.Collections.Immutable.ImmutableHashSet.ToBuilder() end

---@nodiscard
---@generic T
---@param item T
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Add(item) end

---@nodiscard
---@generic T
---@param item T
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Remove(item) end

---@nodiscard
---@generic T
---@param equalValue T
---@return System.Boolean
---@return T # actualValue
function CS.System.Collections.Immutable.ImmutableHashSet.TryGetValue(equalValue) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Union(other) end

---@package
---@nodiscard
---@generic T
---@param other System.ReadOnlySpan<T>
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Union(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Intersect(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Except(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.SymmetricExcept(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.SetEquals(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.IsProperSubsetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.IsProperSupersetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.IsSubsetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.IsSupersetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.Overlaps(other) end

---@private
---@nodiscard
---@generic T
---@overload fun(item: T): System.Boolean
---@overload fun(item: T)
---@overload fun(generic0: userdata, item: T, origin: System.Collections.Immutable.ImmutableHashSet.MutationInput<T>): System.Collections.Immutable.ImmutableHashSet.MutationResult<T>
---@param item T
---@return System.Collections.Immutable.IImmutableSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Add(item) end

---@private
---@nodiscard
---@generic T
---@overload fun(item: T): System.Boolean
---@overload fun(generic0: userdata, item: T, origin: System.Collections.Immutable.ImmutableHashSet.MutationInput<T>): System.Collections.Immutable.ImmutableHashSet.MutationResult<T>
---@param item T
---@return System.Collections.Immutable.IImmutableSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Remove(item) end

---@private
---@nodiscard
---@generic T
---@overload fun(generic0: userdata, other: System.Collections.Generic.IEnumerable<T>, origin: System.Collections.Immutable.ImmutableHashSet.MutationInput<T>): System.Collections.Immutable.ImmutableHashSet.MutationResult<T>
---@overload fun(generic0: userdata, other: System.ReadOnlySpan<T>, origin: System.Collections.Immutable.ImmutableHashSet.MutationInput<T>): System.Collections.Immutable.ImmutableHashSet.MutationResult<T>
---@overload fun(items: System.Collections.Generic.IEnumerable<T>, avoidWithComparer: System.Boolean): System.Collections.Immutable.ImmutableHashSet<T>
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.IImmutableSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Union(other) end

---@private
---@nodiscard
---@generic T
---@overload fun(generic0: userdata, other: System.Collections.Generic.IEnumerable<T>, origin: System.Collections.Immutable.ImmutableHashSet.MutationInput<T>): System.Collections.Immutable.ImmutableHashSet.MutationResult<T>
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.IImmutableSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Intersect(other) end

---@private
---@nodiscard
---@generic T
---@overload fun(generic0: userdata, other: System.Collections.Generic.IEnumerable<T>, equalityComparer: System.Collections.Generic.IEqualityComparer<T>, hashBucketEqualityComparer: System.Collections.Generic.IEqualityComparer<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>, root: System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>): System.Collections.Immutable.ImmutableHashSet.MutationResult<T>
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.IImmutableSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Except(other) end

---@private
---@nodiscard
---@generic T
---@overload fun(generic0: userdata, other: System.Collections.Generic.IEnumerable<T>, origin: System.Collections.Immutable.ImmutableHashSet.MutationInput<T>): System.Collections.Immutable.ImmutableHashSet.MutationResult<T>
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.IImmutableSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.SymmetricExcept(other) end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.Contains(item) end

---@nodiscard
---@generic T
---@param equalityComparer System.Collections.Generic.IEqualityComparer<T>
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.WithComparer(equalityComparer) end

---@private
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Immutable.ImmutableHashSet.ExceptWith(other) end

---@private
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Immutable.ImmutableHashSet.IntersectWith(other) end

---@private
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Immutable.ImmutableHashSet.SymmetricExceptWith(other) end

---@private
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Immutable.ImmutableHashSet.UnionWith(other) end

---@private
---@generic T
---@overload fun(array: System.Array, arrayIndex: System.Int32)
---@param array T[]
---@param arrayIndex System.Int32
function CS.System.Collections.Immutable.ImmutableHashSet.CopyTo(array, arrayIndex) end

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableHashSet.Enumerator<T>
function CS.System.Collections.Immutable.ImmutableHashSet.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Immutable.ImmutableHashSet.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param other System.Collections.Generic.IEnumerable<T>
---@param origin System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.IsSupersetOf(generic0, other, origin) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param item T
---@param origin System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.Contains(generic0, item, origin) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param other System.Collections.Generic.IEnumerable<T>
---@param origin System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.Overlaps(generic0, other, origin) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param other System.Collections.Generic.IEnumerable<T>
---@param origin System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.SetEquals(generic0, other, origin) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param root System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
---@param hashCode System.Int32
---@param hashBucketEqualityComparer System.Collections.Generic.IEqualityComparer<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
---@param newBucket System.Collections.Immutable.ImmutableHashSet.HashBucket<T>
---@return System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
function CS.System.Collections.Immutable.ImmutableHashSet.UpdateRoot(generic0, root, hashCode, hashBucketEqualityComparer, newBucket) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param other System.Collections.Generic.IEnumerable<T>
---@param origin System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.IsProperSubsetOf(generic0, other, origin) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param other System.Collections.Generic.IEnumerable<T>
---@param origin System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.IsProperSupersetOf(generic0, other, origin) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param other System.Collections.Generic.IEnumerable<T>
---@param origin System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableHashSet.IsSubsetOf(generic0, other, origin) end

---@private
---@nodiscard
---@generic T
---@overload fun(generic0: userdata, root: System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>, equalityComparer: System.Collections.Generic.IEqualityComparer<T>, count: System.Int32): System.Collections.Immutable.ImmutableHashSet<T>
---@param root System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
---@param adjustedCountIfDifferentRoot System.Int32
---@return System.Collections.Immutable.ImmutableHashSet<T>
function CS.System.Collections.Immutable.ImmutableHashSet.Wrap(root, adjustedCountIfDifferentRoot) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param valueComparer System.Collections.Generic.IEqualityComparer<T>
---@return System.Collections.Generic.IEqualityComparer<System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
function CS.System.Collections.Immutable.ImmutableHashSet.GetHashBucketEqualityComparer(generic0, valueComparer) end

---@class System.Collections.Immutable.ImmutableArray<T>: System.ValueType, System.Collections.Immutable.IImmutableArray, System.Collections.Immutable.IImmutableList<T>
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] System.Boolean
---@field private ["System.Collections.Generic.ICollection<T>.Count"] System.Int32
---@field private ["System.Collections.Generic.IReadOnlyCollection<T>.Count"] System.Int32
---@field private ["System.Collections.IList.IsFixedSize"] System.Boolean
---@field private ["System.Collections.IList.IsReadOnly"] System.Boolean
---@field private ["System.Collections.ICollection.Count"] System.Int32
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field IsEmpty System.Boolean
---@field Length System.Int32
---@field IsDefault System.Boolean
---@field IsDefaultOrEmpty System.Boolean
---@field private ["System.Collections.Immutable.IImmutableArray.Array"] System.Array
---@field private DebuggerDisplay System.String
---@field package array T[]
---@field Empty System.Collections.Immutable.ImmutableArray<T>
---@field [System.Int32] T
CS.System.Collections.Immutable.ImmutableArray = {}

---@nodiscard
---@generic T
---@overload fun(range: System.Range): System.ReadOnlySpan<T>
---@overload fun(start: System.Int32, length: System.Int32): System.ReadOnlySpan<T>
---@return System.ReadOnlySpan<T>
function CS.System.Collections.Immutable.ImmutableArray.AsSpan() end

---@nodiscard
---@generic T
---@return System.ReadOnlyMemory<T>
function CS.System.Collections.Immutable.ImmutableArray.AsMemory() end

---@nodiscard
---@generic T
---@overload fun(item: T, startIndex: System.Int32): System.Int32
---@overload fun(item: T, startIndex: System.Int32, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Int32
---@overload fun(item: T, startIndex: System.Int32, count: System.Int32): System.Int32
---@overload fun(item: T, startIndex: System.Int32, count: System.Int32, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Int32
---@param item T
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableArray.IndexOf(item) end

---@nodiscard
---@generic T
---@overload fun(item: T, startIndex: System.Int32): System.Int32
---@overload fun(item: T, startIndex: System.Int32, count: System.Int32): System.Int32
---@overload fun(item: T, startIndex: System.Int32, count: System.Int32, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Int32
---@param item T
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableArray.LastIndexOf(item) end

---@nodiscard
---@generic T
---@overload fun(item: T, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Boolean
---@param item T
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableArray.Contains(item) end

---@nodiscard
---@generic T
---@param index System.Int32
---@param item T
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.Insert(index, item) end

---@nodiscard
---@generic T
---@overload fun(index: System.Int32, items: System.Collections.Immutable.ImmutableArray<T>): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(index: System.Int32, items: T[]): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(index: System.Int32, items: System.ReadOnlySpan<T>): System.Collections.Immutable.ImmutableArray<T>
---@param index System.Int32
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.InsertRange(index, items) end

---@nodiscard
---@generic T
---@param item T
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.Add(item) end

---@nodiscard
---@generic T
---@overload fun(items: System.Collections.Immutable.ImmutableArray<T>): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(items: System.ReadOnlySpan<T>): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(...: T): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(items: T[], length: System.Int32): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(items: System.Collections.Immutable.ImmutableArray<T>, length: System.Int32): System.Collections.Immutable.ImmutableArray<T>
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.AddRange(items) end

---@nodiscard
---@generic T
---@param index System.Int32
---@param item T
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.SetItem(index, item) end

---@nodiscard
---@generic T
---@overload fun(oldValue: T, newValue: T, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableArray<T>
---@param oldValue T
---@param newValue T
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.Replace(oldValue, newValue) end

---@nodiscard
---@generic T
---@overload fun(item: T, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableArray<T>
---@param item T
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.Remove(item) end

---@nodiscard
---@generic T
---@param index System.Int32
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.RemoveAt(index) end

---@nodiscard
---@generic T
---@overload fun(items: System.Collections.Immutable.ImmutableArray<T>): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(index: System.Int32, length: System.Int32): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(items: System.Collections.Generic.IEnumerable<T>, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(items: System.Collections.Immutable.ImmutableArray<T>, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(items: System.ReadOnlySpan<T>, equalityComparer?: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(items: T[], equalityComparer?: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableArray<T>
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.RemoveRange(items) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.RemoveAll(match) end

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.Clear() end

---@nodiscard
---@generic T
---@overload fun(comparison: (fun(x: T, y: T): System.Int32)): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(comparer: System.Collections.Generic.IComparer<T>): System.Collections.Immutable.ImmutableArray<T>
---@overload fun(index: System.Int32, count: System.Int32, comparer: System.Collections.Generic.IComparer<T>): System.Collections.Immutable.ImmutableArray<T>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.Sort() end

---@generic T
---@overload fun(destination: T[])
---@overload fun(destination: T[], destinationIndex: System.Int32)
---@overload fun(sourceIndex: System.Int32, destination: T[], destinationIndex: System.Int32, length: System.Int32)
---@param destination System.Span<T>
function CS.System.Collections.Immutable.ImmutableArray.CopyTo(destination) end

---@nodiscard
---@generic T
---@param start System.Int32
---@param length System.Int32
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.Slice(start, length) end

---@private
---@generic T
---@overload fun(index: System.Int32, element: T): System.Collections.Immutable.IImmutableList<T>
---@overload fun(index: System.Int32, value: System.Object)
---@param index System.Int32
---@param item T
function CS.System.Collections.Immutable.ImmutableArray.Insert(index, item) end

---@private
---@generic T
---@overload fun(index: System.Int32): System.Collections.Immutable.IImmutableList<T>
---@overload fun(index: System.Int32)
---@param index System.Int32
function CS.System.Collections.Immutable.ImmutableArray.RemoveAt(index) end

---@private
---@generic T
---@overload fun(value: T): System.Collections.Immutable.IImmutableList<T>
---@overload fun(value: System.Object): System.Int32
---@param item T
function CS.System.Collections.Immutable.ImmutableArray.Add(item) end

---@private
---@generic T
---@overload fun(): System.Collections.Immutable.IImmutableList<T>
---@overload fun()
function CS.System.Collections.Immutable.ImmutableArray.Clear() end

---@private
---@nodiscard
---@generic T
---@overload fun(value: System.Object)
---@overload fun(value: T, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.IImmutableList<T>
---@param item T
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableArray.Remove(item) end

---@private
---@nodiscard
---@generic T
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableArray.AddRange(items) end

---@private
---@nodiscard
---@generic T
---@param index System.Int32
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableArray.InsertRange(index, items) end

---@private
---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableArray.RemoveAll(match) end

---@private
---@nodiscard
---@generic T
---@overload fun(index: System.Int32, count: System.Int32): System.Collections.Immutable.IImmutableList<T>
---@param items System.Collections.Generic.IEnumerable<T>
---@param equalityComparer System.Collections.Generic.IEqualityComparer<T>
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableArray.RemoveRange(items, equalityComparer) end

---@private
---@nodiscard
---@generic T
---@param index System.Int32
---@param value T
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableArray.SetItem(index, value) end

---@private
---@nodiscard
---@generic T
---@param oldValue T
---@param newValue T
---@param equalityComparer System.Collections.Generic.IEqualityComparer<T>
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableArray.Replace(oldValue, newValue, equalityComparer) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param value System.Object
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableArray.IsCompatibleObject(generic0, value) end

---@private
---@nodiscard
---@generic T
---@param value System.Object
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableArray.Contains(value) end

---@private
---@nodiscard
---@generic T
---@param value System.Object
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableArray.IndexOf(value) end

---@private
---@generic T
---@param array System.Array
---@param index System.Int32
function CS.System.Collections.Immutable.ImmutableArray.CopyTo(array, index) end

---@private
---@nodiscard
---@generic T
---@param other System.Object
---@param comparer System.Collections.IEqualityComparer
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableArray.Equals(other, comparer) end

---@private
---@nodiscard
---@generic T
---@param comparer System.Collections.IEqualityComparer
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableArray.GetHashCode(comparer) end

---@private
---@nodiscard
---@generic T
---@param other System.Object
---@param comparer System.Collections.IComparer
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableArray.CompareTo(other, comparer) end

---@private
---@nodiscard
---@generic T
---@param indicesToRemove System.Collections.Generic.ICollection<System.Int32>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.RemoveAtRange(indicesToRemove) end

---@private
---@nodiscard
---@generic T
---@param index System.Int32
---@param items System.ReadOnlySpan<T>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.InsertSpanRangeInternal(index, items) end

---@nodiscard
---@generic T
---@param index System.Int32
---@return T
function CS.System.Collections.Immutable.ImmutableArray.ItemRef(index) end

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableArray.Builder<T>
function CS.System.Collections.Immutable.ImmutableArray.ToBuilder() end

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableArray.Enumerator<T>
function CS.System.Collections.Immutable.ImmutableArray.GetEnumerator() end

---@nodiscard
---@generic T
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableArray.GetHashCode() end

---@nodiscard
---@generic T
---@overload fun(other: System.Collections.Immutable.ImmutableArray<T>): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableArray.Equals(obj) end

---@private
---@nodiscard
---@generic T
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Immutable.ImmutableArray.GetEnumerator() end

---@package
---@generic T
function CS.System.Collections.Immutable.ImmutableArray.ThrowNullRefIfNotInitialized() end

---@private
---@generic T
function CS.System.Collections.Immutable.ImmutableArray.ThrowInvalidOperationIfNotInitialized() end

---@nodiscard
---@generic T
---@generic TDerived
---@param generic0 userdata
---@param items TDerived[]
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.AddRange(generic0, items) end

---@nodiscard
---@generic T
---@generic TDerived
---@param generic0 userdata
---@param items System.Collections.Immutable.ImmutableArray<TDerived>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.AddRange(generic0, items) end

---@nodiscard
---@generic T
---@generic TResult
---@param generic0 userdata
---@return System.Collections.Generic.IEnumerable<TResult>
function CS.System.Collections.Immutable.ImmutableArray.OfType(generic0) end

---@nodiscard
---@generic T
---@generic TDerived
---@param generic0 userdata
---@param generic1 userdata
---@param items System.Collections.Immutable.ImmutableArray<TDerived>
---@return System.Collections.Immutable.ImmutableArray<T>
function CS.System.Collections.Immutable.ImmutableArray.CastUp(generic0, generic1, items) end

---@nodiscard
---@generic T
---@generic TOther : userdata
---@param generic0 userdata
---@return System.Collections.Immutable.ImmutableArray<TOther>
function CS.System.Collections.Immutable.ImmutableArray.CastArray(generic0) end

---@nodiscard
---@generic T
---@generic TOther : userdata
---@param generic0 userdata
---@return System.Collections.Immutable.ImmutableArray<TOther>
function CS.System.Collections.Immutable.ImmutableArray.As(generic0) end

---@class System.Collections.Immutable.ImmutableDictionary<TKey, TValue>: System.Object, System.Collections.Immutable.IImmutableDictionary<TKey, TValue>, System.Collections.Immutable.IImmutableDictionaryInternal<TKey, TValue>, System.Collections.Generic.IHashKeyCollection<TKey>
---@field Count System.Int32
---@field IsEmpty System.Boolean
---@field KeyComparer System.Collections.Generic.IEqualityComparer<TKey>
---@field ValueComparer System.Collections.Generic.IEqualityComparer<TValue>
---@field Keys System.Collections.Generic.IEnumerable<TKey>
---@field Values System.Collections.Generic.IEnumerable<TValue>
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Keys"] System.Collections.Generic.ICollection<TKey>
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Values"] System.Collections.Generic.ICollection<TValue>
---@field private Origin System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>
---@field private ["System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey,TValue>>.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IDictionary.IsFixedSize"] System.Boolean
---@field private ["System.Collections.IDictionary.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IDictionary.Keys"] System.Collections.ICollection
---@field private ["System.Collections.IDictionary.Values"] System.Collections.ICollection
---@field package Root System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>>
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private _count System.Int32
---@field private _root System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>>
---@field private _comparers System.Collections.Immutable.ImmutableDictionary.Comparers<TKey, TValue>
---@field Empty System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
---@field private s_FreezeBucketAction fun(obj: System.Collections.Generic.KeyValuePair<System.Int32, System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>>)
---@field [TKey] TValue
---@field [System.Object] System.Object
CS.System.Collections.Immutable.ImmutableDictionary = {}

---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.Clear() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun()
---@overload fun()
---@return System.Collections.Immutable.IImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.Clear() end

---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Immutable.ImmutableDictionary.Builder<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.ToBuilder() end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.Add(key, value) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param pairs System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.AddRange(pairs) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.SetItem(key, value) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param items System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.SetItems(items) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.Remove(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param keys System.Collections.Generic.IEnumerable<TKey>
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.RemoveRange(keys) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableDictionary.ContainsKey(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param pair System.Collections.Generic.KeyValuePair<TKey, TValue>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableDictionary.Contains(pair) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Immutable.ImmutableDictionary.TryGetValue(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param equalKey TKey
---@return System.Boolean
---@return TKey # actualKey
function CS.System.Collections.Immutable.ImmutableDictionary.TryGetKey(equalKey) end

---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(keyComparer: System.Collections.Generic.IEqualityComparer<TKey>, valueComparer: System.Collections.Generic.IEqualityComparer<TValue>): System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
---@param keyComparer System.Collections.Generic.IEqualityComparer<TKey>
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.WithComparers(keyComparer) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param value TValue
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableDictionary.ContainsValue(value) end

---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Immutable.ImmutableDictionary.Enumerator<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.GetEnumerator() end

---@private
---@generic TKey
---@generic TValue
---@overload fun(key: TKey, value: TValue): System.Collections.Immutable.IImmutableDictionary<TKey, TValue>
---@overload fun(key: TKey, value: TValue)
---@overload fun(key: System.Object, value: System.Object)
---@overload fun(generic0: userdata, generic1: userdata, key: TKey, value: TValue, behavior: System.Collections.Immutable.ImmutableDictionary.KeyCollisionBehavior<TKey, TValue>, origin: System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>): System.Collections.Immutable.ImmutableDictionary.MutationResult<TKey, TValue>
---@param item System.Collections.Generic.KeyValuePair<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.Add(item) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
---@return System.Collections.Immutable.IImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.SetItem(key, value) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param items System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@return System.Collections.Immutable.IImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.SetItems(items) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(pairs: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, avoidToHashMap: System.Boolean): System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, items: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, origin: System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>, collisionBehavior?: System.Collections.Immutable.ImmutableDictionary.KeyCollisionBehavior<TKey, TValue>): System.Collections.Immutable.ImmutableDictionary.MutationResult<TKey, TValue>
---@param pairs System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@return System.Collections.Immutable.IImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.AddRange(pairs) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param keys System.Collections.Generic.IEnumerable<TKey>
---@return System.Collections.Immutable.IImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.RemoveRange(keys) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: TKey): System.Boolean
---@overload fun(item: System.Collections.Generic.KeyValuePair<TKey, TValue>): System.Boolean
---@overload fun(key: System.Object)
---@overload fun(generic0: userdata, generic1: userdata, key: TKey, origin: System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>): System.Collections.Immutable.ImmutableDictionary.MutationResult<TKey, TValue>
---@param key TKey
---@return System.Collections.Immutable.IImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.Remove(key) end

---@private
---@generic TKey
---@generic TValue
---@overload fun(array: System.Array, arrayIndex: System.Int32)
---@param array System.Collections.Generic.KeyValuePair<TKey, TValue>[]
---@param arrayIndex System.Int32
function CS.System.Collections.Immutable.ImmutableDictionary.CopyTo(array, arrayIndex) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(generic0: userdata, generic1: userdata, keyValuePair: System.Collections.Generic.KeyValuePair<TKey, TValue>, origin: System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>): System.Boolean
---@param key System.Object
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableDictionary.Contains(key) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(): System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.IDictionaryEnumerator
function CS.System.Collections.Immutable.ImmutableDictionary.GetEnumerator() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param comparers System.Collections.Immutable.ImmutableDictionary.Comparers<TKey, TValue>
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.EmptyWithComparers(generic0, generic1, comparers) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param sequence System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@return System.Boolean
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue> # other
function CS.System.Collections.Immutable.ImmutableDictionary.TryCastToImmutableMap(generic0, generic1, sequence) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param key TKey
---@param origin System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableDictionary.ContainsKey(generic0, generic1, key, origin) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param key TKey
---@param origin System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Immutable.ImmutableDictionary.TryGetValue(generic0, generic1, key, origin) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param equalKey TKey
---@param origin System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>
---@return System.Boolean
---@return TKey # actualKey
function CS.System.Collections.Immutable.ImmutableDictionary.TryGetKey(generic0, generic1, equalKey, origin) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param root System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>>
---@param hashCode System.Int32
---@param newBucket System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>
---@param hashBucketComparer System.Collections.Generic.IEqualityComparer<System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>>
---@return System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>>
function CS.System.Collections.Immutable.ImmutableDictionary.UpdateRoot(generic0, generic1, root, hashCode, newBucket, hashBucketComparer) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(generic0: userdata, generic1: userdata, root: System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>>, comparers: System.Collections.Immutable.ImmutableDictionary.Comparers<TKey, TValue>, count: System.Int32): System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
---@param root System.Collections.Immutable.SortedInt32KeyNode<System.Collections.Immutable.ImmutableDictionary.HashBucket<TKey, TValue>>
---@param adjustedCountIfDifferentRoot System.Int32
---@return System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
function CS.System.Collections.Immutable.ImmutableDictionary.Wrap(root, adjustedCountIfDifferentRoot) end

---@class System.Collections.Immutable.ImmutableList<T>: System.Object, System.Collections.Immutable.IImmutableList<T>, System.Collections.Immutable.IOrderedCollection<T>, System.Collections.Immutable.IImmutableListQueries<T>, System.Collections.Immutable.IStrongEnumerable<T, System.Collections.Immutable.ImmutableList.Enumerator<T>>
---@field IsEmpty System.Boolean
---@field Count System.Int32
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IList.IsFixedSize"] System.Boolean
---@field private ["System.Collections.IList.IsReadOnly"] System.Boolean
---@field package Root System.Collections.Immutable.ImmutableList.Node<T>
---@field private _root System.Collections.Immutable.ImmutableList.Node<T>
---@field Empty System.Collections.Immutable.ImmutableList<T>
---@field [System.Int32] T
CS.System.Collections.Immutable.ImmutableList = {}

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Clear() end

---@nodiscard
---@generic T
---@overload fun(item: T, comparer: System.Collections.Generic.IComparer<T>): System.Int32
---@overload fun(index: System.Int32, count: System.Int32, item: T, comparer: System.Collections.Generic.IComparer<T>): System.Int32
---@param item T
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableList.BinarySearch(item) end

---@private
---@nodiscard
---@generic T
---@overload fun()
---@overload fun()
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Clear() end

---@nodiscard
---@generic T
---@param index System.Int32
---@return T
function CS.System.Collections.Immutable.ImmutableList.ItemRef(index) end

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableList.Builder<T>
function CS.System.Collections.Immutable.ImmutableList.ToBuilder() end

---@nodiscard
---@generic T
---@param value T
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Add(value) end

---@nodiscard
---@generic T
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.AddRange(items) end

---@package
---@nodiscard
---@generic T
---@param items System.ReadOnlySpan<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.AddRange(items) end

---@nodiscard
---@generic T
---@param index System.Int32
---@param item T
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Insert(index, item) end

---@nodiscard
---@generic T
---@param index System.Int32
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.InsertRange(index, items) end

---@nodiscard
---@generic T
---@overload fun(value: T, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableList<T>
---@param value T
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Remove(value) end

---@nodiscard
---@generic T
---@overload fun(index: System.Int32, count: System.Int32): System.Collections.Immutable.ImmutableList<T>
---@overload fun(items: System.Collections.Generic.IEnumerable<T>, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableList<T>
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.RemoveRange(items) end

---@nodiscard
---@generic T
---@param index System.Int32
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.RemoveAt(index) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.RemoveAll(match) end

---@nodiscard
---@generic T
---@param index System.Int32
---@param value T
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.SetItem(index, value) end

---@nodiscard
---@generic T
---@overload fun(oldValue: T, newValue: T, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.ImmutableList<T>
---@param oldValue T
---@param newValue T
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Replace(oldValue, newValue) end

---@nodiscard
---@generic T
---@overload fun(index: System.Int32, count: System.Int32): System.Collections.Immutable.ImmutableList<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Reverse() end

---@nodiscard
---@generic T
---@overload fun(comparison: (fun(x: T, y: T): System.Int32)): System.Collections.Immutable.ImmutableList<T>
---@overload fun(comparer: System.Collections.Generic.IComparer<T>): System.Collections.Immutable.ImmutableList<T>
---@overload fun(index: System.Int32, count: System.Int32, comparer: System.Collections.Generic.IComparer<T>): System.Collections.Immutable.ImmutableList<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Sort() end

---@generic T
---@param action fun(obj: T)
function CS.System.Collections.Immutable.ImmutableList.ForEach(action) end

---@generic T
---@overload fun(array: T[], arrayIndex: System.Int32)
---@overload fun(index: System.Int32, array: T[], arrayIndex: System.Int32, count: System.Int32)
---@param array T[]
function CS.System.Collections.Immutable.ImmutableList.CopyTo(array) end

---@nodiscard
---@generic T
---@param index System.Int32
---@param count System.Int32
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.GetRange(index, count) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableList.Exists(match) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return T
function CS.System.Collections.Immutable.ImmutableList.Find(match) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.FindAll(match) end

---@nodiscard
---@generic T
---@overload fun(startIndex: System.Int32, match: (fun(obj: T): System.Boolean)): System.Int32
---@overload fun(startIndex: System.Int32, count: System.Int32, match: (fun(obj: T): System.Boolean)): System.Int32
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableList.FindIndex(match) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return T
function CS.System.Collections.Immutable.ImmutableList.FindLast(match) end

---@nodiscard
---@generic T
---@overload fun(startIndex: System.Int32, match: (fun(obj: T): System.Boolean)): System.Int32
---@overload fun(startIndex: System.Int32, count: System.Int32, match: (fun(obj: T): System.Boolean)): System.Int32
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableList.FindLastIndex(match) end

---@nodiscard
---@generic T
---@overload fun(item: T, index: System.Int32, count: System.Int32, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Int32
---@param value T
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableList.IndexOf(value) end

---@nodiscard
---@generic T
---@param item T
---@param index System.Int32
---@param count System.Int32
---@param equalityComparer System.Collections.Generic.IEqualityComparer<T>
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableList.LastIndexOf(item, index, count, equalityComparer) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableList.TrueForAll(match) end

---@nodiscard
---@generic T
---@param value T
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableList.Contains(value) end

---@private
---@nodiscard
---@generic T
---@overload fun(item: T)
---@overload fun(value: System.Object): System.Int32
---@param value T
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Add(value) end

---@private
---@nodiscard
---@generic T
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.AddRange(items) end

---@private
---@nodiscard
---@generic T
---@overload fun(index: System.Int32, item: T)
---@overload fun(index: System.Int32, value: System.Object)
---@param index System.Int32
---@param item T
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Insert(index, item) end

---@private
---@nodiscard
---@generic T
---@param index System.Int32
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.InsertRange(index, items) end

---@private
---@nodiscard
---@generic T
---@overload fun(value: System.Object)
---@overload fun(value: T, equalityComparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Immutable.IImmutableList<T>
---@param item T
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableList.Remove(item) end

---@private
---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.RemoveAll(match) end

---@private
---@nodiscard
---@generic T
---@overload fun(index: System.Int32, count: System.Int32): System.Collections.Immutable.IImmutableList<T>
---@param items System.Collections.Generic.IEnumerable<T>
---@param equalityComparer System.Collections.Generic.IEqualityComparer<T>
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.RemoveRange(items, equalityComparer) end

---@private
---@nodiscard
---@generic T
---@overload fun(index: System.Int32)
---@overload fun(index: System.Int32)
---@param index System.Int32
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.RemoveAt(index) end

---@private
---@nodiscard
---@generic T
---@param index System.Int32
---@param value T
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.SetItem(index, value) end

---@private
---@nodiscard
---@generic T
---@param oldValue T
---@param newValue T
---@param equalityComparer System.Collections.Generic.IEqualityComparer<T>
---@return System.Collections.Immutable.IImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Replace(oldValue, newValue, equalityComparer) end

---@private
---@nodiscard
---@generic T
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Immutable.ImmutableList.GetEnumerator() end

---@private
---@generic T
---@param array System.Array
---@param arrayIndex System.Int32
function CS.System.Collections.Immutable.ImmutableList.CopyTo(array, arrayIndex) end

---@private
---@nodiscard
---@generic T
---@param value System.Object
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableList.Contains(value) end

---@private
---@nodiscard
---@generic T
---@param value System.Object
---@return System.Int32
function CS.System.Collections.Immutable.ImmutableList.IndexOf(value) end

---@nodiscard
---@generic T
---@return System.Collections.Immutable.ImmutableList.Enumerator<T>
function CS.System.Collections.Immutable.ImmutableList.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param root System.Collections.Immutable.ImmutableList.Node<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.WrapNode(generic0, root) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param sequence System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
---@return System.Collections.Immutable.ImmutableList<T> # other
function CS.System.Collections.Immutable.ImmutableList.TryCastToImmutableList(generic0, sequence) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param value System.Object
---@return System.Boolean
function CS.System.Collections.Immutable.ImmutableList.IsCompatibleObject(generic0, value) end

---@private
---@nodiscard
---@generic T
---@param root System.Collections.Immutable.ImmutableList.Node<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.Wrap(root) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param items System.Collections.Generic.IEnumerable<T>
---@return System.Collections.Immutable.ImmutableList<T>
function CS.System.Collections.Immutable.ImmutableList.CreateRange(generic0, items) end

---@nodiscard
---@generic T
---@generic TOutput
---@param generic0 userdata
---@param converter fun(arg: T): TOutput
---@return System.Collections.Immutable.ImmutableList<TOutput>
function CS.System.Collections.Immutable.ImmutableList.ConvertAll(generic0, converter) end
