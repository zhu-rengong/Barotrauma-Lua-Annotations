---@meta

--- Auto-generated from System.Collections
--- Auto-generated from System.Runtime
--- Namespace: System.Collections.Generic

---@class CS.System.Collections.Generic.Dictionary<TKey, TValue>
---@field Comparer CS.System.Collections.Generic.IEqualityComparer<TKey>
---@field Count integer
---@field Keys fun(): TKey
---@field private ["System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey,TValue>>.IsReadOnly"] boolean
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Keys"] fun(): TKey
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Values"] fun(): TValue
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Keys"] fun(): TKey
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Values"] fun(): TValue
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private ["System.Collections.IDictionary.IsFixedSize"] boolean
---@field private ["System.Collections.IDictionary.IsReadOnly"] boolean
---@field private ["System.Collections.IDictionary.Keys"] CS.System.Collections.ICollection
---@field private ["System.Collections.IDictionary.Values"] CS.System.Collections.ICollection
---@field Values fun(): TValue
---@field private _buckets integer[]
---@field private _comparer CS.System.Collections.Generic.IEqualityComparer<TKey>
---@field private _count integer
---@field private _entries CS.System.Collections.Generic.Dictionary.Entry<TKey, TValue>[]
---@field private _fastModMultiplier string
---@field private _freeCount integer
---@field private _freeList integer
---@field private _keys fun(): TKey
---@field private _values fun(): TValue
---@field private _version integer
---@field [TKey] TValue
---@field [any] any
---@operator len: integer
---@overload fun(): table<TKey, TValue>
---@overload fun(capacity: integer): table<TKey, TValue>
---@overload fun(comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
---@overload fun(dictionary: table<TKey, TValue>): table<TKey, TValue>
---@overload fun(collection: (fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>)): table<TKey, TValue>
---@overload fun(capacity: integer, comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
---@overload fun(dictionary: table<TKey, TValue>, comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
---@overload fun(collection: (fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>), comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
---@overload fun(info: CS.System.Runtime.Serialization.SerializationInfo, context: CS.System.Runtime.Serialization.StreamingContext): table<TKey, TValue>
CS.System.Collections.Generic.Dictionary = {}

---@class CS.System.Collections.Generic.HashSet<T>
---@field Comparer CS.System.Collections.Generic.IEqualityComparer<T>
---@field Count integer
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] boolean
---@field private _buckets integer[]
---@field private _comparer CS.System.Collections.Generic.IEqualityComparer<T>
---@field private _count integer
---@field private _entries CS.System.Collections.Generic.HashSet.Entry<T>[]
---@field private _fastModMultiplier string
---@field private _freeCount integer
---@field private _freeList integer
---@field private _version integer
---@operator len: integer
---@overload fun(): fun(): T
---@overload fun(comparer: CS.System.Collections.Generic.IEqualityComparer<T>): fun(): T
---@overload fun(capacity: integer): fun(): T
---@overload fun(collection: (fun(): T)): fun(): T
---@overload fun(collection: (fun(): T), comparer: CS.System.Collections.Generic.IEqualityComparer<T>): fun(): T
---@overload fun(capacity: integer, comparer: CS.System.Collections.Generic.IEqualityComparer<T>): fun(): T
---@overload fun(info: CS.System.Runtime.Serialization.SerializationInfo, context: CS.System.Runtime.Serialization.StreamingContext): fun(): T
CS.System.Collections.Generic.HashSet = {}

---@class CS.System.Collections.Generic.ICollection<T>: CS.System.Collections.IEnumerable
---@field Count integer
---@field IsReadOnly boolean
---@operator len: integer
CS.System.Collections.Generic.ICollection = {}

---@class CS.System.Collections.Generic.IComparer<T>
CS.System.Collections.Generic.IComparer = {}

---@class CS.System.Collections.Generic.IDictionary<TKey, TValue>: CS.System.Collections.IEnumerable
---@field Keys fun(): TKey
---@field Values fun(): TValue
---@field [TKey] TValue
CS.System.Collections.Generic.IDictionary = {}

---@class CS.System.Collections.Generic.IEnumerable<T>: CS.System.Collections.IEnumerable
CS.System.Collections.Generic.IEnumerable = {}

---@class CS.System.Collections.Generic.IEnumerator<T>: CS.System.IDisposable
---@field Current T
CS.System.Collections.Generic.IEnumerator = {}

---@class CS.System.Collections.Generic.IEqualityComparer<T>
CS.System.Collections.Generic.IEqualityComparer = {}

---@class CS.System.Collections.Generic.IList<T>: CS.System.Collections.IEnumerable
---@field [integer] T
CS.System.Collections.Generic.IList = {}

---@class CS.System.Collections.Generic.IReadOnlyCollection<T>: CS.System.Collections.IEnumerable
---@field Count integer
---@operator len: integer
CS.System.Collections.Generic.IReadOnlyCollection = {}

---@class CS.System.Collections.Generic.IReadOnlyDictionary<TKey, TValue>: CS.System.Collections.IEnumerable
---@field Keys fun(): TKey
---@field Values fun(): TValue
---@field [TKey] TValue
CS.System.Collections.Generic.IReadOnlyDictionary = {}

---@class CS.System.Collections.Generic.IReadOnlyList<T>: CS.System.Collections.IEnumerable
---@field [integer] T
CS.System.Collections.Generic.IReadOnlyList = {}

---@class CS.System.Collections.Generic.IReadOnlySet<T>: CS.System.Collections.IEnumerable
CS.System.Collections.Generic.IReadOnlySet = {}

---@class CS.System.Collections.Generic.ISet<T>: CS.System.Collections.IEnumerable
CS.System.Collections.Generic.ISet = {}

---@class CS.System.Collections.Generic.KeyValuePair<TKey, TValue>
---@field Key TKey
---@field Value TValue
---@field private key TKey
---@field private value TValue
---@overload fun(key: TKey, value: TValue): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>
CS.System.Collections.Generic.KeyValuePair = {}

---@class CS.System.Collections.Generic.LinkedList<T>
---@field Count integer
---@field First CS.System.Collections.Generic.LinkedListNode<T>
---@field Last CS.System.Collections.Generic.LinkedListNode<T>
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private _siInfo CS.System.Runtime.Serialization.SerializationInfo
---@field package count integer
---@field package head CS.System.Collections.Generic.LinkedListNode<T>
---@field package version integer
---@operator len: integer
---@overload fun(): fun(): T
---@overload fun(collection: (fun(): T)): fun(): T
---@overload fun(info: CS.System.Runtime.Serialization.SerializationInfo, context: CS.System.Runtime.Serialization.StreamingContext): fun(): T
CS.System.Collections.Generic.LinkedList = {}

---@class CS.System.Collections.Generic.List<T>
---@field Capacity integer
---@field Count integer
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private ["System.Collections.IList.IsFixedSize"] boolean
---@field private ["System.Collections.IList.IsReadOnly"] boolean
---@field package _items T[]
---@field package _size integer
---@field package _version integer
---@field private s_emptyArray T[]
---@field [integer] T
---@operator len: integer
---@overload fun(): T[]
---@overload fun(capacity: integer): T[]
---@overload fun(collection: (fun(): T)): T[]
CS.System.Collections.Generic.List = {}

---@generic TOutput
---@param generic0 userdata
---@param converter fun(input: T): TOutput
---@return TOutput[]
function CS.System.Collections.Generic.List.ConvertAll(generic0, converter) end

---@class CS.System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@field Comparer CS.System.Collections.Generic.IComparer<TPriority>
---@field Count integer
---@field UnorderedItems fun(): CS.System.ValueTuple<TElement, TPriority>
---@field private _comparer CS.System.Collections.Generic.IComparer<TPriority>
---@field private _nodes CS.System.ValueTuple<TElement, TPriority>[]
---@field private _size integer
---@field private _unorderedItems fun(): CS.System.ValueTuple<TElement, TPriority>
---@field private _version integer
---@operator len: integer
---@overload fun(): CS.System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(initialCapacity: integer): CS.System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(comparer: CS.System.Collections.Generic.IComparer<TPriority>): CS.System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(items: (fun(): CS.System.ValueTuple<TElement, TPriority>)): CS.System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(initialCapacity: integer, comparer: CS.System.Collections.Generic.IComparer<TPriority>): CS.System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(items: (fun(): CS.System.ValueTuple<TElement, TPriority>), comparer: CS.System.Collections.Generic.IComparer<TPriority>): CS.System.Collections.Generic.PriorityQueue<TElement, TPriority>
CS.System.Collections.Generic.PriorityQueue = {}

---@class CS.System.Collections.Generic.Queue<T>
---@field Count integer
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private _array T[]
---@field private _head integer
---@field private _size integer
---@field private _tail integer
---@field private _version integer
---@operator len: integer
---@overload fun(): fun(): T
---@overload fun(capacity: integer): fun(): T
---@overload fun(collection: (fun(): T)): fun(): T
CS.System.Collections.Generic.Queue = {}

---@class CS.System.Collections.Generic.SortedList<TKey, TValue>
---@field Capacity integer
---@field Comparer CS.System.Collections.Generic.IComparer<TKey>
---@field Count integer
---@field Keys TKey[]
---@field private ["System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey,TValue>>.IsReadOnly"] boolean
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Keys"] fun(): TKey
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Values"] fun(): TValue
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Keys"] fun(): TKey
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Values"] fun(): TValue
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private ["System.Collections.IDictionary.IsFixedSize"] boolean
---@field private ["System.Collections.IDictionary.IsReadOnly"] boolean
---@field private ["System.Collections.IDictionary.Keys"] CS.System.Collections.ICollection
---@field private ["System.Collections.IDictionary.Values"] CS.System.Collections.ICollection
---@field Values TValue[]
---@field private _size integer
---@field private comparer CS.System.Collections.Generic.IComparer<TKey>
---@field private keyList TKey[]
---@field private keys TKey[]
---@field private valueList TValue[]
---@field private values TValue[]
---@field private version integer
---@field [TKey] TValue
---@field [any] any
---@operator len: integer
---@overload fun(): table<TKey, TValue>
---@overload fun(capacity: integer): table<TKey, TValue>
---@overload fun(comparer: CS.System.Collections.Generic.IComparer<TKey>): table<TKey, TValue>
---@overload fun(dictionary: table<TKey, TValue>): table<TKey, TValue>
---@overload fun(capacity: integer, comparer: CS.System.Collections.Generic.IComparer<TKey>): table<TKey, TValue>
---@overload fun(dictionary: table<TKey, TValue>, comparer: CS.System.Collections.Generic.IComparer<TKey>): table<TKey, TValue>
CS.System.Collections.Generic.SortedList = {}

---@class CS.System.Collections.Generic.Stack<T>
---@field Count integer
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private _array T[]
---@field private _size integer
---@field private _version integer
---@operator len: integer
---@overload fun(): fun(): T
---@overload fun(capacity: integer): fun(): T
---@overload fun(collection: (fun(): T)): fun(): T
CS.System.Collections.Generic.Stack = {}
