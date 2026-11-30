---@meta
--- Auto-generated from System.Collections.Concurrent
--- Namespace: System.Collections.Concurrent

---@class System.Collections.Concurrent.ConcurrentBag<T>: System.Object
---@field Count System.Int32
---@field private DangerousCount System.Int32
---@field IsEmpty System.Boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private GlobalQueuesLock System.Object
---@field private _locals System.Threading.ThreadLocal<System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>>
---@field private _workStealingQueues System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>
---@field private _emptyToNonEmptyListTransitionCount System.Int64
---@overload fun(generic0: userdata): System.Collections.Concurrent.ConcurrentBag<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Concurrent.ConcurrentBag<T>
CS.System.Collections.Concurrent.ConcurrentBag = {}

---@generic T
---@param item T
function CS.System.Collections.Concurrent.ConcurrentBag.Add(item) end

---@private
---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentBag.TryAdd(item) end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # result
function CS.System.Collections.Concurrent.ConcurrentBag.TryTake() end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # result
function CS.System.Collections.Concurrent.ConcurrentBag.TryPeek() end

---@private
---@nodiscard
---@generic T
---@param forceCreate System.Boolean
---@return System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>
function CS.System.Collections.Concurrent.ConcurrentBag.GetCurrentThreadWorkStealingQueue(forceCreate) end

---@private
---@nodiscard
---@generic T
---@return System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>
function CS.System.Collections.Concurrent.ConcurrentBag.CreateWorkStealingQueueForCurrentThread() end

---@private
---@nodiscard
---@generic T
---@return System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>
function CS.System.Collections.Concurrent.ConcurrentBag.GetUnownedWorkStealingQueue() end

---@private
---@nodiscard
---@generic T
---@param take System.Boolean
---@return System.Boolean
---@return T # result
function CS.System.Collections.Concurrent.ConcurrentBag.TrySteal(take) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param startInclusive System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>
---@param endExclusive System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>
---@param take System.Boolean
---@return System.Boolean
---@return T # result
function CS.System.Collections.Concurrent.ConcurrentBag.TryStealFromTo(generic0, startInclusive, endExclusive, take) end

---@generic T
---@param array T[]
---@param index System.Int32
function CS.System.Collections.Concurrent.ConcurrentBag.CopyTo(array, index) end

---@private
---@nodiscard
---@generic T
---@param array T[]
---@param index System.Int32
---@return System.Int32
function CS.System.Collections.Concurrent.ConcurrentBag.CopyFromEachQueueToArray(array, index) end

---@private
---@generic T
---@param array System.Array
---@param index System.Int32
function CS.System.Collections.Concurrent.ConcurrentBag.CopyTo(array, index) end

---@nodiscard
---@generic T
---@return T[]
function CS.System.Collections.Concurrent.ConcurrentBag.ToArray() end

---@generic T
function CS.System.Collections.Concurrent.ConcurrentBag.Clear() end

---@nodiscard
---@generic T
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Concurrent.ConcurrentBag.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@return System.Collections.IEnumerator
function CS.System.Collections.Concurrent.ConcurrentBag.GetEnumerator() end

---@private
---@generic T
---@param lockTaken System.Boolean
---@return nil
---@return System.Boolean # lockTaken
function CS.System.Collections.Concurrent.ConcurrentBag.FreezeBag(lockTaken) end

---@private
---@generic T
---@param lockTaken System.Boolean
function CS.System.Collections.Concurrent.ConcurrentBag.UnfreezeBag(lockTaken) end

---@generic T
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Concurrent.ConcurrentBag<T>
---@param generic0 userdata
---@return System.Collections.Concurrent.ConcurrentBag<T>
function CS.System.Collections.Concurrent.ConcurrentBag.__new(generic0) end

