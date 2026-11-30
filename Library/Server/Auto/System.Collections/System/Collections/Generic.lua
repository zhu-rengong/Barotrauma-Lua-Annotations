---@meta
--- Auto-generated from System.Collections
--- Namespace: System.Collections.Generic

---@class System.Collections.Generic.LinkedList<T>: System.Object
---@field Count System.Int32
---@field First System.Collections.Generic.LinkedListNode<T>
---@field Last System.Collections.Generic.LinkedListNode<T>
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] System.Boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field package head System.Collections.Generic.LinkedListNode<T>
---@field package count System.Int32
---@field package version System.Int32
---@field private _siInfo System.Runtime.Serialization.SerializationInfo
---@overload fun(generic0: userdata): System.Collections.Generic.LinkedList<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.LinkedList<T>
CS.System.Collections.Generic.LinkedList = {}

---@private
---@generic T
---@param value T
function CS.System.Collections.Generic.LinkedList.Add(value) end

---@nodiscard
---@generic T
---@overload fun(node: System.Collections.Generic.LinkedListNode<T>, newNode: System.Collections.Generic.LinkedListNode<T>)
---@param node System.Collections.Generic.LinkedListNode<T>
---@param value T
---@return System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.AddAfter(node, value) end

---@nodiscard
---@generic T
---@overload fun(node: System.Collections.Generic.LinkedListNode<T>, newNode: System.Collections.Generic.LinkedListNode<T>)
---@param node System.Collections.Generic.LinkedListNode<T>
---@param value T
---@return System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.AddBefore(node, value) end

---@nodiscard
---@generic T
---@overload fun(node: System.Collections.Generic.LinkedListNode<T>)
---@param value T
---@return System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.AddFirst(value) end

---@nodiscard
---@generic T
---@overload fun(node: System.Collections.Generic.LinkedListNode<T>)
---@param value T
---@return System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.AddLast(value) end

---@generic T
function CS.System.Collections.Generic.LinkedList.Clear() end

---@nodiscard
---@generic T
---@param value T
---@return System.Boolean
function CS.System.Collections.Generic.LinkedList.Contains(value) end

---@generic T
---@param array T[]
---@param index System.Int32
function CS.System.Collections.Generic.LinkedList.CopyTo(array, index) end

---@nodiscard
---@generic T
---@param value T
---@return System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.Find(value) end

---@nodiscard
---@generic T
---@param value T
---@return System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.FindLast(value) end

---@nodiscard
---@generic T
---@return System.Collections.Generic.LinkedList.Enumerator<T>
function CS.System.Collections.Generic.LinkedList.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Generic.LinkedList.GetEnumerator() end

---@nodiscard
---@generic T
---@overload fun(node: System.Collections.Generic.LinkedListNode<T>)
---@param value T
---@return System.Boolean
function CS.System.Collections.Generic.LinkedList.Remove(value) end

---@generic T
function CS.System.Collections.Generic.LinkedList.RemoveFirst() end

---@generic T
function CS.System.Collections.Generic.LinkedList.RemoveLast() end

---@deprecated
---@generic T
---@param info System.Runtime.Serialization.SerializationInfo
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Collections.Generic.LinkedList.GetObjectData(info, context) end

---@generic T
---@param sender System.Object
function CS.System.Collections.Generic.LinkedList.OnDeserialization(sender) end

---@private
---@generic T
---@param node System.Collections.Generic.LinkedListNode<T>
---@param newNode System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.InternalInsertNodeBefore(node, newNode) end

---@private
---@generic T
---@param newNode System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.InternalInsertNodeToEmptyList(newNode) end

---@package
---@generic T
---@param node System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.InternalRemoveNode(node) end

---@package
---@generic T
---@param generic0 userdata
---@param node System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.ValidateNewNode(generic0, node) end

---@package
---@generic T
---@param node System.Collections.Generic.LinkedListNode<T>
function CS.System.Collections.Generic.LinkedList.ValidateNode(node) end

---@private
---@generic T
---@param array System.Array
---@param index System.Int32
function CS.System.Collections.Generic.LinkedList.CopyTo(array, index) end

---@generic T
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.LinkedList<T>
---@param generic0 userdata
---@return System.Collections.Generic.LinkedList<T>
function CS.System.Collections.Generic.LinkedList.__new(generic0) end

---@class System.Collections.Generic.PriorityQueue<TElement, TPriority>: System.Object
---@field Count System.Int32
---@field Comparer System.Collections.Generic.IComparer<TPriority>
---@field UnorderedItems System.Collections.Generic.PriorityQueue.UnorderedItemsCollection<TElement, TPriority>
---@field private _nodes System.ValueTuple<TElement, TPriority>[]
---@field private _comparer System.Collections.Generic.IComparer<TPriority>
---@field private _unorderedItems System.Collections.Generic.PriorityQueue.UnorderedItemsCollection<TElement, TPriority>
---@field private _size System.Int32
---@field private _version System.Int32
---@overload fun(generic0: userdata, generic1: userdata): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, initialCapacity: System.Int32): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, comparer: System.Collections.Generic.IComparer<TPriority>): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, items: System.Collections.Generic.IEnumerable<System.ValueTuple<TElement, TPriority>>): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, initialCapacity: System.Int32, comparer: System.Collections.Generic.IComparer<TPriority>): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, items: System.Collections.Generic.IEnumerable<System.ValueTuple<TElement, TPriority>>, comparer: System.Collections.Generic.IComparer<TPriority>): System.Collections.Generic.PriorityQueue<TElement, TPriority>
CS.System.Collections.Generic.PriorityQueue = {}

