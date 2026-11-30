---@meta

--- Auto-generated from System.Collections.Concurrent
--- Namespace: System.Collections.Concurrent

---@class CS.System.Collections.Concurrent.ConcurrentBag<T>
---@field Count integer
---@field private DangerousCount integer
---@field private GlobalQueuesLock any
---@field IsEmpty boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private _emptyToNonEmptyListTransitionCount integer
---@field private _locals CS.System.Threading.ThreadLocal<CS.System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>>
---@field private _workStealingQueues CS.System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>
---@operator len: integer
---@overload fun(): fun(): T
---@overload fun(collection: (fun(): T)): fun(): T
CS.System.Collections.Concurrent.ConcurrentBag = {}

---@class CS.System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@field Comparer CS.System.Collections.Generic.IEqualityComparer<TKey>
---@field Count integer
---@field private DefaultConcurrencyLevel integer
---@field IsEmpty boolean
---@field Keys fun(): TKey
---@field private ["System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey,TValue>>.IsReadOnly"] boolean
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Keys"] fun(): TKey
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Values"] fun(): TValue
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private ["System.Collections.IDictionary.IsFixedSize"] boolean
---@field private ["System.Collections.IDictionary.IsReadOnly"] boolean
---@field private ["System.Collections.IDictionary.Keys"] CS.System.Collections.ICollection
---@field private ["System.Collections.IDictionary.Values"] CS.System.Collections.ICollection
---@field Values fun(): TValue
---@field private _budget integer
---@field private _comparerIsDefaultForClasses boolean
---@field private _growLockArray boolean
---@field private _tables CS.System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@field [TKey] TValue
---@field [any] any
---@operator len: integer
---@overload fun(): table<TKey, TValue>
---@overload fun(collection: (fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>)): table<TKey, TValue>
---@overload fun(comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
---@overload fun(concurrencyLevel: integer, capacity: integer): table<TKey, TValue>
---@overload fun(collection: (fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>), comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
---@overload fun(concurrencyLevel: integer, collection: (fun(): CS.System.Collections.Generic.KeyValuePair<TKey, TValue>), comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
---@overload fun(concurrencyLevel: integer, capacity: integer, comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
---@overload fun(concurrencyLevel: integer, capacity: integer, growLockArray: boolean, comparer: CS.System.Collections.Generic.IEqualityComparer<TKey>): table<TKey, TValue>
CS.System.Collections.Concurrent.ConcurrentDictionary = {}

---@generic TArg
---@param generic0 userdata
---@param key TKey
---@param addValueFactory fun(arg1: TKey, arg2: TArg): TValue
---@param updateValueFactory fun(arg1: TKey, arg2: TValue, arg3: TArg): TValue
---@param factoryArgument TArg
---@return TValue
function CS.System.Collections.Concurrent.ConcurrentDictionary.AddOrUpdate(generic0, key, addValueFactory, updateValueFactory, factoryArgument) end

---@generic TArg
---@param generic0 userdata
---@param key TKey
---@param valueFactory fun(arg1: TKey, arg2: TArg): TValue
---@param factoryArgument TArg
---@return TValue
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetOrAdd(generic0, key, valueFactory, factoryArgument) end

---@class CS.System.Collections.Concurrent.ConcurrentQueue<T>
---@field Count integer
---@field IsEmpty boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] boolean
---@field private ["System.Collections.ICollection.SyncRoot"] any
---@field private _crossSegmentLock any
---@field private _head CS.System.Collections.Concurrent.ConcurrentQueueSegment<T>
---@field private _tail CS.System.Collections.Concurrent.ConcurrentQueueSegment<T>
---@operator len: integer
---@overload fun(): fun(): T
---@overload fun(collection: (fun(): T)): fun(): T
CS.System.Collections.Concurrent.ConcurrentQueue = {}