---@class System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>: System.Object
---@field Comparer System.Collections.Generic.IEqualityComparer<TKey>
---@field Count System.Int32
---@field IsEmpty System.Boolean
---@field Keys System.Collections.Generic.ICollection<TKey>
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Keys"] System.Collections.Generic.IEnumerable<TKey>
---@field Values System.Collections.Generic.ICollection<TValue>
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Values"] System.Collections.Generic.IEnumerable<TValue>
---@field private ["System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey,TValue>>.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IDictionary.IsFixedSize"] System.Boolean
---@field private ["System.Collections.IDictionary.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IDictionary.Keys"] System.Collections.ICollection
---@field private ["System.Collections.IDictionary.Values"] System.Collections.ICollection
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private DefaultConcurrencyLevel System.Int32
---@field private _tables System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@field private _budget System.Int32
---@field private _growLockArray System.Boolean
---@field private _comparerIsDefaultForClasses System.Boolean
---@field [TKey] TValue
---@field [System.Object] System.Object
---@overload fun(generic0: userdata, generic1: userdata): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, concurrencyLevel: System.Int32, capacity: System.Int32): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, concurrencyLevel: System.Int32, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, concurrencyLevel: System.Int32, capacity: System.Int32, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
CS.System.Collections.Concurrent.ConcurrentDictionary = {}

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param collection System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>
---@return System.Int32
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetCapacityFromCollection(generic0, generic1, collection) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param comparer System.Collections.Generic.IEqualityComparer<TKey>
---@param key TKey
---@return System.Int32
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetHashCode(comparer, key) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param comparer System.Collections.Generic.IEqualityComparer<TKey>
---@param node System.Collections.Concurrent.ConcurrentDictionary.Node<TKey, TValue>
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.NodeEqualsKey(generic0, generic1, comparer, node, key) end

---@private
---@generic TKey
---@generic TValue
---@param collection System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>
function CS.System.Collections.Concurrent.ConcurrentDictionary.InitializeFromCollection(collection) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.TryAdd(key, value) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.ContainsKey(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: TKey): System.Boolean, TValue
---@param item System.Collections.Generic.KeyValuePair<TKey, TValue>
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.TryRemove(item) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@param matchValue System.Boolean
---@param oldValue TValue
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Concurrent.ConcurrentDictionary.TryRemoveInternal(key, matchValue, oldValue) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Concurrent.ConcurrentDictionary.TryGetValue(key) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param tables System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@param key TKey
---@param hashcode System.Int32
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Concurrent.ConcurrentDictionary.TryGetValueInternal(generic0, generic1, tables, key, hashcode) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@param newValue TValue
---@param comparisonValue TValue
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.TryUpdate(key, newValue, comparisonValue) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param tables System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@param key TKey
---@param nullableHashcode System.Int32 | nil
---@param newValue TValue
---@param comparisonValue TValue
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.TryUpdateInternal(tables, key, nullableHashcode, newValue, comparisonValue) end

---@generic TKey
---@generic TValue
function CS.System.Collections.Concurrent.ConcurrentDictionary.Clear() end

---@private
---@generic TKey
---@generic TValue
---@overload fun(array: System.Array, index: System.Int32)
---@param array System.Collections.Generic.KeyValuePair<TKey, TValue>[]
---@param index System.Int32
function CS.System.Collections.Concurrent.ConcurrentDictionary.CopyTo(array, index) end

---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Generic.KeyValuePair<TKey, TValue>[]
function CS.System.Collections.Concurrent.ConcurrentDictionary.ToArray() end

---@private
---@generic TKey
---@generic TValue
---@param array System.Collections.Generic.KeyValuePair<TKey, TValue>[]
---@param index System.Int32
function CS.System.Collections.Concurrent.ConcurrentDictionary.CopyToPairs(array, index) end

---@private
---@generic TKey
---@generic TValue
---@param array System.Collections.DictionaryEntry[]
---@param index System.Int32
function CS.System.Collections.Concurrent.ConcurrentDictionary.CopyToEntries(array, index) end

---@private
---@generic TKey
---@generic TValue
---@param array System.Object[]
---@param index System.Int32
function CS.System.Collections.Concurrent.ConcurrentDictionary.CopyToObjects(array, index) end

---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<TKey, TValue>>
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetEnumerator() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param tables System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@param key TKey
---@param nullableHashcode System.Int32 | nil
---@param value TValue
---@param updateIfExists System.Boolean
---@param acquireLock System.Boolean
---@return System.Boolean
---@return TValue # resultingValue
function CS.System.Collections.Concurrent.ConcurrentDictionary.TryAddInternal(tables, key, nullableHashcode, value, updateIfExists, acquireLock) end

---@private
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param key TKey
function CS.System.Collections.Concurrent.ConcurrentDictionary.ThrowKeyNotFoundException(generic0, generic1, key) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Int32
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetCountNoLocks() end

---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: TKey, value: TValue): TValue
---@param key TKey
---@param valueFactory fun(arg: TKey): TValue
---@return TValue
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetOrAdd(key, valueFactory) end