---@generic TElement
---@generic TPriority
---@param element TElement
---@param priority TPriority
function CS.System.Collections.Generic.PriorityQueue.Enqueue(element, priority) end

---@nodiscard
---@generic TElement
---@generic TPriority
---@return TElement
function CS.System.Collections.Generic.PriorityQueue.Peek() end

---@nodiscard
---@generic TElement
---@generic TPriority
---@return TElement
function CS.System.Collections.Generic.PriorityQueue.Dequeue() end

---@nodiscard
---@generic TElement
---@generic TPriority
---@param element TElement
---@param priority TPriority
---@return TElement
function CS.System.Collections.Generic.PriorityQueue.DequeueEnqueue(element, priority) end

---@nodiscard
---@generic TElement
---@generic TPriority
---@return System.Boolean
---@return TElement # element
---@return TPriority # priority
function CS.System.Collections.Generic.PriorityQueue.TryDequeue() end

---@nodiscard
---@generic TElement
---@generic TPriority
---@return System.Boolean
---@return TElement # element
---@return TPriority # priority
function CS.System.Collections.Generic.PriorityQueue.TryPeek() end

---@nodiscard
---@generic TElement
---@generic TPriority
---@param element TElement
---@param priority TPriority
---@return TElement
function CS.System.Collections.Generic.PriorityQueue.EnqueueDequeue(element, priority) end

---@generic TElement
---@generic TPriority
---@overload fun(elements: System.Collections.Generic.IEnumerable<TElement>, priority: TPriority)
---@param items System.Collections.Generic.IEnumerable<System.ValueTuple<TElement, TPriority>>
function CS.System.Collections.Generic.PriorityQueue.EnqueueRange(items) end

---@generic TElement
---@generic TPriority
function CS.System.Collections.Generic.PriorityQueue.Clear() end

---@nodiscard
---@generic TElement
---@generic TPriority
---@param capacity System.Int32
---@return System.Int32
function CS.System.Collections.Generic.PriorityQueue.EnsureCapacity(capacity) end

---@generic TElement
---@generic TPriority
function CS.System.Collections.Generic.PriorityQueue.TrimExcess() end

---@private
---@generic TElement
---@generic TPriority
---@param minCapacity System.Int32
function CS.System.Collections.Generic.PriorityQueue.Grow(minCapacity) end

---@private
---@generic TElement
---@generic TPriority
function CS.System.Collections.Generic.PriorityQueue.RemoveRootNode() end

---@private
---@nodiscard
---@generic TElement
---@generic TPriority
---@param generic0 userdata
---@param generic1 userdata
---@param index System.Int32
---@return System.Int32
function CS.System.Collections.Generic.PriorityQueue.GetParentIndex(generic0, generic1, index) end

---@private
---@nodiscard
---@generic TElement
---@generic TPriority
---@param generic0 userdata
---@param generic1 userdata
---@param index System.Int32
---@return System.Int32
function CS.System.Collections.Generic.PriorityQueue.GetFirstChildIndex(generic0, generic1, index) end

---@private
---@generic TElement
---@generic TPriority
function CS.System.Collections.Generic.PriorityQueue.Heapify() end

---@private
---@generic TElement
---@generic TPriority
---@param node System.ValueTuple<TElement, TPriority>
---@param nodeIndex System.Int32
function CS.System.Collections.Generic.PriorityQueue.MoveUpDefaultComparer(node, nodeIndex) end

---@private
---@generic TElement
---@generic TPriority
---@param node System.ValueTuple<TElement, TPriority>
---@param nodeIndex System.Int32
function CS.System.Collections.Generic.PriorityQueue.MoveUpCustomComparer(node, nodeIndex) end

---@private
---@generic TElement
---@generic TPriority
---@param node System.ValueTuple<TElement, TPriority>
---@param nodeIndex System.Int32
function CS.System.Collections.Generic.PriorityQueue.MoveDownDefaultComparer(node, nodeIndex) end

---@private
---@generic TElement
---@generic TPriority
---@param node System.ValueTuple<TElement, TPriority>
---@param nodeIndex System.Int32
function CS.System.Collections.Generic.PriorityQueue.MoveDownCustomComparer(node, nodeIndex) end

---@private
---@nodiscard
---@generic TElement
---@generic TPriority
---@param generic0 userdata
---@param generic1 userdata
---@param comparer System.Collections.Generic.IComparer<TPriority>
---@return System.Collections.Generic.IComparer<TPriority>
function CS.System.Collections.Generic.PriorityQueue.InitializeComparer(generic0, generic1, comparer) end

---@generic TElement
---@generic TPriority
---@overload fun(generic0: userdata, generic1: userdata, initialCapacity: System.Int32): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, comparer: System.Collections.Generic.IComparer<TPriority>): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, items: System.Collections.Generic.IEnumerable<System.ValueTuple<TElement, TPriority>>): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, initialCapacity: System.Int32, comparer: System.Collections.Generic.IComparer<TPriority>): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@overload fun(generic0: userdata, generic1: userdata, items: System.Collections.Generic.IEnumerable<System.ValueTuple<TElement, TPriority>>, comparer: System.Collections.Generic.IComparer<TPriority>): System.Collections.Generic.PriorityQueue<TElement, TPriority>
---@param generic0 userdata
---@param generic1 userdata
---@return System.Collections.Generic.PriorityQueue<TElement, TPriority>
function CS.System.Collections.Generic.PriorityQueue.__new(generic0, generic1) end

