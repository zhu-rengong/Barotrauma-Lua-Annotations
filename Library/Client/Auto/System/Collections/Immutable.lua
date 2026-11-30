---@meta

--- Auto-generated from System.Collections.Immutable
--- Namespace: System.Collections.Immutable

---@class CS.System.Collections.Immutable.ImmutableArray<T>
---@field private DebuggerDisplay string
---@field IsDefault boolean
---@field IsDefaultOrEmpty boolean
---@field IsEmpty boolean
---@field Length integer
---@field private ["System.Collections.Generic.ICollection<T>.Count"] integer
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] boolean
---@field private ["System.Collections.Generic.IReadOnlyCollection<T>.Count"] integer
---@field private ["System.Collections.ICollection.Count"] integer
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private ["System.Collections.IList.IsFixedSize"] boolean
---@field private ["System.Collections.IList.IsReadOnly"] boolean
---@field private ["System.Collections.Immutable.IImmutableArray.Array"] CS.System.Array
---@field package array T[]
---@field Empty T[]
---@field [integer] T
---@operator len: integer
---@overload fun(items: T[]): T[]
CS.System.Collections.Immutable.ImmutableArray = {}

---@generic TDerived
---@param generic0 userdata
---@param items TDerived[]
---@return T[]
---@overload fun(generic0: userdata, items: TDerived[]): T[]
function CS.System.Collections.Immutable.ImmutableArray.AddRange(generic0, items) end

---@generic TOther
---@param generic0 userdata
---@return TOther[]
function CS.System.Collections.Immutable.ImmutableArray.As(generic0) end

---@generic TOther
---@param generic0 userdata
---@return TOther[]
function CS.System.Collections.Immutable.ImmutableArray.CastArray(generic0) end

---@generic TDerived
---@param generic0 userdata
---@param items TDerived[]
---@return T[]
function CS.System.Collections.Immutable.ImmutableArray.CastUp(generic0, items) end

---@generic TResult
---@param generic0 userdata
---@return fun(): TResult
function CS.System.Collections.Immutable.ImmutableArray.OfType(generic0) end

---@class CS.System.Collections.Immutable.ImmutableDictionary<TKey, TValue>
---@field Count integer
---@field IsEmpty boolean
---@field KeyComparer CS.System.Collections.Generic.IEqualityComparer<TKey>
---@field Keys fun(): TKey
---@field private Origin CS.System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>
---@field package Root CS.System.Collections.Immutable.SortedInt32KeyNode<fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@field private ["System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey,TValue>>.IsReadOnly"] boolean
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Keys"] fun(): TKey
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Values"] fun(): TValue
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private ["System.Collections.IDictionary.IsFixedSize"] boolean
---@field private ["System.Collections.IDictionary.IsReadOnly"] boolean
---@field private ["System.Collections.IDictionary.Keys"] CS.System.Collections.ICollection
---@field private ["System.Collections.IDictionary.Values"] CS.System.Collections.ICollection
---@field ValueComparer CS.System.Collections.Generic.IEqualityComparer<TValue>
---@field Values fun(): TValue
---@field private _comparers CS.System.Collections.Immutable.ImmutableDictionary.Comparers<TKey, TValue>
---@field private _count integer
---@field private _root CS.System.Collections.Immutable.SortedInt32KeyNode<fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@field Empty table<TKey, TValue>
---@field private s_FreezeBucketAction fun(obj: CS.System.Collections.Generic.KeyValuePair<integer, fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>>)
---@field [TKey] TValue
---@field [any] any
---@operator len: integer
---@overload fun(comparers: CS.System.Collections.Immutable.ImmutableDictionary.Comparers<TKey, TValue>): table<TKey, TValue>
---@overload fun(root: CS.System.Collections.Immutable.SortedInt32KeyNode<fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>>, comparers: CS.System.Collections.Immutable.ImmutableDictionary.Comparers<TKey, TValue>, count: integer): table<TKey, TValue>
CS.System.Collections.Immutable.ImmutableDictionary = {}

---@class CS.System.Collections.Immutable.ImmutableHashSet<T>
---@field Count integer
---@field IsEmpty boolean
---@field KeyComparer CS.System.Collections.Generic.IEqualityComparer<T>
---@field private Origin CS.System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
---@field package Root CS.System.Collections.Immutable.IBinaryTree
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private _count integer
---@field private _equalityComparer CS.System.Collections.Generic.IEqualityComparer<T>
---@field private _hashBucketEqualityComparer CS.System.Collections.Generic.IEqualityComparer<CS.System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
---@field private _root CS.System.Collections.Immutable.SortedInt32KeyNode<CS.System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>
---@field Empty fun(): T
---@field private s_FreezeBucketAction fun(obj: CS.System.Collections.Generic.KeyValuePair<integer, CS.System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>)
---@operator len: integer
---@overload fun(equalityComparer: CS.System.Collections.Generic.IEqualityComparer<T>): fun(): T
---@overload fun(root: CS.System.Collections.Immutable.SortedInt32KeyNode<CS.System.Collections.Immutable.ImmutableHashSet.HashBucket<T>>, equalityComparer: CS.System.Collections.Generic.IEqualityComparer<T>, count: integer): fun(): T
CS.System.Collections.Immutable.ImmutableHashSet = {}

---@class CS.System.Collections.Immutable.ImmutableList<T>
---@field Count integer
---@field IsEmpty boolean
---@field package Root fun(): T
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private ["System.Collections.IList.IsFixedSize"] boolean
---@field private ["System.Collections.IList.IsReadOnly"] boolean
---@field private _root fun(): T
---@field Empty T[]
---@field [integer] T
---@operator len: integer
---@overload fun(): T[]
---@overload fun(root: (fun(): T)): T[]
CS.System.Collections.Immutable.ImmutableList = {}

---@generic TOutput
---@param generic0 userdata
---@param converter fun(arg: T): TOutput
---@return TOutput[]
function CS.System.Collections.Immutable.ImmutableList.ConvertAll(generic0, converter) end