---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: TKey, addValue: TValue, updateValueFactory: (fun(arg1: TKey, arg2: TValue): TValue)): TValue
---@param key TKey
---@param addValueFactory fun(arg: TKey): TValue
---@param updateValueFactory fun(arg1: TKey, arg2: TValue): TValue
---@return TValue
function CS.System.Collections.Concurrent.ConcurrentDictionary.AddOrUpdate(key, addValueFactory, updateValueFactory) end

---@private
---@generic TKey
---@generic TValue
---@overload fun(key: TKey, value: TValue)
---@overload fun(key: System.Object, value: System.Object)
---@param keyValuePair System.Collections.Generic.KeyValuePair<TKey, TValue>
function CS.System.Collections.Concurrent.ConcurrentDictionary.Add(keyValuePair) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(keyValuePair: System.Collections.Generic.KeyValuePair<TKey, TValue>): System.Boolean
---@overload fun(key: System.Object)
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.Remove(key) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: System.Object): System.Boolean
---@param keyValuePair System.Collections.Generic.KeyValuePair<TKey, TValue>
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.Contains(keyValuePair) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(): System.Collections.IDictionaryEnumerator
---@return System.Collections.IEnumerator
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetEnumerator() end

---@private
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param value System.Object
function CS.System.Collections.Concurrent.ConcurrentDictionary.ThrowIfInvalidObjectValue(generic0, generic1, value) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.AreAllBucketsEmpty() end

---@private
---@generic TKey
---@generic TValue
---@param tables System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@param resizeDesired System.Boolean
---@param forceRehashIfNonRandomized System.Boolean
function CS.System.Collections.Concurrent.ConcurrentDictionary.GrowTable(tables, resizeDesired, forceRehashIfNonRandomized) end

---@private
---@generic TKey
---@generic TValue
---@param locksAcquired System.Int32
---@return nil
---@return System.Int32 # locksAcquired
function CS.System.Collections.Concurrent.ConcurrentDictionary.AcquireAllLocks(locksAcquired) end

---@private
---@generic TKey
---@generic TValue
---@param locksAcquired System.Int32
---@return nil
---@return System.Int32 # locksAcquired
function CS.System.Collections.Concurrent.ConcurrentDictionary.AcquireFirstLock(locksAcquired) end

---@private
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param tables System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@param locksAcquired System.Int32
---@return nil
---@return System.Int32 # locksAcquired
function CS.System.Collections.Concurrent.ConcurrentDictionary.AcquirePostFirstLock(generic0, generic1, tables, locksAcquired) end

---@private
---@generic TKey
---@generic TValue
---@param locksAcquired System.Int32
function CS.System.Collections.Concurrent.ConcurrentDictionary.ReleaseLocks(locksAcquired) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.ObjectModel.ReadOnlyCollection<TKey>
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetKeys() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.ObjectModel.ReadOnlyCollection<TValue>
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetValues() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param tables System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@param hashcode System.Int32
---@return System.Collections.Concurrent.ConcurrentDictionary.Node<TKey, TValue>
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetBucket(generic0, generic1, tables, hashcode) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param tables System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
---@param hashcode System.Int32
---@return System.Collections.Concurrent.ConcurrentDictionary.Node<TKey, TValue>
---@return System.UInt32 # lockNo
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetBucketAndLock(generic0, generic1, tables, hashcode) end

---@nodiscard
---@generic TKey
---@generic TValue
---@generic TArg
---@param generic0 userdata
---@param key TKey
---@param valueFactory fun(arg1: TKey, arg2: TArg): TValue
---@param factoryArgument TArg
---@return TValue
function CS.System.Collections.Concurrent.ConcurrentDictionary.GetOrAdd(generic0, key, valueFactory, factoryArgument) end

---@nodiscard
---@generic TKey
---@generic TValue
---@generic TArg
---@param generic0 userdata
---@param key TKey
---@param addValueFactory fun(arg1: TKey, arg2: TArg): TValue
---@param updateValueFactory fun(arg1: TKey, arg2: TValue, arg3: TArg): TValue
---@param factoryArgument TArg
---@return TValue
function CS.System.Collections.Concurrent.ConcurrentDictionary.AddOrUpdate(generic0, key, addValueFactory, updateValueFactory, factoryArgument) end

---@generic TKey
---@generic TValue
---@overload fun(generic0: userdata, generic1: userdata, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, concurrencyLevel: System.Int32, capacity: System.Int32): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, concurrencyLevel: System.Int32, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, concurrencyLevel: System.Int32, capacity: System.Int32, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
---@param generic0 userdata
---@param generic1 userdata
---@return System.Collections.Concurrent.ConcurrentDictionary<TKey, TValue>
function CS.System.Collections.Concurrent.ConcurrentDictionary.__new(generic0, generic1) end

