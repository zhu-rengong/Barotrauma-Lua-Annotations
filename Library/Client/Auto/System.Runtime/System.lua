---@meta
--- Auto-generated from System.Runtime
--- Namespace: System

---@class System.Array: System.Object, System.ICloneable, System.Collections.IList, System.Collections.ICollection, System.Collections.IEnumerable, System.Collections.IStructuralComparable, System.Collections.IStructuralEquatable
---@field Length System.Int32
---@field package NativeLength System.UIntPtr
---@field LongLength System.Int64
---@field Rank System.Int32
---@field private ["System.Collections.ICollection.Count"] System.Int32
---@field SyncRoot System.Object
---@field IsReadOnly System.Boolean
---@field IsFixedSize System.Boolean
---@field IsSynchronized System.Boolean
---@field MaxLength System.Int32
---@field [System.Int32] System.Object
CS.System.Array = {}

---@private
---@nodiscard
---@param elementType System.RuntimeType
---@param rank System.Int32
---@param pLengths userdata
---@param pLowerBounds userdata
---@return System.Array
function CS.System.Array.InternalCreate(elementType, rank, pLengths, pLowerBounds) end

---@private
---@param sourceArray System.Array
---@param sourceIndex System.Int32
---@param destinationArray System.Array
---@param destinationIndex System.Int32
---@param length System.Int32
---@param reliable System.Boolean
function CS.System.Array.CopyImpl(sourceArray, sourceIndex, destinationArray, destinationIndex, length, reliable) end

---@private
---@nodiscard
---@param sourceArray System.Array
---@param destinationArray System.Array
---@return System.Boolean
function CS.System.Array.IsSimpleCopy(sourceArray, destinationArray) end

---@private
---@param sourceArray System.Array
---@param sourceIndex System.Int32
---@param destinationArray System.Array
---@param destinationIndex System.Int32
---@param length System.Int32
function CS.System.Array.CopySlow(sourceArray, sourceIndex, destinationArray, destinationIndex, length) end

---@param sourceArray System.Array
---@param sourceIndex System.Int32
---@param destinationArray System.Array
---@param destinationIndex System.Int32
---@param length System.Int32
function CS.System.Array.ConstrainedCopy(sourceArray, sourceIndex, destinationArray, destinationIndex, length) end

---@overload fun(array: System.Array, index: System.Int32, length: System.Int32)
---@param array System.Array
function CS.System.Array.Clear(array) end

---@private
---@nodiscard
---@overload fun(indices: System.ReadOnlySpan<System.Int32>): System.IntPtr
---@param rawIndex System.Int32
---@return System.IntPtr
function CS.System.Array.GetFlattenedIndex(rawIndex) end

---@package
---@nodiscard
---@param flattenedIndex System.IntPtr
---@return System.Object
function CS.System.Array.InternalGetValue(flattenedIndex) end

---@private
---@param value System.Object
---@param flattenedIndex System.IntPtr
function CS.System.Array.InternalSetValue(value, flattenedIndex) end

---@nodiscard
---@param dimension System.Int32
---@return System.Int32
function CS.System.Array.GetLength(dimension) end

---@nodiscard
---@param dimension System.Int32
---@return System.Int32
function CS.System.Array.GetUpperBound(dimension) end

---@nodiscard
---@param dimension System.Int32
---@return System.Int32
function CS.System.Array.GetLowerBound(dimension) end

---@package
---@nodiscard
---@return System.Reflection.CorElementType
function CS.System.Array.GetCorElementTypeOfElementType() end

---@private
---@nodiscard
---@param value System.Object
---@return System.Boolean
function CS.System.Array.IsValueOfElementType(value) end

function CS.System.Array.Initialize() end

---@nodiscard
---@overload fun(elementType: System.Type, ...: System.Int32): System.Array
---@overload fun(elementType: System.Type, ...: System.Int64): System.Array
---@overload fun(elementType: System.Type, length1: System.Int32, length2: System.Int32): System.Array
---@overload fun(elementType: System.Type, lengths: System.Int32[], lowerBounds: System.Int32[]): System.Array
---@overload fun(elementType: System.Type, length1: System.Int32, length2: System.Int32, length3: System.Int32): System.Array
---@param elementType System.Type
---@param length System.Int32
---@return System.Array
function CS.System.Array.CreateInstance(elementType, length) end

---@overload fun(sourceArray: System.Array, destinationArray: System.Array, length: System.Int32)
---@overload fun(sourceArray: System.Array, sourceIndex: System.Int64, destinationArray: System.Array, destinationIndex: System.Int64, length: System.Int64)
---@overload fun(sourceArray: System.Array, sourceIndex: System.Int32, destinationArray: System.Array, destinationIndex: System.Int32, length: System.Int32)
---@param sourceArray System.Array
---@param destinationArray System.Array
---@param length System.Int64
function CS.System.Array.Copy(sourceArray, destinationArray, length) end

---@nodiscard
---@overload fun(index: System.Int32): System.Object
---@overload fun(index: System.Int64): System.Object
---@overload fun(...: System.Int64): System.Object
---@overload fun(index1: System.Int32, index2: System.Int32): System.Object
---@overload fun(index1: System.Int64, index2: System.Int64): System.Object
---@overload fun(index1: System.Int32, index2: System.Int32, index3: System.Int32): System.Object
---@overload fun(index1: System.Int64, index2: System.Int64, index3: System.Int64): System.Object
---@param ... System.Int32
---@return System.Object
function CS.System.Array.GetValue(...) end

---@overload fun(value: System.Object, ...: System.Int32)
---@overload fun(value: System.Object, index: System.Int64)
---@overload fun(value: System.Object, ...: System.Int64)
---@overload fun(value: System.Object, index1: System.Int32, index2: System.Int32)
---@overload fun(value: System.Object, index1: System.Int64, index2: System.Int64)
---@overload fun(value: System.Object, index1: System.Int32, index2: System.Int32, index3: System.Int32)
---@overload fun(value: System.Object, index1: System.Int64, index2: System.Int64, index3: System.Int64)
---@param value System.Object
---@param index System.Int32
function CS.System.Array.SetValue(value, index) end

---@private
---@nodiscard
---@param low System.Int32
---@param hi System.Int32
---@return System.Int32
function CS.System.Array.GetMedian(low, hi) end

---@nodiscard
---@param dimension System.Int32
---@return System.Int64
function CS.System.Array.GetLongLength(dimension) end

---@private
---@nodiscard
---@param value System.Object
---@return System.Int32
function CS.System.Array.Add(value) end

---@private
---@nodiscard
---@param value System.Object
---@return System.Boolean
function CS.System.Array.Contains(value) end

---@private
function CS.System.Array.Clear() end

---@private
---@nodiscard
---@param value System.Object
---@return System.Int32
function CS.System.Array.IndexOf(value) end

---@private
---@param index System.Int32
---@param value System.Object
function CS.System.Array.Insert(index, value) end

---@private
---@param value System.Object
function CS.System.Array.Remove(value) end

---@private
---@param index System.Int32
function CS.System.Array.RemoveAt(index) end

---@nodiscard
---@return System.Object
function CS.System.Array.Clone() end

---@private
---@nodiscard
---@param other System.Object
---@param comparer System.Collections.IComparer
---@return System.Int32
function CS.System.Array.CompareTo(other, comparer) end

---@private
---@nodiscard
---@param other System.Object
---@param comparer System.Collections.IEqualityComparer
---@return System.Boolean
function CS.System.Array.Equals(other, comparer) end

---@private
---@nodiscard
---@param comparer System.Collections.IEqualityComparer
---@return System.Int32
function CS.System.Array.GetHashCode(comparer) end

---@nodiscard
---@overload fun(array: System.Array, value: System.Object, comparer: System.Collections.IComparer): System.Int32
---@overload fun(array: System.Array, index: System.Int32, length: System.Int32, value: System.Object): System.Int32
---@overload fun(array: System.Array, index: System.Int32, length: System.Int32, value: System.Object, comparer: System.Collections.IComparer): System.Int32
---@param array System.Array
---@param value System.Object
---@return System.Int32
function CS.System.Array.BinarySearch(array, value) end

---@overload fun(array: System.Array, index: System.Int64)
---@param array System.Array
---@param index System.Int32
function CS.System.Array.CopyTo(array, index) end

---@nodiscard
---@overload fun(array: System.Array, value: System.Object, startIndex: System.Int32): System.Int32
---@overload fun(array: System.Array, value: System.Object, startIndex: System.Int32, count: System.Int32): System.Int32
---@param array System.Array
---@param value System.Object
---@return System.Int32
function CS.System.Array.IndexOf(array, value) end

---@nodiscard
---@overload fun(array: System.Array, value: System.Object, startIndex: System.Int32): System.Int32
---@overload fun(array: System.Array, value: System.Object, startIndex: System.Int32, count: System.Int32): System.Int32
---@param array System.Array
---@param value System.Object
---@return System.Int32
function CS.System.Array.LastIndexOf(array, value) end

---@overload fun(array: System.Array, index: System.Int32, length: System.Int32)
---@param array System.Array
function CS.System.Array.Reverse(array) end

---@overload fun(keys: System.Array, items: System.Array)
---@overload fun(array: System.Array, comparer: System.Collections.IComparer)
---@overload fun(array: System.Array, index: System.Int32, length: System.Int32)
---@overload fun(keys: System.Array, items: System.Array, comparer: System.Collections.IComparer)
---@overload fun(keys: System.Array, items: System.Array, index: System.Int32, length: System.Int32)
---@overload fun(array: System.Array, index: System.Int32, length: System.Int32, comparer: System.Collections.IComparer)
---@overload fun(keys: System.Array, items: System.Array, index: System.Int32, length: System.Int32, comparer: System.Collections.IComparer)
---@param array System.Array
function CS.System.Array.Sort(array) end

---@nodiscard
---@return System.Collections.IEnumerator
function CS.System.Array.GetEnumerator() end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@return System.Collections.ObjectModel.ReadOnlyCollection<T>
function CS.System.Array.AsReadOnly(generic0, array) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param newSize System.Int32
---@return nil
---@return T[] # array
function CS.System.Array.Resize(generic0, array, newSize) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@return System.Int32
function CS.System.Array.BinarySearch(generic0, array, value) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@param comparer System.Collections.Generic.IComparer<T>
---@return System.Int32
function CS.System.Array.BinarySearch(generic0, array, value, comparer) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param index System.Int32
---@param length System.Int32
---@param value T
---@return System.Int32
function CS.System.Array.BinarySearch(generic0, array, index, length, value) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param index System.Int32
---@param length System.Int32
---@param value T
---@param comparer System.Collections.Generic.IComparer<T>
---@return System.Int32
function CS.System.Array.BinarySearch(generic0, array, index, length, value, comparer) end

---@nodiscard
---@generic TInput
---@generic TOutput
---@param generic0 userdata
---@param generic1 userdata
---@param array TInput[]
---@param converter fun(input: TInput): TOutput
---@return TOutput[]
function CS.System.Array.ConvertAll(generic0, generic1, array, converter) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@return T[]
function CS.System.Array.Empty(generic0) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): System.Boolean
---@return System.Boolean
function CS.System.Array.Exists(generic0, array, match) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
function CS.System.Array.Fill(generic0, array, value) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@param startIndex System.Int32
---@param count System.Int32
function CS.System.Array.Fill(generic0, array, value, startIndex, count) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): System.Boolean
---@return T
function CS.System.Array.Find(generic0, array, match) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): System.Boolean
---@return T[]
function CS.System.Array.FindAll(generic0, array, match) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Array.FindIndex(generic0, array, match) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param startIndex System.Int32
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Array.FindIndex(generic0, array, startIndex, match) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param startIndex System.Int32
---@param count System.Int32
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Array.FindIndex(generic0, array, startIndex, count, match) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): System.Boolean
---@return T
function CS.System.Array.FindLast(generic0, array, match) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Array.FindLastIndex(generic0, array, match) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param startIndex System.Int32
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Array.FindLastIndex(generic0, array, startIndex, match) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param startIndex System.Int32
---@param count System.Int32
---@param match fun(obj: T): System.Boolean
---@return System.Int32
function CS.System.Array.FindLastIndex(generic0, array, startIndex, count, match) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param action fun(obj: T)
function CS.System.Array.ForEach(generic0, array, action) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@return System.Int32
function CS.System.Array.IndexOf(generic0, array, value) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@param startIndex System.Int32
---@return System.Int32
function CS.System.Array.IndexOf(generic0, array, value, startIndex) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@param startIndex System.Int32
---@param count System.Int32
---@return System.Int32
function CS.System.Array.IndexOf(generic0, array, value, startIndex, count) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@return System.Int32
function CS.System.Array.LastIndexOf(generic0, array, value) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@param startIndex System.Int32
---@return System.Int32
function CS.System.Array.LastIndexOf(generic0, array, value, startIndex) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@param startIndex System.Int32
---@param count System.Int32
---@return System.Int32
function CS.System.Array.LastIndexOf(generic0, array, value, startIndex, count) end

---@generic T
---@param generic0 userdata
---@param array T[]
function CS.System.Array.Reverse(generic0, array) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param index System.Int32
---@param length System.Int32
function CS.System.Array.Reverse(generic0, array, index, length) end

---@generic T
---@param generic0 userdata
---@param array T[]
function CS.System.Array.Sort(generic0, array) end

---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param keys TKey[]
---@param items TValue[]
function CS.System.Array.Sort(generic0, generic1, keys, items) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param index System.Int32
---@param length System.Int32
function CS.System.Array.Sort(generic0, array, index, length) end

---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param keys TKey[]
---@param items TValue[]
---@param index System.Int32
---@param length System.Int32
function CS.System.Array.Sort(generic0, generic1, keys, items, index, length) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param comparer System.Collections.Generic.IComparer<T>
function CS.System.Array.Sort(generic0, array, comparer) end

---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param keys TKey[]
---@param items TValue[]
---@param comparer System.Collections.Generic.IComparer<TKey>
function CS.System.Array.Sort(generic0, generic1, keys, items, comparer) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param index System.Int32
---@param length System.Int32
---@param comparer System.Collections.Generic.IComparer<T>
function CS.System.Array.Sort(generic0, array, index, length, comparer) end

---@generic TKey
---@generic TValue
---@param generic0 userdata
---@param generic1 userdata
---@param keys TKey[]
---@param items TValue[]
---@param index System.Int32
---@param length System.Int32
---@param comparer System.Collections.Generic.IComparer<TKey>
function CS.System.Array.Sort(generic0, generic1, keys, items, index, length, comparer) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param comparison fun(x: T, y: T): System.Int32
function CS.System.Array.Sort(generic0, array, comparison) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): System.Boolean
---@return System.Boolean
function CS.System.Array.TrueForAll(generic0, array, match) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param array System.Array
---@param adjustedIndex System.Int32
---@param length System.Int32
---@return System.Span<T>
function CS.System.Array.UnsafeArrayAsSpan(generic0, array, adjustedIndex, length) end

---@class System.Attribute: System.Object
---@field TypeId System.Object
CS.System.Attribute = {}

---@private
---@nodiscard
---@overload fun(element: System.Reflection.EventInfo, type: System.Type, inherit: System.Boolean): (System.Attribute[])
---@param element System.Reflection.PropertyInfo
---@param type System.Type
---@param inherit System.Boolean
---@return System.Attribute[]
function CS.System.Attribute.InternalGetCustomAttributes(element, type, inherit) end

---@private
---@nodiscard
---@overload fun(element: System.Reflection.EventInfo, attributeType: System.Type, inherit: System.Boolean): System.Boolean
---@param element System.Reflection.PropertyInfo
---@param attributeType System.Type
---@param inherit System.Boolean
---@return System.Boolean
function CS.System.Attribute.InternalIsDefined(element, attributeType, inherit) end

---@private
---@nodiscard
---@overload fun(param: System.Reflection.ParameterInfo): System.Reflection.ParameterInfo
---@overload fun(property: System.Reflection.PropertyInfo, propertyParameters: System.Type[]): System.Reflection.PropertyInfo
---@param ev System.Reflection.EventInfo
---@return System.Reflection.EventInfo
function CS.System.Attribute.GetParentDefinition(ev) end

---@private
---@nodiscard
---@param param System.Reflection.ParameterInfo
---@param type System.Type
---@param inherit System.Boolean
---@return System.Attribute[]
function CS.System.Attribute.InternalParamGetCustomAttributes(param, type, inherit) end

---@private
---@nodiscard
---@param param System.Reflection.ParameterInfo
---@param type System.Type
---@param inherit System.Boolean
---@return System.Boolean
function CS.System.Attribute.InternalParamIsDefined(param, type, inherit) end

---@private
---@param attributeList System.Collections.Generic.List<System.Attribute>
---@param attributes System.Attribute[]
---@param types System.Collections.Generic.Dictionary<System.Type, System.AttributeUsageAttribute>
function CS.System.Attribute.CopyToAttributeList(attributeList, attributes, types) end

---@private
---@nodiscard
---@param element System.Reflection.PropertyInfo
---@return System.Type[]
function CS.System.Attribute.GetIndexParameterTypes(element) end

---@private
---@param attributeList System.Collections.Generic.List<System.Attribute>
---@param attributes System.Attribute[]
---@param types System.Collections.Generic.Dictionary<System.Type, System.AttributeUsageAttribute>
function CS.System.Attribute.AddAttributesToList(attributeList, attributes, types) end

---@private
---@nodiscard
---@param type System.Type
---@return System.AttributeUsageAttribute
function CS.System.Attribute.InternalGetAttributeUsage(type) end

---@private
---@nodiscard
---@param elementType System.Type
---@param elementCount System.Int32
---@return System.Attribute[]
function CS.System.Attribute.CreateAttributeArrayHelper(elementType, elementCount) end

---@nodiscard
---@overload fun(element: System.Reflection.ParameterInfo): (System.Attribute[])
---@overload fun(element: System.Reflection.Module): (System.Attribute[])
---@overload fun(element: System.Reflection.Assembly): (System.Attribute[])
---@overload fun(element: System.Reflection.MemberInfo, attributeType: System.Type): (System.Attribute[])
---@overload fun(element: System.Reflection.MemberInfo, inherit: System.Boolean): (System.Attribute[])
---@overload fun(element: System.Reflection.ParameterInfo, attributeType: System.Type): (System.Attribute[])
---@overload fun(element: System.Reflection.ParameterInfo, inherit: System.Boolean): (System.Attribute[])
---@overload fun(element: System.Reflection.Module, attributeType: System.Type): (System.Attribute[])
---@overload fun(element: System.Reflection.Module, inherit: System.Boolean): (System.Attribute[])
---@overload fun(element: System.Reflection.Assembly, attributeType: System.Type): (System.Attribute[])
---@overload fun(element: System.Reflection.Assembly, inherit: System.Boolean): (System.Attribute[])
---@overload fun(element: System.Reflection.MemberInfo, attributeType: System.Type, inherit: System.Boolean): (System.Attribute[])
---@overload fun(element: System.Reflection.ParameterInfo, attributeType: System.Type, inherit: System.Boolean): (System.Attribute[])
---@overload fun(element: System.Reflection.Module, attributeType: System.Type, inherit: System.Boolean): (System.Attribute[])
---@overload fun(element: System.Reflection.Assembly, attributeType: System.Type, inherit: System.Boolean): (System.Attribute[])
---@param element System.Reflection.MemberInfo
---@return System.Attribute[]
function CS.System.Attribute.GetCustomAttributes(element) end

---@nodiscard
---@overload fun(element: System.Reflection.ParameterInfo, attributeType: System.Type): System.Boolean
---@overload fun(element: System.Reflection.Module, attributeType: System.Type): System.Boolean
---@overload fun(element: System.Reflection.Assembly, attributeType: System.Type): System.Boolean
---@overload fun(element: System.Reflection.MemberInfo, attributeType: System.Type, inherit: System.Boolean): System.Boolean
---@overload fun(element: System.Reflection.ParameterInfo, attributeType: System.Type, inherit: System.Boolean): System.Boolean
---@overload fun(element: System.Reflection.Module, attributeType: System.Type, inherit: System.Boolean): System.Boolean
---@overload fun(element: System.Reflection.Assembly, attributeType: System.Type, inherit: System.Boolean): System.Boolean
---@param element System.Reflection.MemberInfo
---@param attributeType System.Type
---@return System.Boolean
function CS.System.Attribute.IsDefined(element, attributeType) end

---@nodiscard
---@overload fun(element: System.Reflection.ParameterInfo, attributeType: System.Type): System.Attribute
---@overload fun(element: System.Reflection.Module, attributeType: System.Type): System.Attribute
---@overload fun(element: System.Reflection.Assembly, attributeType: System.Type): System.Attribute
---@overload fun(element: System.Reflection.MemberInfo, attributeType: System.Type, inherit: System.Boolean): System.Attribute
---@overload fun(element: System.Reflection.ParameterInfo, attributeType: System.Type, inherit: System.Boolean): System.Attribute
---@overload fun(element: System.Reflection.Module, attributeType: System.Type, inherit: System.Boolean): System.Attribute
---@overload fun(element: System.Reflection.Assembly, attributeType: System.Type, inherit: System.Boolean): System.Attribute
---@param element System.Reflection.MemberInfo
---@param attributeType System.Type
---@return System.Attribute
function CS.System.Attribute.GetCustomAttribute(element, attributeType) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.System.Attribute.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.Attribute.GetHashCode() end

---@private
---@nodiscard
---@param thisValue System.Object
---@param thatValue System.Object
---@return System.Boolean
function CS.System.Attribute.AreFieldValuesEqual(thisValue, thatValue) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.System.Attribute.Match(obj) end

---@nodiscard
---@return System.Boolean
function CS.System.Attribute.IsDefaultAttribute() end

---@class System.Boolean: System.ValueType, boolean, System.IComparable, System.IConvertible, System.IComparable<System.Boolean>, System.IEquatable<System.Boolean>, System.ISpanParsable<System.Boolean>, System.IParsable<System.Boolean>
---@field private m_value System.Boolean
---@field TrueString System.String
---@field FalseString System.String
CS.System.Boolean = {}

---@nodiscard
---@return System.Int32
function CS.System.Boolean.GetHashCode() end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.Boolean.ToString() end

---@nodiscard
---@param destination System.Span<System.Char>
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Boolean.TryFormat(destination) end

---@nodiscard
---@overload fun(obj: System.Boolean): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Boolean.Equals(obj) end

---@nodiscard
---@overload fun(value: System.Boolean): System.Int32
---@param obj System.Object
---@return System.Int32
function CS.System.Boolean.CompareTo(obj) end

---@package
---@nodiscard
---@param value System.ReadOnlySpan<System.Char>
---@return System.Boolean
function CS.System.Boolean.IsTrueStringIgnoreCase(value) end

---@package
---@nodiscard
---@param value System.ReadOnlySpan<System.Char>
---@return System.Boolean
function CS.System.Boolean.IsFalseStringIgnoreCase(value) end

---@nodiscard
---@overload fun(value: System.ReadOnlySpan<System.Char>): System.Boolean
---@param value System.String
---@return System.Boolean
function CS.System.Boolean.Parse(value) end

---@nodiscard
---@overload fun(value: System.ReadOnlySpan<System.Char>): System.Boolean, System.Boolean
---@param value System.String
---@return System.Boolean
---@return System.Boolean # result
function CS.System.Boolean.TryParse(value) end

---@private
---@nodiscard
---@param value System.ReadOnlySpan<System.Char>
---@return System.ReadOnlySpan<System.Char>
function CS.System.Boolean.TrimWhiteSpaceAndNull(value) end

---@nodiscard
---@return System.TypeCode
function CS.System.Boolean.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Boolean.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Boolean.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Boolean.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Boolean.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Boolean.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Boolean.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Boolean.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Boolean.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Boolean.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Boolean.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Boolean.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Boolean.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Boolean.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Boolean.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Boolean.ToType(type, provider) end

---@private
---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean
---@param s System.String
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Boolean.Parse(s, provider) end

---@private
---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Boolean
---@param s System.String
---@param provider System.IFormatProvider
---@return System.Boolean
---@return System.Boolean # result
function CS.System.Boolean.TryParse(s, provider) end

---@class System.Byte: System.ValueType, integer, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.Byte>, System.IEquatable<System.Byte>, System.Numerics.IBinaryInteger<System.Byte>, System.Numerics.IBinaryNumber<System.Byte>, System.Numerics.IBitwiseOperators<System.Byte, System.Byte, System.Byte>, System.Numerics.INumber<System.Byte>, System.Numerics.IComparisonOperators<System.Byte, System.Byte, System.Boolean>, System.Numerics.IEqualityOperators<System.Byte, System.Byte, System.Boolean>, System.Numerics.IModulusOperators<System.Byte, System.Byte, System.Byte>, System.Numerics.INumberBase<System.Byte>, System.Numerics.IAdditionOperators<System.Byte, System.Byte, System.Byte>, System.Numerics.IAdditiveIdentity<System.Byte, System.Byte>, System.Numerics.IDecrementOperators<System.Byte>, System.Numerics.IDivisionOperators<System.Byte, System.Byte, System.Byte>, System.Numerics.IIncrementOperators<System.Byte>, System.Numerics.IMultiplicativeIdentity<System.Byte, System.Byte>, System.Numerics.IMultiplyOperators<System.Byte, System.Byte, System.Byte>, System.ISpanParsable<System.Byte>, System.IParsable<System.Byte>, System.Numerics.ISubtractionOperators<System.Byte, System.Byte, System.Byte>, System.Numerics.IUnaryPlusOperators<System.Byte, System.Byte>, System.Numerics.IUnaryNegationOperators<System.Byte, System.Byte>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.Byte>, System.Numerics.IShiftOperators<System.Byte, System.Int32, System.Byte>, System.Numerics.IMinMaxValue<System.Byte>, System.Numerics.IUnsignedNumber<System.Byte>, System.IUtfChar<System.Byte>, System.IBinaryIntegerParseAndFormatInfo<System.Byte>
---@field private ["System.Numerics.IAdditiveIdentity<System.Byte,System.Byte>.AdditiveIdentity"] System.Byte
---@field private ["System.Numerics.IBinaryNumber<System.Byte>.AllBitsSet"] System.Byte
---@field private ["System.Numerics.IMinMaxValue<System.Byte>.MinValue"] System.Byte
---@field private ["System.Numerics.IMinMaxValue<System.Byte>.MaxValue"] System.Byte
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Byte,System.Byte>.MultiplicativeIdentity"] System.Byte
---@field private ["System.Numerics.INumberBase<System.Byte>.One"] System.Byte
---@field private ["System.Numerics.INumberBase<System.Byte>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Byte>.Zero"] System.Byte
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.MaxValueDiv10"] System.Byte
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.OverflowMessage"] System.String
---@field private m_value System.Byte
---@field MaxValue System.Byte
---@field MinValue System.Byte
CS.System.Byte = {}

---@nodiscard
---@overload fun(value: System.Byte): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.Byte.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.Byte): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Byte.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.Byte.GetHashCode() end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.Byte
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Byte
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Byte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Byte
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Byte
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Byte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Byte
---@param s System.String
---@return System.Byte
function CS.System.Byte.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.Byte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.Byte
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.Byte
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Byte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.Byte
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Byte
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Byte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Byte
---@param s System.String
---@return System.Boolean
---@return System.Byte # result
function CS.System.Byte.TryParse(s) end