---@class System.Collections.Generic.SortedList<TKey, TValue>: System.Object
---@field Capacity System.Int32
---@field Comparer System.Collections.Generic.IComparer<TKey>
---@field Count System.Int32
---@field Keys System.Collections.Generic.IList<TKey>
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Keys"] System.Collections.Generic.ICollection<TKey>
---@field private ["System.Collections.IDictionary.Keys"] System.Collections.ICollection
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Keys"] System.Collections.Generic.IEnumerable<TKey>
---@field Values System.Collections.Generic.IList<TValue>
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Values"] System.Collections.Generic.ICollection<TValue>
---@field private ["System.Collections.IDictionary.Values"] System.Collections.ICollection
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Values"] System.Collections.Generic.IEnumerable<TValue>
---@field private ["System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey,TValue>>.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IDictionary.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IDictionary.IsFixedSize"] System.Boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private keys TKey[]
---@field private values TValue[]
---@field private _size System.Int32
---@field private version System.Int32
---@field private comparer System.Collections.Generic.IComparer<TKey>
---@field private keyList System.Collections.Generic.SortedList.KeyList<TKey, TValue>
---@field private valueList System.Collections.Generic.SortedList.ValueList<TKey, TValue>
---@field [TKey] TValue
---@field [System.Object] System.Object
---@overload fun(generic0: userdata, generic1: userdata): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, capacity: System.Int32): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, comparer: System.Collections.Generic.IComparer<TKey>): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, dictionary: System.Collections.Generic.IDictionary<TKey, TValue>): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, capacity: System.Int32, comparer: System.Collections.Generic.IComparer<TKey>): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, dictionary: System.Collections.Generic.IDictionary<TKey, TValue>, comparer: System.Collections.Generic.IComparer<TKey>): System.Collections.Generic.SortedList<TKey, TValue>
CS.System.Collections.Generic.SortedList = {}

---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
function CS.System.Collections.Generic.SortedList.Add(key, value) end

---@private
---@generic TKey
---@generic TValue
---@overload fun(key: System.Object, value: System.Object)
---@param keyValuePair System.Collections.Generic.KeyValuePair<TKey, TValue>
function CS.System.Collections.Generic.SortedList.Add(keyValuePair) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: System.Object): System.Boolean
---@param keyValuePair System.Collections.Generic.KeyValuePair<TKey, TValue>
---@return System.Boolean
function CS.System.Collections.Generic.SortedList.Contains(keyValuePair) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: System.Object)
---@param keyValuePair System.Collections.Generic.KeyValuePair<TKey, TValue>
---@return System.Boolean
function CS.System.Collections.Generic.SortedList.Remove(keyValuePair) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Generic.SortedList.KeyList<TKey, TValue>
function CS.System.Collections.Generic.SortedList.GetKeyListHelper() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Generic.SortedList.ValueList<TKey, TValue>
function CS.System.Collections.Generic.SortedList.GetValueListHelper() end

---@generic TKey
---@generic TValue
function CS.System.Collections.Generic.SortedList.Clear() end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Generic.SortedList.ContainsKey(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param value TValue
---@return System.Boolean
function CS.System.Collections.Generic.SortedList.ContainsValue(value) end

---@private
---@generic TKey
---@generic TValue
---@overload fun(array: System.Array, index: System.Int32)
---@param array System.Collections.Generic.KeyValuePair<TKey, TValue>[]
---@param arrayIndex System.Int32
function CS.System.Collections.Generic.SortedList.CopyTo(array, arrayIndex) end

---@private
---@generic TKey
---@generic TValue
---@param min System.Int32
function CS.System.Collections.Generic.SortedList.EnsureCapacity(min) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param index System.Int32
---@return TValue
function CS.System.Collections.Generic.SortedList.GetValueAtIndex(index) end

---@generic TKey
---@generic TValue
---@param index System.Int32
---@param value TValue
function CS.System.Collections.Generic.SortedList.SetValueAtIndex(index, value) end

---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<TKey, TValue>>
function CS.System.Collections.Generic.SortedList.GetEnumerator() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(): System.Collections.IDictionaryEnumerator
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<TKey, TValue>>
function CS.System.Collections.Generic.SortedList.GetEnumerator() end

---@nodiscard
---@generic TKey
---@generic TValue
---@param index System.Int32
---@return TKey
function CS.System.Collections.Generic.SortedList.GetKeyAtIndex(index) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Int32
function CS.System.Collections.Generic.SortedList.IndexOfKey(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param value TValue
---@return System.Int32
function CS.System.Collections.Generic.SortedList.IndexOfValue(value) end

---@private
---@generic TKey
---@generic TValue
---@param index System.Int32
---@param key TKey
---@param value TValue
function CS.System.Collections.Generic.SortedList.Insert(index, key, value) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Generic.SortedList.TryGetValue(key) end

---@generic TKey
---@generic TValue
---@param index System.Int32
function CS.System.Collections.Generic.SortedList.RemoveAt(index) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Generic.SortedList.Remove(key) end

---@generic TKey
---@generic TValue
function CS.System.Collections.Generic.SortedList.TrimExcess() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param key System.Object
---@return System.Boolean
function CS.System.Collections.Generic.SortedList.IsCompatibleKey(generic0, generic1, key) end

---@generic TKey
---@generic TValue
---@overload fun(generic0: userdata, generic1: userdata, capacity: System.Int32): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, comparer: System.Collections.Generic.IComparer<TKey>): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, dictionary: System.Collections.Generic.IDictionary<TKey, TValue>): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, capacity: System.Int32, comparer: System.Collections.Generic.IComparer<TKey>): System.Collections.Generic.SortedList<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, dictionary: System.Collections.Generic.IDictionary<TKey, TValue>, comparer: System.Collections.Generic.IComparer<TKey>): System.Collections.Generic.SortedList<TKey, TValue>
---@param generic0 userdata
---@param generic1 userdata
---@return System.Collections.Generic.SortedList<TKey, TValue>
function CS.System.Collections.Generic.SortedList.__new(generic0, generic1) end