---@class System.Collections.Concurrent.ConcurrentQueue<T>: System.Object, System.Collections.Concurrent.IProducerConsumerCollection<T>, System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable, System.Collections.ICollection, System.Collections.Generic.IReadOnlyCollection<T>
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field IsEmpty System.Boolean
---@field Count System.Int32
---@field private _crossSegmentLock System.Object
---@field private _tail System.Collections.Concurrent.ConcurrentQueueSegment<T>
---@field private _head System.Collections.Concurrent.ConcurrentQueueSegment<T>
---@overload fun(generic0: userdata): System.Collections.Concurrent.ConcurrentQueue<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Concurrent.ConcurrentQueue<T>
CS.System.Collections.Concurrent.ConcurrentQueue = {}

---@private
---@generic T
---@param array System.Array
---@param index System.Int32
function CS.System.Collections.Concurrent.ConcurrentQueue.CopyTo(array, index) end

---@private
---@nodiscard
---@generic T
---@return System.Collections.IEnumerator
function CS.System.Collections.Concurrent.ConcurrentQueue.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Concurrent.ConcurrentQueue.TryAdd(item) end

---@private
---@nodiscard
---@generic T
---@return System.Boolean
---@return T # item
function CS.System.Collections.Concurrent.ConcurrentQueue.TryTake() end

---@nodiscard
---@generic T
---@return T[]
function CS.System.Collections.Concurrent.ConcurrentQueue.ToArray() end

---@private
---@nodiscard
---@generic T
---@overload fun(generic0: userdata, head: System.Collections.Concurrent.ConcurrentQueueSegment<T>, headHead: System.Int32, tail: System.Collections.Concurrent.ConcurrentQueueSegment<T>, tailTail: System.Int32): System.Int64
---@param generic0 userdata
---@param s System.Collections.Concurrent.ConcurrentQueueSegment<T>
---@param head System.Int32
---@param tail System.Int32
---@return System.Int32
function CS.System.Collections.Concurrent.ConcurrentQueue.GetCount(generic0, s, head, tail) end

---@generic T
---@param array T[]
---@param index System.Int32
function CS.System.Collections.Concurrent.ConcurrentQueue.CopyTo(array, index) end

---@nodiscard
---@generic T
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Concurrent.ConcurrentQueue.GetEnumerator() end

---@private
---@generic T
---@return nil
---@return System.Collections.Concurrent.ConcurrentQueueSegment<T> # head
---@return System.Int32 # headHead
---@return System.Collections.Concurrent.ConcurrentQueueSegment<T> # tail
---@return System.Int32 # tailTail
function CS.System.Collections.Concurrent.ConcurrentQueue.SnapForObservation() end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param segment System.Collections.Concurrent.ConcurrentQueueSegment<T>
---@param i System.Int32
---@return T
function CS.System.Collections.Concurrent.ConcurrentQueue.GetItemWhenAvailable(generic0, segment, i) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param head System.Collections.Concurrent.ConcurrentQueueSegment<T>
---@param headHead System.Int32
---@param tail System.Collections.Concurrent.ConcurrentQueueSegment<T>
---@param tailTail System.Int32
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Concurrent.ConcurrentQueue.Enumerate(generic0, head, headHead, tail, tailTail) end

---@generic T
---@param item T
function CS.System.Collections.Concurrent.ConcurrentQueue.Enqueue(item) end

---@private
---@generic T
---@param item T
function CS.System.Collections.Concurrent.ConcurrentQueue.EnqueueSlow(item) end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # result
function CS.System.Collections.Concurrent.ConcurrentQueue.TryDequeue() end

---@private
---@nodiscard
---@generic T
---@return System.Boolean
---@return T # item
function CS.System.Collections.Concurrent.ConcurrentQueue.TryDequeueSlow() end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # result
function CS.System.Collections.Concurrent.ConcurrentQueue.TryPeek() end

---@private
---@nodiscard
---@generic T
---@param resultUsed System.Boolean
---@return System.Boolean
---@return T # result
function CS.System.Collections.Concurrent.ConcurrentQueue.TryPeek(resultUsed) end

---@generic T
function CS.System.Collections.Concurrent.ConcurrentQueue.Clear() end

---@generic T
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Concurrent.ConcurrentQueue<T>
---@param generic0 userdata
---@return System.Collections.Concurrent.ConcurrentQueue<T>
function CS.System.Collections.Concurrent.ConcurrentQueue.__new(generic0) end