---@nodiscard
---@overload fun(format: System.String): System.String
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.Byte.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Byte.TryFormat(destination, format, provider) end

---@nodiscard
---@return System.TypeCode
function CS.System.Byte.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Byte.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Byte.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Byte.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Byte.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Byte.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Byte.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Byte.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Byte.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Byte.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Byte.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Byte.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Byte.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Byte.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Byte.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Byte.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_CheckedAddition(left, right) end

---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.ValueTuple<System.Byte, System.Byte>
function CS.System.Byte.DivRem(left, right) end

---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.LeadingZeroCount(value) end

---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.PopCount(value) end

---@nodiscard
---@param value System.Byte
---@param rotateAmount System.Int32
---@return System.Byte
function CS.System.Byte.RotateLeft(value, rotateAmount) end

---@nodiscard
---@param value System.Byte
---@param rotateAmount System.Int32
---@return System.Byte
function CS.System.Byte.RotateRight(value, rotateAmount) end

---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Byte # value
function CS.System.Byte.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Byte # value
function CS.System.Byte.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Byte.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Byte.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Byte.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Byte.TryWriteLittleEndian(destination) end

---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsPow2(value) end

---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.Log2(value) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Boolean
function CS.System.Byte.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Boolean
function CS.System.Byte.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Boolean
function CS.System.Byte.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Boolean
function CS.System.Byte.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Boolean
function CS.System.Byte.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Boolean
function CS.System.Byte.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.op_Increment(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_CheckedMultiply(left, right) end

---@nodiscard
---@param value System.Byte
---@param min System.Byte
---@param max System.Byte
---@return System.Byte
function CS.System.Byte.Clamp(value, min, max) end

---@private
---@nodiscard
---@param value System.Byte
---@param sign System.Byte
---@return System.Byte
function CS.System.Byte.CopySign(value, sign) end

---@nodiscard
---@param x System.Byte
---@param y System.Byte
---@return System.Byte
function CS.System.Byte.Max(x, y) end

---@private
---@nodiscard
---@param x System.Byte
---@param y System.Byte
---@return System.Byte
function CS.System.Byte.MaxNumber(x, y) end

---@nodiscard
---@param x System.Byte
---@param y System.Byte
---@return System.Byte
function CS.System.Byte.Min(x, y) end

---@private
---@nodiscard
---@param x System.Byte
---@param y System.Byte
---@return System.Byte
function CS.System.Byte.MinNumber(x, y) end

---@nodiscard
---@param value System.Byte
---@return System.Int32
function CS.System.Byte.Sign(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.Abs(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsComplexNumber(value) end

---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsFinite(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsInteger(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsNaN(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsNegative(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsNormal(value) end

---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsOddInteger(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsPositive(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Boolean
function CS.System.Byte.IsZero(value) end

---@private
---@nodiscard
---@param x System.Byte
---@param y System.Byte
---@return System.Byte
function CS.System.Byte.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Byte
---@param y System.Byte
---@return System.Byte
function CS.System.Byte.MaxMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param x System.Byte
---@param y System.Byte
---@return System.Byte
function CS.System.Byte.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Byte
---@param y System.Byte
---@return System.Byte
function CS.System.Byte.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param value System.Byte
---@param shiftAmount System.Int32
---@return System.Byte
function CS.System.Byte.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Byte
---@param shiftAmount System.Int32
---@return System.Byte
function CS.System.Byte.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Byte
---@param shiftAmount System.Int32
---@return System.Byte
function CS.System.Byte.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Byte
function CS.System.Byte.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.op_UnaryPlus(value) end

---@private
---@nodiscard
---@overload fun(value: System.Char): System.Byte
---@overload fun(value: System.Int32): System.Byte
---@overload fun(value: System.UInt32): System.Byte
---@overload fun(value: System.UInt64): System.Byte
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.CastFrom(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.UInt32
function CS.System.Byte.CastToUInt32(value) end

---@private
---@nodiscard
---@param left System.Byte
---@param right System.Byte
---@return System.Boolean
function CS.System.Byte.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.Byte
---@return System.Byte
function CS.System.Byte.MultiplyBy16(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Byte
function CS.System.Byte.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Byte
function CS.System.Byte.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Byte
function CS.System.Byte.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Byte # result
function CS.System.Byte.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Byte # result
function CS.System.Byte.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Byte # result
function CS.System.Byte.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Byte # result
function CS.System.Byte.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Byte # result
function CS.System.Byte.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Byte # result
function CS.System.Byte.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Byte
---@return System.Boolean
---@return TOther # result
function CS.System.Byte.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Byte
---@return System.Boolean
---@return TOther # result
function CS.System.Byte.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Byte
---@return System.Boolean
---@return TOther # result
function CS.System.Byte.TryConvertToTruncating(generic0, value) end

---@class System.Char: System.ValueType, string, System.IComparable, System.IComparable<System.Char>, System.IEquatable<System.Char>, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.Numerics.IBinaryInteger<System.Char>, System.Numerics.IBinaryNumber<System.Char>, System.Numerics.IBitwiseOperators<System.Char, System.Char, System.Char>, System.Numerics.INumber<System.Char>, System.Numerics.IComparisonOperators<System.Char, System.Char, System.Boolean>, System.Numerics.IEqualityOperators<System.Char, System.Char, System.Boolean>, System.Numerics.IModulusOperators<System.Char, System.Char, System.Char>, System.Numerics.INumberBase<System.Char>, System.Numerics.IAdditionOperators<System.Char, System.Char, System.Char>, System.Numerics.IAdditiveIdentity<System.Char, System.Char>, System.Numerics.IDecrementOperators<System.Char>, System.Numerics.IDivisionOperators<System.Char, System.Char, System.Char>, System.Numerics.IIncrementOperators<System.Char>, System.Numerics.IMultiplicativeIdentity<System.Char, System.Char>, System.Numerics.IMultiplyOperators<System.Char, System.Char, System.Char>, System.ISpanParsable<System.Char>, System.IParsable<System.Char>, System.Numerics.ISubtractionOperators<System.Char, System.Char, System.Char>, System.Numerics.IUnaryPlusOperators<System.Char, System.Char>, System.Numerics.IUnaryNegationOperators<System.Char, System.Char>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.Char>, System.Numerics.IShiftOperators<System.Char, System.Int32, System.Char>, System.Numerics.IMinMaxValue<System.Char>, System.Numerics.IUnsignedNumber<System.Char>, System.IUtfChar<System.Char>, System.IBinaryIntegerParseAndFormatInfo<System.Char>
---@field private Latin1CharInfo System.ReadOnlySpan<System.Byte>
---@field private ["System.Numerics.IAdditiveIdentity<System.Char,System.Char>.AdditiveIdentity"] System.Char
---@field private ["System.Numerics.IBinaryNumber<System.Char>.AllBitsSet"] System.Char
---@field private ["System.Numerics.IMinMaxValue<System.Char>.MinValue"] System.Char
---@field private ["System.Numerics.IMinMaxValue<System.Char>.MaxValue"] System.Char
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Char,System.Char>.MultiplicativeIdentity"] System.Char
---@field private ["System.Numerics.INumberBase<System.Char>.One"] System.Char
---@field private ["System.Numerics.INumberBase<System.Char>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Char>.Zero"] System.Char
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.MaxValueDiv10"] System.Char
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.OverflowMessage"] System.String
---@field private m_value System.Char
---@field MaxValue System.Char
---@field MinValue System.Char
CS.System.Char = {}

---@private
---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsLatin1(c) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAscii(c) end

---@private
---@nodiscard
---@param c System.Char
---@return System.Globalization.UnicodeCategory
function CS.System.Char.GetLatin1UnicodeCategory(c) end

---@nodiscard
---@return System.Int32
function CS.System.Char.GetHashCode() end

---@nodiscard
---@overload fun(obj: System.Char): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Char.Equals(obj) end

---@nodiscard
---@overload fun(value: System.Char): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.Char.CompareTo(value) end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(c: System.Char): System.String
---@return System.String
function CS.System.Char.ToString() end

---@private
---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format System.ReadOnlySpan<System.Char>
---@param provider System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Char.TryFormat(destination, format, provider) end

---@private
---@nodiscard
---@param format System.String
---@param formatProvider System.IFormatProvider
---@return System.String
function CS.System.Char.ToString(format, formatProvider) end

---@nodiscard
---@param s System.String
---@return System.Char
function CS.System.Char.Parse(s) end

---@package
---@nodiscard
---@param s System.ReadOnlySpan<System.Char>
---@return System.Char
function CS.System.Char.Parse(s) end

---@nodiscard
---@param s System.String
---@return System.Boolean
---@return System.Char # result
function CS.System.Char.TryParse(s) end

---@package
---@nodiscard
---@param s System.ReadOnlySpan<System.Char>
---@return System.Boolean
---@return System.Char # result
function CS.System.Char.TryParse(s) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAsciiLetter(c) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAsciiLetterLower(c) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAsciiLetterUpper(c) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAsciiDigit(c) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAsciiLetterOrDigit(c) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAsciiHexDigit(c) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAsciiHexDigitUpper(c) end

---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsAsciiHexDigitLower(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsDigit(c) end

---@nodiscard
---@param c System.Char
---@param minInclusive System.Char
---@param maxInclusive System.Char
---@return System.Boolean
function CS.System.Char.IsBetween(c, minInclusive, maxInclusive) end

---@private
---@nodiscard
---@param c System.Globalization.UnicodeCategory
---@param min System.Globalization.UnicodeCategory
---@param max System.Globalization.UnicodeCategory
---@return System.Boolean
function CS.System.Char.IsBetween(c, min, max) end

---@package
---@nodiscard
---@param uc System.Globalization.UnicodeCategory
---@return System.Boolean
function CS.System.Char.CheckLetter(uc) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsLetter(c) end

---@private
---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsWhiteSpaceLatin1(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsWhiteSpace(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsUpper(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsLower(c) end

---@package
---@nodiscard
---@param uc System.Globalization.UnicodeCategory
---@return System.Boolean
function CS.System.Char.CheckPunctuation(uc) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsPunctuation(c) end

---@package
---@nodiscard
---@param uc System.Globalization.UnicodeCategory
---@return System.Boolean
function CS.System.Char.CheckLetterOrDigit(uc) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsLetterOrDigit(c) end

---@nodiscard
---@overload fun(c: System.Char, culture: System.Globalization.CultureInfo): System.Char
---@param c System.Char
---@return System.Char
function CS.System.Char.ToUpper(c) end

---@nodiscard
---@param c System.Char
---@return System.Char
function CS.System.Char.ToUpperInvariant(c) end

---@nodiscard
---@overload fun(c: System.Char, culture: System.Globalization.CultureInfo): System.Char
---@param c System.Char
---@return System.Char
function CS.System.Char.ToLower(c) end

---@nodiscard
---@param c System.Char
---@return System.Char
function CS.System.Char.ToLowerInvariant(c) end

---@nodiscard
---@return System.TypeCode
function CS.System.Char.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Char.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Char.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Char.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Char.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Char.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Char.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Char.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Char.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Char.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Char.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Char.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Char.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Char.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Char.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Char.ToType(type, provider) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsControl(c) end

---@package
---@nodiscard
---@param uc System.Globalization.UnicodeCategory
---@return System.Boolean
function CS.System.Char.CheckNumber(uc) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsNumber(c) end

---@package
---@nodiscard
---@param uc System.Globalization.UnicodeCategory
---@return System.Boolean
function CS.System.Char.CheckSeparator(uc) end

---@private
---@nodiscard
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsSeparatorLatin1(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsSeparator(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsSurrogate(c) end

---@package
---@nodiscard
---@param uc System.Globalization.UnicodeCategory
---@return System.Boolean
function CS.System.Char.CheckSymbol(uc) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsSymbol(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Globalization.UnicodeCategory
---@param c System.Char
---@return System.Globalization.UnicodeCategory
function CS.System.Char.GetUnicodeCategory(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Double
---@param c System.Char
---@return System.Double
function CS.System.Char.GetNumericValue(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsHighSurrogate(c) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Boolean
---@param c System.Char
---@return System.Boolean
function CS.System.Char.IsLowSurrogate(c) end

---@nodiscard
---@overload fun(highSurrogate: System.Char, lowSurrogate: System.Char): System.Boolean
---@param s System.String
---@param index System.Int32
---@return System.Boolean
function CS.System.Char.IsSurrogatePair(s, index) end

---@nodiscard
---@param utf32 System.Int32
---@return System.String
function CS.System.Char.ConvertFromUtf32(utf32) end

---@nodiscard
---@overload fun(s: System.String, index: System.Int32): System.Int32
---@param highSurrogate System.Char
---@param lowSurrogate System.Char
---@return System.Int32
function CS.System.Char.ConvertToUtf32(highSurrogate, lowSurrogate) end

---@private
---@param highSurrogateOffset System.UInt32
function CS.System.Char.ConvertToUtf32_ThrowInvalidArgs(highSurrogateOffset) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_CheckedAddition(left, right) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.LeadingZeroCount(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.PopCount(value) end

---@private
---@nodiscard
---@param value System.Char
---@param rotateAmount System.Int32
---@return System.Char
function CS.System.Char.RotateLeft(value, rotateAmount) end

---@private
---@nodiscard
---@param value System.Char
---@param rotateAmount System.Int32
---@return System.Char
function CS.System.Char.RotateRight(value, rotateAmount) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Char # value
function CS.System.Char.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Char # value
function CS.System.Char.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Char.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Char.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Char.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Char.TryWriteLittleEndian(destination) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsPow2(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.Log2(value) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Boolean
function CS.System.Char.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Boolean
function CS.System.Char.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Boolean
function CS.System.Char.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Boolean
function CS.System.Char.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Boolean
function CS.System.Char.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Boolean
function CS.System.Char.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.op_Increment(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_CheckedMultiply(left, right) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.Abs(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsComplexNumber(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsFinite(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsInteger(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsNaN(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsNegative(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsNormal(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsOddInteger(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsPositive(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Boolean
function CS.System.Char.IsZero(value) end

---@private
---@nodiscard
---@param x System.Char
---@param y System.Char
---@return System.Char
function CS.System.Char.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Char
---@param y System.Char
---@return System.Char
function CS.System.Char.MaxMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param x System.Char
---@param y System.Char
---@return System.Char
function CS.System.Char.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Char
---@param y System.Char
---@return System.Char
function CS.System.Char.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Char
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Char
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Char
---@param s System.String
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Char.Parse(s, provider) end

---@private
---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Char
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Char
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Char
---@param s System.String
---@param provider System.IFormatProvider
---@return System.Boolean
---@return System.Char # result
function CS.System.Char.TryParse(s, provider) end

---@private
---@nodiscard
---@param value System.Char
---@param shiftAmount System.Int32
---@return System.Char
function CS.System.Char.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Char
---@param shiftAmount System.Int32
---@return System.Char
function CS.System.Char.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Char
---@param shiftAmount System.Int32
---@return System.Char
function CS.System.Char.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Char
function CS.System.Char.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.op_UnaryPlus(value) end

---@private
---@nodiscard
---@overload fun(value: System.Char): System.Char
---@overload fun(value: System.Int32): System.Char
---@overload fun(value: System.UInt32): System.Char
---@overload fun(value: System.UInt64): System.Char
---@param value System.Byte
---@return System.Char
function CS.System.Char.CastFrom(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.UInt32
function CS.System.Char.CastToUInt32(value) end

---@private
---@nodiscard
---@param left System.Char
---@param right System.Char
---@return System.Boolean
function CS.System.Char.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Char
function CS.System.Char.MultiplyBy16(value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Char # result
function CS.System.Char.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Char # result
function CS.System.Char.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Char # result
function CS.System.Char.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Char
---@return System.Boolean
---@return TOther # result
function CS.System.Char.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Char
---@return System.Boolean
---@return TOther # result
function CS.System.Char.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Char
---@return System.Boolean
---@return TOther # result
function CS.System.Char.TryConvertToTruncating(generic0, value) end

---@class System.CharEnumerator: System.Object, System.Collections.IEnumerator, System.Collections.Generic.IEnumerator<System.Char>, System.IDisposable, System.ICloneable
---@field private ["System.Collections.IEnumerator.Current"] System.Object
---@field Current System.Char
---@field private _str System.String
---@field private _index System.Int32
CS.System.CharEnumerator = {}

---@nodiscard
---@return System.Object
function CS.System.CharEnumerator.Clone() end

---@nodiscard
---@return System.Boolean
function CS.System.CharEnumerator.MoveNext() end

function CS.System.CharEnumerator.Dispose() end

function CS.System.CharEnumerator.Reset() end

---@class System.Decimal: System.ValueType, number, System.ISpanFormattable, System.IFormattable, System.IComparable, System.IConvertible, System.IComparable<System.Decimal>, System.IEquatable<System.Decimal>, System.Runtime.Serialization.ISerializable, System.Runtime.Serialization.IDeserializationCallback, System.Numerics.IFloatingPoint<System.Decimal>, System.Numerics.IFloatingPointConstants<System.Decimal>, System.Numerics.INumberBase<System.Decimal>, System.Numerics.IAdditionOperators<System.Decimal, System.Decimal, System.Decimal>, System.Numerics.IAdditiveIdentity<System.Decimal, System.Decimal>, System.Numerics.IDecrementOperators<System.Decimal>, System.Numerics.IDivisionOperators<System.Decimal, System.Decimal, System.Decimal>, System.Numerics.IEqualityOperators<System.Decimal, System.Decimal, System.Boolean>, System.Numerics.IIncrementOperators<System.Decimal>, System.Numerics.IMultiplicativeIdentity<System.Decimal, System.Decimal>, System.Numerics.IMultiplyOperators<System.Decimal, System.Decimal, System.Decimal>, System.ISpanParsable<System.Decimal>, System.IParsable<System.Decimal>, System.Numerics.ISubtractionOperators<System.Decimal, System.Decimal, System.Decimal>, System.Numerics.IUnaryPlusOperators<System.Decimal, System.Decimal>, System.Numerics.IUnaryNegationOperators<System.Decimal, System.Decimal>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.Decimal>, System.Numerics.INumber<System.Decimal>, System.Numerics.IComparisonOperators<System.Decimal, System.Decimal, System.Boolean>, System.Numerics.IModulusOperators<System.Decimal, System.Decimal, System.Decimal>, System.Numerics.ISignedNumber<System.Decimal>, System.Numerics.IMinMaxValue<System.Decimal>
---@field Scale System.Byte
---@field private Exponent System.SByte
---@field private ["System.Numerics.IAdditiveIdentity<System.Decimal,System.Decimal>.AdditiveIdentity"] System.Decimal
---@field private ["System.Numerics.IFloatingPointConstants<System.Decimal>.E"] System.Decimal
---@field private ["System.Numerics.IFloatingPointConstants<System.Decimal>.Pi"] System.Decimal
---@field private ["System.Numerics.IFloatingPointConstants<System.Decimal>.Tau"] System.Decimal
---@field private ["System.Numerics.IMinMaxValue<System.Decimal>.MinValue"] System.Decimal
---@field private ["System.Numerics.IMinMaxValue<System.Decimal>.MaxValue"] System.Decimal
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Decimal,System.Decimal>.MultiplicativeIdentity"] System.Decimal
---@field private ["System.Numerics.INumberBase<System.Decimal>.One"] System.Decimal
---@field private ["System.Numerics.INumberBase<System.Decimal>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Decimal>.Zero"] System.Decimal
---@field private ["System.Numerics.ISignedNumber<System.Decimal>.NegativeOne"] System.Decimal
---@field package High System.UInt32
---@field package Low System.UInt32
---@field package Mid System.UInt32
---@field package Low64 System.UInt64
---@field private _flags System.Int32
---@field private _hi32 System.UInt32
---@field private _lo64 System.UInt64
---@field Zero System.Decimal
---@field One System.Decimal
---@field MinusOne System.Decimal
---@field MaxValue System.Decimal
---@field MinValue System.Decimal
---@field private AdditiveIdentity System.Decimal
---@field private MultiplicativeIdentity System.Decimal
---@field private NegativeOne System.Decimal
---@operator unm: System.Decimal
---@operator add(System.Decimal): System.Decimal
---@operator sub(System.Decimal): System.Decimal
---@operator mul(System.Decimal): System.Decimal
---@operator div(System.Decimal): System.Decimal
---@overload fun(value: System.Int32): System.Decimal
---@overload fun(value: System.UInt32): System.Decimal
---@overload fun(value: System.Int64): System.Decimal
---@overload fun(value: System.UInt64): System.Decimal
---@overload fun(value: System.Single): System.Decimal
---@overload fun(value: System.Double): System.Decimal
---@overload fun(bits: System.Int32[]): System.Decimal
---@overload fun(bits: System.ReadOnlySpan<System.Int32>): System.Decimal
---@overload fun(lo: System.Int32, mid: System.Int32, hi: System.Int32, isNegative: System.Boolean, scale: System.Byte): System.Decimal
CS.System.Decimal = {}

---@private
---@param info System.Runtime.Serialization.SerializationInfo
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Decimal.GetObjectData(info, context) end

---@nodiscard
---@param cy System.Int64
---@return System.Decimal
function CS.System.Decimal.FromOACurrency(cy) end

---@nodiscard
---@param value System.Decimal
---@return System.Int64
function CS.System.Decimal.ToOACurrency(value) end

---@private
---@nodiscard
---@param flags System.Int32
---@return System.Boolean
function CS.System.Decimal.IsValid(flags) end

---@private
---@param sender System.Object
function CS.System.Decimal.OnDeserialization(sender) end

---@nodiscard
---@param d1 System.Decimal
---@param d2 System.Decimal
---@return System.Decimal
function CS.System.Decimal.Add(d1, d2) end

---@nodiscard
---@param d System.Decimal
---@return System.Decimal
function CS.System.Decimal.Ceiling(d) end

---@nodiscard
---@param d1 System.Decimal
---@param d2 System.Decimal
---@return System.Int32
function CS.System.Decimal.Compare(d1, d2) end

---@nodiscard
---@overload fun(value: System.Decimal): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.Decimal.CompareTo(value) end

---@nodiscard
---@param d1 System.Decimal
---@param d2 System.Decimal
---@return System.Decimal
function CS.System.Decimal.Divide(d1, d2) end

---@nodiscard
---@overload fun(value: System.Decimal): System.Boolean
---@overload fun(d1: System.Decimal, d2: System.Decimal): System.Boolean
---@param value System.Object
---@return System.Boolean
function CS.System.Decimal.Equals(value) end

---@nodiscard
---@return System.Int32
function CS.System.Decimal.GetHashCode() end

---@nodiscard
---@param d System.Decimal
---@return System.Decimal
function CS.System.Decimal.Floor(d) end

---@nodiscard
---@overload fun(format: System.String): System.String
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.Decimal.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Decimal.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.Decimal
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Decimal
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Decimal
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Decimal
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Decimal
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Decimal
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Decimal
---@param s System.String
---@return System.Decimal
function CS.System.Decimal.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.Decimal
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.Decimal
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.Decimal
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Decimal
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.Decimal
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Decimal
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Decimal
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Decimal
---@param s System.String
---@return System.Boolean
---@return System.Decimal # result
function CS.System.Decimal.TryParse(s) end

---@nodiscard
---@overload fun(d: System.Decimal, destination: System.Span<System.Int32>): System.Int32
---@param d System.Decimal
---@return System.Int32[]
function CS.System.Decimal.GetBits(d) end

---@nodiscard
---@param d System.Decimal
---@param destination System.Span<System.Int32>
---@return System.Boolean
---@return System.Int32 # valuesWritten
function CS.System.Decimal.TryGetBits(d, destination) end

---@package
---@param d System.Decimal
---@param buffer System.Span<System.Byte>
---@return nil
---@return System.Decimal # d
function CS.System.Decimal.GetBytes(d, buffer) end

---@package
---@nodiscard
---@param span System.ReadOnlySpan<System.Byte>
---@return System.Decimal
function CS.System.Decimal.ToDecimal(span) end

---@nodiscard
---@param d1 System.Decimal
---@param d2 System.Decimal
---@return System.Decimal
function CS.System.Decimal.Remainder(d1, d2) end

---@nodiscard
---@param d1 System.Decimal
---@param d2 System.Decimal
---@return System.Decimal
function CS.System.Decimal.Multiply(d1, d2) end

---@nodiscard
---@param d System.Decimal
---@return System.Decimal
function CS.System.Decimal.Negate(d) end

---@nodiscard
---@overload fun(d: System.Decimal, decimals: System.Int32): System.Decimal
---@overload fun(d: System.Decimal, mode: System.MidpointRounding): System.Decimal
---@overload fun(d: System.Decimal, decimals: System.Int32, mode: System.MidpointRounding): System.Decimal
---@param d System.Decimal
---@return System.Decimal
function CS.System.Decimal.Round(d) end

---@private
---@nodiscard
---@param d System.Decimal
---@param decimals System.Int32
---@param mode System.MidpointRounding
---@return System.Decimal
---@return System.Decimal # d
function CS.System.Decimal.Round(d, decimals, mode) end

---@nodiscard
---@param d1 System.Decimal
---@param d2 System.Decimal
---@return System.Decimal
function CS.System.Decimal.Subtract(d1, d2) end

---@nodiscard
---@param value System.Decimal
---@return System.Byte
function CS.System.Decimal.ToByte(value) end

---@nodiscard
---@param value System.Decimal
---@return System.SByte
function CS.System.Decimal.ToSByte(value) end

---@nodiscard
---@param value System.Decimal
---@return System.Int16
function CS.System.Decimal.ToInt16(value) end

---@nodiscard
---@param d System.Decimal
---@return System.Double
function CS.System.Decimal.ToDouble(d) end

---@nodiscard
---@param d System.Decimal
---@return System.Int32
function CS.System.Decimal.ToInt32(d) end

---@nodiscard
---@param d System.Decimal
---@return System.Int64
function CS.System.Decimal.ToInt64(d) end

---@nodiscard
---@param value System.Decimal
---@return System.UInt16
function CS.System.Decimal.ToUInt16(value) end

---@nodiscard
---@param d System.Decimal
---@return System.UInt32
function CS.System.Decimal.ToUInt32(d) end

---@nodiscard
---@param d System.Decimal
---@return System.UInt64
function CS.System.Decimal.ToUInt64(d) end

---@nodiscard
---@param d System.Decimal
---@return System.Single
function CS.System.Decimal.ToSingle(d) end

---@nodiscard
---@param d System.Decimal
---@return System.Decimal
function CS.System.Decimal.Truncate(d) end

---@private
---@param d System.Decimal
---@return nil
---@return System.Decimal # d
function CS.System.Decimal.Truncate(d) end

---@nodiscard
---@return System.TypeCode
function CS.System.Decimal.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Decimal.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Decimal.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Decimal.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Decimal.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Decimal.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Decimal.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Decimal.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Decimal.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Decimal.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Decimal.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Decimal.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Decimal.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Decimal.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Decimal.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Decimal.ToType(type, provider) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Decimal.GetExponentByteCount() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Decimal.GetExponentShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Decimal.GetSignificandByteCount() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Decimal.GetSignificandBitLength() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Decimal.TryWriteExponentBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Decimal.TryWriteExponentLittleEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Decimal.TryWriteSignificandBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Decimal.TryWriteSignificandLittleEndian(destination) end

---@nodiscard
---@param value System.Decimal
---@param min System.Decimal
---@param max System.Decimal
---@return System.Decimal
function CS.System.Decimal.Clamp(value, min, max) end

---@nodiscard
---@param value System.Decimal
---@param sign System.Decimal
---@return System.Decimal
function CS.System.Decimal.CopySign(value, sign) end

---@nodiscard
---@param x System.Decimal
---@param y System.Decimal
---@return System.Decimal
function CS.System.Decimal.Max(x, y) end

---@private
---@nodiscard
---@param x System.Decimal
---@param y System.Decimal
---@return System.Decimal
function CS.System.Decimal.MaxNumber(x, y) end

---@nodiscard
---@param x System.Decimal
---@param y System.Decimal
---@return System.Decimal
function CS.System.Decimal.Min(x, y) end

---@private
---@nodiscard
---@param x System.Decimal
---@param y System.Decimal
---@return System.Decimal
function CS.System.Decimal.MinNumber(x, y) end

---@nodiscard
---@param d System.Decimal
---@return System.Int32
function CS.System.Decimal.Sign(d) end

---@nodiscard
---@param value System.Decimal
---@return System.Decimal
function CS.System.Decimal.Abs(value) end

---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsComplexNumber(value) end

---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsFinite(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsInfinity(value) end

---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsInteger(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsNaN(value) end

---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsNegative(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsNormal(value) end

---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsOddInteger(value) end

---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsPositive(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.Decimal
---@return System.Boolean
function CS.System.Decimal.IsZero(value) end

---@nodiscard
---@param x System.Decimal
---@param y System.Decimal
---@return System.Decimal
function CS.System.Decimal.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Decimal
---@param y System.Decimal
---@return System.Decimal
function CS.System.Decimal.MaxMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.Decimal
---@param y System.Decimal
---@return System.Decimal
function CS.System.Decimal.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Decimal
---@param y System.Decimal
---@return System.Decimal
function CS.System.Decimal.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param d System.Decimal
---@return System.Decimal.DecCalc
---@return System.Decimal # d
function CS.System.Decimal.AsMutable(d) end

---@package
---@nodiscard
---@param value System.Decimal
---@return System.UInt32
---@return System.Decimal # value
function CS.System.Decimal.DecDivMod1E9(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Decimal
function CS.System.Decimal.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Decimal
function CS.System.Decimal.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Decimal
function CS.System.Decimal.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Decimal # result
function CS.System.Decimal.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Decimal # result
function CS.System.Decimal.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Decimal # result
function CS.System.Decimal.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Decimal # result
function CS.System.Decimal.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Decimal # result
function CS.System.Decimal.TryConvertFrom(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Decimal
---@return System.Boolean
---@return TOther # result
function CS.System.Decimal.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Decimal
---@return System.Boolean
---@return TOther # result
function CS.System.Decimal.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Decimal
---@return System.Boolean
---@return TOther # result
function CS.System.Decimal.TryConvertToTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Decimal
---@return System.Boolean
---@return TOther # result
function CS.System.Decimal.TryConvertTo(generic0, value) end

---@overload fun(value: System.UInt32): System.Decimal
---@overload fun(value: System.Int64): System.Decimal
---@overload fun(value: System.UInt64): System.Decimal
---@overload fun(value: System.Single): System.Decimal
---@overload fun(value: System.Double): System.Decimal
---@overload fun(bits: System.Int32[]): System.Decimal
---@overload fun(bits: System.ReadOnlySpan<System.Int32>): System.Decimal
---@overload fun(lo: System.Int32, mid: System.Int32, hi: System.Int32, isNegative: System.Boolean, scale: System.Byte): System.Decimal
---@param value System.Int32
---@return System.Decimal
function CS.System.Decimal.__new(value) end

---@alias System.Delegate fun()

---@class System.Double: System.ValueType, number, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.Double>, System.IEquatable<System.Double>, System.Numerics.IBinaryFloatingPointIeee754<System.Double>, System.Numerics.IBinaryNumber<System.Double>, System.Numerics.IBitwiseOperators<System.Double, System.Double, System.Double>, System.Numerics.INumber<System.Double>, System.Numerics.IComparisonOperators<System.Double, System.Double, System.Boolean>, System.Numerics.IEqualityOperators<System.Double, System.Double, System.Boolean>, System.Numerics.IModulusOperators<System.Double, System.Double, System.Double>, System.Numerics.INumberBase<System.Double>, System.Numerics.IAdditionOperators<System.Double, System.Double, System.Double>, System.Numerics.IAdditiveIdentity<System.Double, System.Double>, System.Numerics.IDecrementOperators<System.Double>, System.Numerics.IDivisionOperators<System.Double, System.Double, System.Double>, System.Numerics.IIncrementOperators<System.Double>, System.Numerics.IMultiplicativeIdentity<System.Double, System.Double>, System.Numerics.IMultiplyOperators<System.Double, System.Double, System.Double>, System.ISpanParsable<System.Double>, System.IParsable<System.Double>, System.Numerics.ISubtractionOperators<System.Double, System.Double, System.Double>, System.Numerics.IUnaryPlusOperators<System.Double, System.Double>, System.Numerics.IUnaryNegationOperators<System.Double, System.Double>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.Double>, System.Numerics.IFloatingPointIeee754<System.Double>, System.Numerics.IExponentialFunctions<System.Double>, System.Numerics.IFloatingPointConstants<System.Double>, System.Numerics.IFloatingPoint<System.Double>, System.Numerics.ISignedNumber<System.Double>, System.Numerics.IHyperbolicFunctions<System.Double>, System.Numerics.ILogarithmicFunctions<System.Double>, System.Numerics.IPowerFunctions<System.Double>, System.Numerics.IRootFunctions<System.Double>, System.Numerics.ITrigonometricFunctions<System.Double>, System.Numerics.IMinMaxValue<System.Double>, System.IBinaryFloatParseAndFormatInfo<System.Double>
---@field package BiasedExponent System.UInt16
---@field package Exponent System.Int16
---@field package Significand System.UInt64
---@field package TrailingSignificand System.UInt64
---@field private ["System.Numerics.IAdditiveIdentity<System.Double,System.Double>.AdditiveIdentity"] System.Double
---@field private ["System.Numerics.IBinaryNumber<System.Double>.AllBitsSet"] System.Double
---@field private ["System.Numerics.IFloatingPointConstants<System.Double>.E"] System.Double
---@field private ["System.Numerics.IFloatingPointConstants<System.Double>.Pi"] System.Double
---@field private ["System.Numerics.IFloatingPointConstants<System.Double>.Tau"] System.Double
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.Epsilon"] System.Double
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.NaN"] System.Double
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.NegativeInfinity"] System.Double
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.NegativeZero"] System.Double
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.PositiveInfinity"] System.Double
---@field private ["System.Numerics.IMinMaxValue<System.Double>.MinValue"] System.Double
---@field private ["System.Numerics.IMinMaxValue<System.Double>.MaxValue"] System.Double
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Double,System.Double>.MultiplicativeIdentity"] System.Double
---@field private ["System.Numerics.INumberBase<System.Double>.One"] System.Double
---@field private ["System.Numerics.INumberBase<System.Double>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Double>.Zero"] System.Double
---@field private ["System.Numerics.ISignedNumber<System.Double>.NegativeOne"] System.Double
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.NumberBufferLength"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.ZeroBits"] System.UInt64
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.InfinityBits"] System.UInt64
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.NormalMantissaMask"] System.UInt64
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.DenormalMantissaMask"] System.UInt64
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MinBinaryExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxBinaryExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MinDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.ExponentBias"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.ExponentBits"] System.UInt16
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.OverflowDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.InfinityExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.NormalMantissaBits"] System.UInt16
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.DenormalMantissaBits"] System.UInt16
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MinFastFloatDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxFastFloatDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MinExponentRoundToEven"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxExponentRoundToEven"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxExponentFastPath"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxMantissaFastPath"] System.UInt64
---@field private m_value System.Double
---@field MinValue System.Double
---@field MaxValue System.Double
---@field Epsilon System.Double
---@field NegativeInfinity System.Double
---@field PositiveInfinity System.Double
---@field NaN System.Double
---@field NegativeZero System.Double
---@field E System.Double
---@field Pi System.Double
---@field Tau System.Double
CS.System.Double = {}

---@package
---@nodiscard
---@param bits System.UInt64
---@return System.UInt16
function CS.System.Double.ExtractBiasedExponentFromBits(bits) end

---@package
---@nodiscard
---@param bits System.UInt64
---@return System.UInt64
function CS.System.Double.ExtractTrailingSignificandFromBits(bits) end

---@nodiscard
---@param d System.Double
---@return System.Boolean
function CS.System.Double.IsFinite(d) end

---@nodiscard
---@param d System.Double
---@return System.Boolean
function CS.System.Double.IsInfinity(d) end

---@nodiscard
---@param d System.Double
---@return System.Boolean
function CS.System.Double.IsNaN(d) end

---@nodiscard
---@param d System.Double
---@return System.Boolean
function CS.System.Double.IsNegative(d) end

---@nodiscard
---@param d System.Double
---@return System.Boolean
function CS.System.Double.IsNegativeInfinity(d) end

---@nodiscard
---@param d System.Double
---@return System.Boolean
function CS.System.Double.IsNormal(d) end

---@nodiscard
---@param d System.Double
---@return System.Boolean
function CS.System.Double.IsPositiveInfinity(d) end

---@nodiscard
---@param d System.Double
---@return System.Boolean
function CS.System.Double.IsSubnormal(d) end

---@nodiscard
---@overload fun(value: System.Double): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.Double.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.Double): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Double.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.Double.GetHashCode() end

---@nodiscard
---@overload fun(format: System.String): System.String
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.Double.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Double.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.Double
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Double
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Double
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Double
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Double
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Double
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Double
---@param s System.String
---@return System.Double
function CS.System.Double.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.Double
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.Double
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.Double
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Double
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.Double
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Double
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Double
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Double
---@param s System.String
---@return System.Boolean
---@return System.Double # result
function CS.System.Double.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.Double.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Double.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Double.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Double.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Double.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Double.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Double.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Double.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Double.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Double.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Double.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Double.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Double.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Double.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Double.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Double.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.op_Addition(left, right) end

---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsPow2(value) end

---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Double.Log2(value) end

---@private
---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Double.op_OnesComplement(value) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Double.op_Decrement(value) end

---@private
---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.op_Division(left, right) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Exp(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.ExpM1(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Exp2(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Exp2M1(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Exp10(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Exp10M1(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Ceiling(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Floor(x) end

---@nodiscard
---@overload fun(x: System.Double, digits: System.Int32): System.Double
---@overload fun(x: System.Double, mode: System.MidpointRounding): System.Double
---@overload fun(x: System.Double, digits: System.Int32, mode: System.MidpointRounding): System.Double
---@param x System.Double
---@return System.Double
function CS.System.Double.Round(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Truncate(x) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Double.GetExponentByteCount() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Double.GetExponentShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Double.GetSignificandByteCount() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Double.GetSignificandBitLength() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Double.TryWriteExponentBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Double.TryWriteExponentLittleEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Double.TryWriteSignificandBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Double.TryWriteSignificandLittleEndian(destination) end

---@nodiscard
---@param y System.Double
---@param x System.Double
---@return System.Double
function CS.System.Double.Atan2(y, x) end

---@nodiscard
---@param y System.Double
---@param x System.Double
---@return System.Double
function CS.System.Double.Atan2Pi(y, x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.BitDecrement(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.BitIncrement(x) end

---@nodiscard
---@param left System.Double
---@param right System.Double
---@param addend System.Double
---@return System.Double
function CS.System.Double.FusedMultiplyAdd(left, right, addend) end

---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.Ieee754Remainder(left, right) end

---@nodiscard
---@param x System.Double
---@return System.Int32
function CS.System.Double.ILogB(x) end

---@nodiscard
---@param value1 System.Double
---@param value2 System.Double
---@param amount System.Double
---@return System.Double
function CS.System.Double.Lerp(value1, value2, amount) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.ReciprocalEstimate(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.ReciprocalSqrtEstimate(x) end

---@nodiscard
---@param x System.Double
---@param n System.Int32
---@return System.Double
function CS.System.Double.ScaleB(x, n) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Acosh(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Asinh(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Atanh(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Cosh(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Sinh(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Tanh(x) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Double.op_Increment(value) end

---@nodiscard
---@overload fun(x: System.Double, newBase: System.Double): System.Double
---@param x System.Double
---@return System.Double
function CS.System.Double.Log(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.LogP1(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Log2P1(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Log10(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Log10P1(x) end

---@private
---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.op_Multiply(left, right) end

---@nodiscard
---@param value System.Double
---@param min System.Double
---@param max System.Double
---@return System.Double
function CS.System.Double.Clamp(value, min, max) end

---@nodiscard
---@param value System.Double
---@param sign System.Double
---@return System.Double
function CS.System.Double.CopySign(value, sign) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.Max(x, y) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.MaxNumber(x, y) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.Min(x, y) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.MinNumber(x, y) end

---@nodiscard
---@param value System.Double
---@return System.Int32
function CS.System.Double.Sign(value) end

---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Double.Abs(value) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsComplexNumber(value) end

---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsImaginaryNumber(value) end

---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsInteger(value) end

---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsOddInteger(value) end

---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsPositive(value) end

---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Boolean
function CS.System.Double.IsZero(value) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.MaxMagnitude(x, y) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.MaxMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.MinMagnitude(x, y) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.MinMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.Pow(x, y) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Cbrt(x) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Double.Hypot(x, y) end

---@nodiscard
---@param x System.Double
---@param n System.Int32
---@return System.Double
function CS.System.Double.RootN(x, n) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Sqrt(x) end

---@private
---@nodiscard
---@param left System.Double
---@param right System.Double
---@return System.Double
function CS.System.Double.op_Subtraction(left, right) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Acos(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.AcosPi(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Asin(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.AsinPi(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Atan(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.AtanPi(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Cos(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.CosPi(x) end

---@nodiscard
---@param degrees System.Double
---@return System.Double
function CS.System.Double.DegreesToRadians(degrees) end

---@nodiscard
---@param radians System.Double
---@return System.Double
function CS.System.Double.RadiansToDegrees(radians) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Sin(x) end

---@nodiscard
---@param x System.Double
---@return System.ValueTuple<System.Double, System.Double>
function CS.System.Double.SinCos(x) end

---@nodiscard
---@param x System.Double
---@return System.ValueTuple<System.Double, System.Double>
function CS.System.Double.SinCosPi(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.SinPi(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.Tan(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Double.TanPi(x) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Double.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Double.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param bits System.UInt64
---@return System.Double
function CS.System.Double.BitsToFloat(bits) end

---@private
---@nodiscard
---@param value System.Double
---@return System.UInt64
function CS.System.Double.FloatToBits(value) end

---@private
---@nodiscard
---@param x System.Double
---@param xTail System.Double
---@return System.Double
function CS.System.Double.CosForIntervalPiBy4(x, xTail) end

---@private
---@nodiscard
---@param x System.Double
---@param xTail System.Double
---@return System.Double
function CS.System.Double.SinForIntervalPiBy4(x, xTail) end

---@private
---@nodiscard
---@param x System.Double
---@param xTail System.Double
---@param isReciprocal System.Boolean
---@return System.Double
function CS.System.Double.TanForIntervalPiBy4(x, xTail, isReciprocal) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Double
function CS.System.Double.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Double
function CS.System.Double.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Double
function CS.System.Double.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Double # result
function CS.System.Double.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Double # result
function CS.System.Double.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Double # result
function CS.System.Double.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Double # result
function CS.System.Double.TryConvertFrom(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Double
---@return System.Boolean
---@return TOther # result
function CS.System.Double.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Double
---@return System.Boolean
---@return TOther # result
function CS.System.Double.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Double
---@return System.Boolean
---@return TOther # result
function CS.System.Double.TryConvertToTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Double
---@return System.Boolean
---@return TOther # result
function CS.System.Double.TryConvertTo(generic0, value) end

---@class System.Exception: System.Object, System.Runtime.Serialization.ISerializable
---@field TargetSite System.Reflection.MethodBase
---@field private HasBeenThrown System.Boolean
---@field private SerializationWatsonBuckets System.Object
---@field Message System.String
---@field Data System.Collections.IDictionary
---@field InnerException System.Exception
---@field HelpLink System.String
---@field Source System.String
---@field HResult System.Int32
---@field StackTrace System.String
---@field private SerializationStackTraceString System.String
---@field private _exceptionMethod System.Reflection.MethodBase
---@field package _message System.String
---@field private _data System.Collections.IDictionary
---@field private _innerException System.Exception
---@field private _helpURL System.String
---@field private _stackTrace System.Byte[]
---@field private _watsonBuckets System.Byte[]
---@field private _stackTraceString System.String
---@field private _remoteStackTraceString System.String
---@field private _dynamicMethods System.Object[]
---@field private _source System.String
---@field private _ipForWatsonBuckets System.UIntPtr
---@field private _xptrs System.IntPtr
---@field private _xcode System.Int32
---@field private _HResult System.Int32
---@field private _COMPlusExceptionCode System.Int32
---@field private InnerExceptionPrefix System.String
---@overload fun(): System.Exception
---@overload fun(message: System.String): System.Exception
---@overload fun(message: System.String, innerException: System.Exception): System.Exception
CS.System.Exception = {}

---@private
---@nodiscard
---@return System.Collections.IDictionary
function CS.System.Exception.CreateDataContainer() end

---@private
---@nodiscard
---@param e System.Exception
---@return System.Boolean
function CS.System.Exception.IsImmutableAgileException(e) end

---@private
---@nodiscard
---@param stackTrace System.Object
---@return System.IRuntimeMethodInfo
function CS.System.Exception.GetMethodFromStackTrace(stackTrace) end

---@private
---@nodiscard
---@return System.Reflection.MethodBase
function CS.System.Exception.GetExceptionMethodFromStackTrace() end

---@private
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Exception.OnDeserialized(context) end

---@package
function CS.System.Exception.InternalPreserveStackTrace() end

---@private
function CS.System.Exception.PrepareForForeignExceptionRaise() end

---@private
---@param exception System.Exception
---@return nil
---@return System.Byte[] # currentStackTrace
---@return System.Object[] # dynamicMethodArray
function CS.System.Exception.GetStackTracesDeepCopy(exception) end

---@package
---@param exception System.Exception
---@param currentStackTrace System.Byte[]
---@param dynamicMethodArray System.Object[]
function CS.System.Exception.SaveStackTracesFromDeepCopy(exception, currentStackTrace, dynamicMethodArray) end

---@package
---@nodiscard
---@return System.UInt32
function CS.System.Exception.GetExceptionCount() end

---@package
---@param dispatchState System.Exception.DispatchState
---@return nil
---@return System.Exception.DispatchState # dispatchState
function CS.System.Exception.RestoreDispatchState(dispatchState) end

---@package
---@nodiscard
---@param kind System.Exception.ExceptionMessageKind
---@return System.String
function CS.System.Exception.GetMessageFromNativeResources(kind) end

---@private
---@param kind System.Exception.ExceptionMessageKind
---@param retMesg System.Runtime.CompilerServices.StringHandleOnStack
function CS.System.Exception.GetMessageFromNativeResources(kind, retMesg) end

---@package
---@nodiscard
---@return System.Exception.DispatchState
function CS.System.Exception.CaptureDispatchState() end

---@private
---@nodiscard
---@return System.Boolean
function CS.System.Exception.CanSetRemoteStackTrace() end

---@package
---@nodiscard
---@return System.String
---@return System.UInt32 # helpContext
function CS.System.Exception.GetHelpContext() end

---@private
---@nodiscard
---@return System.String
function CS.System.Exception.GetClassName() end

---@nodiscard
---@return System.Exception
function CS.System.Exception.GetBaseException() end

---@deprecated
---@param info System.Runtime.Serialization.SerializationInfo
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Exception.GetObjectData(info, context) end

---@nodiscard
---@return System.String
function CS.System.Exception.ToString() end

---@nodiscard
---@return System.Type
function CS.System.Exception.GetType() end

---@private
---@param info System.Runtime.Serialization.SerializationInfo
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Exception.RestoreRemoteStackTrace(info, context) end

---@private
---@nodiscard
---@return System.String
function CS.System.Exception.GetStackTrace() end

---@package
function CS.System.Exception.SetCurrentStackTrace() end

---@package
---@param stackTrace System.String
function CS.System.Exception.SetRemoteStackTrace(stackTrace) end

---@overload fun(message: System.String): System.Exception
---@overload fun(message: System.String, innerException: System.Exception): System.Exception
---@return System.Exception
function CS.System.Exception.__new() end

---@class System.Int16: System.ValueType, integer, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.Int16>, System.IEquatable<System.Int16>, System.Numerics.IBinaryInteger<System.Int16>, System.Numerics.IBinaryNumber<System.Int16>, System.Numerics.IBitwiseOperators<System.Int16, System.Int16, System.Int16>, System.Numerics.INumber<System.Int16>, System.Numerics.IComparisonOperators<System.Int16, System.Int16, System.Boolean>, System.Numerics.IEqualityOperators<System.Int16, System.Int16, System.Boolean>, System.Numerics.IModulusOperators<System.Int16, System.Int16, System.Int16>, System.Numerics.INumberBase<System.Int16>, System.Numerics.IAdditionOperators<System.Int16, System.Int16, System.Int16>, System.Numerics.IAdditiveIdentity<System.Int16, System.Int16>, System.Numerics.IDecrementOperators<System.Int16>, System.Numerics.IDivisionOperators<System.Int16, System.Int16, System.Int16>, System.Numerics.IIncrementOperators<System.Int16>, System.Numerics.IMultiplicativeIdentity<System.Int16, System.Int16>, System.Numerics.IMultiplyOperators<System.Int16, System.Int16, System.Int16>, System.ISpanParsable<System.Int16>, System.IParsable<System.Int16>, System.Numerics.ISubtractionOperators<System.Int16, System.Int16, System.Int16>, System.Numerics.IUnaryPlusOperators<System.Int16, System.Int16>, System.Numerics.IUnaryNegationOperators<System.Int16, System.Int16>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.Int16>, System.Numerics.IShiftOperators<System.Int16, System.Int32, System.Int16>, System.Numerics.IMinMaxValue<System.Int16>, System.Numerics.ISignedNumber<System.Int16>, System.IBinaryIntegerParseAndFormatInfo<System.Int16>
---@field private ["System.Numerics.IAdditiveIdentity<System.Int16,System.Int16>.AdditiveIdentity"] System.Int16
---@field private ["System.Numerics.IBinaryNumber<System.Int16>.AllBitsSet"] System.Int16
---@field private ["System.Numerics.IMinMaxValue<System.Int16>.MinValue"] System.Int16
---@field private ["System.Numerics.IMinMaxValue<System.Int16>.MaxValue"] System.Int16
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Int16,System.Int16>.MultiplicativeIdentity"] System.Int16
---@field private ["System.Numerics.INumberBase<System.Int16>.One"] System.Int16
---@field private ["System.Numerics.INumberBase<System.Int16>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Int16>.Zero"] System.Int16
---@field private ["System.Numerics.ISignedNumber<System.Int16>.NegativeOne"] System.Int16
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.MaxValueDiv10"] System.Int16
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.OverflowMessage"] System.String
---@field private m_value System.Int16
---@field MaxValue System.Int16
---@field MinValue System.Int16
CS.System.Int16 = {}

---@nodiscard
---@overload fun(value: System.Int16): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.Int16.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.Int16): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Int16.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.Int16.GetHashCode() end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.Int16.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Int16.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.Int16
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Int16
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Int16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Int16
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Int16
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Int16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Int16
---@param s System.String
---@return System.Int16
function CS.System.Int16.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.Int16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.Int16
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.Int16
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Int16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.Int16
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int16
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int16
---@param s System.String
---@return System.Boolean
---@return System.Int16 # result
function CS.System.Int16.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.Int16.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Int16.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Int16.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Int16.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Int16.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Int16.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Int16.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Int16.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Int16.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Int16.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Int16.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Int16.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Int16.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Int16.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Int16.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Int16.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_CheckedAddition(left, right) end

---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.ValueTuple<System.Int16, System.Int16>
function CS.System.Int16.DivRem(left, right) end

---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.LeadingZeroCount(value) end

---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.PopCount(value) end

---@nodiscard
---@param value System.Int16
---@param rotateAmount System.Int32
---@return System.Int16
function CS.System.Int16.RotateLeft(value, rotateAmount) end

---@nodiscard
---@param value System.Int16
---@param rotateAmount System.Int32
---@return System.Int16
function CS.System.Int16.RotateRight(value, rotateAmount) end

---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Int16 # value
function CS.System.Int16.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Int16 # value
function CS.System.Int16.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Int16.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Int16.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Int16.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Int16.TryWriteLittleEndian(destination) end

---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsPow2(value) end

---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.Log2(value) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Boolean
function CS.System.Int16.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Boolean
function CS.System.Int16.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Boolean
function CS.System.Int16.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Boolean
function CS.System.Int16.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Boolean
function CS.System.Int16.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Boolean
function CS.System.Int16.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.op_Increment(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_CheckedMultiply(left, right) end

---@nodiscard
---@param value System.Int16
---@param min System.Int16
---@param max System.Int16
---@return System.Int16
function CS.System.Int16.Clamp(value, min, max) end

---@nodiscard
---@param value System.Int16
---@param sign System.Int16
---@return System.Int16
function CS.System.Int16.CopySign(value, sign) end

---@nodiscard
---@param x System.Int16
---@param y System.Int16
---@return System.Int16
function CS.System.Int16.Max(x, y) end

---@private
---@nodiscard
---@param x System.Int16
---@param y System.Int16
---@return System.Int16
function CS.System.Int16.MaxNumber(x, y) end

---@nodiscard
---@param x System.Int16
---@param y System.Int16
---@return System.Int16
function CS.System.Int16.Min(x, y) end

---@private
---@nodiscard
---@param x System.Int16
---@param y System.Int16
---@return System.Int16
function CS.System.Int16.MinNumber(x, y) end

---@nodiscard
---@param value System.Int16
---@return System.Int32
function CS.System.Int16.Sign(value) end

---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.Abs(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsComplexNumber(value) end

---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsFinite(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsInteger(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsNaN(value) end

---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsNegative(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsNormal(value) end

---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsOddInteger(value) end

---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsPositive(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Boolean
function CS.System.Int16.IsZero(value) end

---@nodiscard
---@param x System.Int16
---@param y System.Int16
---@return System.Int16
function CS.System.Int16.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Int16
---@param y System.Int16
---@return System.Int16
function CS.System.Int16.MaxMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.Int16
---@param y System.Int16
---@return System.Int16
function CS.System.Int16.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Int16
---@param y System.Int16
---@return System.Int16
function CS.System.Int16.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param value System.Int16
---@param shiftAmount System.Int32
---@return System.Int16
function CS.System.Int16.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Int16
---@param shiftAmount System.Int32
---@return System.Int16
function CS.System.Int16.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Int16
---@param shiftAmount System.Int32
---@return System.Int16
function CS.System.Int16.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Int16
function CS.System.Int16.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param left System.Int16
---@param right System.Int16
---@return System.Boolean
function CS.System.Int16.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.Int16
---@return System.Int16
function CS.System.Int16.MultiplyBy16(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int16
function CS.System.Int16.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int16
function CS.System.Int16.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int16
function CS.System.Int16.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int16 # result
function CS.System.Int16.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int16 # result
function CS.System.Int16.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int16 # result
function CS.System.Int16.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int16 # result
function CS.System.Int16.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int16 # result
function CS.System.Int16.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int16 # result
function CS.System.Int16.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int16
---@return System.Boolean
---@return TOther # result
function CS.System.Int16.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int16
---@return System.Boolean
---@return TOther # result
function CS.System.Int16.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int16
---@return System.Boolean
---@return TOther # result
function CS.System.Int16.TryConvertToTruncating(generic0, value) end

---@class System.Int32: System.ValueType, integer, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.Int32>, System.IEquatable<System.Int32>, System.Numerics.IBinaryInteger<System.Int32>, System.Numerics.IBinaryNumber<System.Int32>, System.Numerics.IBitwiseOperators<System.Int32, System.Int32, System.Int32>, System.Numerics.INumber<System.Int32>, System.Numerics.IComparisonOperators<System.Int32, System.Int32, System.Boolean>, System.Numerics.IEqualityOperators<System.Int32, System.Int32, System.Boolean>, System.Numerics.IModulusOperators<System.Int32, System.Int32, System.Int32>, System.Numerics.INumberBase<System.Int32>, System.Numerics.IAdditionOperators<System.Int32, System.Int32, System.Int32>, System.Numerics.IAdditiveIdentity<System.Int32, System.Int32>, System.Numerics.IDecrementOperators<System.Int32>, System.Numerics.IDivisionOperators<System.Int32, System.Int32, System.Int32>, System.Numerics.IIncrementOperators<System.Int32>, System.Numerics.IMultiplicativeIdentity<System.Int32, System.Int32>, System.Numerics.IMultiplyOperators<System.Int32, System.Int32, System.Int32>, System.ISpanParsable<System.Int32>, System.IParsable<System.Int32>, System.Numerics.ISubtractionOperators<System.Int32, System.Int32, System.Int32>, System.Numerics.IUnaryPlusOperators<System.Int32, System.Int32>, System.Numerics.IUnaryNegationOperators<System.Int32, System.Int32>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.Int32>, System.Numerics.IShiftOperators<System.Int32, System.Int32, System.Int32>, System.Numerics.IMinMaxValue<System.Int32>, System.Numerics.ISignedNumber<System.Int32>, System.IBinaryIntegerParseAndFormatInfo<System.Int32>
---@field private ["System.Numerics.IAdditiveIdentity<System.Int32,System.Int32>.AdditiveIdentity"] System.Int32
---@field private ["System.Numerics.IBinaryNumber<System.Int32>.AllBitsSet"] System.Int32
---@field private ["System.Numerics.IMinMaxValue<System.Int32>.MinValue"] System.Int32
---@field private ["System.Numerics.IMinMaxValue<System.Int32>.MaxValue"] System.Int32
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Int32,System.Int32>.MultiplicativeIdentity"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Int32>.One"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Int32>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Int32>.Zero"] System.Int32
---@field private ["System.Numerics.ISignedNumber<System.Int32>.NegativeOne"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.MaxValueDiv10"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.OverflowMessage"] System.String
---@field private m_value System.Int32
---@field MaxValue System.Int32
---@field MinValue System.Int32
CS.System.Int32 = {}

---@nodiscard
---@overload fun(value: System.Int32): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.Int32.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.Int32): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Int32.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.Int32.GetHashCode() end

---@nodiscard
---@overload fun(format: System.String): System.String
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.Int32.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Int32.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.Int32
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Int32
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Int32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Int32
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Int32
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Int32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Int32
---@param s System.String
---@return System.Int32
function CS.System.Int32.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.Int32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.Int32
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.Int32
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Int32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.Int32
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int32
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int32
---@param s System.String
---@return System.Boolean
---@return System.Int32 # result
function CS.System.Int32.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.Int32.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Int32.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Int32.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Int32.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Int32.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Int32.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Int32.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Int32.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Int32.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Int32.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Int32.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Int32.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Int32.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Int32.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Int32.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Int32.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_CheckedAddition(left, right) end

---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.ValueTuple<System.Int32, System.Int32>
function CS.System.Int32.DivRem(left, right) end

---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.LeadingZeroCount(value) end

---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.PopCount(value) end

---@nodiscard
---@param value System.Int32
---@param rotateAmount System.Int32
---@return System.Int32
function CS.System.Int32.RotateLeft(value, rotateAmount) end

---@nodiscard
---@param value System.Int32
---@param rotateAmount System.Int32
---@return System.Int32
function CS.System.Int32.RotateRight(value, rotateAmount) end

---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Int32 # value
function CS.System.Int32.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Int32 # value
function CS.System.Int32.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Int32.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Int32.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Int32.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Int32.TryWriteLittleEndian(destination) end

---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsPow2(value) end

---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.Log2(value) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Boolean
function CS.System.Int32.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Boolean
function CS.System.Int32.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Boolean
function CS.System.Int32.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Boolean
function CS.System.Int32.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Boolean
function CS.System.Int32.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Boolean
function CS.System.Int32.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.op_Increment(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_CheckedMultiply(left, right) end

---@nodiscard
---@param value System.Int32
---@param min System.Int32
---@param max System.Int32
---@return System.Int32
function CS.System.Int32.Clamp(value, min, max) end

---@nodiscard
---@param value System.Int32
---@param sign System.Int32
---@return System.Int32
function CS.System.Int32.CopySign(value, sign) end

---@nodiscard
---@param x System.Int32
---@param y System.Int32
---@return System.Int32
function CS.System.Int32.Max(x, y) end

---@private
---@nodiscard
---@param x System.Int32
---@param y System.Int32
---@return System.Int32
function CS.System.Int32.MaxNumber(x, y) end

---@nodiscard
---@param x System.Int32
---@param y System.Int32
---@return System.Int32
function CS.System.Int32.Min(x, y) end

---@private
---@nodiscard
---@param x System.Int32
---@param y System.Int32
---@return System.Int32
function CS.System.Int32.MinNumber(x, y) end

---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.Sign(value) end

---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.Abs(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsComplexNumber(value) end

---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsFinite(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsInteger(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsNaN(value) end

---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsNegative(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsNormal(value) end

---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsOddInteger(value) end

---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsPositive(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Boolean
function CS.System.Int32.IsZero(value) end

---@nodiscard
---@param x System.Int32
---@param y System.Int32
---@return System.Int32
function CS.System.Int32.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Int32
---@param y System.Int32
---@return System.Int32
function CS.System.Int32.MaxMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.Int32
---@param y System.Int32
---@return System.Int32
function CS.System.Int32.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Int32
---@param y System.Int32
---@return System.Int32
function CS.System.Int32.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param value System.Int32
---@param shiftAmount System.Int32
---@return System.Int32
function CS.System.Int32.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Int32
---@param shiftAmount System.Int32
---@return System.Int32
function CS.System.Int32.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Int32
---@param shiftAmount System.Int32
---@return System.Int32
function CS.System.Int32.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Int32
function CS.System.Int32.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param left System.Int32
---@param right System.Int32
---@return System.Boolean
function CS.System.Int32.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.Int32
---@return System.Int32
function CS.System.Int32.MultiplyBy16(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int32
function CS.System.Int32.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int32
function CS.System.Int32.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int32
function CS.System.Int32.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int32 # result
function CS.System.Int32.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int32 # result
function CS.System.Int32.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int32 # result
function CS.System.Int32.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int32 # result
function CS.System.Int32.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int32 # result
function CS.System.Int32.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int32 # result
function CS.System.Int32.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int32
---@return System.Boolean
---@return TOther # result
function CS.System.Int32.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int32
---@return System.Boolean
---@return TOther # result
function CS.System.Int32.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int32
---@return System.Boolean
---@return TOther # result
function CS.System.Int32.TryConvertToTruncating(generic0, value) end

---@class System.Int64: System.ValueType, integer, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.Int64>, System.IEquatable<System.Int64>, System.Numerics.IBinaryInteger<System.Int64>, System.Numerics.IBinaryNumber<System.Int64>, System.Numerics.IBitwiseOperators<System.Int64, System.Int64, System.Int64>, System.Numerics.INumber<System.Int64>, System.Numerics.IComparisonOperators<System.Int64, System.Int64, System.Boolean>, System.Numerics.IEqualityOperators<System.Int64, System.Int64, System.Boolean>, System.Numerics.IModulusOperators<System.Int64, System.Int64, System.Int64>, System.Numerics.INumberBase<System.Int64>, System.Numerics.IAdditionOperators<System.Int64, System.Int64, System.Int64>, System.Numerics.IAdditiveIdentity<System.Int64, System.Int64>, System.Numerics.IDecrementOperators<System.Int64>, System.Numerics.IDivisionOperators<System.Int64, System.Int64, System.Int64>, System.Numerics.IIncrementOperators<System.Int64>, System.Numerics.IMultiplicativeIdentity<System.Int64, System.Int64>, System.Numerics.IMultiplyOperators<System.Int64, System.Int64, System.Int64>, System.ISpanParsable<System.Int64>, System.IParsable<System.Int64>, System.Numerics.ISubtractionOperators<System.Int64, System.Int64, System.Int64>, System.Numerics.IUnaryPlusOperators<System.Int64, System.Int64>, System.Numerics.IUnaryNegationOperators<System.Int64, System.Int64>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.Int64>, System.Numerics.IShiftOperators<System.Int64, System.Int32, System.Int64>, System.Numerics.IMinMaxValue<System.Int64>, System.Numerics.ISignedNumber<System.Int64>, System.IBinaryIntegerParseAndFormatInfo<System.Int64>
---@field private ["System.Numerics.IAdditiveIdentity<System.Int64,System.Int64>.AdditiveIdentity"] System.Int64
---@field private ["System.Numerics.IBinaryNumber<System.Int64>.AllBitsSet"] System.Int64
---@field private ["System.Numerics.IMinMaxValue<System.Int64>.MinValue"] System.Int64
---@field private ["System.Numerics.IMinMaxValue<System.Int64>.MaxValue"] System.Int64
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Int64,System.Int64>.MultiplicativeIdentity"] System.Int64
---@field private ["System.Numerics.INumberBase<System.Int64>.One"] System.Int64
---@field private ["System.Numerics.INumberBase<System.Int64>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Int64>.Zero"] System.Int64
---@field private ["System.Numerics.ISignedNumber<System.Int64>.NegativeOne"] System.Int64
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.MaxValueDiv10"] System.Int64
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.OverflowMessage"] System.String
---@field private m_value System.Int64
---@field MaxValue System.Int64
---@field MinValue System.Int64
CS.System.Int64 = {}

---@nodiscard
---@overload fun(value: System.Int64): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.Int64.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.Int64): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Int64.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.Int64.GetHashCode() end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.Int64.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Int64.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.Int64
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Int64
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Int64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Int64
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Int64
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Int64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Int64
---@param s System.String
---@return System.Int64
function CS.System.Int64.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.Int64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.Int64
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.Int64
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Int64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.Int64
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int64
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Int64
---@param s System.String
---@return System.Boolean
---@return System.Int64 # result
function CS.System.Int64.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.Int64.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Int64.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Int64.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Int64.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Int64.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Int64.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Int64.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Int64.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Int64.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Int64.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Int64.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Int64.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Int64.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Int64.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Int64.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Int64.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_CheckedAddition(left, right) end

---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.ValueTuple<System.Int64, System.Int64>
function CS.System.Int64.DivRem(left, right) end

---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.LeadingZeroCount(value) end

---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.PopCount(value) end

---@nodiscard
---@param value System.Int64
---@param rotateAmount System.Int32
---@return System.Int64
function CS.System.Int64.RotateLeft(value, rotateAmount) end

---@nodiscard
---@param value System.Int64
---@param rotateAmount System.Int32
---@return System.Int64
function CS.System.Int64.RotateRight(value, rotateAmount) end

---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Int64 # value
function CS.System.Int64.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.Int64 # value
function CS.System.Int64.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Int64.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Int64.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Int64.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Int64.TryWriteLittleEndian(destination) end

---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsPow2(value) end

---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.Log2(value) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Boolean
function CS.System.Int64.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Boolean
function CS.System.Int64.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Boolean
function CS.System.Int64.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Boolean
function CS.System.Int64.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Boolean
function CS.System.Int64.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Boolean
function CS.System.Int64.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.op_Increment(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_CheckedMultiply(left, right) end

---@nodiscard
---@param value System.Int64
---@param min System.Int64
---@param max System.Int64
---@return System.Int64
function CS.System.Int64.Clamp(value, min, max) end

---@nodiscard
---@param value System.Int64
---@param sign System.Int64
---@return System.Int64
function CS.System.Int64.CopySign(value, sign) end

---@nodiscard
---@param x System.Int64
---@param y System.Int64
---@return System.Int64
function CS.System.Int64.Max(x, y) end

---@private
---@nodiscard
---@param x System.Int64
---@param y System.Int64
---@return System.Int64
function CS.System.Int64.MaxNumber(x, y) end

---@nodiscard
---@param x System.Int64
---@param y System.Int64
---@return System.Int64
function CS.System.Int64.Min(x, y) end

---@private
---@nodiscard
---@param x System.Int64
---@param y System.Int64
---@return System.Int64
function CS.System.Int64.MinNumber(x, y) end

---@nodiscard
---@param value System.Int64
---@return System.Int32
function CS.System.Int64.Sign(value) end

---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.Abs(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsComplexNumber(value) end

---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsFinite(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsInteger(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsNaN(value) end

---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsNegative(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsNormal(value) end

---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsOddInteger(value) end

---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsPositive(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Boolean
function CS.System.Int64.IsZero(value) end

---@nodiscard
---@param x System.Int64
---@param y System.Int64
---@return System.Int64
function CS.System.Int64.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Int64
---@param y System.Int64
---@return System.Int64
function CS.System.Int64.MaxMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.Int64
---@param y System.Int64
---@return System.Int64
function CS.System.Int64.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.Int64
---@param y System.Int64
---@return System.Int64
function CS.System.Int64.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param value System.Int64
---@param shiftAmount System.Int32
---@return System.Int64
function CS.System.Int64.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Int64
---@param shiftAmount System.Int32
---@return System.Int64
function CS.System.Int64.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.Int64
---@param shiftAmount System.Int32
---@return System.Int64
function CS.System.Int64.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Int64
function CS.System.Int64.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param left System.Int64
---@param right System.Int64
---@return System.Boolean
function CS.System.Int64.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.Int64
---@return System.Int64
function CS.System.Int64.MultiplyBy16(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int64
function CS.System.Int64.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int64
function CS.System.Int64.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Int64
function CS.System.Int64.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int64 # result
function CS.System.Int64.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int64 # result
function CS.System.Int64.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int64 # result
function CS.System.Int64.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int64 # result
function CS.System.Int64.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int64 # result
function CS.System.Int64.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Int64 # result
function CS.System.Int64.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int64
---@return System.Boolean
---@return TOther # result
function CS.System.Int64.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int64
---@return System.Boolean
---@return TOther # result
function CS.System.Int64.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Int64
---@return System.Boolean
---@return TOther # result
function CS.System.Int64.TryConvertToTruncating(generic0, value) end

---@class System.Math: System.Object
---@field private RoundPower10Double System.ReadOnlySpan<System.Double>
---@field E System.Double
---@field PI System.Double
---@field Tau System.Double
CS.System.Math = {}

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Acos(d) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Acosh(d) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Asin(d) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Asinh(d) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Atan(d) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Atanh(d) end

---@nodiscard
---@param y System.Double
---@param x System.Double
---@return System.Double
function CS.System.Math.Atan2(y, x) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Cbrt(d) end

---@nodiscard
---@overload fun(d: System.Decimal): System.Decimal
---@param a System.Double
---@return System.Double
function CS.System.Math.Ceiling(a) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Cos(d) end

---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Math.Cosh(value) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Exp(d) end

---@nodiscard
---@overload fun(d: System.Decimal): System.Decimal
---@param d System.Double
---@return System.Double
function CS.System.Math.Floor(d) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@param z System.Double
---@return System.Double
function CS.System.Math.FusedMultiplyAdd(x, y, z) end

---@nodiscard
---@overload fun(a: System.Double, newBase: System.Double): System.Double
---@param d System.Double
---@return System.Double
function CS.System.Math.Log(d) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Math.Log2(x) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Log10(d) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Math.Pow(x, y) end

---@nodiscard
---@param a System.Double
---@return System.Double
function CS.System.Math.Sin(a) end

---@nodiscard
---@param x System.Double
---@return System.ValueTuple<System.Double, System.Double>
function CS.System.Math.SinCos(x) end

---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Math.Sinh(value) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.Sqrt(d) end

---@nodiscard
---@param a System.Double
---@return System.Double
function CS.System.Math.Tan(a) end

---@nodiscard
---@param value System.Double
---@return System.Double
function CS.System.Math.Tanh(value) end

---@private
---@nodiscard
---@param x System.Double
---@param intptr userdata
---@return System.Double
function CS.System.Math.ModF(x, intptr) end

---@private
---@param x System.Double
---@param sin userdata
---@param cos userdata
function CS.System.Math.SinCos(x, sin, cos) end

---@nodiscard
---@overload fun(value: System.Int32): System.Int32
---@overload fun(value: System.Int64): System.Int64
---@overload fun(value: System.IntPtr): System.IntPtr
---@overload fun(value: System.SByte): System.SByte
---@overload fun(value: System.Decimal): System.Decimal
---@overload fun(value: System.Double): System.Double
---@overload fun(value: System.Single): System.Single
---@param value System.Int16
---@return System.Int16
function CS.System.Math.Abs(value) end

---@package
function CS.System.Math.ThrowNegateTwosCompOverflow() end

---@nodiscard
---@overload fun(a: System.UInt64, b: System.UInt64): System.UInt64, System.UInt64
---@overload fun(a: System.Int64, b: System.Int64): System.Int64, System.Int64
---@param a System.Int32
---@param b System.Int32
---@return System.Int64
function CS.System.Math.BigMul(a, b) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Math.BitDecrement(x) end

---@nodiscard
---@param x System.Double
---@return System.Double
function CS.System.Math.BitIncrement(x) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Math.CopySign(x, y) end

---@nodiscard
---@overload fun(left: System.Byte, right: System.Byte): System.ValueTuple<System.Byte, System.Byte>
---@overload fun(left: System.Int16, right: System.Int16): System.ValueTuple<System.Int16, System.Int16>
---@overload fun(left: System.UInt16, right: System.UInt16): System.ValueTuple<System.UInt16, System.UInt16>
---@overload fun(left: System.Int32, right: System.Int32): System.ValueTuple<System.Int32, System.Int32>
---@overload fun(left: System.UInt32, right: System.UInt32): System.ValueTuple<System.UInt32, System.UInt32>
---@overload fun(left: System.Int64, right: System.Int64): System.ValueTuple<System.Int64, System.Int64>
---@overload fun(left: System.UInt64, right: System.UInt64): System.ValueTuple<System.UInt64, System.UInt64>
---@overload fun(left: System.IntPtr, right: System.IntPtr): System.ValueTuple<System.IntPtr, System.IntPtr>
---@overload fun(left: System.UIntPtr, right: System.UIntPtr): System.ValueTuple<System.UIntPtr, System.UIntPtr>
---@overload fun(a: System.Int32, b: System.Int32): System.Int32, System.Int32
---@overload fun(a: System.Int64, b: System.Int64): System.Int64, System.Int64
---@param left System.SByte
---@param right System.SByte
---@return System.ValueTuple<System.SByte, System.SByte>
function CS.System.Math.DivRem(left, right) end

---@nodiscard
---@overload fun(value: System.Decimal, min: System.Decimal, max: System.Decimal): System.Decimal
---@overload fun(value: System.Double, min: System.Double, max: System.Double): System.Double
---@overload fun(value: System.Int16, min: System.Int16, max: System.Int16): System.Int16
---@overload fun(value: System.Int32, min: System.Int32, max: System.Int32): System.Int32
---@overload fun(value: System.Int64, min: System.Int64, max: System.Int64): System.Int64
---@overload fun(value: System.IntPtr, min: System.IntPtr, max: System.IntPtr): System.IntPtr
---@overload fun(value: System.SByte, min: System.SByte, max: System.SByte): System.SByte
---@overload fun(value: System.Single, min: System.Single, max: System.Single): System.Single
---@overload fun(value: System.UInt16, min: System.UInt16, max: System.UInt16): System.UInt16
---@overload fun(value: System.UInt32, min: System.UInt32, max: System.UInt32): System.UInt32
---@overload fun(value: System.UInt64, min: System.UInt64, max: System.UInt64): System.UInt64
---@overload fun(value: System.UIntPtr, min: System.UIntPtr, max: System.UIntPtr): System.UIntPtr
---@param value System.Byte
---@param min System.Byte
---@param max System.Byte
---@return System.Byte
function CS.System.Math.Clamp(value, min, max) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Math.IEEERemainder(x, y) end

---@nodiscard
---@param x System.Double
---@return System.Int32
function CS.System.Math.ILogB(x) end

---@nodiscard
---@overload fun(val1: System.Decimal, val2: System.Decimal): System.Decimal
---@overload fun(val1: System.Double, val2: System.Double): System.Double
---@overload fun(val1: System.Int16, val2: System.Int16): System.Int16
---@overload fun(val1: System.Int32, val2: System.Int32): System.Int32
---@overload fun(val1: System.Int64, val2: System.Int64): System.Int64
---@overload fun(val1: System.IntPtr, val2: System.IntPtr): System.IntPtr
---@overload fun(val1: System.SByte, val2: System.SByte): System.SByte
---@overload fun(val1: System.Single, val2: System.Single): System.Single
---@overload fun(val1: System.UInt16, val2: System.UInt16): System.UInt16
---@overload fun(val1: System.UInt32, val2: System.UInt32): System.UInt32
---@overload fun(val1: System.UInt64, val2: System.UInt64): System.UInt64
---@overload fun(val1: System.UIntPtr, val2: System.UIntPtr): System.UIntPtr
---@param val1 System.Byte
---@param val2 System.Byte
---@return System.Byte
function CS.System.Math.Max(val1, val2) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Math.MaxMagnitude(x, y) end

---@nodiscard
---@overload fun(val1: System.Decimal, val2: System.Decimal): System.Decimal
---@overload fun(val1: System.Double, val2: System.Double): System.Double
---@overload fun(val1: System.Int16, val2: System.Int16): System.Int16
---@overload fun(val1: System.Int32, val2: System.Int32): System.Int32
---@overload fun(val1: System.Int64, val2: System.Int64): System.Int64
---@overload fun(val1: System.IntPtr, val2: System.IntPtr): System.IntPtr
---@overload fun(val1: System.SByte, val2: System.SByte): System.SByte
---@overload fun(val1: System.Single, val2: System.Single): System.Single
---@overload fun(val1: System.UInt16, val2: System.UInt16): System.UInt16
---@overload fun(val1: System.UInt32, val2: System.UInt32): System.UInt32
---@overload fun(val1: System.UInt64, val2: System.UInt64): System.UInt64
---@overload fun(val1: System.UIntPtr, val2: System.UIntPtr): System.UIntPtr
---@param val1 System.Byte
---@param val2 System.Byte
---@return System.Byte
function CS.System.Math.Min(val1, val2) end

---@nodiscard
---@param x System.Double
---@param y System.Double
---@return System.Double
function CS.System.Math.MinMagnitude(x, y) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.ReciprocalEstimate(d) end

---@nodiscard
---@param d System.Double
---@return System.Double
function CS.System.Math.ReciprocalSqrtEstimate(d) end

---@nodiscard
---@overload fun(a: System.Double): System.Double
---@overload fun(d: System.Decimal, decimals: System.Int32): System.Decimal
---@overload fun(d: System.Decimal, mode: System.MidpointRounding): System.Decimal
---@overload fun(value: System.Double, digits: System.Int32): System.Double
---@overload fun(value: System.Double, mode: System.MidpointRounding): System.Double
---@overload fun(d: System.Decimal, decimals: System.Int32, mode: System.MidpointRounding): System.Decimal
---@overload fun(value: System.Double, digits: System.Int32, mode: System.MidpointRounding): System.Double
---@param d System.Decimal
---@return System.Decimal
function CS.System.Math.Round(d) end

---@nodiscard
---@overload fun(value: System.Double): System.Int32
---@overload fun(value: System.Int16): System.Int32
---@overload fun(value: System.Int32): System.Int32
---@overload fun(value: System.Int64): System.Int32
---@overload fun(value: System.IntPtr): System.Int32
---@overload fun(value: System.SByte): System.Int32
---@overload fun(value: System.Single): System.Int32
---@param value System.Decimal
---@return System.Int32
function CS.System.Math.Sign(value) end

---@nodiscard
---@overload fun(d: System.Double): System.Double
---@param d System.Decimal
---@return System.Decimal
function CS.System.Math.Truncate(d) end

---@nodiscard
---@param x System.Double
---@param n System.Int32
---@return System.Double
function CS.System.Math.ScaleB(x, n) end

---@package
---@generic T
---@param generic0 userdata
---@param min T
---@param max T
function CS.System.Math.ThrowMinMaxException(generic0, min, max) end

---@class System.MathF: System.Object
---@field private RoundPower10Single System.ReadOnlySpan<System.Single>
---@field E System.Single
---@field PI System.Single
---@field Tau System.Single
CS.System.MathF = {}

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Acos(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Acosh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Asin(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Asinh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Atan(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Atanh(x) end

---@nodiscard
---@param y System.Single
---@param x System.Single
---@return System.Single
function CS.System.MathF.Atan2(y, x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Cbrt(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Ceiling(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Cos(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Cosh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Exp(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Floor(x) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@param z System.Single
---@return System.Single
function CS.System.MathF.FusedMultiplyAdd(x, y, z) end

---@nodiscard
---@overload fun(x: System.Single, y: System.Single): System.Single
---@param x System.Single
---@return System.Single
function CS.System.MathF.Log(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Log2(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Log10(x) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.MathF.Pow(x, y) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Sin(x) end

---@nodiscard
---@param x System.Single
---@return System.ValueTuple<System.Single, System.Single>
function CS.System.MathF.SinCos(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Sinh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Sqrt(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Tan(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Tanh(x) end

---@private
---@nodiscard
---@param x System.Single
---@param intptr userdata
---@return System.Single
function CS.System.MathF.ModF(x, intptr) end

---@private
---@param x System.Single
---@param sin userdata
---@param cos userdata
function CS.System.MathF.SinCos(x, sin, cos) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Abs(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.BitDecrement(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.BitIncrement(x) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.MathF.CopySign(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.MathF.IEEERemainder(x, y) end

---@nodiscard
---@param x System.Single
---@return System.Int32
function CS.System.MathF.ILogB(x) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.MathF.Max(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.MathF.MaxMagnitude(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.MathF.Min(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.MathF.MinMagnitude(x, y) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.ReciprocalEstimate(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.ReciprocalSqrtEstimate(x) end

---@nodiscard
---@overload fun(x: System.Single, digits: System.Int32): System.Single
---@overload fun(x: System.Single, mode: System.MidpointRounding): System.Single
---@overload fun(x: System.Single, digits: System.Int32, mode: System.MidpointRounding): System.Single
---@param x System.Single
---@return System.Single
function CS.System.MathF.Round(x) end

---@nodiscard
---@param x System.Single
---@return System.Int32
function CS.System.MathF.Sign(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.MathF.Truncate(x) end

---@nodiscard
---@param x System.Single
---@param n System.Int32
---@return System.Single
function CS.System.MathF.ScaleB(x, n) end

---@alias System.MulticastDelegate fun()

---@class System.Object
---@overload fun(): System.Object
CS.System.Object = {}

---@nodiscard
---@return System.Type
function CS.System.Object.GetType() end

---@protected
---@nodiscard
---@return System.Object
function CS.System.Object.MemberwiseClone() end

---@protected
function CS.System.Object.Finalize() end

---@nodiscard
---@return System.String
function CS.System.Object.ToString() end

---@nodiscard
---@overload fun(objA: System.Object, objB: System.Object): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Object.Equals(obj) end

---@nodiscard
---@param objA System.Object
---@param objB System.Object
---@return System.Boolean
function CS.System.Object.ReferenceEquals(objA, objB) end

---@nodiscard
---@return System.Int32
function CS.System.Object.GetHashCode() end

---@return System.Object
function CS.System.Object.__new() end

---@class System.SByte: System.ValueType, integer, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.SByte>, System.IEquatable<System.SByte>, System.Numerics.IBinaryInteger<System.SByte>, System.Numerics.IBinaryNumber<System.SByte>, System.Numerics.IBitwiseOperators<System.SByte, System.SByte, System.SByte>, System.Numerics.INumber<System.SByte>, System.Numerics.IComparisonOperators<System.SByte, System.SByte, System.Boolean>, System.Numerics.IEqualityOperators<System.SByte, System.SByte, System.Boolean>, System.Numerics.IModulusOperators<System.SByte, System.SByte, System.SByte>, System.Numerics.INumberBase<System.SByte>, System.Numerics.IAdditionOperators<System.SByte, System.SByte, System.SByte>, System.Numerics.IAdditiveIdentity<System.SByte, System.SByte>, System.Numerics.IDecrementOperators<System.SByte>, System.Numerics.IDivisionOperators<System.SByte, System.SByte, System.SByte>, System.Numerics.IIncrementOperators<System.SByte>, System.Numerics.IMultiplicativeIdentity<System.SByte, System.SByte>, System.Numerics.IMultiplyOperators<System.SByte, System.SByte, System.SByte>, System.ISpanParsable<System.SByte>, System.IParsable<System.SByte>, System.Numerics.ISubtractionOperators<System.SByte, System.SByte, System.SByte>, System.Numerics.IUnaryPlusOperators<System.SByte, System.SByte>, System.Numerics.IUnaryNegationOperators<System.SByte, System.SByte>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.SByte>, System.Numerics.IShiftOperators<System.SByte, System.Int32, System.SByte>, System.Numerics.IMinMaxValue<System.SByte>, System.Numerics.ISignedNumber<System.SByte>, System.IBinaryIntegerParseAndFormatInfo<System.SByte>
---@field private ["System.Numerics.IAdditiveIdentity<System.SByte,System.SByte>.AdditiveIdentity"] System.SByte
---@field private ["System.Numerics.IBinaryNumber<System.SByte>.AllBitsSet"] System.SByte
---@field private ["System.Numerics.IMinMaxValue<System.SByte>.MinValue"] System.SByte
---@field private ["System.Numerics.IMinMaxValue<System.SByte>.MaxValue"] System.SByte
---@field private ["System.Numerics.IMultiplicativeIdentity<System.SByte,System.SByte>.MultiplicativeIdentity"] System.SByte
---@field private ["System.Numerics.INumberBase<System.SByte>.One"] System.SByte
---@field private ["System.Numerics.INumberBase<System.SByte>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.SByte>.Zero"] System.SByte
---@field private ["System.Numerics.ISignedNumber<System.SByte>.NegativeOne"] System.SByte
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.MaxValueDiv10"] System.SByte
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.OverflowMessage"] System.String
---@field private m_value System.SByte
---@field MaxValue System.SByte
---@field MinValue System.SByte
CS.System.SByte = {}

---@nodiscard
---@overload fun(value: System.SByte): System.Int32
---@param obj System.Object
---@return System.Int32
function CS.System.SByte.CompareTo(obj) end

---@nodiscard
---@overload fun(obj: System.SByte): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.SByte.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.SByte.GetHashCode() end

---@nodiscard
---@overload fun(format: System.String): System.String
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.SByte.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.SByte.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.SByte
---@overload fun(s: System.String, provider: System.IFormatProvider): System.SByte
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.SByte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.SByte
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.SByte
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.SByte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.SByte
---@param s System.String
---@return System.SByte
function CS.System.SByte.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.SByte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.SByte
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.SByte
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.SByte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.SByte
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.SByte
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.SByte
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.SByte
---@param s System.String
---@return System.Boolean
---@return System.SByte # result
function CS.System.SByte.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.SByte.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.SByte.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.SByte.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.SByte.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.SByte.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.SByte.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.SByte.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.SByte.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.SByte.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.SByte.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.SByte.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.SByte.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.SByte.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.SByte.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.SByte.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.SByte.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_CheckedAddition(left, right) end

---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.ValueTuple<System.SByte, System.SByte>
function CS.System.SByte.DivRem(left, right) end

---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.LeadingZeroCount(value) end

---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.PopCount(value) end

---@nodiscard
---@param value System.SByte
---@param rotateAmount System.Int32
---@return System.SByte
function CS.System.SByte.RotateLeft(value, rotateAmount) end

---@nodiscard
---@param value System.SByte
---@param rotateAmount System.Int32
---@return System.SByte
function CS.System.SByte.RotateRight(value, rotateAmount) end

---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.SByte # value
function CS.System.SByte.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.SByte # value
function CS.System.SByte.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.SByte.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.SByte.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.SByte.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.SByte.TryWriteLittleEndian(destination) end

---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsPow2(value) end

---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.Log2(value) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.Boolean
function CS.System.SByte.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.Boolean
function CS.System.SByte.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.Boolean
function CS.System.SByte.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.Boolean
function CS.System.SByte.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.Boolean
function CS.System.SByte.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.Boolean
function CS.System.SByte.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.op_Increment(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_CheckedMultiply(left, right) end

---@nodiscard
---@param value System.SByte
---@param min System.SByte
---@param max System.SByte
---@return System.SByte
function CS.System.SByte.Clamp(value, min, max) end

---@nodiscard
---@param value System.SByte
---@param sign System.SByte
---@return System.SByte
function CS.System.SByte.CopySign(value, sign) end

---@nodiscard
---@param x System.SByte
---@param y System.SByte
---@return System.SByte
function CS.System.SByte.Max(x, y) end

---@private
---@nodiscard
---@param x System.SByte
---@param y System.SByte
---@return System.SByte
function CS.System.SByte.MaxNumber(x, y) end

---@nodiscard
---@param x System.SByte
---@param y System.SByte
---@return System.SByte
function CS.System.SByte.Min(x, y) end

---@private
---@nodiscard
---@param x System.SByte
---@param y System.SByte
---@return System.SByte
function CS.System.SByte.MinNumber(x, y) end

---@nodiscard
---@param value System.SByte
---@return System.Int32
function CS.System.SByte.Sign(value) end

---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.Abs(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsComplexNumber(value) end

---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsFinite(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsNaN(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsInteger(value) end

---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsNegative(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsNormal(value) end

---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsOddInteger(value) end

---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsPositive(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.Boolean
function CS.System.SByte.IsZero(value) end

---@nodiscard
---@param x System.SByte
---@param y System.SByte
---@return System.SByte
function CS.System.SByte.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.SByte
---@param y System.SByte
---@return System.SByte
function CS.System.SByte.MaxMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.SByte
---@param y System.SByte
---@return System.SByte
function CS.System.SByte.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.SByte
---@param y System.SByte
---@return System.SByte
function CS.System.SByte.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param value System.SByte
---@param shiftAmount System.Int32
---@return System.SByte
function CS.System.SByte.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.SByte
---@param shiftAmount System.Int32
---@return System.SByte
function CS.System.SByte.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.SByte
---@param shiftAmount System.Int32
---@return System.SByte
function CS.System.SByte.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.SByte
function CS.System.SByte.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param left System.SByte
---@param right System.SByte
---@return System.Boolean
function CS.System.SByte.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.SByte
---@return System.SByte
function CS.System.SByte.MultiplyBy16(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.SByte
function CS.System.SByte.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.SByte
function CS.System.SByte.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.SByte
function CS.System.SByte.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.SByte # result
function CS.System.SByte.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.SByte # result
function CS.System.SByte.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.SByte # result
function CS.System.SByte.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.SByte # result
function CS.System.SByte.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.SByte # result
function CS.System.SByte.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.SByte # result
function CS.System.SByte.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.SByte
---@return System.Boolean
---@return TOther # result
function CS.System.SByte.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.SByte
---@return System.Boolean
---@return TOther # result
function CS.System.SByte.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.SByte
---@return System.Boolean
---@return TOther # result
function CS.System.SByte.TryConvertToTruncating(generic0, value) end

---@class System.Single: System.ValueType, number, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.Single>, System.IEquatable<System.Single>, System.Numerics.IBinaryFloatingPointIeee754<System.Single>, System.Numerics.IBinaryNumber<System.Single>, System.Numerics.IBitwiseOperators<System.Single, System.Single, System.Single>, System.Numerics.INumber<System.Single>, System.Numerics.IComparisonOperators<System.Single, System.Single, System.Boolean>, System.Numerics.IEqualityOperators<System.Single, System.Single, System.Boolean>, System.Numerics.IModulusOperators<System.Single, System.Single, System.Single>, System.Numerics.INumberBase<System.Single>, System.Numerics.IAdditionOperators<System.Single, System.Single, System.Single>, System.Numerics.IAdditiveIdentity<System.Single, System.Single>, System.Numerics.IDecrementOperators<System.Single>, System.Numerics.IDivisionOperators<System.Single, System.Single, System.Single>, System.Numerics.IIncrementOperators<System.Single>, System.Numerics.IMultiplicativeIdentity<System.Single, System.Single>, System.Numerics.IMultiplyOperators<System.Single, System.Single, System.Single>, System.ISpanParsable<System.Single>, System.IParsable<System.Single>, System.Numerics.ISubtractionOperators<System.Single, System.Single, System.Single>, System.Numerics.IUnaryPlusOperators<System.Single, System.Single>, System.Numerics.IUnaryNegationOperators<System.Single, System.Single>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.Single>, System.Numerics.IFloatingPointIeee754<System.Single>, System.Numerics.IExponentialFunctions<System.Single>, System.Numerics.IFloatingPointConstants<System.Single>, System.Numerics.IFloatingPoint<System.Single>, System.Numerics.ISignedNumber<System.Single>, System.Numerics.IHyperbolicFunctions<System.Single>, System.Numerics.ILogarithmicFunctions<System.Single>, System.Numerics.IPowerFunctions<System.Single>, System.Numerics.IRootFunctions<System.Single>, System.Numerics.ITrigonometricFunctions<System.Single>, System.Numerics.IMinMaxValue<System.Single>, System.IBinaryFloatParseAndFormatInfo<System.Single>
---@field package BiasedExponent System.Byte
---@field package Exponent System.SByte
---@field package Significand System.UInt32
---@field package TrailingSignificand System.UInt32
---@field private ["System.Numerics.IAdditiveIdentity<System.Single,System.Single>.AdditiveIdentity"] System.Single
---@field private ["System.Numerics.IBinaryNumber<System.Single>.AllBitsSet"] System.Single
---@field private ["System.Numerics.IFloatingPointConstants<System.Single>.E"] System.Single
---@field private ["System.Numerics.IFloatingPointConstants<System.Single>.Pi"] System.Single
---@field private ["System.Numerics.IFloatingPointConstants<System.Single>.Tau"] System.Single
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.Epsilon"] System.Single
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.NaN"] System.Single
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.NegativeInfinity"] System.Single
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.NegativeZero"] System.Single
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.PositiveInfinity"] System.Single
---@field private ["System.Numerics.IMinMaxValue<System.Single>.MinValue"] System.Single
---@field private ["System.Numerics.IMinMaxValue<System.Single>.MaxValue"] System.Single
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Single,System.Single>.MultiplicativeIdentity"] System.Single
---@field private ["System.Numerics.INumberBase<System.Single>.One"] System.Single
---@field private ["System.Numerics.INumberBase<System.Single>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.Single>.Zero"] System.Single
---@field private ["System.Numerics.ISignedNumber<System.Single>.NegativeOne"] System.Single
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.NumberBufferLength"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.ZeroBits"] System.UInt64
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.InfinityBits"] System.UInt64
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.NormalMantissaMask"] System.UInt64
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.DenormalMantissaMask"] System.UInt64
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MinBinaryExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxBinaryExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MinDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.ExponentBias"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.ExponentBits"] System.UInt16
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.OverflowDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.InfinityExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.NormalMantissaBits"] System.UInt16
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.DenormalMantissaBits"] System.UInt16
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MinFastFloatDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxFastFloatDecimalExponent"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MinExponentRoundToEven"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxExponentRoundToEven"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxExponentFastPath"] System.Int32
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxMantissaFastPath"] System.UInt64
---@field private m_value System.Single
---@field MinValue System.Single
---@field MaxValue System.Single
---@field Epsilon System.Single
---@field NegativeInfinity System.Single
---@field PositiveInfinity System.Single
---@field NaN System.Single
---@field NegativeZero System.Single
---@field E System.Single
---@field Pi System.Single
---@field Tau System.Single
CS.System.Single = {}

---@package
---@nodiscard
---@param bits System.UInt32
---@return System.Byte
function CS.System.Single.ExtractBiasedExponentFromBits(bits) end

---@package
---@nodiscard
---@param bits System.UInt32
---@return System.UInt32
function CS.System.Single.ExtractTrailingSignificandFromBits(bits) end

---@nodiscard
---@param f System.Single
---@return System.Boolean
function CS.System.Single.IsFinite(f) end

---@nodiscard
---@param f System.Single
---@return System.Boolean
function CS.System.Single.IsInfinity(f) end

---@nodiscard
---@param f System.Single
---@return System.Boolean
function CS.System.Single.IsNaN(f) end

---@nodiscard
---@param f System.Single
---@return System.Boolean
function CS.System.Single.IsNegative(f) end

---@nodiscard
---@param f System.Single
---@return System.Boolean
function CS.System.Single.IsNegativeInfinity(f) end

---@nodiscard
---@param f System.Single
---@return System.Boolean
function CS.System.Single.IsNormal(f) end

---@nodiscard
---@param f System.Single
---@return System.Boolean
function CS.System.Single.IsPositiveInfinity(f) end

---@nodiscard
---@param f System.Single
---@return System.Boolean
function CS.System.Single.IsSubnormal(f) end

---@nodiscard
---@overload fun(value: System.Single): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.Single.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.Single): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.Single.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.Single.GetHashCode() end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.Single.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Single.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.Single
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Single
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Single
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Single
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Single
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Single
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.Single
---@param s System.String
---@return System.Single
function CS.System.Single.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.Single
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.Single
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.Single
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Single
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.Single
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Single
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Single
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.Single
---@param s System.String
---@return System.Boolean
---@return System.Single # result
function CS.System.Single.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.Single.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.Single.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.Single.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.Single.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.Single.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.Single.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.Single.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.Single.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.Single.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.Single.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.Single.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.Single.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.Single.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.Single.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.Single.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.Single.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.op_Addition(left, right) end

---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsPow2(value) end

---@nodiscard
---@param value System.Single
---@return System.Single
function CS.System.Single.Log2(value) end

---@private
---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Single
function CS.System.Single.op_OnesComplement(value) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Single
function CS.System.Single.op_Decrement(value) end

---@private
---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.op_Division(left, right) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Exp(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.ExpM1(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Exp2(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Exp2M1(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Exp10(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Exp10M1(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Ceiling(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Floor(x) end

---@nodiscard
---@overload fun(x: System.Single, digits: System.Int32): System.Single
---@overload fun(x: System.Single, mode: System.MidpointRounding): System.Single
---@overload fun(x: System.Single, digits: System.Int32, mode: System.MidpointRounding): System.Single
---@param x System.Single
---@return System.Single
function CS.System.Single.Round(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Truncate(x) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Single.GetExponentByteCount() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Single.GetExponentShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Single.GetSignificandByteCount() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.Single.GetSignificandBitLength() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Single.TryWriteExponentBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Single.TryWriteExponentLittleEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Single.TryWriteSignificandBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Single.TryWriteSignificandLittleEndian(destination) end

---@nodiscard
---@param y System.Single
---@param x System.Single
---@return System.Single
function CS.System.Single.Atan2(y, x) end

---@nodiscard
---@param y System.Single
---@param x System.Single
---@return System.Single
function CS.System.Single.Atan2Pi(y, x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.BitDecrement(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.BitIncrement(x) end

---@nodiscard
---@param left System.Single
---@param right System.Single
---@param addend System.Single
---@return System.Single
function CS.System.Single.FusedMultiplyAdd(left, right, addend) end

---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.Ieee754Remainder(left, right) end

---@nodiscard
---@param x System.Single
---@return System.Int32
function CS.System.Single.ILogB(x) end

---@nodiscard
---@param value1 System.Single
---@param value2 System.Single
---@param amount System.Single
---@return System.Single
function CS.System.Single.Lerp(value1, value2, amount) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.ReciprocalEstimate(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.ReciprocalSqrtEstimate(x) end

---@nodiscard
---@param x System.Single
---@param n System.Int32
---@return System.Single
function CS.System.Single.ScaleB(x, n) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Acosh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Asinh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Atanh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Cosh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Sinh(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Tanh(x) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Single
function CS.System.Single.op_Increment(value) end

---@nodiscard
---@overload fun(x: System.Single, newBase: System.Single): System.Single
---@param x System.Single
---@return System.Single
function CS.System.Single.Log(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.LogP1(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Log10(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Log2P1(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Log10P1(x) end

---@private
---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.op_Multiply(left, right) end

---@nodiscard
---@param value System.Single
---@param min System.Single
---@param max System.Single
---@return System.Single
function CS.System.Single.Clamp(value, min, max) end

---@nodiscard
---@param value System.Single
---@param sign System.Single
---@return System.Single
function CS.System.Single.CopySign(value, sign) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.Max(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.MaxNumber(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.Min(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.MinNumber(x, y) end

---@nodiscard
---@param value System.Single
---@return System.Int32
function CS.System.Single.Sign(value) end

---@nodiscard
---@param value System.Single
---@return System.Single
function CS.System.Single.Abs(value) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsComplexNumber(value) end

---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsImaginaryNumber(value) end

---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsInteger(value) end

---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsOddInteger(value) end

---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsPositive(value) end

---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Boolean
function CS.System.Single.IsZero(value) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.MaxMagnitude(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.MaxMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.MinMagnitude(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.MinMagnitudeNumber(x, y) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.Pow(x, y) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Cbrt(x) end

---@nodiscard
---@param x System.Single
---@param y System.Single
---@return System.Single
function CS.System.Single.Hypot(x, y) end

---@nodiscard
---@param x System.Single
---@param n System.Int32
---@return System.Single
function CS.System.Single.RootN(x, n) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Sqrt(x) end

---@private
---@nodiscard
---@param left System.Single
---@param right System.Single
---@return System.Single
function CS.System.Single.op_Subtraction(left, right) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Acos(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.AcosPi(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Asin(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.AsinPi(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Atan(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.AtanPi(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Cos(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.CosPi(x) end

---@nodiscard
---@param degrees System.Single
---@return System.Single
function CS.System.Single.DegreesToRadians(degrees) end

---@nodiscard
---@param radians System.Single
---@return System.Single
function CS.System.Single.RadiansToDegrees(radians) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Sin(x) end

---@nodiscard
---@param x System.Single
---@return System.ValueTuple<System.Single, System.Single>
function CS.System.Single.SinCos(x) end

---@nodiscard
---@param x System.Single
---@return System.ValueTuple<System.Single, System.Single>
function CS.System.Single.SinCosPi(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.SinPi(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.Tan(x) end

---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.TanPi(x) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Single
function CS.System.Single.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.Single
---@return System.Single
function CS.System.Single.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param bits System.UInt64
---@return System.Single
function CS.System.Single.BitsToFloat(bits) end

---@private
---@nodiscard
---@param value System.Single
---@return System.UInt64
function CS.System.Single.FloatToBits(value) end

---@private
---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.CosForIntervalPiBy4(x) end

---@private
---@nodiscard
---@param x System.Single
---@return System.Single
function CS.System.Single.SinForIntervalPiBy4(x) end

---@private
---@nodiscard
---@param x System.Single
---@param isReciprocal System.Boolean
---@return System.Single
function CS.System.Single.TanForIntervalPiBy4(x, isReciprocal) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Single
function CS.System.Single.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Single
function CS.System.Single.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Single
function CS.System.Single.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Single # result
function CS.System.Single.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Single # result
function CS.System.Single.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Single # result
function CS.System.Single.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.Single # result
function CS.System.Single.TryConvertFrom(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Single
---@return System.Boolean
---@return TOther # result
function CS.System.Single.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Single
---@return System.Boolean
---@return TOther # result
function CS.System.Single.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Single
---@return System.Boolean
---@return TOther # result
function CS.System.Single.TryConvertToTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.Single
---@return System.Boolean
---@return TOther # result
function CS.System.Single.TryConvertTo(generic0, value) end

---@class System.String: System.Object, string, System.IComparable, System.Collections.IEnumerable, System.IConvertible, System.Collections.Generic.IEnumerable<System.Char>, System.IComparable<System.String>, System.IEquatable<System.String>, System.ICloneable, System.ISpanParsable<System.String>, System.IParsable<System.String>
---@field Length System.Int32
---@field private _stringLength System.Int32
---@field private _firstChar System.Char
---@field Empty System.String
---@field [System.Int32] System.Char
---@overload fun(value: System.Char[]): System.String
---@overload fun(value: userdata): System.String
---@overload fun(value: userdata): System.String
---@overload fun(value: System.ReadOnlySpan<System.Char>): System.String
---@overload fun(c: System.Char, count: System.Int32): System.String
---@overload fun(value: System.Char[], startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(value: userdata, startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(value: userdata, startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(value: userdata, startIndex: System.Int32, length: System.Int32, enc: System.Text.Encoding): System.String
CS.System.String = {}

---@package
---@nodiscard
---@param length System.Int32
---@return System.String
function CS.System.String.FastAllocateString(length) end

---@package
---@param data System.Byte
function CS.System.String.SetTrailByte(data) end

---@package
---@nodiscard
---@return System.Boolean
---@return System.Byte # data
function CS.System.String.TryGetTrailByte() end

---@private
---@nodiscard
---@return System.String
function CS.System.String.Intern() end

---@private
---@nodiscard
---@return System.String
function CS.System.String.IsInterned() end

---@nodiscard
---@param str System.String
---@return System.String
function CS.System.String.Intern(str) end

---@nodiscard
---@param str System.String
---@return System.String
function CS.System.String.IsInterned(str) end

---@package
---@param src System.String
---@param dest System.IntPtr
---@param len System.Int32
function CS.System.String.InternalCopy(src, dest, len) end

---@package
---@nodiscard
---@param pbNativeBuffer userdata
---@param cbNativeBuffer System.Int32
---@param encoding System.Text.Encoding
---@return System.Int32
function CS.System.String.GetBytesFromEncoding(pbNativeBuffer, cbNativeBuffer, encoding) end

---@private
---@nodiscard
---@param strA System.String
---@param strB System.String
---@return System.Boolean
function CS.System.String.EqualsHelper(strA, strB) end

---@private
---@nodiscard
---@overload fun(strA: System.String, indexA: System.Int32, countA: System.Int32, strB: System.String, indexB: System.Int32, countB: System.Int32): System.Int32
---@param strA System.String
---@param strB System.String
---@return System.Int32
function CS.System.String.CompareOrdinalHelper(strA, strB) end

---@package
---@nodiscard
---@param strA System.String
---@param strB System.String
---@return System.Boolean
function CS.System.String.EqualsOrdinalIgnoreCase(strA, strB) end

---@private
---@nodiscard
---@param strA System.String
---@param strB System.String
---@return System.Boolean
function CS.System.String.EqualsOrdinalIgnoreCaseNoLengthCheck(strA, strB) end

---@nodiscard
---@overload fun(strA: System.String, strB: System.String, ignoreCase: System.Boolean): System.Int32
---@overload fun(strA: System.String, strB: System.String, comparisonType: System.StringComparison): System.Int32
---@overload fun(strA: System.String, strB: System.String, culture: System.Globalization.CultureInfo, options: System.Globalization.CompareOptions): System.Int32
---@overload fun(strA: System.String, strB: System.String, ignoreCase: System.Boolean, culture: System.Globalization.CultureInfo): System.Int32
---@overload fun(strA: System.String, indexA: System.Int32, strB: System.String, indexB: System.Int32, length: System.Int32): System.Int32
---@overload fun(strA: System.String, indexA: System.Int32, strB: System.String, indexB: System.Int32, length: System.Int32, ignoreCase: System.Boolean): System.Int32
---@overload fun(strA: System.String, indexA: System.Int32, strB: System.String, indexB: System.Int32, length: System.Int32, comparisonType: System.StringComparison): System.Int32
---@overload fun(strA: System.String, indexA: System.Int32, strB: System.String, indexB: System.Int32, length: System.Int32, ignoreCase: System.Boolean, culture: System.Globalization.CultureInfo): System.Int32
---@overload fun(strA: System.String, indexA: System.Int32, strB: System.String, indexB: System.Int32, length: System.Int32, culture: System.Globalization.CultureInfo, options: System.Globalization.CompareOptions): System.Int32
---@param strA System.String
---@param strB System.String
---@return System.Int32
function CS.System.String.Compare(strA, strB) end

---@nodiscard
---@overload fun(strA: System.String, indexA: System.Int32, strB: System.String, indexB: System.Int32, length: System.Int32): System.Int32
---@param strA System.String
---@param strB System.String
---@return System.Int32
function CS.System.String.CompareOrdinal(strA, strB) end

---@package
---@nodiscard
---@param strA System.ReadOnlySpan<System.Char>
---@param strB System.ReadOnlySpan<System.Char>
---@return System.Int32
function CS.System.String.CompareOrdinal(strA, strB) end

---@nodiscard
---@overload fun(strB: System.String): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.String.CompareTo(value) end

---@nodiscard
---@overload fun(value: System.Char): System.Boolean
---@overload fun(value: System.String, comparisonType: System.StringComparison): System.Boolean
---@overload fun(value: System.String, ignoreCase: System.Boolean, culture: System.Globalization.CultureInfo): System.Boolean
---@param value System.String
---@return System.Boolean
function CS.System.String.EndsWith(value) end

---@nodiscard
---@overload fun(value: System.String): System.Boolean
---@overload fun(value: System.String, comparisonType: System.StringComparison): System.Boolean
---@overload fun(a: System.String, b: System.String): System.Boolean
---@overload fun(a: System.String, b: System.String, comparisonType: System.StringComparison): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.String.Equals(obj) end

---@nodiscard
---@overload fun(comparisonType: System.StringComparison): System.Int32
---@overload fun(value: System.ReadOnlySpan<System.Char>): System.Int32
---@overload fun(value: System.ReadOnlySpan<System.Char>, comparisonType: System.StringComparison): System.Int32
---@return System.Int32
function CS.System.String.GetHashCode() end

---@package
---@nodiscard
---@overload fun(value: System.ReadOnlySpan<System.Char>): System.Int32
---@return System.Int32
function CS.System.String.GetHashCodeOrdinalIgnoreCase() end

---@package
---@nodiscard
---@return System.Int32
function CS.System.String.GetNonRandomizedHashCode() end

---@package
---@nodiscard
---@return System.Int32
function CS.System.String.GetNonRandomizedHashCodeOrdinalIgnoreCase() end

---@nodiscard
---@overload fun(value: System.Char): System.Boolean
---@overload fun(value: System.String, comparisonType: System.StringComparison): System.Boolean
---@overload fun(value: System.String, ignoreCase: System.Boolean, culture: System.Globalization.CultureInfo): System.Boolean
---@param value System.String
---@return System.Boolean
function CS.System.String.StartsWith(value) end

---@package
---@param comparisonType System.StringComparison
function CS.System.String.CheckStringComparison(comparisonType) end

---@package
---@nodiscard
---@param comparisonType System.StringComparison
---@return System.Globalization.CompareOptions
function CS.System.String.GetCaseCompareOfComparisonCulture(comparisonType) end

---@private
---@nodiscard
---@param comparisonType System.StringComparison
---@return System.Globalization.CompareOptions
function CS.System.String.GetCompareOptionsFromOrdinalStringComparison(comparisonType) end

---@private
---@nodiscard
---@overload fun(ptr: userdata): System.String
---@overload fun(value: userdata): System.String
---@overload fun(value: System.ReadOnlySpan<System.Char>): System.String
---@overload fun(c: System.Char, count: System.Int32): System.String
---@overload fun(value: System.Char[], startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(ptr: userdata, startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(value: userdata, startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(value: userdata, startIndex: System.Int32, length: System.Int32, enc: System.Text.Encoding): System.String
---@param value System.Char[]
---@return System.String
function CS.System.String.Ctor(value) end

---@private
---@nodiscard
---@param pb userdata
---@param numBytes System.Int32
---@return System.String
function CS.System.String.CreateStringForSByteConstructor(pb, numBytes) end

---@nodiscard
---@overload fun(provider: System.IFormatProvider, initialBuffer: System.Span<System.Char>, handler: System.Runtime.CompilerServices.DefaultInterpolatedStringHandler): System.String, System.Runtime.CompilerServices.DefaultInterpolatedStringHandler
---@param provider System.IFormatProvider
---@param handler System.Runtime.CompilerServices.DefaultInterpolatedStringHandler
---@return System.String
---@return System.Runtime.CompilerServices.DefaultInterpolatedStringHandler # handler
function CS.System.String.Create(provider, handler) end

---@package
---@nodiscard
---@param startIndex System.Int32
---@param count System.Int32
---@return System.Boolean
---@return System.ReadOnlySpan<System.Char> # slice
function CS.System.String.TryGetSpan(startIndex, count) end

---@nodiscard
---@return System.Object
function CS.System.String.Clone() end

---@deprecated
---@nodiscard
---@param str System.String
---@return System.String
function CS.System.String.Copy(str) end

---@overload fun(sourceIndex: System.Int32, destination: System.Char[], destinationIndex: System.Int32, count: System.Int32)
---@param destination System.Span<System.Char>
function CS.System.String.CopyTo(destination) end

---@nodiscard
---@param destination System.Span<System.Char>
---@return System.Boolean
function CS.System.String.TryCopyTo(destination) end

---@nodiscard
---@overload fun(startIndex: System.Int32, length: System.Int32): (System.Char[])
---@return System.Char[]
function CS.System.String.ToCharArray() end

---@nodiscard
---@param value System.String
---@return System.Boolean
function CS.System.String.IsNullOrEmpty(value) end

---@nodiscard
---@param value System.String
---@return System.Boolean
function CS.System.String.IsNullOrWhiteSpace(value) end

---@nodiscard
---@return System.Char
function CS.System.String.GetPinnableReference() end

---@package
---@nodiscard
---@return System.Char
function CS.System.String.GetRawStringData() end

---@package
---@nodiscard
---@return System.UInt16
function CS.System.String.GetRawStringDataAsUInt16() end

---@package
---@nodiscard
---@param bytes userdata
---@param byteLength System.Int32
---@param encoding System.Text.Encoding
---@return System.String
function CS.System.String.CreateStringFromEncoding(bytes, byteLength, encoding) end

---@package
---@nodiscard
---@overload fun(c1: System.Char, c2: System.Char): System.String
---@param c System.Char
---@return System.String
function CS.System.String.CreateFromChar(c) end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.String.ToString() end

---@nodiscard
---@return System.CharEnumerator
function CS.System.String.GetEnumerator() end

---@private
---@nodiscard
---@overload fun(): System.Collections.IEnumerator
---@return System.Collections.Generic.IEnumerator<System.Char>
function CS.System.String.GetEnumerator() end

---@nodiscard
---@return System.Text.StringRuneEnumerator
function CS.System.String.EnumerateRunes() end

---@package
---@nodiscard
---@param ptr userdata
---@return System.Int32
function CS.System.String.wcslen(ptr) end

---@package
---@nodiscard
---@param ptr userdata
---@return System.Int32
function CS.System.String.strlen(ptr) end

---@nodiscard
---@return System.TypeCode
function CS.System.String.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.String.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.String.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.String.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.String.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.String.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.String.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.String.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.String.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.String.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.String.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.String.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.String.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.String.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.String.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.String.ToType(type, provider) end

---@nodiscard
---@overload fun(normalizationForm: System.Text.NormalizationForm): System.Boolean
---@return System.Boolean
function CS.System.String.IsNormalized() end

---@nodiscard
---@overload fun(normalizationForm: System.Text.NormalizationForm): System.String
---@return System.String
function CS.System.String.Normalize() end

---@private
---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.String
---@param s System.String
---@param provider System.IFormatProvider
---@return System.String
function CS.System.String.Parse(s, provider) end

---@private
---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.String
---@param s System.String
---@param provider System.IFormatProvider
---@return System.Boolean
---@return System.String # result
function CS.System.String.TryParse(s, provider) end

---@private
---@param dest System.String
---@param destPos System.Int32
---@param src System.String
function CS.System.String.CopyStringContent(dest, destPos, src) end

---@nodiscard
---@overload fun(...: System.Object): System.String
---@overload fun(values: System.Collections.Generic.IEnumerable<System.String>): System.String
---@overload fun(...: System.String): System.String
---@overload fun(arg0: System.Object, arg1: System.Object): System.String
---@overload fun(str0: System.String, str1: System.String): System.String
---@overload fun(str0: System.ReadOnlySpan<System.Char>, str1: System.ReadOnlySpan<System.Char>): System.String
---@overload fun(arg0: System.Object, arg1: System.Object, arg2: System.Object): System.String
---@overload fun(str0: System.String, str1: System.String, str2: System.String): System.String
---@overload fun(str0: System.ReadOnlySpan<System.Char>, str1: System.ReadOnlySpan<System.Char>, str2: System.ReadOnlySpan<System.Char>): System.String
---@overload fun(str0: System.String, str1: System.String, str2: System.String, str3: System.String): System.String
---@overload fun(str0: System.ReadOnlySpan<System.Char>, str1: System.ReadOnlySpan<System.Char>, str2: System.ReadOnlySpan<System.Char>, str3: System.ReadOnlySpan<System.Char>): System.String
---@param arg0 System.Object
---@return System.String
function CS.System.String.Concat(arg0) end

---@package
---@nodiscard
---@param str0 System.ReadOnlySpan<System.Char>
---@param str1 System.ReadOnlySpan<System.Char>
---@param str2 System.ReadOnlySpan<System.Char>
---@param str3 System.ReadOnlySpan<System.Char>
---@param str4 System.ReadOnlySpan<System.Char>
---@return System.String
function CS.System.String.Concat(str0, str1, str2, str3, str4) end

---@nodiscard
---@overload fun(format: System.String, ...: System.Object): System.String
---@overload fun(format: System.String, arg0: System.Object, arg1: System.Object): System.String
---@overload fun(provider: System.IFormatProvider, format: System.String, arg0: System.Object): System.String
---@overload fun(provider: System.IFormatProvider, format: System.String, ...: System.Object): System.String
---@overload fun(provider: System.IFormatProvider, format: System.Text.CompositeFormat, ...: System.Object): System.String
---@overload fun(provider: System.IFormatProvider, format: System.Text.CompositeFormat, args: System.ReadOnlySpan<System.Object>): System.String
---@overload fun(format: System.String, arg0: System.Object, arg1: System.Object, arg2: System.Object): System.String
---@overload fun(provider: System.IFormatProvider, format: System.String, arg0: System.Object, arg1: System.Object): System.String
---@overload fun(provider: System.IFormatProvider, format: System.String, arg0: System.Object, arg1: System.Object, arg2: System.Object): System.String
---@param format System.String
---@param arg0 System.Object
---@return System.String
function CS.System.String.Format(format, arg0) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@param format System.String
---@param args System.ReadOnlySpan<System.Object>
---@return System.String
function CS.System.String.FormatHelper(provider, format, args) end

---@nodiscard
---@param startIndex System.Int32
---@param value System.String
---@return System.String
function CS.System.String.Insert(startIndex, value) end

---@nodiscard
---@overload fun(separator: System.String, ...: System.String): System.String
---@overload fun(separator: System.String, values: System.Collections.Generic.IEnumerable<System.String>): System.String
---@overload fun(separator: System.Char, ...: System.Object): System.String
---@overload fun(separator: System.String, ...: System.Object): System.String
---@overload fun(separator: System.Char, value: System.String[], startIndex: System.Int32, count: System.Int32): System.String
---@overload fun(separator: System.String, value: System.String[], startIndex: System.Int32, count: System.Int32): System.String
---@param separator System.Char
---@param ... System.String
---@return System.String
function CS.System.String.Join(separator, ...) end

---@private
---@nodiscard
---@overload fun(separator: System.ReadOnlySpan<System.Char>, values: System.ReadOnlySpan<System.String>): System.String
---@overload fun(separator: System.ReadOnlySpan<System.Char>, value: System.String[], startIndex: System.Int32, count: System.Int32): System.String
---@param separator System.ReadOnlySpan<System.Char>
---@param values System.Object[]
---@return System.String
function CS.System.String.JoinCore(separator, values) end

---@nodiscard
---@overload fun(totalWidth: System.Int32, paddingChar: System.Char): System.String
---@param totalWidth System.Int32
---@return System.String
function CS.System.String.PadLeft(totalWidth) end

---@nodiscard
---@overload fun(totalWidth: System.Int32, paddingChar: System.Char): System.String
---@param totalWidth System.Int32
---@return System.String
function CS.System.String.PadRight(totalWidth) end

---@nodiscard
---@overload fun(startIndex: System.Int32, count: System.Int32): System.String
---@param startIndex System.Int32
---@return System.String
function CS.System.String.Remove(startIndex) end

---@nodiscard
---@overload fun(oldValue: System.String, newValue: System.String): System.String
---@overload fun(oldValue: System.String, newValue: System.String, comparisonType: System.StringComparison): System.String
---@overload fun(oldValue: System.String, newValue: System.String, ignoreCase: System.Boolean, culture: System.Globalization.CultureInfo): System.String
---@param oldChar System.Char
---@param newChar System.Char
---@return System.String
function CS.System.String.Replace(oldChar, newChar) end

---@private
---@nodiscard
---@overload fun(searchSpace: System.ReadOnlySpan<System.Char>, oldValue: System.ReadOnlySpan<System.Char>, newValue: System.ReadOnlySpan<System.Char>, compareInfo: System.Globalization.CompareInfo, options: System.Globalization.CompareOptions): System.String
---@param oldValue System.String
---@param newValue System.String
---@param ci System.Globalization.CompareInfo
---@param options System.Globalization.CompareOptions
---@return System.String
function CS.System.String.ReplaceCore(oldValue, newValue, ci, options) end

---@private
---@nodiscard
---@param oldValueLength System.Int32
---@param newValue System.String
---@param indices System.ReadOnlySpan<System.Int32>
---@return System.String
function CS.System.String.ReplaceHelper(oldValueLength, newValue, indices) end

---@nodiscard
---@overload fun(replacementText: System.String): System.String
---@return System.String
function CS.System.String.ReplaceLineEndings() end

---@private
---@nodiscard
---@param replacementText System.String
---@return System.String
function CS.System.String.ReplaceLineEndingsCore(replacementText) end

---@private
---@nodiscard
---@param text System.ReadOnlySpan<System.Char>
---@param replacementText System.String
---@return System.Int32
---@return System.Int32 # stride
function CS.System.String.IndexOfNewlineChar(text, replacementText) end

---@private
---@nodiscard
---@return System.String
function CS.System.String.ReplaceLineEndingsWithLineFeed() end

---@nodiscard
---@overload fun(separator: System.Char, options?: System.StringSplitOptions): (System.String[])
---@overload fun(separator: System.Char[], count: System.Int32): (System.String[])
---@overload fun(separator: System.Char[], options: System.StringSplitOptions): (System.String[])
---@overload fun(separator: System.String, options?: System.StringSplitOptions): (System.String[])
---@overload fun(separator: System.String[], options: System.StringSplitOptions): (System.String[])
---@overload fun(separator: System.Char, count: System.Int32, options?: System.StringSplitOptions): (System.String[])
---@overload fun(separator: System.Char[], count: System.Int32, options: System.StringSplitOptions): (System.String[])
---@overload fun(separator: System.String, count: System.Int32, options?: System.StringSplitOptions): (System.String[])
---@overload fun(separator: System.String[], count: System.Int32, options: System.StringSplitOptions): (System.String[])
---@param ... System.Char
---@return System.String[]
function CS.System.String.Split(...) end

---@private
---@nodiscard
---@overload fun(separator: System.String, count: System.Int32, options: System.StringSplitOptions): (System.String[])
---@overload fun(separator: System.String, separators: System.String[], count: System.Int32, options: System.StringSplitOptions): (System.String[])
---@param separators System.ReadOnlySpan<System.Char>
---@param count System.Int32
---@param options System.StringSplitOptions
---@return System.String[]
function CS.System.String.SplitInternal(separators, count, options) end

---@private
---@nodiscard
---@param options System.StringSplitOptions
---@param count System.Int32
---@return System.String[]
function CS.System.String.CreateSplitArrayOfThisAsSoleValue(options, count) end

---@private
---@nodiscard
---@param sepList System.ReadOnlySpan<System.Int32>
---@param lengthList System.ReadOnlySpan<System.Int32>
---@param defaultLength System.Int32
---@param count System.Int32
---@return System.String[]
function CS.System.String.SplitWithoutPostProcessing(sepList, lengthList, defaultLength, count) end

---@private
---@nodiscard
---@param sepList System.ReadOnlySpan<System.Int32>
---@param lengthList System.ReadOnlySpan<System.Int32>
---@param defaultLength System.Int32
---@param count System.Int32
---@param options System.StringSplitOptions
---@return System.String[]
function CS.System.String.SplitWithPostProcessing(sepList, lengthList, defaultLength, count, options) end

---@package
---@overload fun(source: System.ReadOnlySpan<System.Char>, separators: System.ReadOnlySpan<System.String>, sepListBuilder: System.Collections.Generic.ValueListBuilder<System.Int32>, lengthListBuilder: System.Collections.Generic.ValueListBuilder<System.Int32>): nil, System.Collections.Generic.ValueListBuilder<System.Int32>, System.Collections.Generic.ValueListBuilder<System.Int32>
---@param source System.ReadOnlySpan<System.Char>
---@param separators System.ReadOnlySpan<System.Char>
---@param sepListBuilder System.Collections.Generic.ValueListBuilder<System.Int32>
---@return nil
---@return System.Collections.Generic.ValueListBuilder<System.Int32> # sepListBuilder
function CS.System.String.MakeSeparatorListAny(source, separators, sepListBuilder) end

---@private
---@param sourceSpan System.ReadOnlySpan<System.Char>
---@param sepListBuilder System.Collections.Generic.ValueListBuilder<System.Int32>
---@param c System.Char
---@param c2 System.Char
---@param c3 System.Char
---@return nil
---@return System.Collections.Generic.ValueListBuilder<System.Int32> # sepListBuilder
function CS.System.String.MakeSeparatorListVectorized(sourceSpan, sepListBuilder, c, c2, c3) end

---@package
---@param source System.ReadOnlySpan<System.Char>
---@param separator System.ReadOnlySpan<System.Char>
---@param sepListBuilder System.Collections.Generic.ValueListBuilder<System.Int32>
---@return nil
---@return System.Collections.Generic.ValueListBuilder<System.Int32> # sepListBuilder
function CS.System.String.MakeSeparatorList(source, separator, sepListBuilder) end

---@package
---@param options System.StringSplitOptions
function CS.System.String.CheckStringSplitOptions(options) end

---@nodiscard
---@overload fun(startIndex: System.Int32, length: System.Int32): System.String
---@param startIndex System.Int32
---@return System.String
function CS.System.String.Substring(startIndex) end

---@private
---@param startIndex System.Int32
---@param length System.Int32
function CS.System.String.ThrowSubstringArgumentOutOfRange(startIndex, length) end

---@private
---@nodiscard
---@param startIndex System.Int32
---@param length System.Int32
---@return System.String
function CS.System.String.InternalSubString(startIndex, length) end

---@nodiscard
---@overload fun(culture: System.Globalization.CultureInfo): System.String
---@return System.String
function CS.System.String.ToLower() end

---@nodiscard
---@return System.String
function CS.System.String.ToLowerInvariant() end

---@nodiscard
---@overload fun(culture: System.Globalization.CultureInfo): System.String
---@return System.String
function CS.System.String.ToUpper() end

---@nodiscard
---@return System.String
function CS.System.String.ToUpperInvariant() end

---@nodiscard
---@overload fun(trimChar: System.Char): System.String
---@overload fun(...: System.Char): System.String
---@return System.String
function CS.System.String.Trim() end

---@nodiscard
---@overload fun(trimChar: System.Char): System.String
---@overload fun(...: System.Char): System.String
---@return System.String
function CS.System.String.TrimStart() end

---@nodiscard
---@overload fun(trimChar: System.Char): System.String
---@overload fun(...: System.Char): System.String
---@return System.String
function CS.System.String.TrimEnd() end

---@private
---@nodiscard
---@param trimType System.Text.TrimType
---@return System.String
function CS.System.String.TrimWhiteSpaceHelper(trimType) end

---@private
---@nodiscard
---@param trimChars userdata
---@param trimCharsLength System.Int32
---@param trimType System.Text.TrimType
---@return System.String
function CS.System.String.TrimHelper(trimChars, trimCharsLength, trimType) end

---@private
---@nodiscard
---@param start System.Int32
---@param __end__ System.Int32
---@return System.String
function CS.System.String.CreateTrimmedString(start, __end__) end

---@nodiscard
---@overload fun(value: System.Char): System.Boolean
---@overload fun(value: System.String, comparisonType: System.StringComparison): System.Boolean
---@overload fun(value: System.Char, comparisonType: System.StringComparison): System.Boolean
---@param value System.String
---@return System.Boolean
function CS.System.String.Contains(value) end

---@nodiscard
---@overload fun(value: System.String): System.Int32
---@overload fun(value: System.Char, startIndex: System.Int32): System.Int32
---@overload fun(value: System.Char, comparisonType: System.StringComparison): System.Int32
---@overload fun(value: System.String, startIndex: System.Int32): System.Int32
---@overload fun(value: System.String, comparisonType: System.StringComparison): System.Int32
---@overload fun(value: System.Char, startIndex: System.Int32, count: System.Int32): System.Int32
---@overload fun(value: System.String, startIndex: System.Int32, count: System.Int32): System.Int32
---@overload fun(value: System.String, startIndex: System.Int32, comparisonType: System.StringComparison): System.Int32
---@overload fun(value: System.String, startIndex: System.Int32, count: System.Int32, comparisonType: System.StringComparison): System.Int32
---@param value System.Char
---@return System.Int32
function CS.System.String.IndexOf(value) end

---@private
---@nodiscard
---@param value System.Char
---@return System.Int32
function CS.System.String.IndexOfCharOrdinalIgnoreCase(value) end

---@nodiscard
---@overload fun(anyOf: System.Char[], startIndex: System.Int32): System.Int32
---@overload fun(anyOf: System.Char[], startIndex: System.Int32, count: System.Int32): System.Int32
---@param anyOf System.Char[]
---@return System.Int32
function CS.System.String.IndexOfAny(anyOf) end

---@nodiscard
---@overload fun(value: System.String): System.Int32
---@overload fun(value: System.Char, startIndex: System.Int32): System.Int32
---@overload fun(value: System.String, startIndex: System.Int32): System.Int32
---@overload fun(value: System.String, comparisonType: System.StringComparison): System.Int32
---@overload fun(value: System.Char, startIndex: System.Int32, count: System.Int32): System.Int32
---@overload fun(value: System.String, startIndex: System.Int32, count: System.Int32): System.Int32
---@overload fun(value: System.String, startIndex: System.Int32, comparisonType: System.StringComparison): System.Int32
---@overload fun(value: System.String, startIndex: System.Int32, count: System.Int32, comparisonType: System.StringComparison): System.Int32
---@param value System.Char
---@return System.Int32
function CS.System.String.LastIndexOf(value) end

---@nodiscard
---@overload fun(anyOf: System.Char[], startIndex: System.Int32): System.Int32
---@overload fun(anyOf: System.Char[], startIndex: System.Int32, count: System.Int32): System.Int32
---@param anyOf System.Char[]
---@return System.Int32
function CS.System.String.LastIndexOfAny(anyOf) end

---@nodiscard
---@generic TState
---@param generic0 userdata
---@param length System.Int32
---@param state TState
---@param action fun(span: System.Span<System.Char>, arg: TState)
---@return System.String
function CS.System.String.Create(generic0, length, state, action) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param values System.Collections.Generic.IEnumerable<T>
---@return System.String
function CS.System.String.Concat(generic0, values) end

---@nodiscard
---@generic TArg0
---@param generic0 userdata
---@param provider System.IFormatProvider
---@param format System.Text.CompositeFormat
---@param arg0 TArg0
---@return System.String
function CS.System.String.Format(generic0, provider, format, arg0) end

---@nodiscard
---@generic TArg0
---@generic TArg1
---@param generic0 userdata
---@param generic1 userdata
---@param provider System.IFormatProvider
---@param format System.Text.CompositeFormat
---@param arg0 TArg0
---@param arg1 TArg1
---@return System.String
function CS.System.String.Format(generic0, generic1, provider, format, arg0, arg1) end

---@nodiscard
---@generic TArg0
---@generic TArg1
---@generic TArg2
---@param generic0 userdata
---@param generic1 userdata
---@param generic2 userdata
---@param provider System.IFormatProvider
---@param format System.Text.CompositeFormat
---@param arg0 TArg0
---@param arg1 TArg1
---@param arg2 TArg2
---@return System.String
function CS.System.String.Format(generic0, generic1, generic2, provider, format, arg0, arg1, arg2) end

---@private
---@nodiscard
---@generic TArg0
---@generic TArg1
---@generic TArg2
---@param generic0 userdata
---@param generic1 userdata
---@param generic2 userdata
---@param provider System.IFormatProvider
---@param format System.Text.CompositeFormat
---@param arg0 TArg0
---@param arg1 TArg1
---@param arg2 TArg2
---@param args System.ReadOnlySpan<System.Object>
---@return System.String
function CS.System.String.Format(generic0, generic1, generic2, provider, format, arg0, arg1, arg2, args) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param separator System.Char
---@param values System.Collections.Generic.IEnumerable<T>
---@return System.String
function CS.System.String.Join(generic0, separator, values) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param separator System.String
---@param values System.Collections.Generic.IEnumerable<T>
---@return System.String
function CS.System.String.Join(generic0, separator, values) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param separator System.ReadOnlySpan<System.Char>
---@param values System.Collections.Generic.IEnumerable<T>
---@return System.String
function CS.System.String.JoinCore(generic0, separator, values) end

---@overload fun(value: userdata): System.String
---@overload fun(value: userdata): System.String
---@overload fun(value: System.ReadOnlySpan<System.Char>): System.String
---@overload fun(c: System.Char, count: System.Int32): System.String
---@overload fun(value: System.Char[], startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(value: userdata, startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(value: userdata, startIndex: System.Int32, length: System.Int32): System.String
---@overload fun(value: userdata, startIndex: System.Int32, length: System.Int32, enc: System.Text.Encoding): System.String
---@param value System.Char[]
---@return System.String
function CS.System.String.__new(value) end

---@class System.TimeSpan: System.ValueType, System.IComparable, System.IComparable<System.TimeSpan>, System.IEquatable<System.TimeSpan>, System.ISpanFormattable, System.IFormattable, System.ISpanParsable<System.TimeSpan>, System.IParsable<System.TimeSpan>, System.IUtf8SpanFormattable
---@field Ticks System.Int64
---@field Days System.Int32
---@field Hours System.Int32
---@field Milliseconds System.Int32
---@field Microseconds System.Int32
---@field Nanoseconds System.Int32
---@field Minutes System.Int32
---@field Seconds System.Int32
---@field TotalDays System.Double
---@field TotalHours System.Double
---@field TotalMilliseconds System.Double
---@field TotalMicroseconds System.Double
---@field TotalNanoseconds System.Double
---@field TotalMinutes System.Double
---@field TotalSeconds System.Double
---@field package _ticks System.Int64
---@field NanosecondsPerTick System.Int64
---@field TicksPerMicrosecond System.Int64
---@field TicksPerMillisecond System.Int64
---@field TicksPerSecond System.Int64
---@field TicksPerMinute System.Int64
---@field TicksPerHour System.Int64
---@field TicksPerDay System.Int64
---@field Zero System.TimeSpan
---@field MaxValue System.TimeSpan
---@field MinValue System.TimeSpan
---@operator unm: System.TimeSpan
---@operator sub(System.TimeSpan): System.TimeSpan
---@operator add(System.TimeSpan): System.TimeSpan
---@operator mul(System.Double): System.TimeSpan
---@operator div(System.Double): System.TimeSpan
---@operator div(System.TimeSpan): System.Double
---@overload fun(ticks: System.Int64): System.TimeSpan
---@overload fun(hours: System.Int32, minutes: System.Int32, seconds: System.Int32): System.TimeSpan
---@overload fun(days: System.Int32, hours: System.Int32, minutes: System.Int32, seconds: System.Int32): System.TimeSpan
---@overload fun(days: System.Int32, hours: System.Int32, minutes: System.Int32, seconds: System.Int32, milliseconds: System.Int32): System.TimeSpan
---@overload fun(days: System.Int32, hours: System.Int32, minutes: System.Int32, seconds: System.Int32, milliseconds: System.Int32, microseconds: System.Int32): System.TimeSpan
CS.System.TimeSpan = {}

---@nodiscard
---@param ts System.TimeSpan
---@return System.TimeSpan
function CS.System.TimeSpan.Add(ts) end

---@nodiscard
---@param t1 System.TimeSpan
---@param t2 System.TimeSpan
---@return System.Int32
function CS.System.TimeSpan.Compare(t1, t2) end

---@nodiscard
---@overload fun(value: System.TimeSpan): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.TimeSpan.CompareTo(value) end

---@nodiscard
---@param value System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.FromDays(value) end

---@nodiscard
---@return System.TimeSpan
function CS.System.TimeSpan.Duration() end

---@nodiscard
---@overload fun(obj: System.TimeSpan): System.Boolean
---@overload fun(t1: System.TimeSpan, t2: System.TimeSpan): System.Boolean
---@param value System.Object
---@return System.Boolean
function CS.System.TimeSpan.Equals(value) end

---@nodiscard
---@return System.Int32
function CS.System.TimeSpan.GetHashCode() end

---@nodiscard
---@param value System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.FromHours(value) end

---@private
---@nodiscard
---@param value System.Double
---@param scale System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.Interval(value, scale) end

---@private
---@nodiscard
---@param ticks System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.IntervalFromDoubleTicks(ticks) end

---@nodiscard
---@param value System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.FromMilliseconds(value) end

---@nodiscard
---@param value System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.FromMicroseconds(value) end

---@nodiscard
---@param value System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.FromMinutes(value) end

---@nodiscard
---@return System.TimeSpan
function CS.System.TimeSpan.Negate() end

---@nodiscard
---@param value System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.FromSeconds(value) end

---@nodiscard
---@param ts System.TimeSpan
---@return System.TimeSpan
function CS.System.TimeSpan.Subtract(ts) end

---@nodiscard
---@param factor System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.Multiply(factor) end

---@nodiscard
---@overload fun(ts: System.TimeSpan): System.Double
---@param divisor System.Double
---@return System.TimeSpan
function CS.System.TimeSpan.Divide(divisor) end

---@nodiscard
---@param value System.Int64
---@return System.TimeSpan
function CS.System.TimeSpan.FromTicks(value) end

---@package
---@nodiscard
---@param hour System.Int32
---@param minute System.Int32
---@param second System.Int32
---@return System.Int64
function CS.System.TimeSpan.TimeToTicks(hour, minute, second) end

---@private
---@param style System.Globalization.TimeSpanStyles
---@param parameterName System.String
function CS.System.TimeSpan.ValidateStyles(style, parameterName) end

---@nodiscard
---@overload fun(input: System.String, formatProvider: System.IFormatProvider): System.TimeSpan
---@overload fun(input: System.ReadOnlySpan<System.Char>, formatProvider?: System.IFormatProvider): System.TimeSpan
---@param s System.String
---@return System.TimeSpan
function CS.System.TimeSpan.Parse(s) end

---@nodiscard
---@overload fun(input: System.String, formats: System.String[], formatProvider: System.IFormatProvider): System.TimeSpan
---@overload fun(input: System.String, format: System.String, formatProvider: System.IFormatProvider, styles: System.Globalization.TimeSpanStyles): System.TimeSpan
---@overload fun(input: System.ReadOnlySpan<System.Char>, format: System.ReadOnlySpan<System.Char>, formatProvider: System.IFormatProvider, styles?: System.Globalization.TimeSpanStyles): System.TimeSpan
---@overload fun(input: System.String, formats: System.String[], formatProvider: System.IFormatProvider, styles: System.Globalization.TimeSpanStyles): System.TimeSpan
---@overload fun(input: System.ReadOnlySpan<System.Char>, formats: System.String[], formatProvider: System.IFormatProvider, styles?: System.Globalization.TimeSpanStyles): System.TimeSpan
---@param input System.String
---@param format System.String
---@param formatProvider System.IFormatProvider
---@return System.TimeSpan
function CS.System.TimeSpan.ParseExact(input, format, formatProvider) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.TimeSpan
---@overload fun(input: System.String, formatProvider: System.IFormatProvider): System.Boolean, System.TimeSpan
---@overload fun(input: System.ReadOnlySpan<System.Char>, formatProvider: System.IFormatProvider): System.Boolean, System.TimeSpan
---@param s System.String
---@return System.Boolean
---@return System.TimeSpan # result
function CS.System.TimeSpan.TryParse(s) end

---@nodiscard
---@overload fun(input: System.ReadOnlySpan<System.Char>, format: System.ReadOnlySpan<System.Char>, formatProvider: System.IFormatProvider): System.Boolean, System.TimeSpan
---@overload fun(input: System.String, formats: System.String[], formatProvider: System.IFormatProvider): System.Boolean, System.TimeSpan
---@overload fun(input: System.ReadOnlySpan<System.Char>, formats: System.String[], formatProvider: System.IFormatProvider): System.Boolean, System.TimeSpan
---@overload fun(input: System.String, format: System.String, formatProvider: System.IFormatProvider, styles: System.Globalization.TimeSpanStyles): System.Boolean, System.TimeSpan
---@overload fun(input: System.ReadOnlySpan<System.Char>, format: System.ReadOnlySpan<System.Char>, formatProvider: System.IFormatProvider, styles: System.Globalization.TimeSpanStyles): System.Boolean, System.TimeSpan
---@overload fun(input: System.String, formats: System.String[], formatProvider: System.IFormatProvider, styles: System.Globalization.TimeSpanStyles): System.Boolean, System.TimeSpan
---@overload fun(input: System.ReadOnlySpan<System.Char>, formats: System.String[], formatProvider: System.IFormatProvider, styles: System.Globalization.TimeSpanStyles): System.Boolean, System.TimeSpan
---@param input System.String
---@param format System.String
---@param formatProvider System.IFormatProvider
---@return System.Boolean
---@return System.TimeSpan # result
function CS.System.TimeSpan.TryParseExact(input, format, formatProvider) end

---@nodiscard
---@overload fun(format: System.String): System.String
---@overload fun(format: System.String, formatProvider: System.IFormatProvider): System.String
---@return System.String
function CS.System.TimeSpan.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, formatProvider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param formatProvider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.TimeSpan.TryFormat(destination, format, formatProvider) end

---@overload fun(hours: System.Int32, minutes: System.Int32, seconds: System.Int32): System.TimeSpan
---@overload fun(days: System.Int32, hours: System.Int32, minutes: System.Int32, seconds: System.Int32): System.TimeSpan
---@overload fun(days: System.Int32, hours: System.Int32, minutes: System.Int32, seconds: System.Int32, milliseconds: System.Int32): System.TimeSpan
---@overload fun(days: System.Int32, hours: System.Int32, minutes: System.Int32, seconds: System.Int32, milliseconds: System.Int32, microseconds: System.Int32): System.TimeSpan
---@param ticks System.Int64
---@return System.TimeSpan
function CS.System.TimeSpan.__new(ticks) end

---@class System.Type: System.Reflection.MemberInfo, System.Reflection.ICustomAttributeProvider, System.Reflection.IReflect
---@field IsInterface System.Boolean
---@field MemberType System.Reflection.MemberTypes
---@field Namespace System.String
---@field AssemblyQualifiedName System.String
---@field FullName System.String
---@field Assembly System.Reflection.Assembly
---@field Module System.Reflection.Module
---@field IsNested System.Boolean
---@field DeclaringType System.Type
---@field DeclaringMethod System.Reflection.MethodBase
---@field ReflectedType System.Type
---@field UnderlyingSystemType System.Type
---@field IsTypeDefinition System.Boolean
---@field IsArray System.Boolean
---@field IsByRef System.Boolean
---@field IsPointer System.Boolean
---@field IsConstructedGenericType System.Boolean
---@field IsGenericParameter System.Boolean
---@field IsGenericTypeParameter System.Boolean
---@field IsGenericMethodParameter System.Boolean
---@field IsGenericType System.Boolean
---@field IsGenericTypeDefinition System.Boolean
---@field IsSZArray System.Boolean
---@field IsVariableBoundArray System.Boolean
---@field IsByRefLike System.Boolean
---@field IsFunctionPointer System.Boolean
---@field IsUnmanagedFunctionPointer System.Boolean
---@field HasElementType System.Boolean
---@field GenericTypeArguments System.Type[]
---@field GenericParameterPosition System.Int32
---@field GenericParameterAttributes System.Reflection.GenericParameterAttributes
---@field Attributes System.Reflection.TypeAttributes
---@field IsAbstract System.Boolean
---@field IsImport System.Boolean
---@field IsSealed System.Boolean
---@field IsSpecialName System.Boolean
---@field IsClass System.Boolean
---@field IsNestedAssembly System.Boolean
---@field IsNestedFamANDAssem System.Boolean
---@field IsNestedFamily System.Boolean
---@field IsNestedFamORAssem System.Boolean
---@field IsNestedPrivate System.Boolean
---@field IsNestedPublic System.Boolean
---@field IsNotPublic System.Boolean
---@field IsPublic System.Boolean
---@field IsAutoLayout System.Boolean
---@field IsExplicitLayout System.Boolean
---@field IsLayoutSequential System.Boolean
---@field IsAnsiClass System.Boolean
---@field IsAutoClass System.Boolean
---@field IsUnicodeClass System.Boolean
---@field IsCOMObject System.Boolean
---@field IsContextful System.Boolean
---@field IsEnum System.Boolean
---@field IsMarshalByRef System.Boolean
---@field IsPrimitive System.Boolean
---@field IsValueType System.Boolean
---@field IsSignatureType System.Boolean
---@field IsSecurityCritical System.Boolean
---@field IsSecuritySafeCritical System.Boolean
---@field IsSecurityTransparent System.Boolean
---@field StructLayoutAttribute System.Runtime.InteropServices.StructLayoutAttribute
---@field TypeInitializer System.Reflection.ConstructorInfo
---@field TypeHandle System.RuntimeTypeHandle
---@field GUID System.Guid
---@field BaseType System.Type
---@field DefaultBinder System.Reflection.Binder
---@field IsSerializable System.Boolean
---@field ContainsGenericParameters System.Boolean
---@field IsVisible System.Boolean
---@field private s_defaultBinder System.Reflection.Binder
---@field Delimiter System.Char
---@field EmptyTypes System.Type[]
---@field Missing System.Object
---@field FilterAttribute fun(m: System.Reflection.MemberInfo, filterCriteria: System.Object): System.Boolean
---@field FilterName fun(m: System.Reflection.MemberInfo, filterCriteria: System.Object): System.Boolean
---@field FilterNameIgnoreCase fun(m: System.Reflection.MemberInfo, filterCriteria: System.Object): System.Boolean
CS.System.Type = {}

---@nodiscard
---@overload fun(typeName: System.String): System.Type
---@overload fun(typeName: System.String, throwOnError: System.Boolean): System.Type
---@overload fun(typeName: System.String, throwOnError: System.Boolean, ignoreCase: System.Boolean): System.Type
---@overload fun(typeName: System.String, assemblyResolver: (fun(arg: System.Reflection.AssemblyName): System.Reflection.Assembly), typeResolver: (fun(arg1: System.Reflection.Assembly, arg2: System.String, arg3: System.Boolean): System.Type)): System.Type
---@overload fun(typeName: System.String, assemblyResolver: (fun(arg: System.Reflection.AssemblyName): System.Reflection.Assembly), typeResolver: (fun(arg1: System.Reflection.Assembly, arg2: System.String, arg3: System.Boolean): System.Type), throwOnError: System.Boolean): System.Type
---@overload fun(typeName: System.String, assemblyResolver: (fun(arg: System.Reflection.AssemblyName): System.Reflection.Assembly), typeResolver: (fun(arg1: System.Reflection.Assembly, arg2: System.String, arg3: System.Boolean): System.Type), throwOnError: System.Boolean, ignoreCase: System.Boolean): System.Type
---@return System.Type
function CS.System.Type.GetType() end

---@package
---@nodiscard
---@param handle System.IntPtr
---@return System.RuntimeType
function CS.System.Type.GetTypeFromHandleUnsafe(handle) end

---@nodiscard
---@param handle System.RuntimeTypeHandle
---@return System.Type
function CS.System.Type.GetTypeFromHandle(handle) end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.IsArrayImpl() end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.IsByRefImpl() end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.IsPointerImpl() end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.HasElementTypeImpl() end

---@nodiscard
---@return System.Type
function CS.System.Type.GetElementType() end

---@nodiscard
---@return System.Int32
function CS.System.Type.GetArrayRank() end

---@nodiscard
---@return System.Type
function CS.System.Type.GetGenericTypeDefinition() end

---@nodiscard
---@return System.Type[]
function CS.System.Type.GetGenericArguments() end

---@nodiscard
---@return System.Type[]
function CS.System.Type.GetOptionalCustomModifiers() end

---@nodiscard
---@return System.Type[]
function CS.System.Type.GetRequiredCustomModifiers() end

---@nodiscard
---@return System.Type[]
function CS.System.Type.GetGenericParameterConstraints() end

---@protected
---@nodiscard
---@return System.Reflection.TypeAttributes
function CS.System.Type.GetAttributeFlagsImpl() end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.IsCOMObjectImpl() end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.IsContextfulImpl() end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.IsMarshalByRefImpl() end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.IsPrimitiveImpl() end

---@protected
---@nodiscard
---@return System.Boolean
function CS.System.Type.IsValueTypeImpl() end

---@nodiscard
---@param targetType System.Type
---@return System.Boolean
function CS.System.Type.IsAssignableTo(targetType) end

---@nodiscard
---@overload fun(bindingAttr: System.Reflection.BindingFlags, types: System.Type[]): System.Reflection.ConstructorInfo
---@overload fun(bindingAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.ConstructorInfo
---@overload fun(bindingAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, callConvention: System.Reflection.CallingConventions, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.ConstructorInfo
---@param types System.Type[]
---@return System.Reflection.ConstructorInfo
function CS.System.Type.GetConstructor(types) end

---@protected
---@nodiscard
---@param bindingAttr System.Reflection.BindingFlags
---@param binder System.Reflection.Binder
---@param callConvention System.Reflection.CallingConventions
---@param types System.Type[]
---@param modifiers System.Reflection.ParameterModifier[]
---@return System.Reflection.ConstructorInfo
function CS.System.Type.GetConstructorImpl(bindingAttr, binder, callConvention, types, modifiers) end

---@nodiscard
---@overload fun(bindingAttr: System.Reflection.BindingFlags): (System.Reflection.ConstructorInfo[])
---@return System.Reflection.ConstructorInfo[]
function CS.System.Type.GetConstructors() end

---@nodiscard
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags): System.Reflection.EventInfo
---@param name System.String
---@return System.Reflection.EventInfo
function CS.System.Type.GetEvent(name) end

---@nodiscard
---@overload fun(bindingAttr: System.Reflection.BindingFlags): (System.Reflection.EventInfo[])
---@return System.Reflection.EventInfo[]
function CS.System.Type.GetEvents() end

---@nodiscard
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags): System.Reflection.FieldInfo
---@param name System.String
---@return System.Reflection.FieldInfo
function CS.System.Type.GetField(name) end

---@nodiscard
---@overload fun(bindingAttr: System.Reflection.BindingFlags): (System.Reflection.FieldInfo[])
---@return System.Reflection.FieldInfo[]
function CS.System.Type.GetFields() end

---@nodiscard
---@return System.Type[]
function CS.System.Type.GetFunctionPointerCallingConventions() end

---@nodiscard
---@return System.Type
function CS.System.Type.GetFunctionPointerReturnType() end

---@nodiscard
---@return System.Type[]
function CS.System.Type.GetFunctionPointerParameterTypes() end

---@nodiscard
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags): (System.Reflection.MemberInfo[])
---@overload fun(name: System.String, type: System.Reflection.MemberTypes, bindingAttr: System.Reflection.BindingFlags): (System.Reflection.MemberInfo[])
---@param name System.String
---@return System.Reflection.MemberInfo[]
function CS.System.Type.GetMember(name) end

---@nodiscard
---@overload fun(bindingAttr: System.Reflection.BindingFlags): (System.Reflection.MemberInfo[])
---@return System.Reflection.MemberInfo[]
function CS.System.Type.GetMembers() end

---@nodiscard
---@param member System.Reflection.MemberInfo
---@return System.Reflection.MemberInfo
function CS.System.Type.GetMemberWithSameMetadataDefinitionAs(member) end

---@private
---@nodiscard
---@param member System.Reflection.MemberInfo
---@return System.ArgumentException
function CS.System.Type.CreateGetMemberWithSameMetadataDefinitionAsNotFoundException(member) end

---@nodiscard
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags): System.Reflection.MethodInfo
---@overload fun(name: System.String, types: System.Type[]): System.Reflection.MethodInfo
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags, types: System.Type[]): System.Reflection.MethodInfo
---@overload fun(name: System.String, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.MethodInfo
---@overload fun(name: System.String, genericParameterCount: System.Int32, types: System.Type[]): System.Reflection.MethodInfo
---@overload fun(name: System.String, genericParameterCount: System.Int32, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.MethodInfo
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.MethodInfo
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, callConvention: System.Reflection.CallingConventions, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.MethodInfo
---@overload fun(name: System.String, genericParameterCount: System.Int32, bindingAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.MethodInfo
---@overload fun(name: System.String, genericParameterCount: System.Int32, bindingAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, callConvention: System.Reflection.CallingConventions, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.MethodInfo
---@param name System.String
---@return System.Reflection.MethodInfo
function CS.System.Type.GetMethod(name) end

---@protected
---@nodiscard
---@overload fun(name: System.String, genericParameterCount: System.Int32, bindingAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, callConvention: System.Reflection.CallingConventions, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.MethodInfo
---@param name System.String
---@param bindingAttr System.Reflection.BindingFlags
---@param binder System.Reflection.Binder
---@param callConvention System.Reflection.CallingConventions
---@param types System.Type[]
---@param modifiers System.Reflection.ParameterModifier[]
---@return System.Reflection.MethodInfo
function CS.System.Type.GetMethodImpl(name, bindingAttr, binder, callConvention, types, modifiers) end

---@nodiscard
---@overload fun(bindingAttr: System.Reflection.BindingFlags): (System.Reflection.MethodInfo[])
---@return System.Reflection.MethodInfo[]
function CS.System.Type.GetMethods() end

---@nodiscard
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags): System.Type
---@param name System.String
---@return System.Type
function CS.System.Type.GetNestedType(name) end

---@nodiscard
---@overload fun(bindingAttr: System.Reflection.BindingFlags): (System.Type[])
---@return System.Type[]
function CS.System.Type.GetNestedTypes() end

---@nodiscard
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags): System.Reflection.PropertyInfo
---@overload fun(name: System.String, returnType: System.Type): System.Reflection.PropertyInfo
---@overload fun(name: System.String, types: System.Type[]): System.Reflection.PropertyInfo
---@overload fun(name: System.String, returnType: System.Type, types: System.Type[]): System.Reflection.PropertyInfo
---@overload fun(name: System.String, returnType: System.Type, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.PropertyInfo
---@overload fun(name: System.String, bindingAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, returnType: System.Type, types: System.Type[], modifiers: System.Reflection.ParameterModifier[]): System.Reflection.PropertyInfo
---@param name System.String
---@return System.Reflection.PropertyInfo
function CS.System.Type.GetProperty(name) end

---@protected
---@nodiscard
---@param name System.String
---@param bindingAttr System.Reflection.BindingFlags
---@param binder System.Reflection.Binder
---@param returnType System.Type
---@param types System.Type[]
---@param modifiers System.Reflection.ParameterModifier[]
---@return System.Reflection.PropertyInfo
function CS.System.Type.GetPropertyImpl(name, bindingAttr, binder, returnType, types, modifiers) end

---@nodiscard
---@overload fun(bindingAttr: System.Reflection.BindingFlags): (System.Reflection.PropertyInfo[])
---@return System.Reflection.PropertyInfo[]
function CS.System.Type.GetProperties() end

---@nodiscard
---@return System.Reflection.MemberInfo[]
function CS.System.Type.GetDefaultMembers() end

---@nodiscard
---@param o System.Object
---@return System.RuntimeTypeHandle
function CS.System.Type.GetTypeHandle(o) end

---@nodiscard
---@param args System.Object[]
---@return System.Type[]
function CS.System.Type.GetTypeArray(args) end

---@nodiscard
---@param type System.Type
---@return System.TypeCode
function CS.System.Type.GetTypeCode(type) end

---@package
---@nodiscard
---@param type System.RuntimeType
---@return System.TypeCode
function CS.System.Type.GetRuntimeTypeCode(type) end

---@protected
---@nodiscard
---@return System.TypeCode
function CS.System.Type.GetTypeCodeImpl() end

---@nodiscard
---@overload fun(clsid: System.Guid, throwOnError: System.Boolean): System.Type
---@overload fun(clsid: System.Guid, server: System.String): System.Type
---@overload fun(clsid: System.Guid, server: System.String, throwOnError: System.Boolean): System.Type
---@param clsid System.Guid
---@return System.Type
function CS.System.Type.GetTypeFromCLSID(clsid) end

---@nodiscard
---@overload fun(progID: System.String, throwOnError: System.Boolean): System.Type
---@overload fun(progID: System.String, server: System.String): System.Type
---@overload fun(progID: System.String, server: System.String, throwOnError: System.Boolean): System.Type
---@param progID System.String
---@return System.Type
function CS.System.Type.GetTypeFromProgID(progID) end

---@nodiscard
---@overload fun(name: System.String, invokeAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, target: System.Object, args: System.Object[], culture: System.Globalization.CultureInfo): System.Object
---@overload fun(name: System.String, invokeAttr: System.Reflection.BindingFlags, binder: System.Reflection.Binder, target: System.Object, args: System.Object[], modifiers: System.Reflection.ParameterModifier[], culture: System.Globalization.CultureInfo, namedParameters: System.String[]): System.Object
---@param name System.String
---@param invokeAttr System.Reflection.BindingFlags
---@param binder System.Reflection.Binder
---@param target System.Object
---@param args System.Object[]
---@return System.Object
function CS.System.Type.InvokeMember(name, invokeAttr, binder, target, args) end

---@nodiscard
---@overload fun(name: System.String, ignoreCase: System.Boolean): System.Type
---@param name System.String
---@return System.Type
function CS.System.Type.GetInterface(name) end

---@nodiscard
---@return System.Type[]
function CS.System.Type.GetInterfaces() end

---@nodiscard
---@param interfaceType System.Type
---@return System.Reflection.InterfaceMapping
function CS.System.Type.GetInterfaceMap(interfaceType) end

---@nodiscard
---@param o System.Object
---@return System.Boolean
function CS.System.Type.IsInstanceOfType(o) end

---@nodiscard
---@param other System.Type
---@return System.Boolean
function CS.System.Type.IsEquivalentTo(other) end

---@nodiscard
---@return System.Type
function CS.System.Type.GetEnumUnderlyingType() end

---@nodiscard
---@return System.Array
function CS.System.Type.GetEnumValues() end

---@nodiscard
---@return System.Array
function CS.System.Type.GetEnumValuesAsUnderlyingType() end

---@nodiscard
---@overload fun(rank: System.Int32): System.Type
---@return System.Type
function CS.System.Type.MakeArrayType() end

---@nodiscard
---@return System.Type
function CS.System.Type.MakeByRefType() end

---@nodiscard
---@param ... System.Type
---@return System.Type
function CS.System.Type.MakeGenericType(...) end

---@nodiscard
---@return System.Type
function CS.System.Type.MakePointerType() end

---@nodiscard
---@param genericTypeDefinition System.Type
---@param ... System.Type
---@return System.Type
function CS.System.Type.MakeGenericSignatureType(genericTypeDefinition, ...) end

---@nodiscard
---@param position System.Int32
---@return System.Type
function CS.System.Type.MakeGenericMethodParameter(position) end

---@package
---@nodiscard
---@return System.String
function CS.System.Type.FormatTypeName() end

---@nodiscard
---@return System.String
function CS.System.Type.ToString() end

---@nodiscard
---@overload fun(o: System.Type): System.Boolean
---@param o System.Object
---@return System.Boolean
function CS.System.Type.Equals(o) end

---@nodiscard
---@return System.Int32
function CS.System.Type.GetHashCode() end

---@deprecated
---@nodiscard
---@param typeName System.String
---@param throwIfNotFound System.Boolean
---@param ignoreCase System.Boolean
---@return System.Type
function CS.System.Type.ReflectionOnlyGetType(typeName, throwIfNotFound, ignoreCase) end

---@nodiscard
---@param value System.Object
---@return System.Boolean
function CS.System.Type.IsEnumDefined(value) end

---@nodiscard
---@param value System.Object
---@return System.String
function CS.System.Type.GetEnumName(value) end

---@nodiscard
---@return System.String[]
function CS.System.Type.GetEnumNames() end

---@private
---@nodiscard
---@return System.Array
function CS.System.Type.GetEnumRawConstantValues() end

---@private
---@return nil
---@return System.String[] # enumNames
---@return System.Array # enumValues
function CS.System.Type.GetEnumData() end

---@private
---@nodiscard
---@param array System.Array
---@param value System.Object
---@return System.Int32
function CS.System.Type.BinarySearch(array, value) end

---@package
---@nodiscard
---@param t System.Type
---@return System.Boolean
function CS.System.Type.IsIntegerType(t) end

---@package
---@nodiscard
---@return System.Type
function CS.System.Type.GetRootElementType() end

---@nodiscard
---@param filter fun(m: System.Type, filterCriteria: System.Object): System.Boolean
---@param filterCriteria System.Object
---@return System.Type[]
function CS.System.Type.FindInterfaces(filter, filterCriteria) end

---@nodiscard
---@param memberType System.Reflection.MemberTypes
---@param bindingAttr System.Reflection.BindingFlags
---@param filter fun(m: System.Reflection.MemberInfo, filterCriteria: System.Object): System.Boolean
---@param filterCriteria System.Object
---@return System.Reflection.MemberInfo[]
function CS.System.Type.FindMembers(memberType, bindingAttr, filter, filterCriteria) end

---@nodiscard
---@param c System.Type
---@return System.Boolean
function CS.System.Type.IsSubclassOf(c) end

---@nodiscard
---@param c System.Type
---@return System.Boolean
function CS.System.Type.IsAssignableFrom(c) end

---@package
---@nodiscard
---@param ifaceType System.Type
---@return System.Boolean
function CS.System.Type.ImplementInterface(ifaceType) end

---@private
---@nodiscard
---@param m System.Reflection.MemberInfo
---@param filterCriteria System.Object
---@return System.Boolean
function CS.System.Type.FilterAttributeImpl(m, filterCriteria) end

---@private
---@nodiscard
---@param m System.Reflection.MemberInfo
---@param filterCriteria System.Object
---@param comparison System.StringComparison
---@return System.Boolean
function CS.System.Type.FilterNameImpl(m, filterCriteria, comparison) end

---@class System.UInt16: System.ValueType, integer, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.UInt16>, System.IEquatable<System.UInt16>, System.Numerics.IBinaryInteger<System.UInt16>, System.Numerics.IBinaryNumber<System.UInt16>, System.Numerics.IBitwiseOperators<System.UInt16, System.UInt16, System.UInt16>, System.Numerics.INumber<System.UInt16>, System.Numerics.IComparisonOperators<System.UInt16, System.UInt16, System.Boolean>, System.Numerics.IEqualityOperators<System.UInt16, System.UInt16, System.Boolean>, System.Numerics.IModulusOperators<System.UInt16, System.UInt16, System.UInt16>, System.Numerics.INumberBase<System.UInt16>, System.Numerics.IAdditionOperators<System.UInt16, System.UInt16, System.UInt16>, System.Numerics.IAdditiveIdentity<System.UInt16, System.UInt16>, System.Numerics.IDecrementOperators<System.UInt16>, System.Numerics.IDivisionOperators<System.UInt16, System.UInt16, System.UInt16>, System.Numerics.IIncrementOperators<System.UInt16>, System.Numerics.IMultiplicativeIdentity<System.UInt16, System.UInt16>, System.Numerics.IMultiplyOperators<System.UInt16, System.UInt16, System.UInt16>, System.ISpanParsable<System.UInt16>, System.IParsable<System.UInt16>, System.Numerics.ISubtractionOperators<System.UInt16, System.UInt16, System.UInt16>, System.Numerics.IUnaryPlusOperators<System.UInt16, System.UInt16>, System.Numerics.IUnaryNegationOperators<System.UInt16, System.UInt16>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.UInt16>, System.Numerics.IShiftOperators<System.UInt16, System.Int32, System.UInt16>, System.Numerics.IMinMaxValue<System.UInt16>, System.Numerics.IUnsignedNumber<System.UInt16>, System.IBinaryIntegerParseAndFormatInfo<System.UInt16>
---@field private ["System.Numerics.IAdditiveIdentity<System.UInt16,System.UInt16>.AdditiveIdentity"] System.UInt16
---@field private ["System.Numerics.IBinaryNumber<System.UInt16>.AllBitsSet"] System.UInt16
---@field private ["System.Numerics.IMinMaxValue<System.UInt16>.MinValue"] System.UInt16
---@field private ["System.Numerics.IMinMaxValue<System.UInt16>.MaxValue"] System.UInt16
---@field private ["System.Numerics.IMultiplicativeIdentity<System.UInt16,System.UInt16>.MultiplicativeIdentity"] System.UInt16
---@field private ["System.Numerics.INumberBase<System.UInt16>.One"] System.UInt16
---@field private ["System.Numerics.INumberBase<System.UInt16>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.UInt16>.Zero"] System.UInt16
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.MaxValueDiv10"] System.UInt16
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.OverflowMessage"] System.String
---@field private m_value System.UInt16
---@field MaxValue System.UInt16
---@field MinValue System.UInt16
CS.System.UInt16 = {}

---@nodiscard
---@overload fun(value: System.UInt16): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.UInt16.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.UInt16): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.UInt16.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.UInt16.GetHashCode() end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.UInt16.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.UInt16.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.UInt16
---@overload fun(s: System.String, provider: System.IFormatProvider): System.UInt16
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.UInt16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.UInt16
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.UInt16
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.UInt16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.UInt16
---@param s System.String
---@return System.UInt16
function CS.System.UInt16.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.UInt16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.UInt16
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.UInt16
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.UInt16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.UInt16
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt16
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt16
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt16
---@param s System.String
---@return System.Boolean
---@return System.UInt16 # result
function CS.System.UInt16.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.UInt16.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.UInt16.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.UInt16.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.UInt16.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.UInt16.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.UInt16.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.UInt16.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.UInt16.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.UInt16.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.UInt16.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.UInt16.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.UInt16.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.UInt16.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.UInt16.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.UInt16.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.UInt16.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_CheckedAddition(left, right) end

---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.ValueTuple<System.UInt16, System.UInt16>
function CS.System.UInt16.DivRem(left, right) end

---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.LeadingZeroCount(value) end

---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.PopCount(value) end

---@nodiscard
---@param value System.UInt16
---@param rotateAmount System.Int32
---@return System.UInt16
function CS.System.UInt16.RotateLeft(value, rotateAmount) end

---@nodiscard
---@param value System.UInt16
---@param rotateAmount System.Int32
---@return System.UInt16
function CS.System.UInt16.RotateRight(value, rotateAmount) end

---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.UInt16 # value
function CS.System.UInt16.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.UInt16 # value
function CS.System.UInt16.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.UInt16.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.UInt16.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.UInt16.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.UInt16.TryWriteLittleEndian(destination) end

---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsPow2(value) end

---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.Log2(value) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.Boolean
function CS.System.UInt16.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.Boolean
function CS.System.UInt16.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.Boolean
function CS.System.UInt16.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.Boolean
function CS.System.UInt16.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.Boolean
function CS.System.UInt16.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.Boolean
function CS.System.UInt16.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_Increment(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_CheckedMultiply(left, right) end

---@nodiscard
---@param value System.UInt16
---@param min System.UInt16
---@param max System.UInt16
---@return System.UInt16
function CS.System.UInt16.Clamp(value, min, max) end

---@private
---@nodiscard
---@param value System.UInt16
---@param sign System.UInt16
---@return System.UInt16
function CS.System.UInt16.CopySign(value, sign) end

---@nodiscard
---@param x System.UInt16
---@param y System.UInt16
---@return System.UInt16
function CS.System.UInt16.Max(x, y) end

---@private
---@nodiscard
---@param x System.UInt16
---@param y System.UInt16
---@return System.UInt16
function CS.System.UInt16.MaxNumber(x, y) end

---@nodiscard
---@param x System.UInt16
---@param y System.UInt16
---@return System.UInt16
function CS.System.UInt16.Min(x, y) end

---@private
---@nodiscard
---@param x System.UInt16
---@param y System.UInt16
---@return System.UInt16
function CS.System.UInt16.MinNumber(x, y) end

---@nodiscard
---@param value System.UInt16
---@return System.Int32
function CS.System.UInt16.Sign(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.Abs(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsComplexNumber(value) end

---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsFinite(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsInteger(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsNaN(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsNegative(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsNormal(value) end

---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsOddInteger(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsPositive(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsZero(value) end

---@private
---@nodiscard
---@param x System.UInt16
---@param y System.UInt16
---@return System.UInt16
function CS.System.UInt16.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.UInt16
---@param y System.UInt16
---@return System.UInt16
function CS.System.UInt16.MaxMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param x System.UInt16
---@param y System.UInt16
---@return System.UInt16
function CS.System.UInt16.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.UInt16
---@param y System.UInt16
---@return System.UInt16
function CS.System.UInt16.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param value System.UInt16
---@param shiftAmount System.Int32
---@return System.UInt16
function CS.System.UInt16.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.UInt16
---@param shiftAmount System.Int32
---@return System.UInt16
function CS.System.UInt16.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.UInt16
---@param shiftAmount System.Int32
---@return System.UInt16
function CS.System.UInt16.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param left System.UInt16
---@param right System.UInt16
---@return System.Boolean
function CS.System.UInt16.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.UInt16
---@return System.UInt16
function CS.System.UInt16.MultiplyBy16(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt16
function CS.System.UInt16.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt16
function CS.System.UInt16.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt16
function CS.System.UInt16.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt16 # result
function CS.System.UInt16.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt16 # result
function CS.System.UInt16.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt16 # result
function CS.System.UInt16.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt16 # result
function CS.System.UInt16.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt16 # result
function CS.System.UInt16.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt16 # result
function CS.System.UInt16.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt16
---@return System.Boolean
---@return TOther # result
function CS.System.UInt16.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt16
---@return System.Boolean
---@return TOther # result
function CS.System.UInt16.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt16
---@return System.Boolean
---@return TOther # result
function CS.System.UInt16.TryConvertToTruncating(generic0, value) end

---@class System.UInt32: System.ValueType, integer, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.UInt32>, System.IEquatable<System.UInt32>, System.Numerics.IBinaryInteger<System.UInt32>, System.Numerics.IBinaryNumber<System.UInt32>, System.Numerics.IBitwiseOperators<System.UInt32, System.UInt32, System.UInt32>, System.Numerics.INumber<System.UInt32>, System.Numerics.IComparisonOperators<System.UInt32, System.UInt32, System.Boolean>, System.Numerics.IEqualityOperators<System.UInt32, System.UInt32, System.Boolean>, System.Numerics.IModulusOperators<System.UInt32, System.UInt32, System.UInt32>, System.Numerics.INumberBase<System.UInt32>, System.Numerics.IAdditionOperators<System.UInt32, System.UInt32, System.UInt32>, System.Numerics.IAdditiveIdentity<System.UInt32, System.UInt32>, System.Numerics.IDecrementOperators<System.UInt32>, System.Numerics.IDivisionOperators<System.UInt32, System.UInt32, System.UInt32>, System.Numerics.IIncrementOperators<System.UInt32>, System.Numerics.IMultiplicativeIdentity<System.UInt32, System.UInt32>, System.Numerics.IMultiplyOperators<System.UInt32, System.UInt32, System.UInt32>, System.ISpanParsable<System.UInt32>, System.IParsable<System.UInt32>, System.Numerics.ISubtractionOperators<System.UInt32, System.UInt32, System.UInt32>, System.Numerics.IUnaryPlusOperators<System.UInt32, System.UInt32>, System.Numerics.IUnaryNegationOperators<System.UInt32, System.UInt32>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.UInt32>, System.Numerics.IShiftOperators<System.UInt32, System.Int32, System.UInt32>, System.Numerics.IMinMaxValue<System.UInt32>, System.Numerics.IUnsignedNumber<System.UInt32>, System.IBinaryIntegerParseAndFormatInfo<System.UInt32>
---@field private ["System.Numerics.IAdditiveIdentity<System.UInt32,System.UInt32>.AdditiveIdentity"] System.UInt32
---@field private ["System.Numerics.IBinaryNumber<System.UInt32>.AllBitsSet"] System.UInt32
---@field private ["System.Numerics.IMinMaxValue<System.UInt32>.MinValue"] System.UInt32
---@field private ["System.Numerics.IMinMaxValue<System.UInt32>.MaxValue"] System.UInt32
---@field private ["System.Numerics.IMultiplicativeIdentity<System.UInt32,System.UInt32>.MultiplicativeIdentity"] System.UInt32
---@field private ["System.Numerics.INumberBase<System.UInt32>.One"] System.UInt32
---@field private ["System.Numerics.INumberBase<System.UInt32>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.UInt32>.Zero"] System.UInt32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.MaxValueDiv10"] System.UInt32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.OverflowMessage"] System.String
---@field private m_value System.UInt32
---@field MaxValue System.UInt32
---@field MinValue System.UInt32
CS.System.UInt32 = {}

---@nodiscard
---@overload fun(value: System.UInt32): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.UInt32.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.UInt32): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.UInt32.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.UInt32.GetHashCode() end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.UInt32.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.UInt32.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.UInt32
---@overload fun(s: System.String, provider: System.IFormatProvider): System.UInt32
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.UInt32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.UInt32
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.UInt32
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.UInt32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.UInt32
---@param s System.String
---@return System.UInt32
function CS.System.UInt32.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.UInt32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.UInt32
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.UInt32
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.UInt32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.UInt32
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt32
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt32
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt32
---@param s System.String
---@return System.Boolean
---@return System.UInt32 # result
function CS.System.UInt32.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.UInt32.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.UInt32.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.UInt32.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.UInt32.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.UInt32.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.UInt32.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.UInt32.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.UInt32.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.UInt32.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.UInt32.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.UInt32.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.UInt32.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.UInt32.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.UInt32.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.UInt32.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.UInt32.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_CheckedAddition(left, right) end

---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.ValueTuple<System.UInt32, System.UInt32>
function CS.System.UInt32.DivRem(left, right) end

---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.LeadingZeroCount(value) end

---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.PopCount(value) end

---@nodiscard
---@param value System.UInt32
---@param rotateAmount System.Int32
---@return System.UInt32
function CS.System.UInt32.RotateLeft(value, rotateAmount) end

---@nodiscard
---@param value System.UInt32
---@param rotateAmount System.Int32
---@return System.UInt32
function CS.System.UInt32.RotateRight(value, rotateAmount) end

---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.UInt32 # value
function CS.System.UInt32.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.UInt32 # value
function CS.System.UInt32.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.UInt32.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.UInt32.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.UInt32.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.UInt32.TryWriteLittleEndian(destination) end

---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsPow2(value) end

---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.Log2(value) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.Boolean
function CS.System.UInt32.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.Boolean
function CS.System.UInt32.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.Boolean
function CS.System.UInt32.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.Boolean
function CS.System.UInt32.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.Boolean
function CS.System.UInt32.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.Boolean
function CS.System.UInt32.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_Increment(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_CheckedMultiply(left, right) end

---@nodiscard
---@param value System.UInt32
---@param min System.UInt32
---@param max System.UInt32
---@return System.UInt32
function CS.System.UInt32.Clamp(value, min, max) end

---@private
---@nodiscard
---@param value System.UInt32
---@param sign System.UInt32
---@return System.UInt32
function CS.System.UInt32.CopySign(value, sign) end

---@nodiscard
---@param x System.UInt32
---@param y System.UInt32
---@return System.UInt32
function CS.System.UInt32.Max(x, y) end

---@private
---@nodiscard
---@param x System.UInt32
---@param y System.UInt32
---@return System.UInt32
function CS.System.UInt32.MaxNumber(x, y) end

---@nodiscard
---@param x System.UInt32
---@param y System.UInt32
---@return System.UInt32
function CS.System.UInt32.Min(x, y) end

---@private
---@nodiscard
---@param x System.UInt32
---@param y System.UInt32
---@return System.UInt32
function CS.System.UInt32.MinNumber(x, y) end

---@nodiscard
---@param value System.UInt32
---@return System.Int32
function CS.System.UInt32.Sign(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.Abs(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsComplexNumber(value) end

---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsFinite(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsInteger(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsNaN(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsNegative(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsNormal(value) end

---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsOddInteger(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsPositive(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsZero(value) end

---@private
---@nodiscard
---@param x System.UInt32
---@param y System.UInt32
---@return System.UInt32
function CS.System.UInt32.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.UInt32
---@param y System.UInt32
---@return System.UInt32
function CS.System.UInt32.MaxMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param x System.UInt32
---@param y System.UInt32
---@return System.UInt32
function CS.System.UInt32.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.UInt32
---@param y System.UInt32
---@return System.UInt32
function CS.System.UInt32.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param value System.UInt32
---@param shiftAmount System.Int32
---@return System.UInt32
function CS.System.UInt32.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.UInt32
---@param shiftAmount System.Int32
---@return System.UInt32
function CS.System.UInt32.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.UInt32
---@param shiftAmount System.Int32
---@return System.UInt32
function CS.System.UInt32.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param left System.UInt32
---@param right System.UInt32
---@return System.Boolean
function CS.System.UInt32.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.UInt32
---@return System.UInt32
function CS.System.UInt32.MultiplyBy16(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt32
function CS.System.UInt32.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt32
function CS.System.UInt32.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt32
function CS.System.UInt32.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt32 # result
function CS.System.UInt32.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt32 # result
function CS.System.UInt32.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt32 # result
function CS.System.UInt32.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt32 # result
function CS.System.UInt32.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt32 # result
function CS.System.UInt32.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt32 # result
function CS.System.UInt32.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt32
---@return System.Boolean
---@return TOther # result
function CS.System.UInt32.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt32
---@return System.Boolean
---@return TOther # result
function CS.System.UInt32.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt32
---@return System.Boolean
---@return TOther # result
function CS.System.UInt32.TryConvertToTruncating(generic0, value) end

---@class System.UInt64: System.ValueType, integer, System.IComparable, System.IConvertible, System.ISpanFormattable, System.IFormattable, System.IComparable<System.UInt64>, System.IEquatable<System.UInt64>, System.Numerics.IBinaryInteger<System.UInt64>, System.Numerics.IBinaryNumber<System.UInt64>, System.Numerics.IBitwiseOperators<System.UInt64, System.UInt64, System.UInt64>, System.Numerics.INumber<System.UInt64>, System.Numerics.IComparisonOperators<System.UInt64, System.UInt64, System.Boolean>, System.Numerics.IEqualityOperators<System.UInt64, System.UInt64, System.Boolean>, System.Numerics.IModulusOperators<System.UInt64, System.UInt64, System.UInt64>, System.Numerics.INumberBase<System.UInt64>, System.Numerics.IAdditionOperators<System.UInt64, System.UInt64, System.UInt64>, System.Numerics.IAdditiveIdentity<System.UInt64, System.UInt64>, System.Numerics.IDecrementOperators<System.UInt64>, System.Numerics.IDivisionOperators<System.UInt64, System.UInt64, System.UInt64>, System.Numerics.IIncrementOperators<System.UInt64>, System.Numerics.IMultiplicativeIdentity<System.UInt64, System.UInt64>, System.Numerics.IMultiplyOperators<System.UInt64, System.UInt64, System.UInt64>, System.ISpanParsable<System.UInt64>, System.IParsable<System.UInt64>, System.Numerics.ISubtractionOperators<System.UInt64, System.UInt64, System.UInt64>, System.Numerics.IUnaryPlusOperators<System.UInt64, System.UInt64>, System.Numerics.IUnaryNegationOperators<System.UInt64, System.UInt64>, System.IUtf8SpanFormattable, System.IUtf8SpanParsable<System.UInt64>, System.Numerics.IShiftOperators<System.UInt64, System.Int32, System.UInt64>, System.Numerics.IMinMaxValue<System.UInt64>, System.Numerics.IUnsignedNumber<System.UInt64>, System.IBinaryIntegerParseAndFormatInfo<System.UInt64>
---@field private ["System.Numerics.IAdditiveIdentity<System.UInt64,System.UInt64>.AdditiveIdentity"] System.UInt64
---@field private ["System.Numerics.IBinaryNumber<System.UInt64>.AllBitsSet"] System.UInt64
---@field private ["System.Numerics.IMinMaxValue<System.UInt64>.MinValue"] System.UInt64
---@field private ["System.Numerics.IMinMaxValue<System.UInt64>.MaxValue"] System.UInt64
---@field private ["System.Numerics.IMultiplicativeIdentity<System.UInt64,System.UInt64>.MultiplicativeIdentity"] System.UInt64
---@field private ["System.Numerics.INumberBase<System.UInt64>.One"] System.UInt64
---@field private ["System.Numerics.INumberBase<System.UInt64>.Radix"] System.Int32
---@field private ["System.Numerics.INumberBase<System.UInt64>.Zero"] System.UInt64
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.IsSigned"] System.Boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.MaxDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.MaxHexDigitCount"] System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.MaxValueDiv10"] System.UInt64
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.OverflowMessage"] System.String
---@field private m_value System.UInt64
---@field MaxValue System.UInt64
---@field MinValue System.UInt64
CS.System.UInt64 = {}

---@nodiscard
---@overload fun(value: System.UInt64): System.Int32
---@param value System.Object
---@return System.Int32
function CS.System.UInt64.CompareTo(value) end

---@nodiscard
---@overload fun(obj: System.UInt64): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.System.UInt64.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.UInt64.GetHashCode() end

---@nodiscard
---@overload fun(provider: System.IFormatProvider): System.String
---@overload fun(format: System.String): System.String
---@overload fun(format: System.String, provider: System.IFormatProvider): System.String
---@return System.String
function CS.System.UInt64.ToString() end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format?: System.ReadOnlySpan<System.Char>, provider?: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format? System.ReadOnlySpan<System.Char>
---@param provider? System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.UInt64.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(s: System.String, style: System.Globalization.NumberStyles): System.UInt64
---@overload fun(s: System.String, provider: System.IFormatProvider): System.UInt64
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.UInt64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.UInt64
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.UInt64
---@overload fun(s: System.ReadOnlySpan<System.Char>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.UInt64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style?: System.Globalization.NumberStyles, provider?: System.IFormatProvider): System.UInt64
---@param s System.String
---@return System.UInt64
function CS.System.UInt64.Parse(s) end

---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>): System.Boolean, System.UInt64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>): System.Boolean, System.UInt64
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Boolean, System.UInt64
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.UInt64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, provider: System.IFormatProvider): System.Boolean, System.UInt64
---@overload fun(s: System.String, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt64
---@overload fun(s: System.ReadOnlySpan<System.Char>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt64
---@overload fun(utf8Text: System.ReadOnlySpan<System.Byte>, style: System.Globalization.NumberStyles, provider: System.IFormatProvider): System.Boolean, System.UInt64
---@param s System.String
---@return System.Boolean
---@return System.UInt64 # result
function CS.System.UInt64.TryParse(s) end

---@nodiscard
---@return System.TypeCode
function CS.System.UInt64.GetTypeCode() end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Boolean
function CS.System.UInt64.ToBoolean(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Char
function CS.System.UInt64.ToChar(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.SByte
function CS.System.UInt64.ToSByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Byte
function CS.System.UInt64.ToByte(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int16
function CS.System.UInt64.ToInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt16
function CS.System.UInt64.ToUInt16(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int32
function CS.System.UInt64.ToInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt32
function CS.System.UInt64.ToUInt32(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Int64
function CS.System.UInt64.ToInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.UInt64
function CS.System.UInt64.ToUInt64(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Single
function CS.System.UInt64.ToSingle(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Double
function CS.System.UInt64.ToDouble(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.Decimal
function CS.System.UInt64.ToDecimal(provider) end

---@private
---@nodiscard
---@param provider System.IFormatProvider
---@return System.DateTime
function CS.System.UInt64.ToDateTime(provider) end

---@private
---@nodiscard
---@param type System.Type
---@param provider System.IFormatProvider
---@return System.Object
function CS.System.UInt64.ToType(type, provider) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_Addition(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_CheckedAddition(left, right) end

---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.ValueTuple<System.UInt64, System.UInt64>
function CS.System.UInt64.DivRem(left, right) end

---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.LeadingZeroCount(value) end

---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.PopCount(value) end

---@nodiscard
---@param value System.UInt64
---@param rotateAmount System.Int32
---@return System.UInt64
function CS.System.UInt64.RotateLeft(value, rotateAmount) end

---@nodiscard
---@param value System.UInt64
---@param rotateAmount System.Int32
---@return System.UInt64
function CS.System.UInt64.RotateRight(value, rotateAmount) end

---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.TrailingZeroCount(value) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.UInt64 # value
function CS.System.UInt64.TryReadBigEndian(source, isUnsigned) end

---@private
---@nodiscard
---@param source System.ReadOnlySpan<System.Byte>
---@param isUnsigned System.Boolean
---@return System.Boolean
---@return System.UInt64 # value
function CS.System.UInt64.TryReadLittleEndian(source, isUnsigned) end

---@private
---@nodiscard
---@return System.Int32
function CS.System.UInt64.GetShortestBitLength() end

---@private
---@nodiscard
---@return System.Int32
function CS.System.UInt64.GetByteCount() end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.UInt64.TryWriteBigEndian(destination) end

---@private
---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.UInt64.TryWriteLittleEndian(destination) end

---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsPow2(value) end

---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.Log2(value) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_BitwiseAnd(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_BitwiseOr(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_ExclusiveOr(left, right) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_OnesComplement(value) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.Boolean
function CS.System.UInt64.op_LessThan(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.Boolean
function CS.System.UInt64.op_LessThanOrEqual(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.Boolean
function CS.System.UInt64.op_GreaterThan(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.Boolean
function CS.System.UInt64.op_GreaterThanOrEqual(left, right) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_Decrement(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_CheckedDecrement(value) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_Division(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.Boolean
function CS.System.UInt64.op_Equality(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.Boolean
function CS.System.UInt64.op_Inequality(left, right) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_Increment(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_CheckedIncrement(value) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_Modulus(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_Multiply(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_CheckedMultiply(left, right) end

---@nodiscard
---@param value System.UInt64
---@param min System.UInt64
---@param max System.UInt64
---@return System.UInt64
function CS.System.UInt64.Clamp(value, min, max) end

---@private
---@nodiscard
---@param value System.UInt64
---@param sign System.UInt64
---@return System.UInt64
function CS.System.UInt64.CopySign(value, sign) end

---@nodiscard
---@param x System.UInt64
---@param y System.UInt64
---@return System.UInt64
function CS.System.UInt64.Max(x, y) end

---@private
---@nodiscard
---@param x System.UInt64
---@param y System.UInt64
---@return System.UInt64
function CS.System.UInt64.MaxNumber(x, y) end

---@nodiscard
---@param x System.UInt64
---@param y System.UInt64
---@return System.UInt64
function CS.System.UInt64.Min(x, y) end

---@private
---@nodiscard
---@param x System.UInt64
---@param y System.UInt64
---@return System.UInt64
function CS.System.UInt64.MinNumber(x, y) end

---@nodiscard
---@param value System.UInt64
---@return System.Int32
function CS.System.UInt64.Sign(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.Abs(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsCanonical(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsComplexNumber(value) end

---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsEvenInteger(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsFinite(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsImaginaryNumber(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsInteger(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsNaN(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsNegative(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsNegativeInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsNormal(value) end

---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsOddInteger(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsPositive(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsPositiveInfinity(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsRealNumber(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsSubnormal(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsZero(value) end

---@private
---@nodiscard
---@param x System.UInt64
---@param y System.UInt64
---@return System.UInt64
function CS.System.UInt64.MaxMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.UInt64
---@param y System.UInt64
---@return System.UInt64
function CS.System.UInt64.MaxMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param x System.UInt64
---@param y System.UInt64
---@return System.UInt64
function CS.System.UInt64.MinMagnitude(x, y) end

---@private
---@nodiscard
---@param x System.UInt64
---@param y System.UInt64
---@return System.UInt64
function CS.System.UInt64.MinMagnitudeNumber(x, y) end

---@private
---@nodiscard
---@param value System.UInt64
---@param shiftAmount System.Int32
---@return System.UInt64
function CS.System.UInt64.op_LeftShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.UInt64
---@param shiftAmount System.Int32
---@return System.UInt64
function CS.System.UInt64.op_RightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param value System.UInt64
---@param shiftAmount System.Int32
---@return System.UInt64
function CS.System.UInt64.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_Subtraction(left, right) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_CheckedSubtraction(left, right) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_UnaryNegation(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_CheckedUnaryNegation(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.op_UnaryPlus(value) end

---@private
---@nodiscard
---@param left System.UInt64
---@param right System.UInt64
---@return System.Boolean
function CS.System.UInt64.IsGreaterThanAsUnsigned(left, right) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.MultiplyBy10(value) end

---@private
---@nodiscard
---@param value System.UInt64
---@return System.UInt64
function CS.System.UInt64.MultiplyBy16(value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt64
function CS.System.UInt64.CreateChecked(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt64
function CS.System.UInt64.CreateSaturating(generic0, value) end

---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.UInt64
function CS.System.UInt64.CreateTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt64 # result
function CS.System.UInt64.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt64 # result
function CS.System.UInt64.TryConvertFromChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt64 # result
function CS.System.UInt64.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt64 # result
function CS.System.UInt64.TryConvertFromSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt64 # result
function CS.System.UInt64.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return System.Boolean
---@return System.UInt64 # result
function CS.System.UInt64.TryConvertFromTruncating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt64
---@return System.Boolean
---@return TOther # result
function CS.System.UInt64.TryConvertToChecked(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt64
---@return System.Boolean
---@return TOther # result
function CS.System.UInt64.TryConvertToSaturating(generic0, value) end

---@private
---@nodiscard
---@generic TOther
---@param generic0 userdata
---@param value System.UInt64
---@return System.Boolean
---@return TOther # result
function CS.System.UInt64.TryConvertToTruncating(generic0, value) end

---@class System.ValueType: System.Object
CS.System.ValueType = {}

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.System.ValueType.Equals(obj) end

---@private
---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.System.ValueType.CanCompareBits(obj) end

---@nodiscard
---@return System.Int32
function CS.System.ValueType.GetHashCode() end

---@nodiscard
---@return System.String
function CS.System.ValueType.ToString() end

---@class System.Void: System.ValueType
CS.System.Void = {}