---@class System.Collections.Generic.Stack<T>: System.Object
---@field Count System.Int32
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private _array T[]
---@field private _size System.Int32
---@field private _version System.Int32
---@overload fun(generic0: userdata): System.Collections.Generic.Stack<T>
---@overload fun(generic0: userdata, capacity: System.Int32): System.Collections.Generic.Stack<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.Stack<T>
CS.System.Collections.Generic.Stack = {}

---@generic T
function CS.System.Collections.Generic.Stack.Clear() end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.Stack.Contains(item) end

---@generic T
---@param array T[]
---@param arrayIndex System.Int32
function CS.System.Collections.Generic.Stack.CopyTo(array, arrayIndex) end

---@private
---@generic T
---@param array System.Array
---@param arrayIndex System.Int32
function CS.System.Collections.Generic.Stack.CopyTo(array, arrayIndex) end

---@nodiscard
---@generic T
---@return System.Collections.Generic.Stack.Enumerator<T>
function CS.System.Collections.Generic.Stack.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Generic.Stack.GetEnumerator() end

---@generic T
function CS.System.Collections.Generic.Stack.TrimExcess() end

---@nodiscard
---@generic T
---@return T
function CS.System.Collections.Generic.Stack.Peek() end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # result
function CS.System.Collections.Generic.Stack.TryPeek() end

---@nodiscard
---@generic T
---@return T
function CS.System.Collections.Generic.Stack.Pop() end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # result
function CS.System.Collections.Generic.Stack.TryPop() end

---@generic T
---@param item T
function CS.System.Collections.Generic.Stack.Push(item) end

---@private
---@generic T
---@param item T
function CS.System.Collections.Generic.Stack.PushWithResize(item) end

---@nodiscard
---@generic T
---@param capacity System.Int32
---@return System.Int32
function CS.System.Collections.Generic.Stack.EnsureCapacity(capacity) end

---@private
---@generic T
---@param capacity System.Int32
function CS.System.Collections.Generic.Stack.Grow(capacity) end

---@nodiscard
---@generic T
---@return T[]
function CS.System.Collections.Generic.Stack.ToArray() end

---@private
---@generic T
function CS.System.Collections.Generic.Stack.ThrowForEmptyStack() end

---@generic T
---@overload fun(generic0: userdata, capacity: System.Int32): System.Collections.Generic.Stack<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.Stack<T>
---@param generic0 userdata
---@return System.Collections.Generic.Stack<T>
function CS.System.Collections.Generic.Stack.__new(generic0) end

---@class System.Collections.Generic.Dictionary<TKey, TValue>: System.Object, System.Collections.Generic.IDictionary<TKey, TValue>, System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey, TValue>>, System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, System.Collections.IEnumerable, System.Collections.IDictionary, System.Collections.ICollection, System.Collections.Generic.IReadOnlyDictionary<TKey, TValue>, System.Collections.Generic.IReadOnlyCollection<System.Collections.Generic.KeyValuePair<TKey, TValue>>, System.Runtime.Serialization.ISerializable, System.Runtime.Serialization.IDeserializationCallback
---@field Comparer System.Collections.Generic.IEqualityComparer<TKey>
---@field Count System.Int32
---@field Keys System.Collections.Generic.Dictionary.KeyCollection<TKey, TValue>
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Keys"] System.Collections.Generic.ICollection<TKey>
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Keys"] System.Collections.Generic.IEnumerable<TKey>
---@field Values System.Collections.Generic.Dictionary.ValueCollection<TKey, TValue>
---@field private ["System.Collections.Generic.IDictionary<TKey,TValue>.Values"] System.Collections.Generic.ICollection<TValue>
---@field private ["System.Collections.Generic.IReadOnlyDictionary<TKey,TValue>.Values"] System.Collections.Generic.IEnumerable<TValue>
---@field private ["System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<TKey,TValue>>.IsReadOnly"] System.Boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private ["System.Collections.IDictionary.IsFixedSize"] System.Boolean
---@field private ["System.Collections.IDictionary.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IDictionary.Keys"] System.Collections.ICollection
---@field private ["System.Collections.IDictionary.Values"] System.Collections.ICollection
---@field private _buckets System.Int32[]
---@field private _entries System.Collections.Generic.Dictionary.Entry<TKey, TValue>[]
---@field private _fastModMultiplier System.UInt64
---@field private _count System.Int32
---@field private _freeList System.Int32
---@field private _freeCount System.Int32
---@field private _version System.Int32
---@field private _comparer System.Collections.Generic.IEqualityComparer<TKey>
---@field private _keys System.Collections.Generic.Dictionary.KeyCollection<TKey, TValue>
---@field private _values System.Collections.Generic.Dictionary.ValueCollection<TKey, TValue>
---@field [TKey] TValue
---@field [System.Object] System.Object
---@overload fun(generic0: userdata, generic1: userdata): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, capacity: System.Int32): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, dictionary: System.Collections.Generic.IDictionary<TKey, TValue>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, capacity: System.Int32, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, dictionary: System.Collections.Generic.IDictionary<TKey, TValue>, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Generic.Dictionary<TKey, TValue>
CS.System.Collections.Generic.Dictionary = {}

---@private
---@generic TKey
---@generic TValue
---@param enumerable System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>
function CS.System.Collections.Generic.Dictionary.AddRange(enumerable) end

---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
function CS.System.Collections.Generic.Dictionary.Add(key, value) end

---@private
---@generic TKey
---@generic TValue
---@overload fun(key: System.Object, value: System.Object)
---@param keyValuePair System.Collections.Generic.KeyValuePair<TKey, TValue>
function CS.System.Collections.Generic.Dictionary.Add(keyValuePair) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: System.Object): System.Boolean
---@param keyValuePair System.Collections.Generic.KeyValuePair<TKey, TValue>
---@return System.Boolean
function CS.System.Collections.Generic.Dictionary.Contains(keyValuePair) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: System.Object)
---@param keyValuePair System.Collections.Generic.KeyValuePair<TKey, TValue>
---@return System.Boolean
function CS.System.Collections.Generic.Dictionary.Remove(keyValuePair) end

---@generic TKey
---@generic TValue
function CS.System.Collections.Generic.Dictionary.Clear() end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Generic.Dictionary.ContainsKey(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param value TValue
---@return System.Boolean
function CS.System.Collections.Generic.Dictionary.ContainsValue(value) end

---@private
---@generic TKey
---@generic TValue
---@overload fun(array: System.Collections.Generic.KeyValuePair<TKey, TValue>[], index: System.Int32)
---@overload fun(array: System.Array, index: System.Int32)
---@param array System.Collections.Generic.KeyValuePair<TKey, TValue>[]
---@param index System.Int32
function CS.System.Collections.Generic.Dictionary.CopyTo(array, index) end

---@nodiscard
---@generic TKey
---@generic TValue
---@return System.Collections.Generic.Dictionary.Enumerator<TKey, TValue>
function CS.System.Collections.Generic.Dictionary.GetEnumerator() end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(): System.Collections.IEnumerator
---@overload fun(): System.Collections.IDictionaryEnumerator
---@return System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<TKey, TValue>>
function CS.System.Collections.Generic.Dictionary.GetEnumerator() end

---@deprecated
---@generic TKey
---@generic TValue
---@param info System.Runtime.Serialization.SerializationInfo
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Collections.Generic.Dictionary.GetObjectData(info, context) end

---@package
---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return TValue
function CS.System.Collections.Generic.Dictionary.FindValue(key) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param capacity System.Int32
---@return System.Int32
function CS.System.Collections.Generic.Dictionary.Initialize(capacity) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
---@param behavior System.Collections.Generic.InsertionBehavior
---@return System.Boolean
function CS.System.Collections.Generic.Dictionary.TryInsert(key, value, behavior) end

---@generic TKey
---@generic TValue
---@param sender System.Object
function CS.System.Collections.Generic.Dictionary.OnDeserialization(sender) end

---@private
---@generic TKey
---@generic TValue
---@overload fun(newSize: System.Int32, forceNewHashCodes: System.Boolean)
function CS.System.Collections.Generic.Dictionary.Resize() end

---@nodiscard
---@generic TKey
---@generic TValue
---@overload fun(key: TKey): System.Boolean, TValue
---@param key TKey
---@return System.Boolean
function CS.System.Collections.Generic.Dictionary.Remove(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@return System.Boolean
---@return TValue # value
function CS.System.Collections.Generic.Dictionary.TryGetValue(key) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param key TKey
---@param value TValue
---@return System.Boolean
function CS.System.Collections.Generic.Dictionary.TryAdd(key, value) end

---@nodiscard
---@generic TKey
---@generic TValue
---@param capacity System.Int32
---@return System.Int32
function CS.System.Collections.Generic.Dictionary.EnsureCapacity(capacity) end

---@generic TKey
---@generic TValue
---@overload fun(capacity: System.Int32)
function CS.System.Collections.Generic.Dictionary.TrimExcess() end

---@private
---@generic TKey
---@generic TValue
---@param entries System.Collections.Generic.Dictionary.Entry<TKey, TValue>[]
---@param count System.Int32
function CS.System.Collections.Generic.Dictionary.CopyEntries(entries, count) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param key System.Object
---@return System.Boolean
function CS.System.Collections.Generic.Dictionary.IsCompatibleKey(generic0, generic1, key) end

---@private
---@nodiscard
---@generic TKey
---@generic TValue
---@param hashCode System.UInt32
---@return System.Int32
function CS.System.Collections.Generic.Dictionary.GetBucket(hashCode) end

---@generic TKey
---@generic TValue
---@overload fun(generic0: userdata, generic1: userdata, capacity: System.Int32): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, dictionary: System.Collections.Generic.IDictionary<TKey, TValue>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, capacity: System.Int32, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, dictionary: System.Collections.Generic.IDictionary<TKey, TValue>, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Generic.Dictionary<TKey, TValue>
---@overload fun(generic0: userdata, generic1: userdata, collection: System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<TKey, TValue>>, comparer: System.Collections.Generic.IEqualityComparer<TKey>): System.Collections.Generic.Dictionary<TKey, TValue>
---@param generic0 userdata
---@param generic1 userdata
---@return System.Collections.Generic.Dictionary<TKey, TValue>
function CS.System.Collections.Generic.Dictionary.__new(generic0, generic1) end

---@class System.Collections.Generic.HashSet<T>: System.Object, System.Collections.Generic.ICollection<T>, System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable, System.Collections.Generic.ISet<T>, System.Collections.Generic.IReadOnlyCollection<T>, System.Collections.Generic.IReadOnlySet<T>, System.Runtime.Serialization.ISerializable, System.Runtime.Serialization.IDeserializationCallback
---@field Count System.Int32
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] System.Boolean
---@field Comparer System.Collections.Generic.IEqualityComparer<T>
---@field private _buckets System.Int32[]
---@field private _entries System.Collections.Generic.HashSet.Entry<T>[]
---@field private _fastModMultiplier System.UInt64
---@field private _count System.Int32
---@field private _freeList System.Int32
---@field private _freeCount System.Int32
---@field private _version System.Int32
---@field private _comparer System.Collections.Generic.IEqualityComparer<T>
---@overload fun(generic0: userdata): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, comparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, capacity: System.Int32): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>, comparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, capacity: System.Int32, comparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Generic.HashSet<T>
CS.System.Collections.Generic.HashSet = {}

---@private
---@generic T
---@param source System.Collections.Generic.HashSet<T>
function CS.System.Collections.Generic.HashSet.ConstructFrom(source) end

---@private
---@generic T
---@param item T
function CS.System.Collections.Generic.HashSet.Add(item) end

---@generic T
function CS.System.Collections.Generic.HashSet.Clear() end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.Contains(item) end

---@private
---@nodiscard
---@generic T
---@param item T
---@return System.Int32
function CS.System.Collections.Generic.HashSet.FindItemIndex(item) end

---@private
---@nodiscard
---@generic T
---@param hashCode System.Int32
---@return System.Int32
function CS.System.Collections.Generic.HashSet.GetBucketRef(hashCode) end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.Remove(item) end

---@nodiscard
---@generic T
---@return System.Collections.Generic.HashSet.Enumerator<T>
function CS.System.Collections.Generic.HashSet.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Generic.HashSet.GetEnumerator() end

---@deprecated
---@generic T
---@param info System.Runtime.Serialization.SerializationInfo
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Collections.Generic.HashSet.GetObjectData(info, context) end

---@generic T
---@param sender System.Object
function CS.System.Collections.Generic.HashSet.OnDeserialization(sender) end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.Add(item) end

---@nodiscard
---@generic T
---@param equalValue T
---@return System.Boolean
---@return T # actualValue
function CS.System.Collections.Generic.HashSet.TryGetValue(equalValue) end

---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.HashSet.UnionWith(other) end

---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.HashSet.IntersectWith(other) end

---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.HashSet.ExceptWith(other) end

---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.HashSet.SymmetricExceptWith(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.IsSubsetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.IsProperSubsetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.IsSupersetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.IsProperSupersetOf(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.Overlaps(other) end

---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.SetEquals(other) end

---@generic T
---@overload fun(array: T[], arrayIndex: System.Int32)
---@overload fun(array: T[], arrayIndex: System.Int32, count: System.Int32)
---@param array T[]
function CS.System.Collections.Generic.HashSet.CopyTo(array) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Collections.Generic.HashSet.RemoveWhere(match) end

---@nodiscard
---@generic T
---@param capacity System.Int32
---@return System.Int32
function CS.System.Collections.Generic.HashSet.EnsureCapacity(capacity) end

---@private
---@generic T
---@overload fun(newSize: System.Int32, forceNewHashCodes: System.Boolean)
function CS.System.Collections.Generic.HashSet.Resize() end

---@generic T
function CS.System.Collections.Generic.HashSet.TrimExcess() end

---@nodiscard
---@generic T
---@param generic0 userdata
---@return System.Collections.Generic.IEqualityComparer<System.Collections.Generic.HashSet<T>>
function CS.System.Collections.Generic.HashSet.CreateSetComparer(generic0) end

---@private
---@nodiscard
---@generic T
---@param capacity System.Int32
---@return System.Int32
function CS.System.Collections.Generic.HashSet.Initialize(capacity) end

---@private
---@nodiscard
---@generic T
---@param value T
---@return System.Boolean
---@return System.Int32 # location
function CS.System.Collections.Generic.HashSet.AddIfNotPresent(value) end

---@package
---@nodiscard
---@generic T
---@param other System.Collections.Generic.HashSet<T>
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.IsSubsetOfHashSetWithSameComparer(other) end

---@private
---@generic T
---@param other System.Collections.Generic.HashSet<T>
function CS.System.Collections.Generic.HashSet.IntersectWithHashSetWithSameComparer(other) end

---@private
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.HashSet.IntersectWithEnumerable(other) end

---@private
---@generic T
---@param other System.Collections.Generic.HashSet<T>
function CS.System.Collections.Generic.HashSet.SymmetricExceptWithUniqueHashSet(other) end

---@private
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.HashSet.SymmetricExceptWithEnumerable(other) end

---@private
---@nodiscard
---@generic T
---@param other System.Collections.Generic.IEnumerable<T>
---@param returnIfUnfound System.Boolean
---@return System.ValueTuple<System.Int32, System.Int32>
function CS.System.Collections.Generic.HashSet.CheckUniqueAndUnfoundElements(other, returnIfUnfound) end

---@package
---@nodiscard
---@generic T
---@param generic0 userdata
---@param set1 System.Collections.Generic.HashSet<T>
---@param set2 System.Collections.Generic.HashSet<T>
---@return System.Boolean
function CS.System.Collections.Generic.HashSet.EqualityComparersAreEqual(generic0, set1, set2) end

---@generic T
---@overload fun(generic0: userdata, comparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, capacity: System.Int32): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>, comparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Generic.HashSet<T>
---@overload fun(generic0: userdata, capacity: System.Int32, comparer: System.Collections.Generic.IEqualityComparer<T>): System.Collections.Generic.HashSet<T>
---@param generic0 userdata
---@return System.Collections.Generic.HashSet<T>
function CS.System.Collections.Generic.HashSet.__new(generic0) end

---@class System.Collections.Generic.List<T>: System.Object, System.Collections.Generic.IList<T>, System.Collections.Generic.ICollection<T>, System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable, System.Collections.IList, System.Collections.ICollection, System.Collections.Generic.IReadOnlyList<T>, System.Collections.Generic.IReadOnlyCollection<T>
---@field Capacity System.Int32
---@field Count System.Int32
---@field private ["System.Collections.IList.IsFixedSize"] System.Boolean
---@field private ["System.Collections.Generic.ICollection<T>.IsReadOnly"] System.Boolean
---@field private ["System.Collections.IList.IsReadOnly"] System.Boolean
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field package _items T[]
---@field package _size System.Int32
---@field package _version System.Int32
---@field private s_emptyArray T[]
---@field [System.Int32] T
---@overload fun(generic0: userdata): System.Collections.Generic.List<T>
---@overload fun(generic0: userdata, capacity: System.Int32): System.Collections.Generic.List<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.List<T>
CS.System.Collections.Generic.List = {}

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param value System.Object
---@return System.Boolean
function CS.System.Collections.Generic.List.IsCompatibleObject(generic0, value) end

---@generic T
---@param item T
function CS.System.Collections.Generic.List.Add(item) end

---@private
---@generic T
---@param item T
function CS.System.Collections.Generic.List.AddWithResize(item) end

---@private
---@nodiscard
---@generic T
---@param item System.Object
---@return System.Int32
function CS.System.Collections.Generic.List.Add(item) end

---@generic T
---@param collection System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.List.AddRange(collection) end

---@nodiscard
---@generic T
---@return System.Collections.ObjectModel.ReadOnlyCollection<T>
function CS.System.Collections.Generic.List.AsReadOnly() end

---@nodiscard
---@generic T
---@overload fun(item: T, comparer: System.Collections.Generic.IComparer<T>): System.Int32
---@overload fun(index: System.Int32, count: System.Int32, item: T, comparer: System.Collections.Generic.IComparer<T>): System.Int32
---@param item T
---@return System.Int32
function CS.System.Collections.Generic.List.BinarySearch(item) end

---@generic T
function CS.System.Collections.Generic.List.Clear() end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.List.Contains(item) end

---@private
---@nodiscard
---@generic T
---@param item System.Object
---@return System.Boolean
function CS.System.Collections.Generic.List.Contains(item) end

---@generic T
---@overload fun(array: T[], arrayIndex: System.Int32)
---@overload fun(index: System.Int32, array: T[], arrayIndex: System.Int32, count: System.Int32)
---@param array T[]
function CS.System.Collections.Generic.List.CopyTo(array) end

---@private
---@generic T
---@param array System.Array
---@param arrayIndex System.Int32
function CS.System.Collections.Generic.List.CopyTo(array, arrayIndex) end

---@nodiscard
---@generic T
---@param capacity System.Int32
---@return System.Int32
function CS.System.Collections.Generic.List.EnsureCapacity(capacity) end

---@package
---@generic T
---@param capacity System.Int32
function CS.System.Collections.Generic.List.Grow(capacity) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Boolean
function CS.System.Collections.Generic.List.Exists(match) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return T
function CS.System.Collections.Generic.List.Find(match) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Collections.Generic.List<T>
function CS.System.Collections.Generic.List.FindAll(match) end

---@nodiscard
---@generic T
---@overload fun(startIndex: System.Int32, match: (fun(obj: T): System.Boolean)): System.Int32
---@overload fun(startIndex: System.Int32, count: System.Int32, match: (fun(obj: T): System.Boolean)): System.Int32
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Collections.Generic.List.FindIndex(match) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return T
function CS.System.Collections.Generic.List.FindLast(match) end

---@nodiscard
---@generic T
---@overload fun(startIndex: System.Int32, match: (fun(obj: T): System.Boolean)): System.Int32
---@overload fun(startIndex: System.Int32, count: System.Int32, match: (fun(obj: T): System.Boolean)): System.Int32
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Collections.Generic.List.FindLastIndex(match) end

---@generic T
---@param action fun(obj: T)
function CS.System.Collections.Generic.List.ForEach(action) end

---@nodiscard
---@generic T
---@return System.Collections.Generic.List.Enumerator<T>
function CS.System.Collections.Generic.List.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Generic.List.GetEnumerator() end

---@nodiscard
---@generic T
---@param index System.Int32
---@param count System.Int32
---@return System.Collections.Generic.List<T>
function CS.System.Collections.Generic.List.GetRange(index, count) end

---@nodiscard
---@generic T
---@param start System.Int32
---@param length System.Int32
---@return System.Collections.Generic.List<T>
function CS.System.Collections.Generic.List.Slice(start, length) end

---@nodiscard
---@generic T
---@overload fun(item: T, index: System.Int32): System.Int32
---@overload fun(item: T, index: System.Int32, count: System.Int32): System.Int32
---@param item T
---@return System.Int32
function CS.System.Collections.Generic.List.IndexOf(item) end

---@private
---@nodiscard
---@generic T
---@param item System.Object
---@return System.Int32
function CS.System.Collections.Generic.List.IndexOf(item) end

---@generic T
---@param index System.Int32
---@param item T
function CS.System.Collections.Generic.List.Insert(index, item) end

---@private
---@generic T
---@param index System.Int32
---@param item System.Object
function CS.System.Collections.Generic.List.Insert(index, item) end

---@generic T
---@param index System.Int32
---@param collection System.Collections.Generic.IEnumerable<T>
function CS.System.Collections.Generic.List.InsertRange(index, collection) end

---@nodiscard
---@generic T
---@overload fun(item: T, index: System.Int32): System.Int32
---@overload fun(item: T, index: System.Int32, count: System.Int32): System.Int32
---@param item T
---@return System.Int32
function CS.System.Collections.Generic.List.LastIndexOf(item) end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.List.Remove(item) end

---@private
---@generic T
---@param item System.Object
function CS.System.Collections.Generic.List.Remove(item) end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Collections.Generic.List.RemoveAll(match) end

---@generic T
---@param index System.Int32
function CS.System.Collections.Generic.List.RemoveAt(index) end

---@generic T
---@param index System.Int32
---@param count System.Int32
function CS.System.Collections.Generic.List.RemoveRange(index, count) end

---@generic T
---@overload fun(index: System.Int32, count: System.Int32)
function CS.System.Collections.Generic.List.Reverse() end

---@generic T
---@overload fun(comparer: System.Collections.Generic.IComparer<T>)
---@overload fun(comparison: (fun(x: T, y: T): System.Int32))
---@overload fun(index: System.Int32, count: System.Int32, comparer: System.Collections.Generic.IComparer<T>)
function CS.System.Collections.Generic.List.Sort() end

---@nodiscard
---@generic T
---@return T[]
function CS.System.Collections.Generic.List.ToArray() end

---@generic T
function CS.System.Collections.Generic.List.TrimExcess() end

---@nodiscard
---@generic T
---@param match fun(obj: T): System.Boolean
---@return System.Boolean
function CS.System.Collections.Generic.List.TrueForAll(match) end

---@nodiscard
---@generic T
---@generic TOutput
---@param generic0 userdata
---@param converter fun(input: T): TOutput
---@return System.Collections.Generic.List<TOutput>
function CS.System.Collections.Generic.List.ConvertAll(generic0, converter) end

---@generic T
---@overload fun(generic0: userdata, capacity: System.Int32): System.Collections.Generic.List<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.List<T>
---@param generic0 userdata
---@return System.Collections.Generic.List<T>
function CS.System.Collections.Generic.List.__new(generic0) end

---@class System.Collections.Generic.Queue<T>: System.Object, System.Collections.Generic.IEnumerable<T>, System.Collections.IEnumerable, System.Collections.ICollection, System.Collections.Generic.IReadOnlyCollection<T>
---@field Count System.Int32
---@field private ["System.Collections.ICollection.IsSynchronized"] System.Boolean
---@field private ["System.Collections.ICollection.SyncRoot"] System.Object
---@field private _array T[]
---@field private _head System.Int32
---@field private _tail System.Int32
---@field private _size System.Int32
---@field private _version System.Int32
---@overload fun(generic0: userdata): System.Collections.Generic.Queue<T>
---@overload fun(generic0: userdata, capacity: System.Int32): System.Collections.Generic.Queue<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.Queue<T>
CS.System.Collections.Generic.Queue = {}

---@generic T
function CS.System.Collections.Generic.Queue.Clear() end

---@generic T
---@param array T[]
---@param arrayIndex System.Int32
function CS.System.Collections.Generic.Queue.CopyTo(array, arrayIndex) end

---@private
---@generic T
---@param array System.Array
---@param index System.Int32
function CS.System.Collections.Generic.Queue.CopyTo(array, index) end

---@generic T
---@param item T
function CS.System.Collections.Generic.Queue.Enqueue(item) end

---@nodiscard
---@generic T
---@return System.Collections.Generic.Queue.Enumerator<T>
function CS.System.Collections.Generic.Queue.GetEnumerator() end

---@private
---@nodiscard
---@generic T
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<T>
function CS.System.Collections.Generic.Queue.GetEnumerator() end

---@nodiscard
---@generic T
---@return T
function CS.System.Collections.Generic.Queue.Dequeue() end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # result
function CS.System.Collections.Generic.Queue.TryDequeue() end

---@nodiscard
---@generic T
---@return T
function CS.System.Collections.Generic.Queue.Peek() end

---@nodiscard
---@generic T
---@return System.Boolean
---@return T # result
function CS.System.Collections.Generic.Queue.TryPeek() end

---@nodiscard
---@generic T
---@param item T
---@return System.Boolean
function CS.System.Collections.Generic.Queue.Contains(item) end

---@nodiscard
---@generic T
---@return T[]
function CS.System.Collections.Generic.Queue.ToArray() end

---@private
---@generic T
---@param capacity System.Int32
function CS.System.Collections.Generic.Queue.SetCapacity(capacity) end

---@private
---@generic T
---@param index System.Int32
---@return nil
---@return System.Int32 # index
function CS.System.Collections.Generic.Queue.MoveNext(index) end

---@private
---@generic T
function CS.System.Collections.Generic.Queue.ThrowForEmptyQueue() end

---@generic T
function CS.System.Collections.Generic.Queue.TrimExcess() end

---@nodiscard
---@generic T
---@param capacity System.Int32
---@return System.Int32
function CS.System.Collections.Generic.Queue.EnsureCapacity(capacity) end

---@private
---@generic T
---@param capacity System.Int32
function CS.System.Collections.Generic.Queue.Grow(capacity) end

---@generic T
---@overload fun(generic0: userdata, capacity: System.Int32): System.Collections.Generic.Queue<T>
---@overload fun(generic0: userdata, collection: System.Collections.Generic.IEnumerable<T>): System.Collections.Generic.Queue<T>
---@param generic0 userdata
---@return System.Collections.Generic.Queue<T>
function CS.System.Collections.Generic.Queue.__new(generic0) end
