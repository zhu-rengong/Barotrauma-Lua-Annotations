---@meta

--- Auto-generated from System.Runtime
--- Auto-generated from System.Console
--- Namespace: System

---@class CS.System.Array
---@field IsFixedSize boolean
---@field IsReadOnly boolean
---@field IsSynchronized boolean
---@field Length integer
---@field LongLength integer
---@field MaxLength integer
---@field package NativeLength CS.System.UIntPtr
---@field Rank integer
---@field SyncRoot any
---@field private ["System.Collections.ICollection.Count"] integer
---@field [integer] any
---@operator len: integer
CS.System.Array = {}

---@private
---@param value any
---@return integer
function CS.System.Array.Add(value) end

---@param array CS.System.Array
---@param value any
---@return integer
---@overload fun(array: CS.System.Array, value: any, comparer: CS.System.Collections.IComparer): integer
---@overload fun(array: CS.System.Array, index: integer, length: integer, value: any): integer
---@overload fun(array: CS.System.Array, index: integer, length: integer, value: any, comparer: CS.System.Collections.IComparer): integer
function CS.System.Array.BinarySearch(array, value) end

---@private
---@overload fun(array: CS.System.Array)
---@overload fun(array: CS.System.Array, index: integer, length: integer)
function CS.System.Array.Clear() end

---@return any
function CS.System.Array.Clone() end

---@private
---@param other any
---@param comparer CS.System.Collections.IComparer
---@return integer
function CS.System.Array.CompareTo(other, comparer) end

---@param sourceArray CS.System.Array
---@param sourceIndex integer
---@param destinationArray CS.System.Array
---@param destinationIndex integer
---@param length integer
function CS.System.Array.ConstrainedCopy(sourceArray, sourceIndex, destinationArray, destinationIndex, length) end

---@private
---@param value any
---@return boolean
function CS.System.Array.Contains(value) end

---@param sourceArray CS.System.Array
---@param destinationArray CS.System.Array
---@param length integer
---@overload fun(sourceArray: CS.System.Array, destinationArray: CS.System.Array, length: integer)
---@overload fun(sourceArray: CS.System.Array, sourceIndex: integer, destinationArray: CS.System.Array, destinationIndex: integer, length: integer)
---@overload fun(sourceArray: CS.System.Array, sourceIndex: integer, destinationArray: CS.System.Array, destinationIndex: integer, length: integer)
function CS.System.Array.Copy(sourceArray, destinationArray, length) end

---@private
---@param sourceArray CS.System.Array
---@param sourceIndex integer
---@param destinationArray CS.System.Array
---@param destinationIndex integer
---@param length integer
---@param reliable boolean
function CS.System.Array.CopyImpl(sourceArray, sourceIndex, destinationArray, destinationIndex, length, reliable) end

---@private
---@param sourceArray CS.System.Array
---@param sourceIndex integer
---@param destinationArray CS.System.Array
---@param destinationIndex integer
---@param length integer
function CS.System.Array.CopySlow(sourceArray, sourceIndex, destinationArray, destinationIndex, length) end

---@param array CS.System.Array
---@param index integer
---@overload fun(array: CS.System.Array, index: integer)
function CS.System.Array.CopyTo(array, index) end

---@param elementType CS.System.Type
---@param length integer
---@return CS.System.Array
---@overload fun(elementType: CS.System.Type, ...: integer): CS.System.Array
---@overload fun(elementType: CS.System.Type, ...: integer): CS.System.Array
---@overload fun(elementType: CS.System.Type, length1: integer, length2: integer): CS.System.Array
---@overload fun(elementType: CS.System.Type, lengths: integer[], lowerBounds: integer[]): CS.System.Array
---@overload fun(elementType: CS.System.Type, length1: integer, length2: integer, length3: integer): CS.System.Array
function CS.System.Array.CreateInstance(elementType, length) end

---@private
---@param other any
---@param comparer CS.System.Collections.IEqualityComparer
---@return boolean
function CS.System.Array.Equals(other, comparer) end

---@package
---@return CS.System.Reflection.CorElementType
function CS.System.Array.GetCorElementTypeOfElementType() end

---@return CS.System.Collections.IEnumerator
function CS.System.Array.GetEnumerator() end

---@private
---@param rawIndex integer
---@return CS.System.IntPtr
---@overload fun(): CS.System.IntPtr
function CS.System.Array.GetFlattenedIndex(rawIndex) end

---@private
---@param comparer CS.System.Collections.IEqualityComparer
---@return integer
function CS.System.Array.GetHashCode(comparer) end

---@param dimension integer
---@return integer
function CS.System.Array.GetLength(dimension) end

---@param dimension integer
---@return integer
function CS.System.Array.GetLongLength(dimension) end

---@param dimension integer
---@return integer
function CS.System.Array.GetLowerBound(dimension) end

---@private
---@param low integer
---@param hi integer
---@return integer
function CS.System.Array.GetMedian(low, hi) end

---@param dimension integer
---@return integer
function CS.System.Array.GetUpperBound(dimension) end

---@param ... integer
---@return any
---@overload fun(index: integer): any
---@overload fun(index: integer): any
---@overload fun(...: integer): any
---@overload fun(index1: integer, index2: integer): any
---@overload fun(index1: integer, index2: integer): any
---@overload fun(index1: integer, index2: integer, index3: integer): any
---@overload fun(index1: integer, index2: integer, index3: integer): any
function CS.System.Array.GetValue(...) end

---@private
---@param value any
---@return integer
---@overload fun(array: CS.System.Array, value: any): integer
---@overload fun(array: CS.System.Array, value: any, startIndex: integer): integer
---@overload fun(array: CS.System.Array, value: any, startIndex: integer, count: integer): integer
function CS.System.Array.IndexOf(value) end

function CS.System.Array.Initialize() end

---@private
---@param index integer
---@param value any
function CS.System.Array.Insert(index, value) end

---@package
---@param flattenedIndex CS.System.IntPtr
---@return any
function CS.System.Array.InternalGetValue(flattenedIndex) end

---@private
---@param value any
---@param flattenedIndex CS.System.IntPtr
function CS.System.Array.InternalSetValue(value, flattenedIndex) end

---@private
---@param sourceArray CS.System.Array
---@param destinationArray CS.System.Array
---@return boolean
function CS.System.Array.IsSimpleCopy(sourceArray, destinationArray) end

---@private
---@param value any
---@return boolean
function CS.System.Array.IsValueOfElementType(value) end

---@param array CS.System.Array
---@param value any
---@return integer
---@overload fun(array: CS.System.Array, value: any, startIndex: integer): integer
---@overload fun(array: CS.System.Array, value: any, startIndex: integer, count: integer): integer
function CS.System.Array.LastIndexOf(array, value) end

---@private
---@param value any
function CS.System.Array.Remove(value) end

---@private
---@param index integer
function CS.System.Array.RemoveAt(index) end

---@param array CS.System.Array
---@overload fun(array: CS.System.Array, index: integer, length: integer)
function CS.System.Array.Reverse(array) end

---@param value any
---@param index integer
---@overload fun(value: any, ...: integer)
---@overload fun(value: any, index: integer)
---@overload fun(value: any, ...: integer)
---@overload fun(value: any, index1: integer, index2: integer)
---@overload fun(value: any, index1: integer, index2: integer)
---@overload fun(value: any, index1: integer, index2: integer, index3: integer)
---@overload fun(value: any, index1: integer, index2: integer, index3: integer)
function CS.System.Array.SetValue(value, index) end

---@param array CS.System.Array
---@overload fun(keys: CS.System.Array, items: CS.System.Array)
---@overload fun(array: CS.System.Array, comparer: CS.System.Collections.IComparer)
---@overload fun(array: CS.System.Array, index: integer, length: integer)
---@overload fun(keys: CS.System.Array, items: CS.System.Array, comparer: CS.System.Collections.IComparer)
---@overload fun(keys: CS.System.Array, items: CS.System.Array, index: integer, length: integer)
---@overload fun(array: CS.System.Array, index: integer, length: integer, comparer: CS.System.Collections.IComparer)
---@overload fun(keys: CS.System.Array, items: CS.System.Array, index: integer, length: integer, comparer: CS.System.Collections.IComparer)
function CS.System.Array.Sort(array) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@return T[]
function CS.System.Array.AsReadOnly(generic0, array) end

---@generic TInput
---@generic TOutput
---@param generic0 userdata
---@param generic1 userdata
---@param array TInput[]
---@param converter fun(input: TInput): TOutput
---@return TOutput[]
function CS.System.Array.ConvertAll(generic0, generic1, array, converter) end

---@generic T
---@param generic0 userdata
---@return T[]
function CS.System.Array.Empty(generic0) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): boolean
---@return boolean
function CS.System.Array.Exists(generic0, array, match) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param value T
---@overload fun(generic0: userdata, array: T[], value: T, startIndex: integer, count: integer)
function CS.System.Array.Fill(generic0, array, value) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): boolean
---@return T
function CS.System.Array.Find(generic0, array, match) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): boolean
---@return T[]
function CS.System.Array.FindAll(generic0, array, match) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): boolean
---@return integer
---@overload fun(generic0: userdata, array: T[], startIndex: integer, match: (fun(obj: T): boolean)): integer
---@overload fun(generic0: userdata, array: T[], startIndex: integer, count: integer, match: (fun(obj: T): boolean)): integer
function CS.System.Array.FindIndex(generic0, array, match) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): boolean
---@return T
function CS.System.Array.FindLast(generic0, array, match) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): boolean
---@return integer
---@overload fun(generic0: userdata, array: T[], startIndex: integer, match: (fun(obj: T): boolean)): integer
---@overload fun(generic0: userdata, array: T[], startIndex: integer, count: integer, match: (fun(obj: T): boolean)): integer
function CS.System.Array.FindLastIndex(generic0, array, match) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param action fun(obj: T)
function CS.System.Array.ForEach(generic0, array, action) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param newSize integer
---@return nil
---@return T[]
function CS.System.Array.Resize(generic0, array, newSize) end

---@generic T
---@param generic0 userdata
---@param array T[]
---@param match fun(obj: T): boolean
---@return boolean
function CS.System.Array.TrueForAll(generic0, array, match) end

--- return type 'Span`1' is a ref struct and cannot be returned to Lua
---@private
---@generic T
---@param generic0 userdata
---@param array CS.System.Array
---@param adjustedIndex integer
---@param length integer
function CS.System.Array.UnsafeArrayAsSpan(generic0, array, adjustedIndex, length) end

---@class CS.System.Attribute
---@field TypeId any
CS.System.Attribute = {}

---@private
---@param attributeList CS.System.Attribute[]
---@param attributes CS.System.Attribute[]
---@param types table<CS.System.Type, CS.System.AttributeUsageAttribute>
function CS.System.Attribute.AddAttributesToList(attributeList, attributes, types) end

---@private
---@param thisValue any
---@param thatValue any
---@return boolean
function CS.System.Attribute.AreFieldValuesEqual(thisValue, thatValue) end

---@private
---@param attributeList CS.System.Attribute[]
---@param attributes CS.System.Attribute[]
---@param types table<CS.System.Type, CS.System.AttributeUsageAttribute>
function CS.System.Attribute.CopyToAttributeList(attributeList, attributes, types) end

---@private
---@param elementType CS.System.Type
---@param elementCount integer
---@return CS.System.Attribute[]
function CS.System.Attribute.CreateAttributeArrayHelper(elementType, elementCount) end

---@param obj any
---@return boolean
function CS.System.Attribute.Equals(obj) end

---@param element CS.System.Reflection.MemberInfo
---@param attributeType CS.System.Type
---@return CS.System.Attribute
---@overload fun(element: CS.System.Reflection.ParameterInfo, attributeType: CS.System.Type): CS.System.Attribute
---@overload fun(element: CS.System.Reflection.Module, attributeType: CS.System.Type): CS.System.Attribute
---@overload fun(element: CS.System.Reflection.Assembly, attributeType: CS.System.Type): CS.System.Attribute
---@overload fun(element: CS.System.Reflection.MemberInfo, attributeType: CS.System.Type, inherit: boolean): CS.System.Attribute
---@overload fun(element: CS.System.Reflection.ParameterInfo, attributeType: CS.System.Type, inherit: boolean): CS.System.Attribute
---@overload fun(element: CS.System.Reflection.Module, attributeType: CS.System.Type, inherit: boolean): CS.System.Attribute
---@overload fun(element: CS.System.Reflection.Assembly, attributeType: CS.System.Type, inherit: boolean): CS.System.Attribute
function CS.System.Attribute.GetCustomAttribute(element, attributeType) end

---@param element CS.System.Reflection.MemberInfo
---@return CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.ParameterInfo): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.Module): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.Assembly): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.MemberInfo, attributeType: CS.System.Type): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.MemberInfo, inherit: boolean): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.ParameterInfo, attributeType: CS.System.Type): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.ParameterInfo, inherit: boolean): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.Module, attributeType: CS.System.Type): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.Module, inherit: boolean): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.Assembly, attributeType: CS.System.Type): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.Assembly, inherit: boolean): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.MemberInfo, attributeType: CS.System.Type, inherit: boolean): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.ParameterInfo, attributeType: CS.System.Type, inherit: boolean): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.Module, attributeType: CS.System.Type, inherit: boolean): CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.Assembly, attributeType: CS.System.Type, inherit: boolean): CS.System.Attribute[]
function CS.System.Attribute.GetCustomAttributes(element) end

---@return integer
function CS.System.Attribute.GetHashCode() end

---@private
---@param element CS.System.Reflection.PropertyInfo
---@return CS.System.Type[]
function CS.System.Attribute.GetIndexParameterTypes(element) end

---@private
---@param ev CS.System.Reflection.EventInfo
---@return CS.System.Reflection.EventInfo
---@overload fun(param: CS.System.Reflection.ParameterInfo): CS.System.Reflection.ParameterInfo
---@overload fun(property: CS.System.Reflection.PropertyInfo, propertyParameters: CS.System.Type[]): CS.System.Reflection.PropertyInfo
function CS.System.Attribute.GetParentDefinition(ev) end

---@private
---@param type CS.System.Type
---@return CS.System.AttributeUsageAttribute
function CS.System.Attribute.InternalGetAttributeUsage(type) end

---@private
---@param element CS.System.Reflection.PropertyInfo
---@param type CS.System.Type
---@param inherit boolean
---@return CS.System.Attribute[]
---@overload fun(element: CS.System.Reflection.EventInfo, type: CS.System.Type, inherit: boolean): CS.System.Attribute[]
function CS.System.Attribute.InternalGetCustomAttributes(element, type, inherit) end

---@private
---@param element CS.System.Reflection.PropertyInfo
---@param attributeType CS.System.Type
---@param inherit boolean
---@return boolean
---@overload fun(element: CS.System.Reflection.EventInfo, attributeType: CS.System.Type, inherit: boolean): boolean
function CS.System.Attribute.InternalIsDefined(element, attributeType, inherit) end

---@private
---@param param CS.System.Reflection.ParameterInfo
---@param type CS.System.Type
---@param inherit boolean
---@return CS.System.Attribute[]
function CS.System.Attribute.InternalParamGetCustomAttributes(param, type, inherit) end

---@private
---@param param CS.System.Reflection.ParameterInfo
---@param type CS.System.Type
---@param inherit boolean
---@return boolean
function CS.System.Attribute.InternalParamIsDefined(param, type, inherit) end

---@return boolean
function CS.System.Attribute.IsDefaultAttribute() end

---@param element CS.System.Reflection.MemberInfo
---@param attributeType CS.System.Type
---@return boolean
---@overload fun(element: CS.System.Reflection.ParameterInfo, attributeType: CS.System.Type): boolean
---@overload fun(element: CS.System.Reflection.Module, attributeType: CS.System.Type): boolean
---@overload fun(element: CS.System.Reflection.Assembly, attributeType: CS.System.Type): boolean
---@overload fun(element: CS.System.Reflection.MemberInfo, attributeType: CS.System.Type, inherit: boolean): boolean
---@overload fun(element: CS.System.Reflection.ParameterInfo, attributeType: CS.System.Type, inherit: boolean): boolean
---@overload fun(element: CS.System.Reflection.Module, attributeType: CS.System.Type, inherit: boolean): boolean
---@overload fun(element: CS.System.Reflection.Assembly, attributeType: CS.System.Type, inherit: boolean): boolean
function CS.System.Attribute.IsDefined(element, attributeType) end

---@param obj any
---@return boolean
function CS.System.Attribute.Match(obj) end

---@class CS.System.Boolean
---@field private m_value boolean
---@field FalseString string
---@field TrueString string
---@overload fun(): boolean
CS.System.Boolean = {}

---@param obj any
---@return integer
---@overload fun(value: boolean): integer
function CS.System.Boolean.CompareTo(obj) end

---@param obj any
---@return boolean
---@overload fun(obj: boolean): boolean
function CS.System.Boolean.Equals(obj) end

---@return integer
function CS.System.Boolean.GetHashCode() end

---@return CS.System.TypeCode
function CS.System.Boolean.GetTypeCode() end

--- parameter 'value' is a ref struct and cannot be passed from Lua
---@package
---@return boolean
function CS.System.Boolean.IsFalseStringIgnoreCase() end

--- parameter 'value' is a ref struct and cannot be passed from Lua
---@package
---@return boolean
function CS.System.Boolean.IsTrueStringIgnoreCase() end

---@param value string
---@return boolean
---@overload fun(): boolean
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean
---@overload fun(provider: CS.System.IFormatProvider): boolean
function CS.System.Boolean.Parse(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Boolean.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Boolean.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Boolean.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Boolean.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Boolean.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Boolean.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Boolean.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Boolean.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Boolean.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Boolean.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Boolean.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
function CS.System.Boolean.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Boolean.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Boolean.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Boolean.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Boolean.ToUInt64(provider) end

--- parameter 'value' is a ref struct and cannot be passed from Lua
---@private
function CS.System.Boolean.TrimWhiteSpaceAndNull() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@return boolean
---@return integer
function CS.System.Boolean.TryFormat() end

---@param value string
---@return boolean
---@return boolean
---@overload fun(): boolean, boolean
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, boolean
---@overload fun(provider: CS.System.IFormatProvider): boolean, boolean
function CS.System.Boolean.TryParse(value) end

---@class CS.System.Byte
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.MaxValueDiv10"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Byte>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.Byte,System.Byte>.AdditiveIdentity"] integer
---@field private ["System.Numerics.IBinaryNumber<System.Byte>.AllBitsSet"] integer
---@field private ["System.Numerics.IMinMaxValue<System.Byte>.MaxValue"] integer
---@field private ["System.Numerics.IMinMaxValue<System.Byte>.MinValue"] integer
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Byte,System.Byte>.MultiplicativeIdentity"] integer
---@field private ["System.Numerics.INumberBase<System.Byte>.One"] integer
---@field private ["System.Numerics.INumberBase<System.Byte>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.Byte>.Zero"] integer
---@field private m_value integer
---@field MaxValue integer
---@field MinValue integer
---@overload fun(): integer
CS.System.Byte = {}

---@private
---@param value integer
---@return integer
function CS.System.Byte.Abs(value) end

---@private
---@param value integer
---@return integer
---@overload fun(value: string): integer
---@overload fun(value: integer): integer
---@overload fun(value: integer): integer
---@overload fun(value: string): integer
function CS.System.Byte.CastFrom(value) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.CastToUInt32(value) end

---@param value integer
---@param min integer
---@param max integer
---@return integer
function CS.System.Byte.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: integer): integer
function CS.System.Byte.CompareTo(value) end

---@private
---@param value integer
---@param sign integer
---@return integer
function CS.System.Byte.CopySign(value, sign) end

---@param left integer
---@param right integer
---@return CS.System.ValueTuple<integer, integer>
function CS.System.Byte.DivRem(left, right) end

---@param obj any
---@return boolean
---@overload fun(obj: integer): boolean
function CS.System.Byte.Equals(obj) end

---@private
---@return integer
function CS.System.Byte.GetByteCount() end

---@return integer
function CS.System.Byte.GetHashCode() end

---@private
---@return integer
function CS.System.Byte.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.Byte.GetTypeCode() end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsCanonical(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsComplexNumber(value) end

---@param value integer
---@return boolean
function CS.System.Byte.IsEvenInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsFinite(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Byte.IsGreaterThanAsUnsigned(left, right) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsImaginaryNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsNaN(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsNegative(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsNegativeInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsNormal(value) end

---@param value integer
---@return boolean
function CS.System.Byte.IsOddInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsPositive(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsPositiveInfinity(value) end

---@param value integer
---@return boolean
function CS.System.Byte.IsPow2(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsRealNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsSubnormal(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Byte.IsZero(value) end

---@param value integer
---@return integer
function CS.System.Byte.LeadingZeroCount(value) end

---@param value integer
---@return integer
function CS.System.Byte.Log2(value) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Byte.Max(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Byte.MaxMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Byte.MaxMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Byte.MaxNumber(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Byte.Min(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Byte.MinMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Byte.MinMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Byte.MinNumber(x, y) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.MultiplyBy10(value) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.MultiplyBy16(value) end

---@param s string
---@return integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
function CS.System.Byte.Parse(s) end

---@param value integer
---@return integer
function CS.System.Byte.PopCount(value) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.Byte.RotateLeft(value, rotateAmount) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.Byte.RotateRight(value, rotateAmount) end

---@param value integer
---@return integer
function CS.System.Byte.Sign(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Byte.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Byte.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Byte.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Byte.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Byte.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Byte.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Byte.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Byte.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Byte.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Byte.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Byte.ToSingle(provider) end

---@return string
---@overload fun(format: string): string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.Byte.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Byte.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Byte.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Byte.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Byte.ToUInt64(provider) end

---@param value integer
---@return integer
function CS.System.Byte.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Byte.TryFormat(provider) end

---@param s string
---@return boolean
---@return integer
---@overload fun(): boolean, integer
---@overload fun(): boolean, integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Byte.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.Byte.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.Byte.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Byte.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Byte.TryWriteLittleEndian() end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_Addition(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_BitwiseAnd(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_BitwiseOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_CheckedAddition(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.op_CheckedDecrement(value) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.op_CheckedIncrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_CheckedMultiply(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_CheckedSubtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.op_CheckedUnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.op_Decrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_Division(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Byte.op_Equality(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_ExclusiveOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Byte.op_GreaterThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Byte.op_GreaterThanOrEqual(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.op_Increment(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Byte.op_Inequality(left, right) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Byte.op_LeftShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Byte.op_LessThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Byte.op_LessThanOrEqual(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_Modulus(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_Multiply(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.op_OnesComplement(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Byte.op_RightShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Byte.op_Subtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.op_UnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.Byte.op_UnaryPlus(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Byte.op_UnsignedRightShift(value, shiftAmount) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Byte.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Byte.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Byte.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Byte.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Byte.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Byte.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Byte.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Byte.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Byte.TryConvertToTruncating(generic0, value) end

---@class CS.System.Char
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.MaxValueDiv10"] string
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Char>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.Char,System.Char>.AdditiveIdentity"] string
---@field private ["System.Numerics.IBinaryNumber<System.Char>.AllBitsSet"] string
---@field private ["System.Numerics.IMinMaxValue<System.Char>.MaxValue"] string
---@field private ["System.Numerics.IMinMaxValue<System.Char>.MinValue"] string
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Char,System.Char>.MultiplicativeIdentity"] string
---@field private ["System.Numerics.INumberBase<System.Char>.One"] string
---@field private ["System.Numerics.INumberBase<System.Char>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.Char>.Zero"] string
---@field private m_value string
---@field MaxValue string
---@field MinValue string
---@overload fun(): string
CS.System.Char = {}

---@private
---@param value string
---@return string
function CS.System.Char.Abs(value) end

---@private
---@param value integer
---@return string
---@overload fun(value: string): string
---@overload fun(value: integer): string
---@overload fun(value: integer): string
---@overload fun(value: string): string
function CS.System.Char.CastFrom(value) end

---@private
---@param value string
---@return integer
function CS.System.Char.CastToUInt32(value) end

---@package
---@param uc CS.System.Globalization.UnicodeCategory
---@return boolean
function CS.System.Char.CheckLetter(uc) end

---@package
---@param uc CS.System.Globalization.UnicodeCategory
---@return boolean
function CS.System.Char.CheckLetterOrDigit(uc) end

---@package
---@param uc CS.System.Globalization.UnicodeCategory
---@return boolean
function CS.System.Char.CheckNumber(uc) end

---@package
---@param uc CS.System.Globalization.UnicodeCategory
---@return boolean
function CS.System.Char.CheckPunctuation(uc) end

---@package
---@param uc CS.System.Globalization.UnicodeCategory
---@return boolean
function CS.System.Char.CheckSeparator(uc) end

---@package
---@param uc CS.System.Globalization.UnicodeCategory
---@return boolean
function CS.System.Char.CheckSymbol(uc) end

---@param value any
---@return integer
---@overload fun(value: string): integer
function CS.System.Char.CompareTo(value) end

---@param utf32 integer
---@return string
function CS.System.Char.ConvertFromUtf32(utf32) end

---@param highSurrogate string
---@param lowSurrogate string
---@return integer
---@overload fun(s: string, index: integer): integer
function CS.System.Char.ConvertToUtf32(highSurrogate, lowSurrogate) end

---@private
---@param highSurrogateOffset integer
function CS.System.Char.ConvertToUtf32_ThrowInvalidArgs(highSurrogateOffset) end

---@param obj any
---@return boolean
---@overload fun(obj: string): boolean
function CS.System.Char.Equals(obj) end

---@private
---@return integer
function CS.System.Char.GetByteCount() end

---@return integer
function CS.System.Char.GetHashCode() end

---@private
---@param c string
---@return CS.System.Globalization.UnicodeCategory
function CS.System.Char.GetLatin1UnicodeCategory(c) end

---@param c string
---@return number
---@overload fun(s: string, index: integer): number
function CS.System.Char.GetNumericValue(c) end

---@private
---@return integer
function CS.System.Char.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.Char.GetTypeCode() end

---@param c string
---@return CS.System.Globalization.UnicodeCategory
---@overload fun(s: string, index: integer): CS.System.Globalization.UnicodeCategory
function CS.System.Char.GetUnicodeCategory(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAscii(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAsciiDigit(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAsciiHexDigit(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAsciiHexDigitLower(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAsciiHexDigitUpper(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAsciiLetter(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAsciiLetterLower(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAsciiLetterOrDigit(c) end

---@param c string
---@return boolean
function CS.System.Char.IsAsciiLetterUpper(c) end

---@param c string
---@param minInclusive string
---@param maxInclusive string
---@return boolean
---@overload fun(c: CS.System.Globalization.UnicodeCategory, min: CS.System.Globalization.UnicodeCategory, max: CS.System.Globalization.UnicodeCategory): boolean
function CS.System.Char.IsBetween(c, minInclusive, maxInclusive) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsCanonical(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsComplexNumber(value) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsControl(c) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsDigit(c) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsEvenInteger(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsFinite(value) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.Char.IsGreaterThanAsUnsigned(left, right) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsHighSurrogate(c) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsImaginaryNumber(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsInfinity(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsInteger(value) end

---@private
---@param c string
---@return boolean
function CS.System.Char.IsLatin1(c) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsLetter(c) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsLetterOrDigit(c) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsLowSurrogate(c) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsLower(c) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsNaN(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsNegative(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsNegativeInfinity(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsNormal(value) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsNumber(c) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsOddInteger(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsPositive(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsPositiveInfinity(value) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsPow2(value) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsPunctuation(c) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsRealNumber(value) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsSeparator(c) end

---@private
---@param c string
---@return boolean
function CS.System.Char.IsSeparatorLatin1(c) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsSubnormal(value) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsSurrogate(c) end

---@param s string
---@param index integer
---@return boolean
---@overload fun(highSurrogate: string, lowSurrogate: string): boolean
function CS.System.Char.IsSurrogatePair(s, index) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsSymbol(c) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsUpper(c) end

---@param c string
---@return boolean
---@overload fun(s: string, index: integer): boolean
function CS.System.Char.IsWhiteSpace(c) end

---@private
---@param c string
---@return boolean
function CS.System.Char.IsWhiteSpaceLatin1(c) end

---@private
---@param value string
---@return boolean
function CS.System.Char.IsZero(value) end

---@private
---@param value string
---@return string
function CS.System.Char.LeadingZeroCount(value) end

---@private
---@param value string
---@return string
function CS.System.Char.Log2(value) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.Char.MaxMagnitude(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.Char.MaxMagnitudeNumber(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.Char.MinMagnitude(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.Char.MinMagnitudeNumber(x, y) end

---@private
---@param value string
---@return string
function CS.System.Char.MultiplyBy10(value) end

---@private
---@param value string
---@return string
function CS.System.Char.MultiplyBy16(value) end

---@param s string
---@return string
---@overload fun(): string
---@overload fun(s: string, provider: CS.System.IFormatProvider): string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): string
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): string
function CS.System.Char.Parse(s) end

---@private
---@param value string
---@return string
function CS.System.Char.PopCount(value) end

---@private
---@param value string
---@param rotateAmount integer
---@return string
function CS.System.Char.RotateLeft(value, rotateAmount) end

---@private
---@param value string
---@param rotateAmount integer
---@return string
function CS.System.Char.RotateRight(value, rotateAmount) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Char.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Char.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Char.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Char.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Char.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Char.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Char.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Char.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Char.ToInt64(provider) end

---@param c string
---@return string
---@overload fun(c: string, culture: CS.System.Globalization.CultureInfo): string
function CS.System.Char.ToLower(c) end

---@param c string
---@return string
function CS.System.Char.ToLowerInvariant(c) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Char.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Char.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(c: string): string
---@overload fun(format: string, formatProvider: CS.System.IFormatProvider): string
function CS.System.Char.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Char.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Char.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Char.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Char.ToUInt64(provider) end

---@param c string
---@return string
---@overload fun(c: string, culture: CS.System.Globalization.CultureInfo): string
function CS.System.Char.ToUpper(c) end

---@param c string
---@return string
function CS.System.Char.ToUpperInvariant(c) end

---@private
---@param value string
---@return string
function CS.System.Char.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Char.TryFormat(provider) end

---@param s string
---@return boolean
---@return string
---@overload fun(): boolean, string
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, string
---@overload fun(provider: CS.System.IFormatProvider): boolean, string
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, string
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, string
function CS.System.Char.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return string
function CS.System.Char.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return string
function CS.System.Char.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Char.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Char.TryWriteLittleEndian() end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_Addition(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_BitwiseAnd(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_BitwiseOr(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_CheckedAddition(left, right) end

---@private
---@param value string
---@return string
function CS.System.Char.op_CheckedDecrement(value) end

---@private
---@param value string
---@return string
function CS.System.Char.op_CheckedIncrement(value) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_CheckedMultiply(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_CheckedSubtraction(left, right) end

---@private
---@param value string
---@return string
function CS.System.Char.op_CheckedUnaryNegation(value) end

---@private
---@param value string
---@return string
function CS.System.Char.op_Decrement(value) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_Division(left, right) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.Char.op_Equality(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_ExclusiveOr(left, right) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.Char.op_GreaterThan(left, right) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.Char.op_GreaterThanOrEqual(left, right) end

---@private
---@param value string
---@return string
function CS.System.Char.op_Increment(value) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.Char.op_Inequality(left, right) end

---@private
---@param value string
---@param shiftAmount integer
---@return string
function CS.System.Char.op_LeftShift(value, shiftAmount) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.Char.op_LessThan(left, right) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.Char.op_LessThanOrEqual(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_Modulus(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_Multiply(left, right) end

---@private
---@param value string
---@return string
function CS.System.Char.op_OnesComplement(value) end

---@private
---@param value string
---@param shiftAmount integer
---@return string
function CS.System.Char.op_RightShift(value, shiftAmount) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.Char.op_Subtraction(left, right) end

---@private
---@param value string
---@return string
function CS.System.Char.op_UnaryNegation(value) end

---@private
---@param value string
---@return string
function CS.System.Char.op_UnaryPlus(value) end

---@private
---@param value string
---@param shiftAmount integer
---@return string
function CS.System.Char.op_UnsignedRightShift(value, shiftAmount) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return string
function CS.System.Char.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return string
function CS.System.Char.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return string
function CS.System.Char.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value string
---@return boolean
---@return TOther
function CS.System.Char.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value string
---@return boolean
---@return TOther
function CS.System.Char.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value string
---@return boolean
---@return TOther
function CS.System.Char.TryConvertToTruncating(generic0, value) end

---@class CS.System.CharEnumerator
---@field Current string
---@field private ["System.Collections.IEnumerator.Current"] any
---@field private _index integer
---@field private _str string
---@overload fun(str: string): CS.System.CharEnumerator
CS.System.CharEnumerator = {}

---@return any
function CS.System.CharEnumerator.Clone() end

function CS.System.CharEnumerator.Dispose() end

---@return boolean
function CS.System.CharEnumerator.MoveNext() end

function CS.System.CharEnumerator.Reset() end

---@class CS.System.Console
---@field BackgroundColor CS.System.ConsoleColor
---@field BufferHeight integer
---@field BufferWidth integer
---@field CapsLock boolean
---@field CursorLeft integer
---@field CursorSize integer
---@field CursorTop integer
---@field CursorVisible boolean
---@field Error CS.System.IO.TextWriter
---@field ForegroundColor CS.System.ConsoleColor
---@field In CS.System.IO.TextReader
---@field InputEncoding CS.System.Text.Encoding
---@field IsErrorRedirected boolean
---@field IsInputRedirected boolean
---@field IsOutputRedirected boolean
---@field KeyAvailable boolean
---@field LargestWindowHeight integer
---@field LargestWindowWidth integer
---@field NumberLock boolean
---@field Out CS.System.IO.TextWriter
---@field OutputEncoding CS.System.Text.Encoding
---@field Title string
---@field TreatControlCAsInput boolean
---@field WindowHeight integer
---@field WindowLeft integer
---@field WindowTop integer
---@field WindowWidth integer
---@field private _isStdErrRedirected CS.System.Runtime.CompilerServices.StrongBox<boolean>
---@field private _isStdInRedirected CS.System.Runtime.CompilerServices.StrongBox<boolean>
---@field private _isStdOutRedirected CS.System.Runtime.CompilerServices.StrongBox<boolean>
---@field private s_cancelCallbacks fun(sender: any, e: CS.System.ConsoleCancelEventArgs)
---@field private s_error CS.System.IO.TextWriter
---@field private s_in CS.System.IO.TextReader
---@field private s_inputEncoding CS.System.Text.Encoding
---@field private s_isErrorTextWriterRedirected boolean
---@field private s_isOutTextWriterRedirected boolean
---@field private s_out CS.System.IO.TextWriter
---@field private s_outputEncoding CS.System.Text.Encoding
---@field private s_sigIntRegistration CS.System.Runtime.InteropServices.PosixSignalRegistration
---@field private s_sigQuitRegistration CS.System.Runtime.InteropServices.PosixSignalRegistration
---@field private s_syncObject any
---@field CancelKeyPress CS.EventFacade<fun(sender: any, e: CS.System.ConsoleCancelEventArgs)>
CS.System.Console = {}

---@overload fun(frequency: integer, duration: integer)
function CS.System.Console.Beep() end

function CS.System.Console.Clear() end

---@private
---@param outputStream CS.System.IO.Stream
---@return CS.System.IO.TextWriter
function CS.System.Console.CreateOutputWriter(outputStream) end

---@return CS.System.ValueTuple<integer, integer>
function CS.System.Console.GetCursorPosition() end

---@private
---@param ctx CS.System.Runtime.InteropServices.PosixSignalContext
function CS.System.Console.HandlePosixSignal(ctx) end

---@param sourceLeft integer
---@param sourceTop integer
---@param sourceWidth integer
---@param sourceHeight integer
---@param targetLeft integer
---@param targetTop integer
---@overload fun(sourceLeft: integer, sourceTop: integer, sourceWidth: integer, sourceHeight: integer, targetLeft: integer, targetTop: integer, sourceChar: string, sourceForeColor: CS.System.ConsoleColor, sourceBackColor: CS.System.ConsoleColor)
function CS.System.Console.MoveBufferArea(sourceLeft, sourceTop, sourceWidth, sourceHeight, targetLeft, targetTop) end

---@return CS.System.IO.Stream
---@overload fun(bufferSize: integer): CS.System.IO.Stream
function CS.System.Console.OpenStandardError() end

---@return CS.System.IO.Stream
---@overload fun(bufferSize: integer): CS.System.IO.Stream
function CS.System.Console.OpenStandardInput() end

---@return CS.System.IO.Stream
---@overload fun(bufferSize: integer): CS.System.IO.Stream
function CS.System.Console.OpenStandardOutput() end

---@return integer
function CS.System.Console.Read() end

---@return CS.System.ConsoleKeyInfo
---@overload fun(intercept: boolean): CS.System.ConsoleKeyInfo
function CS.System.Console.ReadKey() end

---@return string
function CS.System.Console.ReadLine() end

function CS.System.Console.ResetColor() end

---@param width integer
---@param height integer
function CS.System.Console.SetBufferSize(width, height) end

---@param left integer
---@param top integer
function CS.System.Console.SetCursorPosition(left, top) end

---@param newError CS.System.IO.TextWriter
function CS.System.Console.SetError(newError) end

---@param newIn CS.System.IO.TextReader
function CS.System.Console.SetIn(newIn) end

---@param newOut CS.System.IO.TextWriter
function CS.System.Console.SetOut(newOut) end

---@param left integer
---@param top integer
function CS.System.Console.SetWindowPosition(left, top) end

---@param width integer
---@param height integer
function CS.System.Console.SetWindowSize(width, height) end

---@param value boolean
---@overload fun(value: string)
---@overload fun(buffer: string[])
---@overload fun(value: number)
---@overload fun(value: number)
---@overload fun(value: number)
---@overload fun(value: integer)
---@overload fun(value: integer)
---@overload fun(value: integer)
---@overload fun(value: string)
---@overload fun(value: any)
---@overload fun(value: string)
---@overload fun(format: string, arg0: any)
---@overload fun(format: string, ...: any)
---@overload fun(format: string, arg0: any, arg1: any)
---@overload fun(buffer: string[], index: integer, count: integer)
---@overload fun(format: string, arg0: any, arg1: any, arg2: any)
function CS.System.Console.Write(value) end

---@overload fun(value: boolean)
---@overload fun(value: string)
---@overload fun(buffer: string[])
---@overload fun(value: number)
---@overload fun(value: number)
---@overload fun(value: number)
---@overload fun(value: integer)
---@overload fun(value: integer)
---@overload fun(value: integer)
---@overload fun(value: string)
---@overload fun(value: any)
---@overload fun(value: string)
---@overload fun(format: string, arg0: any)
---@overload fun(format: string, ...: any)
---@overload fun(buffer: string[], index: integer, count: integer)
---@overload fun(format: string, arg0: any, arg1: any)
---@overload fun(format: string, arg0: any, arg1: any, arg2: any)
function CS.System.Console.WriteLine() end

---@class CS.System.Decimal
---@field private Exponent integer
---@field package High integer
---@field package Low integer
---@field package Low64 string
---@field package Mid integer
---@field Scale integer
---@field private ["System.Numerics.IAdditiveIdentity<System.Decimal,System.Decimal>.AdditiveIdentity"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Decimal>.E"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Decimal>.Pi"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Decimal>.Tau"] number
---@field private ["System.Numerics.IMinMaxValue<System.Decimal>.MaxValue"] number
---@field private ["System.Numerics.IMinMaxValue<System.Decimal>.MinValue"] number
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Decimal,System.Decimal>.MultiplicativeIdentity"] number
---@field private ["System.Numerics.INumberBase<System.Decimal>.One"] number
---@field private ["System.Numerics.INumberBase<System.Decimal>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.Decimal>.Zero"] number
---@field private ["System.Numerics.ISignedNumber<System.Decimal>.NegativeOne"] number
---@field private _flags integer
---@field private _hi32 integer
---@field private _lo64 string
---@field private AdditiveIdentity number
---@field MaxValue number
---@field MinValue number
---@field MinusOne number
---@field private MultiplicativeIdentity number
---@field private NegativeOne number
---@field One number
---@field Zero number
---@operator unm: number
---@operator add(number): number
---@operator sub(number): number
---@operator mul(number): number
---@operator div(number): number
---@operator mod(number): number
---@overload fun(value: CS.System.Currency): number
---@overload fun(value: integer): number
---@overload fun(value: integer): number
---@overload fun(value: integer): number
---@overload fun(value: string): number
---@overload fun(value: number): number
---@overload fun(value: number): number
---@overload fun(bits: integer[]): number
---@overload fun(): number
---@overload fun(info: CS.System.Runtime.Serialization.SerializationInfo, context: CS.System.Runtime.Serialization.StreamingContext): number
---@overload fun(d: number, flags: integer): number
---@overload fun(lo: integer, mid: integer, hi: integer, flags: integer): number
---@overload fun(lo: integer, mid: integer, hi: integer, isNegative: boolean, scale: integer): number
CS.System.Decimal = {}

---@param value number
---@return number
function CS.System.Decimal.Abs(value) end

---@param d1 number
---@param d2 number
---@return number
function CS.System.Decimal.Add(d1, d2) end

---@private
---@param d number
---@return CS.System.Decimal.DecCalc
---@return number
function CS.System.Decimal.AsMutable(d) end

---@param d number
---@return number
function CS.System.Decimal.Ceiling(d) end

---@param value number
---@param min number
---@param max number
---@return number
function CS.System.Decimal.Clamp(value, min, max) end

---@param d1 number
---@param d2 number
---@return integer
function CS.System.Decimal.Compare(d1, d2) end

---@param value any
---@return integer
---@overload fun(value: number): integer
function CS.System.Decimal.CompareTo(value) end

---@param value number
---@param sign number
---@return number
function CS.System.Decimal.CopySign(value, sign) end

---@package
---@param value number
---@return integer
---@return number
function CS.System.Decimal.DecDivMod1E9(value) end

---@param d1 number
---@param d2 number
---@return number
function CS.System.Decimal.Divide(d1, d2) end

---@param value any
---@return boolean
---@overload fun(value: number): boolean
---@overload fun(d1: number, d2: number): boolean
function CS.System.Decimal.Equals(value) end

---@param d number
---@return number
function CS.System.Decimal.Floor(d) end

---@param cy integer
---@return number
function CS.System.Decimal.FromOACurrency(cy) end

---@param d number
---@return integer[]
---@overload fun(d: number): integer
function CS.System.Decimal.GetBits(d) end

--- parameter 'buffer' is a ref struct and cannot be passed from Lua
---@package
---@param d number
---@return nil
---@return number
function CS.System.Decimal.GetBytes(d) end

---@private
---@return integer
function CS.System.Decimal.GetExponentByteCount() end

---@private
---@return integer
function CS.System.Decimal.GetExponentShortestBitLength() end

---@return integer
function CS.System.Decimal.GetHashCode() end

---@private
---@param info CS.System.Runtime.Serialization.SerializationInfo
---@param context CS.System.Runtime.Serialization.StreamingContext
function CS.System.Decimal.GetObjectData(info, context) end

---@private
---@return integer
function CS.System.Decimal.GetSignificandBitLength() end

---@private
---@return integer
function CS.System.Decimal.GetSignificandByteCount() end

---@return CS.System.TypeCode
function CS.System.Decimal.GetTypeCode() end

---@param value number
---@return boolean
function CS.System.Decimal.IsCanonical(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsComplexNumber(value) end

---@param value number
---@return boolean
function CS.System.Decimal.IsEvenInteger(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsFinite(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsImaginaryNumber(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsInfinity(value) end

---@param value number
---@return boolean
function CS.System.Decimal.IsInteger(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsNaN(value) end

---@param value number
---@return boolean
function CS.System.Decimal.IsNegative(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsNegativeInfinity(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsNormal(value) end

---@param value number
---@return boolean
function CS.System.Decimal.IsOddInteger(value) end

---@param value number
---@return boolean
function CS.System.Decimal.IsPositive(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsPositiveInfinity(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsRealNumber(value) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsSubnormal(value) end

---@private
---@param flags integer
---@return boolean
function CS.System.Decimal.IsValid(flags) end

---@private
---@param value number
---@return boolean
function CS.System.Decimal.IsZero(value) end

---@param x number
---@param y number
---@return number
function CS.System.Decimal.Max(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Decimal.MaxMagnitude(x, y) end

---@private
---@param x number
---@param y number
---@return number
function CS.System.Decimal.MaxMagnitudeNumber(x, y) end

---@private
---@param x number
---@param y number
---@return number
function CS.System.Decimal.MaxNumber(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Decimal.Min(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Decimal.MinMagnitude(x, y) end

---@private
---@param x number
---@param y number
---@return number
function CS.System.Decimal.MinMagnitudeNumber(x, y) end

---@private
---@param x number
---@param y number
---@return number
function CS.System.Decimal.MinNumber(x, y) end

---@param d1 number
---@param d2 number
---@return number
function CS.System.Decimal.Multiply(d1, d2) end

---@param d number
---@return number
function CS.System.Decimal.Negate(d) end

---@private
---@param sender any
function CS.System.Decimal.OnDeserialization(sender) end

---@param s string
---@return number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): number
---@overload fun(s: string, provider: CS.System.IFormatProvider): number
---@overload fun(provider: CS.System.IFormatProvider): number
---@overload fun(provider: CS.System.IFormatProvider): number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
function CS.System.Decimal.Parse(s) end

---@param d1 number
---@param d2 number
---@return number
function CS.System.Decimal.Remainder(d1, d2) end

---@param d number
---@return number
---@overload fun(d: number, decimals: integer): number
---@overload fun(d: number, mode: CS.System.MidpointRounding): number
---@overload fun(d: number, decimals: integer, mode: CS.System.MidpointRounding): number
---@overload fun(d: number, decimals: integer, mode: CS.System.MidpointRounding): number, number
function CS.System.Decimal.Round(d) end

---@param d number
---@return integer
function CS.System.Decimal.Sign(d) end

---@param d1 number
---@param d2 number
---@return number
function CS.System.Decimal.Subtract(d1, d2) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Decimal.ToBoolean(provider) end

---@param value number
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): integer
function CS.System.Decimal.ToByte(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Decimal.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Decimal.ToDateTime(provider) end

--- parameter 'span' is a ref struct and cannot be passed from Lua
---@package
---@return number
---@overload fun(provider: CS.System.IFormatProvider): number
function CS.System.Decimal.ToDecimal() end

---@param d number
---@return number
---@overload fun(provider: CS.System.IFormatProvider): number
function CS.System.Decimal.ToDouble(d) end

---@param value number
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): integer
function CS.System.Decimal.ToInt16(value) end

---@param d number
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): integer
function CS.System.Decimal.ToInt32(d) end

---@param d number
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): integer
function CS.System.Decimal.ToInt64(d) end

---@param value number
---@return integer
function CS.System.Decimal.ToOACurrency(value) end

---@param value number
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): integer
function CS.System.Decimal.ToSByte(value) end

---@param d number
---@return number
---@overload fun(provider: CS.System.IFormatProvider): number
function CS.System.Decimal.ToSingle(d) end

---@return string
---@overload fun(format: string): string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.Decimal.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Decimal.ToType(type, provider) end

---@param value number
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): integer
function CS.System.Decimal.ToUInt16(value) end

---@param d number
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): integer
function CS.System.Decimal.ToUInt32(d) end

---@param d number
---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
function CS.System.Decimal.ToUInt64(d) end

---@param d number
---@return number
---@overload fun(d: number): nil, number
function CS.System.Decimal.Truncate(d) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Decimal.TryFormat(provider) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param d number
---@return boolean
---@return integer
function CS.System.Decimal.TryGetBits(d) end

---@param s string
---@return boolean
---@return number
---@overload fun(): boolean, number
---@overload fun(): boolean, number
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(provider: CS.System.IFormatProvider): boolean, number
---@overload fun(provider: CS.System.IFormatProvider): boolean, number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
function CS.System.Decimal.TryParse(s) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Decimal.TryWriteExponentBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Decimal.TryWriteExponentLittleEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Decimal.TryWriteSignificandBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Decimal.TryWriteSignificandLittleEndian() end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Decimal.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Decimal.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Decimal.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Decimal.TryConvertFrom(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
---@overload fun(generic0: userdata, value: TOther): boolean, number
function CS.System.Decimal.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Decimal.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Decimal.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Decimal.TryConvertTo(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Decimal.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Decimal.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Decimal.TryConvertToTruncating(generic0, value) end

---@alias CS.System.Delegate fun()

---@class CS.System.Double
---@field package BiasedExponent integer
---@field package Exponent integer
---@field package Significand string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.DenormalMantissaBits"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.DenormalMantissaMask"] string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.ExponentBias"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.ExponentBits"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.InfinityBits"] string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.InfinityExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxBinaryExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxExponentFastPath"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxExponentRoundToEven"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxFastFloatDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MaxMantissaFastPath"] string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MinBinaryExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MinDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MinExponentRoundToEven"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.MinFastFloatDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.NormalMantissaBits"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.NormalMantissaMask"] string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.NumberBufferLength"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.OverflowDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Double>.ZeroBits"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.Double,System.Double>.AdditiveIdentity"] number
---@field private ["System.Numerics.IBinaryNumber<System.Double>.AllBitsSet"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Double>.E"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Double>.Pi"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Double>.Tau"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.Epsilon"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.NaN"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.NegativeInfinity"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.NegativeZero"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Double>.PositiveInfinity"] number
---@field private ["System.Numerics.IMinMaxValue<System.Double>.MaxValue"] number
---@field private ["System.Numerics.IMinMaxValue<System.Double>.MinValue"] number
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Double,System.Double>.MultiplicativeIdentity"] number
---@field private ["System.Numerics.INumberBase<System.Double>.One"] number
---@field private ["System.Numerics.INumberBase<System.Double>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.Double>.Zero"] number
---@field private ["System.Numerics.ISignedNumber<System.Double>.NegativeOne"] number
---@field package TrailingSignificand string
---@field private m_value number
---@field E number
---@field Epsilon number
---@field MaxValue number
---@field MinValue number
---@field NaN number
---@field NegativeInfinity number
---@field NegativeZero number
---@field Pi number
---@field PositiveInfinity number
---@field Tau number
---@overload fun(): number
CS.System.Double = {}

---@param value number
---@return number
function CS.System.Double.Abs(value) end

---@param x number
---@return number
function CS.System.Double.Acos(x) end

---@param x number
---@return number
function CS.System.Double.AcosPi(x) end

---@param x number
---@return number
function CS.System.Double.Acosh(x) end

---@param x number
---@return number
function CS.System.Double.Asin(x) end

---@param x number
---@return number
function CS.System.Double.AsinPi(x) end

---@param x number
---@return number
function CS.System.Double.Asinh(x) end

---@param x number
---@return number
function CS.System.Double.Atan(x) end

---@param y number
---@param x number
---@return number
function CS.System.Double.Atan2(y, x) end

---@param y number
---@param x number
---@return number
function CS.System.Double.Atan2Pi(y, x) end

---@param x number
---@return number
function CS.System.Double.AtanPi(x) end

---@param x number
---@return number
function CS.System.Double.Atanh(x) end

---@param x number
---@return number
function CS.System.Double.BitDecrement(x) end

---@param x number
---@return number
function CS.System.Double.BitIncrement(x) end

---@private
---@param bits string
---@return number
function CS.System.Double.BitsToFloat(bits) end

---@param x number
---@return number
function CS.System.Double.Cbrt(x) end

---@param x number
---@return number
function CS.System.Double.Ceiling(x) end

---@param value number
---@param min number
---@param max number
---@return number
function CS.System.Double.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: number): integer
function CS.System.Double.CompareTo(value) end

---@param value number
---@param sign number
---@return number
function CS.System.Double.CopySign(value, sign) end

---@param x number
---@return number
function CS.System.Double.Cos(x) end

---@private
---@param x number
---@param xTail number
---@return number
function CS.System.Double.CosForIntervalPiBy4(x, xTail) end

---@param x number
---@return number
function CS.System.Double.CosPi(x) end

---@param x number
---@return number
function CS.System.Double.Cosh(x) end

---@param degrees number
---@return number
function CS.System.Double.DegreesToRadians(degrees) end

---@param obj any
---@return boolean
---@overload fun(obj: number): boolean
function CS.System.Double.Equals(obj) end

---@param x number
---@return number
function CS.System.Double.Exp(x) end

---@param x number
---@return number
function CS.System.Double.Exp10(x) end

---@param x number
---@return number
function CS.System.Double.Exp10M1(x) end

---@param x number
---@return number
function CS.System.Double.Exp2(x) end

---@param x number
---@return number
function CS.System.Double.Exp2M1(x) end

---@param x number
---@return number
function CS.System.Double.ExpM1(x) end

---@package
---@param bits string
---@return integer
function CS.System.Double.ExtractBiasedExponentFromBits(bits) end

---@package
---@param bits string
---@return string
function CS.System.Double.ExtractTrailingSignificandFromBits(bits) end

---@private
---@param value number
---@return string
function CS.System.Double.FloatToBits(value) end

---@param x number
---@return number
function CS.System.Double.Floor(x) end

---@param left number
---@param right number
---@param addend number
---@return number
function CS.System.Double.FusedMultiplyAdd(left, right, addend) end

---@private
---@return integer
function CS.System.Double.GetExponentByteCount() end

---@private
---@return integer
function CS.System.Double.GetExponentShortestBitLength() end

---@return integer
function CS.System.Double.GetHashCode() end

---@private
---@return integer
function CS.System.Double.GetSignificandBitLength() end

---@private
---@return integer
function CS.System.Double.GetSignificandByteCount() end

---@return CS.System.TypeCode
function CS.System.Double.GetTypeCode() end

---@param x number
---@param y number
---@return number
function CS.System.Double.Hypot(x, y) end

---@param x number
---@return integer
function CS.System.Double.ILogB(x) end

---@param left number
---@param right number
---@return number
function CS.System.Double.Ieee754Remainder(left, right) end

---@private
---@param value number
---@return boolean
function CS.System.Double.IsCanonical(value) end

---@private
---@param value number
---@return boolean
function CS.System.Double.IsComplexNumber(value) end

---@param value number
---@return boolean
function CS.System.Double.IsEvenInteger(value) end

---@param d number
---@return boolean
function CS.System.Double.IsFinite(d) end

---@private
---@param value number
---@return boolean
function CS.System.Double.IsImaginaryNumber(value) end

---@param d number
---@return boolean
function CS.System.Double.IsInfinity(d) end

---@param value number
---@return boolean
function CS.System.Double.IsInteger(value) end

---@param d number
---@return boolean
function CS.System.Double.IsNaN(d) end

---@param d number
---@return boolean
function CS.System.Double.IsNegative(d) end

---@param d number
---@return boolean
function CS.System.Double.IsNegativeInfinity(d) end

---@param d number
---@return boolean
function CS.System.Double.IsNormal(d) end

---@param value number
---@return boolean
function CS.System.Double.IsOddInteger(value) end

---@param value number
---@return boolean
function CS.System.Double.IsPositive(value) end

---@param d number
---@return boolean
function CS.System.Double.IsPositiveInfinity(d) end

---@param value number
---@return boolean
function CS.System.Double.IsPow2(value) end

---@param value number
---@return boolean
function CS.System.Double.IsRealNumber(value) end

---@param d number
---@return boolean
function CS.System.Double.IsSubnormal(d) end

---@private
---@param value number
---@return boolean
function CS.System.Double.IsZero(value) end

---@param value1 number
---@param value2 number
---@param amount number
---@return number
function CS.System.Double.Lerp(value1, value2, amount) end

---@param x number
---@return number
---@overload fun(x: number, newBase: number): number
function CS.System.Double.Log(x) end

---@param x number
---@return number
function CS.System.Double.Log10(x) end

---@param x number
---@return number
function CS.System.Double.Log10P1(x) end

---@param value number
---@return number
function CS.System.Double.Log2(value) end

---@param x number
---@return number
function CS.System.Double.Log2P1(x) end

---@param x number
---@return number
function CS.System.Double.LogP1(x) end

---@param x number
---@param y number
---@return number
function CS.System.Double.Max(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Double.MaxMagnitude(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Double.MaxMagnitudeNumber(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Double.MaxNumber(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Double.Min(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Double.MinMagnitude(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Double.MinMagnitudeNumber(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Double.MinNumber(x, y) end

---@param s string
---@return number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): number
---@overload fun(s: string, provider: CS.System.IFormatProvider): number
---@overload fun(provider: CS.System.IFormatProvider): number
---@overload fun(provider: CS.System.IFormatProvider): number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
function CS.System.Double.Parse(s) end

---@param x number
---@param y number
---@return number
function CS.System.Double.Pow(x, y) end

---@param radians number
---@return number
function CS.System.Double.RadiansToDegrees(radians) end

---@param x number
---@return number
function CS.System.Double.ReciprocalEstimate(x) end

---@param x number
---@return number
function CS.System.Double.ReciprocalSqrtEstimate(x) end

---@param x number
---@param n integer
---@return number
function CS.System.Double.RootN(x, n) end

---@param x number
---@return number
---@overload fun(x: number, digits: integer): number
---@overload fun(x: number, mode: CS.System.MidpointRounding): number
---@overload fun(x: number, digits: integer, mode: CS.System.MidpointRounding): number
function CS.System.Double.Round(x) end

---@param x number
---@param n integer
---@return number
function CS.System.Double.ScaleB(x, n) end

---@param value number
---@return integer
function CS.System.Double.Sign(value) end

---@param x number
---@return number
function CS.System.Double.Sin(x) end

---@param x number
---@return CS.System.ValueTuple<number, number>
function CS.System.Double.SinCos(x) end

---@param x number
---@return CS.System.ValueTuple<number, number>
function CS.System.Double.SinCosPi(x) end

---@private
---@param x number
---@param xTail number
---@return number
function CS.System.Double.SinForIntervalPiBy4(x, xTail) end

---@param x number
---@return number
function CS.System.Double.SinPi(x) end

---@param x number
---@return number
function CS.System.Double.Sinh(x) end

---@param x number
---@return number
function CS.System.Double.Sqrt(x) end

---@param x number
---@return number
function CS.System.Double.Tan(x) end

---@private
---@param x number
---@param xTail number
---@param isReciprocal boolean
---@return number
function CS.System.Double.TanForIntervalPiBy4(x, xTail, isReciprocal) end

---@param x number
---@return number
function CS.System.Double.TanPi(x) end

---@param x number
---@return number
function CS.System.Double.Tanh(x) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Double.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Double.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Double.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Double.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Double.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Double.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Double.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Double.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Double.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Double.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Double.ToSingle(provider) end

---@return string
---@overload fun(format: string): string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.Double.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Double.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Double.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Double.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Double.ToUInt64(provider) end

---@param x number
---@return number
function CS.System.Double.Truncate(x) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Double.TryFormat(provider) end

---@param s string
---@return boolean
---@return number
---@overload fun(): boolean, number
---@overload fun(): boolean, number
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(provider: CS.System.IFormatProvider): boolean, number
---@overload fun(provider: CS.System.IFormatProvider): boolean, number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
function CS.System.Double.TryParse(s) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Double.TryWriteExponentBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Double.TryWriteExponentLittleEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Double.TryWriteSignificandBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Double.TryWriteSignificandLittleEndian() end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Double.op_Addition(left, right) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Double.op_BitwiseAnd(left, right) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Double.op_BitwiseOr(left, right) end

---@private
---@param value number
---@return number
function CS.System.Double.op_Decrement(value) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Double.op_Division(left, right) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Double.op_ExclusiveOr(left, right) end

---@private
---@param value number
---@return number
function CS.System.Double.op_Increment(value) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Double.op_Modulus(left, right) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Double.op_Multiply(left, right) end

---@private
---@param value number
---@return number
function CS.System.Double.op_OnesComplement(value) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Double.op_Subtraction(left, right) end

---@private
---@param value number
---@return number
function CS.System.Double.op_UnaryNegation(value) end

---@private
---@param value number
---@return number
function CS.System.Double.op_UnaryPlus(value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Double.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Double.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Double.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Double.TryConvertFrom(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Double.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Double.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Double.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Double.TryConvertTo(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Double.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Double.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Double.TryConvertToTruncating(generic0, value) end

---@class CS.System.Exception
---@field Data CS.System.Collections.IDictionary
---@field HResult integer
---@field private HasBeenThrown boolean
---@field HelpLink string
---@field InnerException CS.System.Exception
---@field Message string
---@field private SerializationStackTraceString string
---@field private SerializationWatsonBuckets any
---@field Source string
---@field StackTrace string
---@field TargetSite CS.System.Reflection.MethodBase
---@field private _HResult integer
---@field private _data CS.System.Collections.IDictionary
---@field private _dynamicMethods any[]
---@field private _exceptionMethod CS.System.Reflection.MethodBase
---@field private _helpURL string
---@field private _innerException CS.System.Exception
---@field private _ipForWatsonBuckets CS.System.UIntPtr
---@field package _message string
---@field private _remoteStackTraceString string
---@field private _source string
---@field private _stackTrace integer[]
---@field private _stackTraceString string
---@field private _watsonBuckets integer[]
---@field private _xcode integer
---@field private _xptrs CS.System.IntPtr
---@field private InnerExceptionPrefix string
---@field private _COMPlusExceptionCode integer
---@field protected SerializeObjectState CS.EventFacade<fun(sender: any, e: CS.System.Runtime.Serialization.SafeSerializationEventArgs)>
---@overload fun(): CS.System.Exception
---@overload fun(message: string): CS.System.Exception
---@overload fun(message: string, innerException: CS.System.Exception): CS.System.Exception
---@overload fun(info: CS.System.Runtime.Serialization.SerializationInfo, context: CS.System.Runtime.Serialization.StreamingContext): CS.System.Exception
CS.System.Exception = {}

---@private
---@return boolean
function CS.System.Exception.CanSetRemoteStackTrace() end

---@package
---@return CS.System.Exception.DispatchState
function CS.System.Exception.CaptureDispatchState() end

---@private
---@return CS.System.Collections.IDictionary
function CS.System.Exception.CreateDataContainer() end

---@return CS.System.Exception
function CS.System.Exception.GetBaseException() end

---@private
---@return string
function CS.System.Exception.GetClassName() end

---@package
---@return integer
function CS.System.Exception.GetExceptionCount() end

---@private
---@return CS.System.Reflection.MethodBase
function CS.System.Exception.GetExceptionMethodFromStackTrace() end

---@package
---@return string
---@return integer
function CS.System.Exception.GetHelpContext() end

---@package
---@param kind CS.System.Exception.ExceptionMessageKind
---@return string
---@overload fun(kind: CS.System.Exception.ExceptionMessageKind)
function CS.System.Exception.GetMessageFromNativeResources(kind) end

---@private
---@param stackTrace any
---@return CS.System.IRuntimeMethodInfo
function CS.System.Exception.GetMethodFromStackTrace(stackTrace) end

---@deprecated
---@param info CS.System.Runtime.Serialization.SerializationInfo
---@param context CS.System.Runtime.Serialization.StreamingContext
function CS.System.Exception.GetObjectData(info, context) end

---@private
---@return string
function CS.System.Exception.GetStackTrace() end

---@private
---@param exception CS.System.Exception
---@return nil
---@return integer[]
---@return any[]
function CS.System.Exception.GetStackTracesDeepCopy(exception) end

---@return CS.System.Type
function CS.System.Exception.GetType() end

---@package
function CS.System.Exception.InternalPreserveStackTrace() end

---@private
---@param e CS.System.Exception
---@return boolean
function CS.System.Exception.IsImmutableAgileException(e) end

---@private
---@param context CS.System.Runtime.Serialization.StreamingContext
function CS.System.Exception.OnDeserialized(context) end

---@private
function CS.System.Exception.PrepareForForeignExceptionRaise() end

---@package
---@param dispatchState CS.System.Exception.DispatchState
---@return nil
---@return CS.System.Exception.DispatchState
function CS.System.Exception.RestoreDispatchState(dispatchState) end

---@private
---@param info CS.System.Runtime.Serialization.SerializationInfo
---@param context CS.System.Runtime.Serialization.StreamingContext
function CS.System.Exception.RestoreRemoteStackTrace(info, context) end

---@package
---@param exception CS.System.Exception
---@param currentStackTrace integer[]
---@param dynamicMethodArray any[]
function CS.System.Exception.SaveStackTracesFromDeepCopy(exception, currentStackTrace, dynamicMethodArray) end

---@package
function CS.System.Exception.SetCurrentStackTrace() end

---@package
---@param stackTrace string
function CS.System.Exception.SetRemoteStackTrace(stackTrace) end

---@return string
function CS.System.Exception.ToString() end

---@class CS.System.Int16
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.MaxValueDiv10"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int16>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.Int16,System.Int16>.AdditiveIdentity"] integer
---@field private ["System.Numerics.IBinaryNumber<System.Int16>.AllBitsSet"] integer
---@field private ["System.Numerics.IMinMaxValue<System.Int16>.MaxValue"] integer
---@field private ["System.Numerics.IMinMaxValue<System.Int16>.MinValue"] integer
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Int16,System.Int16>.MultiplicativeIdentity"] integer
---@field private ["System.Numerics.INumberBase<System.Int16>.One"] integer
---@field private ["System.Numerics.INumberBase<System.Int16>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.Int16>.Zero"] integer
---@field private ["System.Numerics.ISignedNumber<System.Int16>.NegativeOne"] integer
---@field private m_value integer
---@field MaxValue integer
---@field MinValue integer
---@overload fun(): integer
CS.System.Int16 = {}

---@param value integer
---@return integer
function CS.System.Int16.Abs(value) end

---@param value integer
---@param min integer
---@param max integer
---@return integer
function CS.System.Int16.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: integer): integer
function CS.System.Int16.CompareTo(value) end

---@param value integer
---@param sign integer
---@return integer
function CS.System.Int16.CopySign(value, sign) end

---@param left integer
---@param right integer
---@return CS.System.ValueTuple<integer, integer>
function CS.System.Int16.DivRem(left, right) end

---@param obj any
---@return boolean
---@overload fun(obj: integer): boolean
function CS.System.Int16.Equals(obj) end

---@private
---@return integer
function CS.System.Int16.GetByteCount() end

---@return integer
function CS.System.Int16.GetHashCode() end

---@private
---@return integer
function CS.System.Int16.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.Int16.GetTypeCode() end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsCanonical(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsComplexNumber(value) end

---@param value integer
---@return boolean
function CS.System.Int16.IsEvenInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsFinite(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int16.IsGreaterThanAsUnsigned(left, right) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsImaginaryNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsNaN(value) end

---@param value integer
---@return boolean
function CS.System.Int16.IsNegative(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsNegativeInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsNormal(value) end

---@param value integer
---@return boolean
function CS.System.Int16.IsOddInteger(value) end

---@param value integer
---@return boolean
function CS.System.Int16.IsPositive(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsPositiveInfinity(value) end

---@param value integer
---@return boolean
function CS.System.Int16.IsPow2(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsRealNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsSubnormal(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int16.IsZero(value) end

---@param value integer
---@return integer
function CS.System.Int16.LeadingZeroCount(value) end

---@param value integer
---@return integer
function CS.System.Int16.Log2(value) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int16.Max(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int16.MaxMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int16.MaxMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int16.MaxNumber(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int16.Min(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int16.MinMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int16.MinMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int16.MinNumber(x, y) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.MultiplyBy10(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.MultiplyBy16(value) end

---@param s string
---@return integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
function CS.System.Int16.Parse(s) end

---@param value integer
---@return integer
function CS.System.Int16.PopCount(value) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.Int16.RotateLeft(value, rotateAmount) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.Int16.RotateRight(value, rotateAmount) end

---@param value integer
---@return integer
function CS.System.Int16.Sign(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Int16.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int16.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Int16.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Int16.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int16.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int16.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int16.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int16.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int16.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int16.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int16.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.Int16.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Int16.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int16.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int16.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Int16.ToUInt64(provider) end

---@param value integer
---@return integer
function CS.System.Int16.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Int16.TryFormat(provider) end

---@param s string
---@return boolean
---@return integer
---@overload fun(): boolean, integer
---@overload fun(): boolean, integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Int16.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.Int16.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.Int16.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Int16.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Int16.TryWriteLittleEndian() end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_Addition(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_BitwiseAnd(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_BitwiseOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_CheckedAddition(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.op_CheckedDecrement(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.op_CheckedIncrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_CheckedMultiply(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_CheckedSubtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.op_CheckedUnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.op_Decrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_Division(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int16.op_Equality(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_ExclusiveOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int16.op_GreaterThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int16.op_GreaterThanOrEqual(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.op_Increment(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int16.op_Inequality(left, right) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int16.op_LeftShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int16.op_LessThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int16.op_LessThanOrEqual(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_Modulus(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_Multiply(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.op_OnesComplement(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int16.op_RightShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int16.op_Subtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.op_UnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int16.op_UnaryPlus(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int16.op_UnsignedRightShift(value, shiftAmount) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int16.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int16.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int16.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int16.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int16.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int16.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int16.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int16.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int16.TryConvertToTruncating(generic0, value) end

---@class CS.System.Int32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.MaxValueDiv10"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int32>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.Int32,System.Int32>.AdditiveIdentity"] integer
---@field private ["System.Numerics.IBinaryNumber<System.Int32>.AllBitsSet"] integer
---@field private ["System.Numerics.IMinMaxValue<System.Int32>.MaxValue"] integer
---@field private ["System.Numerics.IMinMaxValue<System.Int32>.MinValue"] integer
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Int32,System.Int32>.MultiplicativeIdentity"] integer
---@field private ["System.Numerics.INumberBase<System.Int32>.One"] integer
---@field private ["System.Numerics.INumberBase<System.Int32>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.Int32>.Zero"] integer
---@field private ["System.Numerics.ISignedNumber<System.Int32>.NegativeOne"] integer
---@field private m_value integer
---@field MaxValue integer
---@field MinValue integer
---@overload fun(): integer
CS.System.Int32 = {}

---@param value integer
---@return integer
function CS.System.Int32.Abs(value) end

---@param value integer
---@param min integer
---@param max integer
---@return integer
function CS.System.Int32.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: integer): integer
function CS.System.Int32.CompareTo(value) end

---@param value integer
---@param sign integer
---@return integer
function CS.System.Int32.CopySign(value, sign) end

---@param left integer
---@param right integer
---@return CS.System.ValueTuple<integer, integer>
function CS.System.Int32.DivRem(left, right) end

---@param obj any
---@return boolean
---@overload fun(obj: integer): boolean
function CS.System.Int32.Equals(obj) end

---@private
---@return integer
function CS.System.Int32.GetByteCount() end

---@return integer
function CS.System.Int32.GetHashCode() end

---@private
---@return integer
function CS.System.Int32.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.Int32.GetTypeCode() end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsCanonical(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsComplexNumber(value) end

---@param value integer
---@return boolean
function CS.System.Int32.IsEvenInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsFinite(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int32.IsGreaterThanAsUnsigned(left, right) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsImaginaryNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsNaN(value) end

---@param value integer
---@return boolean
function CS.System.Int32.IsNegative(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsNegativeInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsNormal(value) end

---@param value integer
---@return boolean
function CS.System.Int32.IsOddInteger(value) end

---@param value integer
---@return boolean
function CS.System.Int32.IsPositive(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsPositiveInfinity(value) end

---@param value integer
---@return boolean
function CS.System.Int32.IsPow2(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsRealNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsSubnormal(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int32.IsZero(value) end

---@param value integer
---@return integer
function CS.System.Int32.LeadingZeroCount(value) end

---@param value integer
---@return integer
function CS.System.Int32.Log2(value) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int32.Max(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int32.MaxMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int32.MaxMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int32.MaxNumber(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int32.Min(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int32.MinMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int32.MinMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int32.MinNumber(x, y) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.MultiplyBy10(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.MultiplyBy16(value) end

---@param s string
---@return integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
function CS.System.Int32.Parse(s) end

---@param value integer
---@return integer
function CS.System.Int32.PopCount(value) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.Int32.RotateLeft(value, rotateAmount) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.Int32.RotateRight(value, rotateAmount) end

---@param value integer
---@return integer
function CS.System.Int32.Sign(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Int32.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int32.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Int32.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Int32.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int32.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int32.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int32.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int32.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int32.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int32.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int32.ToSingle(provider) end

---@return string
---@overload fun(format: string): string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.Int32.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Int32.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int32.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int32.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Int32.ToUInt64(provider) end

---@param value integer
---@return integer
function CS.System.Int32.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Int32.TryFormat(provider) end

---@param s string
---@return boolean
---@return integer
---@overload fun(): boolean, integer
---@overload fun(): boolean, integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Int32.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.Int32.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.Int32.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Int32.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Int32.TryWriteLittleEndian() end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_Addition(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_BitwiseAnd(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_BitwiseOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_CheckedAddition(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.op_CheckedDecrement(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.op_CheckedIncrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_CheckedMultiply(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_CheckedSubtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.op_CheckedUnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.op_Decrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_Division(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int32.op_Equality(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_ExclusiveOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int32.op_GreaterThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int32.op_GreaterThanOrEqual(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.op_Increment(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int32.op_Inequality(left, right) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int32.op_LeftShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int32.op_LessThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int32.op_LessThanOrEqual(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_Modulus(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_Multiply(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.op_OnesComplement(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int32.op_RightShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int32.op_Subtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.op_UnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int32.op_UnaryPlus(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int32.op_UnsignedRightShift(value, shiftAmount) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int32.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int32.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int32.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int32.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int32.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int32.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int32.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int32.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int32.TryConvertToTruncating(generic0, value) end

---@class CS.System.Int64
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.MaxValueDiv10"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.Int64>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.Int64,System.Int64>.AdditiveIdentity"] integer
---@field private ["System.Numerics.IBinaryNumber<System.Int64>.AllBitsSet"] integer
---@field private ["System.Numerics.IMinMaxValue<System.Int64>.MaxValue"] integer
---@field private ["System.Numerics.IMinMaxValue<System.Int64>.MinValue"] integer
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Int64,System.Int64>.MultiplicativeIdentity"] integer
---@field private ["System.Numerics.INumberBase<System.Int64>.One"] integer
---@field private ["System.Numerics.INumberBase<System.Int64>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.Int64>.Zero"] integer
---@field private ["System.Numerics.ISignedNumber<System.Int64>.NegativeOne"] integer
---@field private m_value integer
---@field MaxValue integer
---@field MinValue integer
---@overload fun(): integer
CS.System.Int64 = {}

---@param value integer
---@return integer
function CS.System.Int64.Abs(value) end

---@param value integer
---@param min integer
---@param max integer
---@return integer
function CS.System.Int64.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: integer): integer
function CS.System.Int64.CompareTo(value) end

---@param value integer
---@param sign integer
---@return integer
function CS.System.Int64.CopySign(value, sign) end

---@param left integer
---@param right integer
---@return CS.System.ValueTuple<integer, integer>
function CS.System.Int64.DivRem(left, right) end

---@param obj any
---@return boolean
---@overload fun(obj: integer): boolean
function CS.System.Int64.Equals(obj) end

---@private
---@return integer
function CS.System.Int64.GetByteCount() end

---@return integer
function CS.System.Int64.GetHashCode() end

---@private
---@return integer
function CS.System.Int64.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.Int64.GetTypeCode() end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsCanonical(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsComplexNumber(value) end

---@param value integer
---@return boolean
function CS.System.Int64.IsEvenInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsFinite(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int64.IsGreaterThanAsUnsigned(left, right) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsImaginaryNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsNaN(value) end

---@param value integer
---@return boolean
function CS.System.Int64.IsNegative(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsNegativeInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsNormal(value) end

---@param value integer
---@return boolean
function CS.System.Int64.IsOddInteger(value) end

---@param value integer
---@return boolean
function CS.System.Int64.IsPositive(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsPositiveInfinity(value) end

---@param value integer
---@return boolean
function CS.System.Int64.IsPow2(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsRealNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsSubnormal(value) end

---@private
---@param value integer
---@return boolean
function CS.System.Int64.IsZero(value) end

---@param value integer
---@return integer
function CS.System.Int64.LeadingZeroCount(value) end

---@param value integer
---@return integer
function CS.System.Int64.Log2(value) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int64.Max(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int64.MaxMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int64.MaxMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int64.MaxNumber(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int64.Min(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.Int64.MinMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int64.MinMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.Int64.MinNumber(x, y) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.MultiplyBy10(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.MultiplyBy16(value) end

---@param s string
---@return integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
function CS.System.Int64.Parse(s) end

---@param value integer
---@return integer
function CS.System.Int64.PopCount(value) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.Int64.RotateLeft(value, rotateAmount) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.Int64.RotateRight(value, rotateAmount) end

---@param value integer
---@return integer
function CS.System.Int64.Sign(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Int64.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int64.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Int64.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Int64.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int64.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int64.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int64.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int64.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int64.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int64.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Int64.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.Int64.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Int64.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int64.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Int64.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Int64.ToUInt64(provider) end

---@param value integer
---@return integer
function CS.System.Int64.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Int64.TryFormat(provider) end

---@param s string
---@return boolean
---@return integer
---@overload fun(): boolean, integer
---@overload fun(): boolean, integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Int64.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.Int64.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.Int64.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Int64.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Int64.TryWriteLittleEndian() end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_Addition(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_BitwiseAnd(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_BitwiseOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_CheckedAddition(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.op_CheckedDecrement(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.op_CheckedIncrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_CheckedMultiply(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_CheckedSubtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.op_CheckedUnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.op_Decrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_Division(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int64.op_Equality(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_ExclusiveOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int64.op_GreaterThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int64.op_GreaterThanOrEqual(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.op_Increment(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int64.op_Inequality(left, right) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int64.op_LeftShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int64.op_LessThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.Int64.op_LessThanOrEqual(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_Modulus(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_Multiply(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.op_OnesComplement(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int64.op_RightShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.Int64.op_Subtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.op_UnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.Int64.op_UnaryPlus(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.Int64.op_UnsignedRightShift(value, shiftAmount) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int64.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int64.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.Int64.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int64.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int64.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.Int64.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int64.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int64.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.Int64.TryConvertToTruncating(generic0, value) end

---@class CS.System.Math
---@field E number
---@field PI number
---@field Tau number
CS.System.Math = {}

---@param value integer
---@return integer
---@overload fun(value: integer): integer
---@overload fun(value: integer): integer
---@overload fun(value: CS.System.IntPtr): CS.System.IntPtr
---@overload fun(value: integer): integer
---@overload fun(value: number): number
---@overload fun(value: number): number
---@overload fun(value: number): number
function CS.System.Math.Abs(value) end

---@param d number
---@return number
function CS.System.Math.Acos(d) end

---@param d number
---@return number
function CS.System.Math.Acosh(d) end

---@param d number
---@return number
function CS.System.Math.Asin(d) end

---@param d number
---@return number
function CS.System.Math.Asinh(d) end

---@param d number
---@return number
function CS.System.Math.Atan(d) end

---@param y number
---@param x number
---@return number
function CS.System.Math.Atan2(y, x) end

---@param d number
---@return number
function CS.System.Math.Atanh(d) end

---@param a integer
---@param b integer
---@return integer
---@overload fun(a: string, b: string): string, string
---@overload fun(a: integer, b: integer): integer, integer
function CS.System.Math.BigMul(a, b) end

---@param x number
---@return number
function CS.System.Math.BitDecrement(x) end

---@param x number
---@return number
function CS.System.Math.BitIncrement(x) end

---@param d number
---@return number
function CS.System.Math.Cbrt(d) end

---@param a number
---@return number
---@overload fun(d: number): number
function CS.System.Math.Ceiling(a) end

---@param value integer
---@param min integer
---@param max integer
---@return integer
---@overload fun(value: number, min: number, max: number): number
---@overload fun(value: number, min: number, max: number): number
---@overload fun(value: integer, min: integer, max: integer): integer
---@overload fun(value: integer, min: integer, max: integer): integer
---@overload fun(value: integer, min: integer, max: integer): integer
---@overload fun(value: CS.System.IntPtr, min: CS.System.IntPtr, max: CS.System.IntPtr): CS.System.IntPtr
---@overload fun(value: integer, min: integer, max: integer): integer
---@overload fun(value: number, min: number, max: number): number
---@overload fun(value: integer, min: integer, max: integer): integer
---@overload fun(value: integer, min: integer, max: integer): integer
---@overload fun(value: string, min: string, max: string): string
---@overload fun(value: CS.System.UIntPtr, min: CS.System.UIntPtr, max: CS.System.UIntPtr): CS.System.UIntPtr
function CS.System.Math.Clamp(value, min, max) end

---@param x number
---@param y number
---@return number
function CS.System.Math.CopySign(x, y) end

---@param d number
---@return number
function CS.System.Math.Cos(d) end

---@param value number
---@return number
function CS.System.Math.Cosh(value) end

---@param left integer
---@param right integer
---@return CS.System.ValueTuple<integer, integer>
---@overload fun(left: integer, right: integer): CS.System.ValueTuple<integer, integer>
---@overload fun(left: integer, right: integer): CS.System.ValueTuple<integer, integer>
---@overload fun(left: integer, right: integer): CS.System.ValueTuple<integer, integer>
---@overload fun(left: integer, right: integer): CS.System.ValueTuple<integer, integer>
---@overload fun(left: integer, right: integer): CS.System.ValueTuple<integer, integer>
---@overload fun(left: integer, right: integer): CS.System.ValueTuple<integer, integer>
---@overload fun(left: string, right: string): CS.System.ValueTuple<string, string>
---@overload fun(left: CS.System.IntPtr, right: CS.System.IntPtr): CS.System.ValueTuple<CS.System.IntPtr, CS.System.IntPtr>
---@overload fun(left: CS.System.UIntPtr, right: CS.System.UIntPtr): CS.System.ValueTuple<CS.System.UIntPtr, CS.System.UIntPtr>
---@overload fun(a: integer, b: integer): integer, integer
---@overload fun(a: integer, b: integer): integer, integer
function CS.System.Math.DivRem(left, right) end

---@param d number
---@return number
function CS.System.Math.Exp(d) end

---@param d number
---@return number
---@overload fun(d: number): number
function CS.System.Math.Floor(d) end

---@param x number
---@param y number
---@param z number
---@return number
function CS.System.Math.FusedMultiplyAdd(x, y, z) end

---@param x number
---@param y number
---@return number
function CS.System.Math.IEEERemainder(x, y) end

---@param x number
---@return integer
function CS.System.Math.ILogB(x) end

---@param d number
---@return number
---@overload fun(a: number, newBase: number): number
function CS.System.Math.Log(d) end

---@param d number
---@return number
function CS.System.Math.Log10(d) end

---@param x number
---@return number
function CS.System.Math.Log2(x) end

---@param val1 integer
---@param val2 integer
---@return integer
---@overload fun(val1: number, val2: number): number
---@overload fun(val1: number, val2: number): number
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: CS.System.IntPtr, val2: CS.System.IntPtr): CS.System.IntPtr
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: number, val2: number): number
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: string, val2: string): string
---@overload fun(val1: CS.System.UIntPtr, val2: CS.System.UIntPtr): CS.System.UIntPtr
function CS.System.Math.Max(val1, val2) end

---@param x number
---@param y number
---@return number
function CS.System.Math.MaxMagnitude(x, y) end

---@param val1 integer
---@param val2 integer
---@return integer
---@overload fun(val1: number, val2: number): number
---@overload fun(val1: number, val2: number): number
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: CS.System.IntPtr, val2: CS.System.IntPtr): CS.System.IntPtr
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: number, val2: number): number
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: integer, val2: integer): integer
---@overload fun(val1: string, val2: string): string
---@overload fun(val1: CS.System.UIntPtr, val2: CS.System.UIntPtr): CS.System.UIntPtr
function CS.System.Math.Min(val1, val2) end

---@param x number
---@param y number
---@return number
function CS.System.Math.MinMagnitude(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Math.Pow(x, y) end

---@param d number
---@return number
function CS.System.Math.ReciprocalEstimate(d) end

---@param d number
---@return number
function CS.System.Math.ReciprocalSqrtEstimate(d) end

---@param d number
---@return number
---@overload fun(a: number): number
---@overload fun(d: number, decimals: integer): number
---@overload fun(d: number, mode: CS.System.MidpointRounding): number
---@overload fun(value: number, digits: integer): number
---@overload fun(value: number, mode: CS.System.MidpointRounding): number
---@overload fun(d: number, decimals: integer, mode: CS.System.MidpointRounding): number
---@overload fun(value: number, digits: integer, mode: CS.System.MidpointRounding): number
function CS.System.Math.Round(d) end

---@param x number
---@param n integer
---@return number
function CS.System.Math.ScaleB(x, n) end

---@param value number
---@return integer
---@overload fun(value: number): integer
---@overload fun(value: integer): integer
---@overload fun(value: integer): integer
---@overload fun(value: integer): integer
---@overload fun(value: CS.System.IntPtr): integer
---@overload fun(value: integer): integer
---@overload fun(value: number): integer
function CS.System.Math.Sign(value) end

---@param a number
---@return number
function CS.System.Math.Sin(a) end

---@param x number
---@return CS.System.ValueTuple<number, number>
function CS.System.Math.SinCos(x) end

---@param value number
---@return number
function CS.System.Math.Sinh(value) end

---@param d number
---@return number
function CS.System.Math.Sqrt(d) end

---@param a number
---@return number
function CS.System.Math.Tan(a) end

---@param value number
---@return number
function CS.System.Math.Tanh(value) end

---@package
function CS.System.Math.ThrowNegateTwosCompOverflow() end

---@param d number
---@return number
---@overload fun(d: number): number
function CS.System.Math.Truncate(d) end

---@package
---@generic T
---@param generic0 userdata
---@param min T
---@param max T
function CS.System.Math.ThrowMinMaxException(generic0, min, max) end

---@class CS.System.MathF
---@field E number
---@field PI number
---@field Tau number
CS.System.MathF = {}

---@param x number
---@return number
function CS.System.MathF.Abs(x) end

---@param x number
---@return number
function CS.System.MathF.Acos(x) end

---@param x number
---@return number
function CS.System.MathF.Acosh(x) end

---@param x number
---@return number
function CS.System.MathF.Asin(x) end

---@param x number
---@return number
function CS.System.MathF.Asinh(x) end

---@param x number
---@return number
function CS.System.MathF.Atan(x) end

---@param y number
---@param x number
---@return number
function CS.System.MathF.Atan2(y, x) end

---@param x number
---@return number
function CS.System.MathF.Atanh(x) end

---@param x number
---@return number
function CS.System.MathF.BitDecrement(x) end

---@param x number
---@return number
function CS.System.MathF.BitIncrement(x) end

---@param x number
---@return number
function CS.System.MathF.Cbrt(x) end

---@param x number
---@return number
function CS.System.MathF.Ceiling(x) end

---@param x number
---@param y number
---@return number
function CS.System.MathF.CopySign(x, y) end

---@param x number
---@return number
function CS.System.MathF.Cos(x) end

---@param x number
---@return number
function CS.System.MathF.Cosh(x) end

---@param x number
---@return number
function CS.System.MathF.Exp(x) end

---@param x number
---@return number
function CS.System.MathF.Floor(x) end

---@param x number
---@param y number
---@param z number
---@return number
function CS.System.MathF.FusedMultiplyAdd(x, y, z) end

---@param x number
---@param y number
---@return number
function CS.System.MathF.IEEERemainder(x, y) end

---@param x number
---@return integer
function CS.System.MathF.ILogB(x) end

---@param x number
---@return number
---@overload fun(x: number, y: number): number
function CS.System.MathF.Log(x) end

---@param x number
---@return number
function CS.System.MathF.Log10(x) end

---@param x number
---@return number
function CS.System.MathF.Log2(x) end

---@param x number
---@param y number
---@return number
function CS.System.MathF.Max(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.MathF.MaxMagnitude(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.MathF.Min(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.MathF.MinMagnitude(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.MathF.Pow(x, y) end

---@param x number
---@return number
function CS.System.MathF.ReciprocalEstimate(x) end

---@param x number
---@return number
function CS.System.MathF.ReciprocalSqrtEstimate(x) end

---@param x number
---@return number
---@overload fun(x: number, digits: integer): number
---@overload fun(x: number, mode: CS.System.MidpointRounding): number
---@overload fun(x: number, digits: integer, mode: CS.System.MidpointRounding): number
function CS.System.MathF.Round(x) end

---@param x number
---@param n integer
---@return number
function CS.System.MathF.ScaleB(x, n) end

---@param x number
---@return integer
function CS.System.MathF.Sign(x) end

---@param x number
---@return number
function CS.System.MathF.Sin(x) end

---@param x number
---@return CS.System.ValueTuple<number, number>
function CS.System.MathF.SinCos(x) end

---@param x number
---@return number
function CS.System.MathF.Sinh(x) end

---@param x number
---@return number
function CS.System.MathF.Sqrt(x) end

---@param x number
---@return number
function CS.System.MathF.Tan(x) end

---@param x number
---@return number
function CS.System.MathF.Tanh(x) end

---@param x number
---@return number
function CS.System.MathF.Truncate(x) end

---@alias CS.System.MulticastDelegate fun()

---@class CS.System.Object
---@overload fun(): any
CS.System.Object = {}

---@param obj any
---@return boolean
---@overload fun(objA: any, objB: any): boolean
function CS.System.Object.Equals(obj) end

---@protected
function CS.System.Object.Finalize() end

---@return integer
function CS.System.Object.GetHashCode() end

---@return CS.System.Type
function CS.System.Object.GetType() end

---@protected
---@return any
function CS.System.Object.MemberwiseClone() end

---@param objA any
---@param objB any
---@return boolean
function CS.System.Object.ReferenceEquals(objA, objB) end

---@return string
function CS.System.Object.ToString() end

---@class CS.System.SByte
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.MaxValueDiv10"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.SByte>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.SByte,System.SByte>.AdditiveIdentity"] integer
---@field private ["System.Numerics.IBinaryNumber<System.SByte>.AllBitsSet"] integer
---@field private ["System.Numerics.IMinMaxValue<System.SByte>.MaxValue"] integer
---@field private ["System.Numerics.IMinMaxValue<System.SByte>.MinValue"] integer
---@field private ["System.Numerics.IMultiplicativeIdentity<System.SByte,System.SByte>.MultiplicativeIdentity"] integer
---@field private ["System.Numerics.INumberBase<System.SByte>.One"] integer
---@field private ["System.Numerics.INumberBase<System.SByte>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.SByte>.Zero"] integer
---@field private ["System.Numerics.ISignedNumber<System.SByte>.NegativeOne"] integer
---@field private m_value integer
---@field MaxValue integer
---@field MinValue integer
---@overload fun(): integer
CS.System.SByte = {}

---@param value integer
---@return integer
function CS.System.SByte.Abs(value) end

---@param value integer
---@param min integer
---@param max integer
---@return integer
function CS.System.SByte.Clamp(value, min, max) end

---@param obj any
---@return integer
---@overload fun(value: integer): integer
function CS.System.SByte.CompareTo(obj) end

---@param value integer
---@param sign integer
---@return integer
function CS.System.SByte.CopySign(value, sign) end

---@param left integer
---@param right integer
---@return CS.System.ValueTuple<integer, integer>
function CS.System.SByte.DivRem(left, right) end

---@param obj any
---@return boolean
---@overload fun(obj: integer): boolean
function CS.System.SByte.Equals(obj) end

---@private
---@return integer
function CS.System.SByte.GetByteCount() end

---@return integer
function CS.System.SByte.GetHashCode() end

---@private
---@return integer
function CS.System.SByte.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.SByte.GetTypeCode() end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsCanonical(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsComplexNumber(value) end

---@param value integer
---@return boolean
function CS.System.SByte.IsEvenInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsFinite(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.SByte.IsGreaterThanAsUnsigned(left, right) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsImaginaryNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsNaN(value) end

---@param value integer
---@return boolean
function CS.System.SByte.IsNegative(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsNegativeInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsNormal(value) end

---@param value integer
---@return boolean
function CS.System.SByte.IsOddInteger(value) end

---@param value integer
---@return boolean
function CS.System.SByte.IsPositive(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsPositiveInfinity(value) end

---@param value integer
---@return boolean
function CS.System.SByte.IsPow2(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsRealNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsSubnormal(value) end

---@private
---@param value integer
---@return boolean
function CS.System.SByte.IsZero(value) end

---@param value integer
---@return integer
function CS.System.SByte.LeadingZeroCount(value) end

---@param value integer
---@return integer
function CS.System.SByte.Log2(value) end

---@param x integer
---@param y integer
---@return integer
function CS.System.SByte.Max(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.SByte.MaxMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.SByte.MaxMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.SByte.MaxNumber(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.SByte.Min(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.SByte.MinMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.SByte.MinMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.SByte.MinNumber(x, y) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.MultiplyBy10(value) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.MultiplyBy16(value) end

---@param s string
---@return integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
function CS.System.SByte.Parse(s) end

---@param value integer
---@return integer
function CS.System.SByte.PopCount(value) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.SByte.RotateLeft(value, rotateAmount) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.SByte.RotateRight(value, rotateAmount) end

---@param value integer
---@return integer
function CS.System.SByte.Sign(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.SByte.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.SByte.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.SByte.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.SByte.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.SByte.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.SByte.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.SByte.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.SByte.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.SByte.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.SByte.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.SByte.ToSingle(provider) end

---@return string
---@overload fun(format: string): string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.SByte.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.SByte.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.SByte.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.SByte.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.SByte.ToUInt64(provider) end

---@param value integer
---@return integer
function CS.System.SByte.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.SByte.TryFormat(provider) end

---@param s string
---@return boolean
---@return integer
---@overload fun(): boolean, integer
---@overload fun(): boolean, integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
function CS.System.SByte.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.SByte.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.SByte.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.SByte.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.SByte.TryWriteLittleEndian() end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_Addition(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_BitwiseAnd(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_BitwiseOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_CheckedAddition(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.op_CheckedDecrement(value) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.op_CheckedIncrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_CheckedMultiply(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_CheckedSubtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.op_CheckedUnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.op_Decrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_Division(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.SByte.op_Equality(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_ExclusiveOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.SByte.op_GreaterThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.SByte.op_GreaterThanOrEqual(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.op_Increment(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.SByte.op_Inequality(left, right) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.SByte.op_LeftShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.SByte.op_LessThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.SByte.op_LessThanOrEqual(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_Modulus(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_Multiply(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.op_OnesComplement(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.SByte.op_RightShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.SByte.op_Subtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.op_UnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.SByte.op_UnaryPlus(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.SByte.op_UnsignedRightShift(value, shiftAmount) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.SByte.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.SByte.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.SByte.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.SByte.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.SByte.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.SByte.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.SByte.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.SByte.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.SByte.TryConvertToTruncating(generic0, value) end

---@class CS.System.Single
---@field package BiasedExponent integer
---@field package Exponent integer
---@field package Significand integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.DenormalMantissaBits"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.DenormalMantissaMask"] string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.ExponentBias"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.ExponentBits"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.InfinityBits"] string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.InfinityExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxBinaryExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxExponentFastPath"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxExponentRoundToEven"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxFastFloatDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MaxMantissaFastPath"] string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MinBinaryExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MinDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MinExponentRoundToEven"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.MinFastFloatDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.NormalMantissaBits"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.NormalMantissaMask"] string
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.NumberBufferLength"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.OverflowDecimalExponent"] integer
---@field private ["System.IBinaryFloatParseAndFormatInfo<System.Single>.ZeroBits"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.Single,System.Single>.AdditiveIdentity"] number
---@field private ["System.Numerics.IBinaryNumber<System.Single>.AllBitsSet"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Single>.E"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Single>.Pi"] number
---@field private ["System.Numerics.IFloatingPointConstants<System.Single>.Tau"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.Epsilon"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.NaN"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.NegativeInfinity"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.NegativeZero"] number
---@field private ["System.Numerics.IFloatingPointIeee754<System.Single>.PositiveInfinity"] number
---@field private ["System.Numerics.IMinMaxValue<System.Single>.MaxValue"] number
---@field private ["System.Numerics.IMinMaxValue<System.Single>.MinValue"] number
---@field private ["System.Numerics.IMultiplicativeIdentity<System.Single,System.Single>.MultiplicativeIdentity"] number
---@field private ["System.Numerics.INumberBase<System.Single>.One"] number
---@field private ["System.Numerics.INumberBase<System.Single>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.Single>.Zero"] number
---@field private ["System.Numerics.ISignedNumber<System.Single>.NegativeOne"] number
---@field package TrailingSignificand integer
---@field private m_value number
---@field E number
---@field Epsilon number
---@field MaxValue number
---@field MinValue number
---@field NaN number
---@field NegativeInfinity number
---@field NegativeZero number
---@field Pi number
---@field PositiveInfinity number
---@field Tau number
---@overload fun(): number
CS.System.Single = {}

---@param value number
---@return number
function CS.System.Single.Abs(value) end

---@param x number
---@return number
function CS.System.Single.Acos(x) end

---@param x number
---@return number
function CS.System.Single.AcosPi(x) end

---@param x number
---@return number
function CS.System.Single.Acosh(x) end

---@param x number
---@return number
function CS.System.Single.Asin(x) end

---@param x number
---@return number
function CS.System.Single.AsinPi(x) end

---@param x number
---@return number
function CS.System.Single.Asinh(x) end

---@param x number
---@return number
function CS.System.Single.Atan(x) end

---@param y number
---@param x number
---@return number
function CS.System.Single.Atan2(y, x) end

---@param y number
---@param x number
---@return number
function CS.System.Single.Atan2Pi(y, x) end

---@param x number
---@return number
function CS.System.Single.AtanPi(x) end

---@param x number
---@return number
function CS.System.Single.Atanh(x) end

---@param x number
---@return number
function CS.System.Single.BitDecrement(x) end

---@param x number
---@return number
function CS.System.Single.BitIncrement(x) end

---@private
---@param bits string
---@return number
function CS.System.Single.BitsToFloat(bits) end

---@param x number
---@return number
function CS.System.Single.Cbrt(x) end

---@param x number
---@return number
function CS.System.Single.Ceiling(x) end

---@param value number
---@param min number
---@param max number
---@return number
function CS.System.Single.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: number): integer
function CS.System.Single.CompareTo(value) end

---@param value number
---@param sign number
---@return number
function CS.System.Single.CopySign(value, sign) end

---@param x number
---@return number
function CS.System.Single.Cos(x) end

---@private
---@param x number
---@return number
function CS.System.Single.CosForIntervalPiBy4(x) end

---@param x number
---@return number
function CS.System.Single.CosPi(x) end

---@param x number
---@return number
function CS.System.Single.Cosh(x) end

---@param degrees number
---@return number
function CS.System.Single.DegreesToRadians(degrees) end

---@param obj any
---@return boolean
---@overload fun(obj: number): boolean
function CS.System.Single.Equals(obj) end

---@param x number
---@return number
function CS.System.Single.Exp(x) end

---@param x number
---@return number
function CS.System.Single.Exp10(x) end

---@param x number
---@return number
function CS.System.Single.Exp10M1(x) end

---@param x number
---@return number
function CS.System.Single.Exp2(x) end

---@param x number
---@return number
function CS.System.Single.Exp2M1(x) end

---@param x number
---@return number
function CS.System.Single.ExpM1(x) end

---@package
---@param bits integer
---@return integer
function CS.System.Single.ExtractBiasedExponentFromBits(bits) end

---@package
---@param bits integer
---@return integer
function CS.System.Single.ExtractTrailingSignificandFromBits(bits) end

---@private
---@param value number
---@return string
function CS.System.Single.FloatToBits(value) end

---@param x number
---@return number
function CS.System.Single.Floor(x) end

---@param left number
---@param right number
---@param addend number
---@return number
function CS.System.Single.FusedMultiplyAdd(left, right, addend) end

---@private
---@return integer
function CS.System.Single.GetExponentByteCount() end

---@private
---@return integer
function CS.System.Single.GetExponentShortestBitLength() end

---@return integer
function CS.System.Single.GetHashCode() end

---@private
---@return integer
function CS.System.Single.GetSignificandBitLength() end

---@private
---@return integer
function CS.System.Single.GetSignificandByteCount() end

---@return CS.System.TypeCode
function CS.System.Single.GetTypeCode() end

---@param x number
---@param y number
---@return number
function CS.System.Single.Hypot(x, y) end

---@param x number
---@return integer
function CS.System.Single.ILogB(x) end

---@param left number
---@param right number
---@return number
function CS.System.Single.Ieee754Remainder(left, right) end

---@private
---@param value number
---@return boolean
function CS.System.Single.IsCanonical(value) end

---@private
---@param value number
---@return boolean
function CS.System.Single.IsComplexNumber(value) end

---@param value number
---@return boolean
function CS.System.Single.IsEvenInteger(value) end

---@param f number
---@return boolean
function CS.System.Single.IsFinite(f) end

---@private
---@param value number
---@return boolean
function CS.System.Single.IsImaginaryNumber(value) end

---@param f number
---@return boolean
function CS.System.Single.IsInfinity(f) end

---@param value number
---@return boolean
function CS.System.Single.IsInteger(value) end

---@param f number
---@return boolean
function CS.System.Single.IsNaN(f) end

---@param f number
---@return boolean
function CS.System.Single.IsNegative(f) end

---@param f number
---@return boolean
function CS.System.Single.IsNegativeInfinity(f) end

---@param f number
---@return boolean
function CS.System.Single.IsNormal(f) end

---@param value number
---@return boolean
function CS.System.Single.IsOddInteger(value) end

---@param value number
---@return boolean
function CS.System.Single.IsPositive(value) end

---@param f number
---@return boolean
function CS.System.Single.IsPositiveInfinity(f) end

---@param value number
---@return boolean
function CS.System.Single.IsPow2(value) end

---@param value number
---@return boolean
function CS.System.Single.IsRealNumber(value) end

---@param f number
---@return boolean
function CS.System.Single.IsSubnormal(f) end

---@private
---@param value number
---@return boolean
function CS.System.Single.IsZero(value) end

---@param value1 number
---@param value2 number
---@param amount number
---@return number
function CS.System.Single.Lerp(value1, value2, amount) end

---@param x number
---@return number
---@overload fun(x: number, newBase: number): number
function CS.System.Single.Log(x) end

---@param x number
---@return number
function CS.System.Single.Log10(x) end

---@param x number
---@return number
function CS.System.Single.Log10P1(x) end

---@param value number
---@return number
function CS.System.Single.Log2(value) end

---@param x number
---@return number
function CS.System.Single.Log2P1(x) end

---@param x number
---@return number
function CS.System.Single.LogP1(x) end

---@param x number
---@param y number
---@return number
function CS.System.Single.Max(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Single.MaxMagnitude(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Single.MaxMagnitudeNumber(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Single.MaxNumber(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Single.Min(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Single.MinMagnitude(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Single.MinMagnitudeNumber(x, y) end

---@param x number
---@param y number
---@return number
function CS.System.Single.MinNumber(x, y) end

---@param s string
---@return number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): number
---@overload fun(s: string, provider: CS.System.IFormatProvider): number
---@overload fun(provider: CS.System.IFormatProvider): number
---@overload fun(provider: CS.System.IFormatProvider): number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): number
function CS.System.Single.Parse(s) end

---@param x number
---@param y number
---@return number
function CS.System.Single.Pow(x, y) end

---@param radians number
---@return number
function CS.System.Single.RadiansToDegrees(radians) end

---@param x number
---@return number
function CS.System.Single.ReciprocalEstimate(x) end

---@param x number
---@return number
function CS.System.Single.ReciprocalSqrtEstimate(x) end

---@param x number
---@param n integer
---@return number
function CS.System.Single.RootN(x, n) end

---@param x number
---@return number
---@overload fun(x: number, digits: integer): number
---@overload fun(x: number, mode: CS.System.MidpointRounding): number
---@overload fun(x: number, digits: integer, mode: CS.System.MidpointRounding): number
function CS.System.Single.Round(x) end

---@param x number
---@param n integer
---@return number
function CS.System.Single.ScaleB(x, n) end

---@param value number
---@return integer
function CS.System.Single.Sign(value) end

---@param x number
---@return number
function CS.System.Single.Sin(x) end

---@param x number
---@return CS.System.ValueTuple<number, number>
function CS.System.Single.SinCos(x) end

---@param x number
---@return CS.System.ValueTuple<number, number>
function CS.System.Single.SinCosPi(x) end

---@private
---@param x number
---@return number
function CS.System.Single.SinForIntervalPiBy4(x) end

---@param x number
---@return number
function CS.System.Single.SinPi(x) end

---@param x number
---@return number
function CS.System.Single.Sinh(x) end

---@param x number
---@return number
function CS.System.Single.Sqrt(x) end

---@param x number
---@return number
function CS.System.Single.Tan(x) end

---@private
---@param x number
---@param isReciprocal boolean
---@return number
function CS.System.Single.TanForIntervalPiBy4(x, isReciprocal) end

---@param x number
---@return number
function CS.System.Single.TanPi(x) end

---@param x number
---@return number
function CS.System.Single.Tanh(x) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.Single.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Single.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Single.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.Single.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Single.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Single.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Single.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Single.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Single.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Single.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.Single.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.Single.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.Single.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Single.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.Single.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.Single.ToUInt64(provider) end

---@param x number
---@return number
function CS.System.Single.Truncate(x) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Single.TryFormat(provider) end

---@param s string
---@return boolean
---@return number
---@overload fun(): boolean, number
---@overload fun(): boolean, number
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(provider: CS.System.IFormatProvider): boolean, number
---@overload fun(provider: CS.System.IFormatProvider): boolean, number
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, number
function CS.System.Single.TryParse(s) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Single.TryWriteExponentBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Single.TryWriteExponentLittleEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Single.TryWriteSignificandBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.Single.TryWriteSignificandLittleEndian() end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Single.op_Addition(left, right) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Single.op_BitwiseAnd(left, right) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Single.op_BitwiseOr(left, right) end

---@private
---@param value number
---@return number
function CS.System.Single.op_Decrement(value) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Single.op_Division(left, right) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Single.op_ExclusiveOr(left, right) end

---@private
---@param value number
---@return number
function CS.System.Single.op_Increment(value) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Single.op_Modulus(left, right) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Single.op_Multiply(left, right) end

---@private
---@param value number
---@return number
function CS.System.Single.op_OnesComplement(value) end

---@private
---@param left number
---@param right number
---@return number
function CS.System.Single.op_Subtraction(left, right) end

---@private
---@param value number
---@return number
function CS.System.Single.op_UnaryNegation(value) end

---@private
---@param value number
---@return number
function CS.System.Single.op_UnaryPlus(value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Single.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Single.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return number
function CS.System.Single.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Single.TryConvertFrom(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Single.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Single.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return number
function CS.System.Single.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Single.TryConvertTo(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Single.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Single.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value number
---@return boolean
---@return TOther
function CS.System.Single.TryConvertToTruncating(generic0, value) end

---@class CS.System.String
---@field Length integer
---@field private _firstChar string
---@field private _stringLength integer
---@field Empty string
---@field [integer] string
---@operator len: integer
---@overload fun(value: string[]): string
---@overload fun(): string
---@overload fun(): string
---@overload fun(): string
---@overload fun(c: string, count: integer): string
---@overload fun(value: string[], startIndex: integer, length: integer): string
---@overload fun(startIndex: integer, length: integer): string
---@overload fun(startIndex: integer, length: integer): string
---@overload fun(startIndex: integer, length: integer, enc: CS.System.Text.Encoding): string
CS.System.String = {}

---@package
---@param comparisonType CS.System.StringComparison
function CS.System.String.CheckStringComparison(comparisonType) end

---@package
---@param options CS.System.StringSplitOptions
function CS.System.String.CheckStringSplitOptions(options) end

---@return any
function CS.System.String.Clone() end

---@param strA string
---@param strB string
---@return integer
---@overload fun(strA: string, strB: string, ignoreCase: boolean): integer
---@overload fun(strA: string, strB: string, comparisonType: CS.System.StringComparison): integer
---@overload fun(strA: string, strB: string, culture: CS.System.Globalization.CultureInfo, options: CS.System.Globalization.CompareOptions): integer
---@overload fun(strA: string, strB: string, ignoreCase: boolean, culture: CS.System.Globalization.CultureInfo): integer
---@overload fun(strA: string, indexA: integer, strB: string, indexB: integer, length: integer): integer
---@overload fun(strA: string, indexA: integer, strB: string, indexB: integer, length: integer, ignoreCase: boolean): integer
---@overload fun(strA: string, indexA: integer, strB: string, indexB: integer, length: integer, comparisonType: CS.System.StringComparison): integer
---@overload fun(strA: string, indexA: integer, strB: string, indexB: integer, length: integer, ignoreCase: boolean, culture: CS.System.Globalization.CultureInfo): integer
---@overload fun(strA: string, indexA: integer, strB: string, indexB: integer, length: integer, culture: CS.System.Globalization.CultureInfo, options: CS.System.Globalization.CompareOptions): integer
function CS.System.String.Compare(strA, strB) end

---@param strA string
---@param strB string
---@return integer
---@overload fun(): integer
---@overload fun(strA: string, indexA: integer, strB: string, indexB: integer, length: integer): integer
function CS.System.String.CompareOrdinal(strA, strB) end

---@private
---@param strA string
---@param strB string
---@return integer
---@overload fun(strA: string, indexA: integer, countA: integer, strB: string, indexB: integer, countB: integer): integer
function CS.System.String.CompareOrdinalHelper(strA, strB) end

---@param value any
---@return integer
---@overload fun(strB: string): integer
function CS.System.String.CompareTo(value) end

---@param arg0 any
---@return string
---@overload fun(...: any): string
---@overload fun(values: (fun(): string)): string
---@overload fun(...: string): string
---@overload fun(arg0: any, arg1: any): string
---@overload fun(str0: string, str1: string): string
---@overload fun(): string
---@overload fun(arg0: any, arg1: any, arg2: any): string
---@overload fun(str0: string, str1: string, str2: string): string
---@overload fun(): string
---@overload fun(str0: string, str1: string, str2: string, str3: string): string
---@overload fun(): string
---@overload fun(): string
function CS.System.String.Concat(arg0) end

---@param value string
---@return boolean
---@overload fun(value: string): boolean
---@overload fun(value: string, comparisonType: CS.System.StringComparison): boolean
---@overload fun(value: string, comparisonType: CS.System.StringComparison): boolean
function CS.System.String.Contains(value) end

---@deprecated
---@param str string
---@return string
function CS.System.String.Copy(str) end

---@private
---@param dest string
---@param destPos integer
---@param src string
function CS.System.String.CopyStringContent(dest, destPos, src) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@overload fun(sourceIndex: integer, destination: string[], destinationIndex: integer, count: integer)
function CS.System.String.CopyTo() end

---@param provider CS.System.IFormatProvider
---@return string
---@return userdata
---@overload fun(provider: CS.System.IFormatProvider): string, userdata
function CS.System.String.Create(provider) end

---@package
---@param c string
---@return string
---@overload fun(c1: string, c2: string): string
function CS.System.String.CreateFromChar(c) end

---@private
---@param options CS.System.StringSplitOptions
---@param count integer
---@return string[]
function CS.System.String.CreateSplitArrayOfThisAsSoleValue(options, count) end

---@private
---@param start integer
---@param __end__ integer
---@return string
function CS.System.String.CreateTrimmedString(start, __end__) end

---@private
---@param value string[]
---@return string
---@overload fun(): string
---@overload fun(c: string, count: integer): string
---@overload fun(value: string[], startIndex: integer, length: integer): string
function CS.System.String.Ctor(value) end

---@param value string
---@return boolean
---@overload fun(value: string): boolean
---@overload fun(value: string, comparisonType: CS.System.StringComparison): boolean
---@overload fun(value: string, ignoreCase: boolean, culture: CS.System.Globalization.CultureInfo): boolean
function CS.System.String.EndsWith(value) end

---@return fun(): CS.System.Text.Rune
function CS.System.String.EnumerateRunes() end

---@param obj any
---@return boolean
---@overload fun(value: string): boolean
---@overload fun(value: string, comparisonType: CS.System.StringComparison): boolean
---@overload fun(a: string, b: string): boolean
---@overload fun(a: string, b: string, comparisonType: CS.System.StringComparison): boolean
function CS.System.String.Equals(obj) end

---@private
---@param strA string
---@param strB string
---@return boolean
function CS.System.String.EqualsHelper(strA, strB) end

---@package
---@param strA string
---@param strB string
---@return boolean
function CS.System.String.EqualsOrdinalIgnoreCase(strA, strB) end

---@private
---@param strA string
---@param strB string
---@return boolean
function CS.System.String.EqualsOrdinalIgnoreCaseNoLengthCheck(strA, strB) end

---@package
---@param length integer
---@return string
function CS.System.String.FastAllocateString(length) end

---@param format string
---@param arg0 any
---@return string
---@overload fun(format: string, ...: any): string
---@overload fun(format: string, arg0: any, arg1: any): string
---@overload fun(provider: CS.System.IFormatProvider, format: string, arg0: any): string
---@overload fun(provider: CS.System.IFormatProvider, format: string, ...: any): string
---@overload fun(provider: CS.System.IFormatProvider, format: CS.System.Text.CompositeFormat, ...: any): string
---@overload fun(provider: CS.System.IFormatProvider, format: CS.System.Text.CompositeFormat): string
---@overload fun(format: string, arg0: any, arg1: any, arg2: any): string
---@overload fun(provider: CS.System.IFormatProvider, format: string, arg0: any, arg1: any): string
---@overload fun(provider: CS.System.IFormatProvider, format: string, arg0: any, arg1: any, arg2: any): string
function CS.System.String.Format(format, arg0) end

--- parameter 'args' is a ref struct and cannot be passed from Lua
---@private
---@param provider CS.System.IFormatProvider
---@param format string
---@return string
function CS.System.String.FormatHelper(provider, format) end

---@package
---@param comparisonType CS.System.StringComparison
---@return CS.System.Globalization.CompareOptions
function CS.System.String.GetCaseCompareOfComparisonCulture(comparisonType) end

---@private
---@param comparisonType CS.System.StringComparison
---@return CS.System.Globalization.CompareOptions
function CS.System.String.GetCompareOptionsFromOrdinalStringComparison(comparisonType) end

---@return CS.System.CharEnumerator
---@overload fun(): CS.System.Collections.Generic.IEnumerator<string>
---@overload fun(): CS.System.Collections.IEnumerator
function CS.System.String.GetEnumerator() end

---@return integer
---@overload fun(comparisonType: CS.System.StringComparison): integer
---@overload fun(): integer
---@overload fun(comparisonType: CS.System.StringComparison): integer
function CS.System.String.GetHashCode() end

---@package
---@return integer
---@overload fun(): integer
function CS.System.String.GetHashCodeOrdinalIgnoreCase() end

---@package
---@return integer
function CS.System.String.GetNonRandomizedHashCode() end

---@package
---@return integer
function CS.System.String.GetNonRandomizedHashCodeOrdinalIgnoreCase() end

---@return string
function CS.System.String.GetPinnableReference() end

---@package
---@return string
function CS.System.String.GetRawStringData() end

---@package
---@return integer
function CS.System.String.GetRawStringDataAsUInt16() end

---@return CS.System.TypeCode
function CS.System.String.GetTypeCode() end

---@param value string
---@return integer
---@overload fun(value: string): integer
---@overload fun(value: string, startIndex: integer): integer
---@overload fun(value: string, comparisonType: CS.System.StringComparison): integer
---@overload fun(value: string, startIndex: integer): integer
---@overload fun(value: string, comparisonType: CS.System.StringComparison): integer
---@overload fun(value: string, startIndex: integer, count: integer): integer
---@overload fun(value: string, startIndex: integer, count: integer): integer
---@overload fun(value: string, startIndex: integer, comparisonType: CS.System.StringComparison): integer
---@overload fun(value: string, startIndex: integer, count: integer, comparisonType: CS.System.StringComparison): integer
function CS.System.String.IndexOf(value) end

---@param anyOf string[]
---@return integer
---@overload fun(anyOf: string[], startIndex: integer): integer
---@overload fun(anyOf: string[], startIndex: integer, count: integer): integer
function CS.System.String.IndexOfAny(anyOf) end

---@private
---@param value string
---@return integer
function CS.System.String.IndexOfCharOrdinalIgnoreCase(value) end

--- parameter 'text' is a ref struct and cannot be passed from Lua
---@private
---@param replacementText string
---@return integer
---@return integer
function CS.System.String.IndexOfNewlineChar(replacementText) end

---@param startIndex integer
---@param value string
---@return string
function CS.System.String.Insert(startIndex, value) end

---@private
---@return string
---@overload fun(str: string): string
function CS.System.String.Intern() end

---@package
---@param src string
---@param dest CS.System.IntPtr
---@param len integer
function CS.System.String.InternalCopy(src, dest, len) end

---@private
---@param startIndex integer
---@param length integer
---@return string
function CS.System.String.InternalSubString(startIndex, length) end

---@private
---@return string
---@overload fun(str: string): string
function CS.System.String.IsInterned() end

---@return boolean
---@overload fun(normalizationForm: CS.System.Text.NormalizationForm): boolean
function CS.System.String.IsNormalized() end

---@param value string
---@return boolean
function CS.System.String.IsNullOrEmpty(value) end

---@param value string
---@return boolean
function CS.System.String.IsNullOrWhiteSpace(value) end

---@param separator string
---@param ... string
---@return string
---@overload fun(separator: string, ...: string): string
---@overload fun(separator: string, values: (fun(): string)): string
---@overload fun(separator: string, ...: any): string
---@overload fun(separator: string, ...: any): string
---@overload fun(separator: string, value: string[], startIndex: integer, count: integer): string
---@overload fun(separator: string, value: string[], startIndex: integer, count: integer): string
function CS.System.String.Join(separator, ...) end

--- parameter 'separator' is a ref struct and cannot be passed from Lua
---@private
---@param values any[]
---@return string
---@overload fun(): string
---@overload fun(value: string[], startIndex: integer, count: integer): string
function CS.System.String.JoinCore(values) end

---@param value string
---@return integer
---@overload fun(value: string): integer
---@overload fun(value: string, startIndex: integer): integer
---@overload fun(value: string, startIndex: integer): integer
---@overload fun(value: string, comparisonType: CS.System.StringComparison): integer
---@overload fun(value: string, startIndex: integer, count: integer): integer
---@overload fun(value: string, startIndex: integer, count: integer): integer
---@overload fun(value: string, startIndex: integer, comparisonType: CS.System.StringComparison): integer
---@overload fun(value: string, startIndex: integer, count: integer, comparisonType: CS.System.StringComparison): integer
function CS.System.String.LastIndexOf(value) end

---@param anyOf string[]
---@return integer
---@overload fun(anyOf: string[], startIndex: integer): integer
---@overload fun(anyOf: string[], startIndex: integer, count: integer): integer
function CS.System.String.LastIndexOfAny(anyOf) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@package
---@return nil
---@return userdata
function CS.System.String.MakeSeparatorList() end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@package
---@return nil
---@return userdata
---@overload fun(): nil, userdata, userdata
function CS.System.String.MakeSeparatorListAny() end

--- parameter 'sourceSpan' is a ref struct and cannot be passed from Lua
---@private
---@param c string
---@param c2 string
---@param c3 string
---@return nil
---@return userdata
function CS.System.String.MakeSeparatorListVectorized(c, c2, c3) end

---@return string
---@overload fun(normalizationForm: CS.System.Text.NormalizationForm): string
function CS.System.String.Normalize() end

---@param totalWidth integer
---@return string
---@overload fun(totalWidth: integer, paddingChar: string): string
function CS.System.String.PadLeft(totalWidth) end

---@param totalWidth integer
---@return string
---@overload fun(totalWidth: integer, paddingChar: string): string
function CS.System.String.PadRight(totalWidth) end

---@private
---@param s string
---@param provider CS.System.IFormatProvider
---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
function CS.System.String.Parse(s, provider) end

---@param startIndex integer
---@return string
---@overload fun(startIndex: integer, count: integer): string
function CS.System.String.Remove(startIndex) end

---@param oldChar string
---@param newChar string
---@return string
---@overload fun(oldValue: string, newValue: string): string
---@overload fun(oldValue: string, newValue: string, comparisonType: CS.System.StringComparison): string
---@overload fun(oldValue: string, newValue: string, ignoreCase: boolean, culture: CS.System.Globalization.CultureInfo): string
function CS.System.String.Replace(oldChar, newChar) end

---@private
---@param oldValue string
---@param newValue string
---@param ci CS.System.Globalization.CompareInfo
---@param options CS.System.Globalization.CompareOptions
---@return string
---@overload fun(compareInfo: CS.System.Globalization.CompareInfo, options: CS.System.Globalization.CompareOptions): string
function CS.System.String.ReplaceCore(oldValue, newValue, ci, options) end

--- parameter 'indices' is a ref struct and cannot be passed from Lua
---@private
---@param oldValueLength integer
---@param newValue string
---@return string
function CS.System.String.ReplaceHelper(oldValueLength, newValue) end

---@return string
---@overload fun(replacementText: string): string
function CS.System.String.ReplaceLineEndings() end

---@private
---@param replacementText string
---@return string
function CS.System.String.ReplaceLineEndingsCore(replacementText) end

---@private
---@return string
function CS.System.String.ReplaceLineEndingsWithLineFeed() end

---@package
---@param data integer
function CS.System.String.SetTrailByte(data) end

---@param ... string
---@return string[]
---@overload fun(separator: string, options?: CS.System.StringSplitOptions): string[]
---@overload fun(separator: string[], count: integer): string[]
---@overload fun(separator: string[], options: CS.System.StringSplitOptions): string[]
---@overload fun(separator: string, options?: CS.System.StringSplitOptions): string[]
---@overload fun(separator: string[], options: CS.System.StringSplitOptions): string[]
---@overload fun(separator: string, count: integer, options?: CS.System.StringSplitOptions): string[]
---@overload fun(separator: string[], count: integer, options: CS.System.StringSplitOptions): string[]
---@overload fun(separator: string, count: integer, options?: CS.System.StringSplitOptions): string[]
---@overload fun(separator: string[], count: integer, options: CS.System.StringSplitOptions): string[]
function CS.System.String.Split(...) end

--- parameter 'separators' is a ref struct and cannot be passed from Lua
---@private
---@param count integer
---@param options CS.System.StringSplitOptions
---@return string[]
---@overload fun(separator: string, count: integer, options: CS.System.StringSplitOptions): string[]
---@overload fun(separator: string, separators: string[], count: integer, options: CS.System.StringSplitOptions): string[]
function CS.System.String.SplitInternal(count, options) end

--- parameter 'sepList' is a ref struct and cannot be passed from Lua
---@private
---@param defaultLength integer
---@param count integer
---@param options CS.System.StringSplitOptions
---@return string[]
function CS.System.String.SplitWithPostProcessing(defaultLength, count, options) end

--- parameter 'sepList' is a ref struct and cannot be passed from Lua
---@private
---@param defaultLength integer
---@param count integer
---@return string[]
function CS.System.String.SplitWithoutPostProcessing(defaultLength, count) end

---@param value string
---@return boolean
---@overload fun(value: string): boolean
---@overload fun(value: string, comparisonType: CS.System.StringComparison): boolean
---@overload fun(value: string, ignoreCase: boolean, culture: CS.System.Globalization.CultureInfo): boolean
function CS.System.String.StartsWith(value) end

---@param startIndex integer
---@return string
---@overload fun(startIndex: integer, length: integer): string
function CS.System.String.Substring(startIndex) end

---@private
---@param startIndex integer
---@param length integer
function CS.System.String.ThrowSubstringArgumentOutOfRange(startIndex, length) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.String.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.String.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.String.ToChar(provider) end

---@return string[]
---@overload fun(startIndex: integer, length: integer): string[]
function CS.System.String.ToCharArray() end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.String.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.String.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.String.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.String.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.String.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.String.ToInt64(provider) end

---@return string
---@overload fun(culture: CS.System.Globalization.CultureInfo): string
function CS.System.String.ToLower() end

---@return string
function CS.System.String.ToLowerInvariant() end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.String.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.String.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
function CS.System.String.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.String.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.String.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.String.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.String.ToUInt64(provider) end

---@return string
---@overload fun(culture: CS.System.Globalization.CultureInfo): string
function CS.System.String.ToUpper() end

---@return string
function CS.System.String.ToUpperInvariant() end

---@return string
---@overload fun(trimChar: string): string
---@overload fun(...: string): string
function CS.System.String.Trim() end

---@return string
---@overload fun(trimChar: string): string
---@overload fun(...: string): string
function CS.System.String.TrimEnd() end

---@return string
---@overload fun(trimChar: string): string
---@overload fun(...: string): string
function CS.System.String.TrimStart() end

---@private
---@param trimType CS.System.Text.TrimType
---@return string
function CS.System.String.TrimWhiteSpaceHelper(trimType) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@return boolean
function CS.System.String.TryCopyTo() end

---@package
---@param startIndex integer
---@param count integer
---@return boolean
---@return userdata
function CS.System.String.TryGetSpan(startIndex, count) end

---@package
---@return boolean
---@return integer
function CS.System.String.TryGetTrailByte() end

---@private
---@param s string
---@param provider CS.System.IFormatProvider
---@return boolean
---@return string
---@overload fun(provider: CS.System.IFormatProvider): boolean, string
function CS.System.String.TryParse(s, provider) end

---@class CS.System.TimeSpan
---@field Days integer
---@field Hours integer
---@field Microseconds integer
---@field Milliseconds integer
---@field Minutes integer
---@field Nanoseconds integer
---@field Seconds integer
---@field Ticks integer
---@field TotalDays number
---@field TotalHours number
---@field TotalMicroseconds number
---@field TotalMilliseconds number
---@field TotalMinutes number
---@field TotalNanoseconds number
---@field TotalSeconds number
---@field package _ticks integer
---@field MaxValue CS.System.TimeSpan
---@field MinValue CS.System.TimeSpan
---@field NanosecondsPerTick integer
---@field TicksPerDay integer
---@field TicksPerHour integer
---@field TicksPerMicrosecond integer
---@field TicksPerMillisecond integer
---@field TicksPerMinute integer
---@field TicksPerSecond integer
---@field Zero CS.System.TimeSpan
---@operator unm: CS.System.TimeSpan
---@operator sub(CS.System.TimeSpan): CS.System.TimeSpan
---@operator add(CS.System.TimeSpan): CS.System.TimeSpan
---@operator mul(number): CS.System.TimeSpan
---@operator mul(CS.System.TimeSpan): CS.System.TimeSpan
---@operator div(number): CS.System.TimeSpan
---@operator div(CS.System.TimeSpan): number
---@overload fun(ticks: integer): CS.System.TimeSpan
---@overload fun(hours: integer, minutes: integer, seconds: integer): CS.System.TimeSpan
---@overload fun(days: integer, hours: integer, minutes: integer, seconds: integer): CS.System.TimeSpan
---@overload fun(days: integer, hours: integer, minutes: integer, seconds: integer, milliseconds: integer): CS.System.TimeSpan
---@overload fun(days: integer, hours: integer, minutes: integer, seconds: integer, milliseconds: integer, microseconds: integer): CS.System.TimeSpan
CS.System.TimeSpan = {}

---@param ts CS.System.TimeSpan
---@return CS.System.TimeSpan
function CS.System.TimeSpan.Add(ts) end

---@param t1 CS.System.TimeSpan
---@param t2 CS.System.TimeSpan
---@return integer
function CS.System.TimeSpan.Compare(t1, t2) end

---@param value any
---@return integer
---@overload fun(value: CS.System.TimeSpan): integer
function CS.System.TimeSpan.CompareTo(value) end

---@param divisor number
---@return CS.System.TimeSpan
---@overload fun(ts: CS.System.TimeSpan): number
function CS.System.TimeSpan.Divide(divisor) end

---@return CS.System.TimeSpan
function CS.System.TimeSpan.Duration() end

---@param value any
---@return boolean
---@overload fun(obj: CS.System.TimeSpan): boolean
---@overload fun(t1: CS.System.TimeSpan, t2: CS.System.TimeSpan): boolean
function CS.System.TimeSpan.Equals(value) end

---@param value number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.FromDays(value) end

---@param value number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.FromHours(value) end

---@param value number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.FromMicroseconds(value) end

---@param value number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.FromMilliseconds(value) end

---@param value number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.FromMinutes(value) end

---@param value number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.FromSeconds(value) end

---@param value integer
---@return CS.System.TimeSpan
function CS.System.TimeSpan.FromTicks(value) end

---@return integer
function CS.System.TimeSpan.GetHashCode() end

---@private
---@param value number
---@param scale number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.Interval(value, scale) end

---@private
---@param ticks number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.IntervalFromDoubleTicks(ticks) end

---@param factor number
---@return CS.System.TimeSpan
function CS.System.TimeSpan.Multiply(factor) end

---@return CS.System.TimeSpan
function CS.System.TimeSpan.Negate() end

---@param s string
---@return CS.System.TimeSpan
---@overload fun(input: string, formatProvider: CS.System.IFormatProvider): CS.System.TimeSpan
---@overload fun(formatProvider: CS.System.IFormatProvider): CS.System.TimeSpan
function CS.System.TimeSpan.Parse(s) end

---@param input string
---@param format string
---@param formatProvider CS.System.IFormatProvider
---@return CS.System.TimeSpan
---@overload fun(input: string, formats: string[], formatProvider: CS.System.IFormatProvider): CS.System.TimeSpan
---@overload fun(input: string, format: string, formatProvider: CS.System.IFormatProvider, styles: CS.System.Globalization.TimeSpanStyles): CS.System.TimeSpan
---@overload fun(formatProvider: CS.System.IFormatProvider, styles?: CS.System.Globalization.TimeSpanStyles): CS.System.TimeSpan
---@overload fun(input: string, formats: string[], formatProvider: CS.System.IFormatProvider, styles: CS.System.Globalization.TimeSpanStyles): CS.System.TimeSpan
---@overload fun(formats: string[], formatProvider: CS.System.IFormatProvider, styles?: CS.System.Globalization.TimeSpanStyles): CS.System.TimeSpan
function CS.System.TimeSpan.ParseExact(input, format, formatProvider) end

---@param ts CS.System.TimeSpan
---@return CS.System.TimeSpan
function CS.System.TimeSpan.Subtract(ts) end

---@package
---@param hour integer
---@param minute integer
---@param second integer
---@return integer
function CS.System.TimeSpan.TimeToTicks(hour, minute, second) end

---@return string
---@overload fun(format: string): string
---@overload fun(format: string, formatProvider: CS.System.IFormatProvider): string
function CS.System.TimeSpan.ToString() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param formatProvider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(formatProvider: CS.System.IFormatProvider): boolean, integer
function CS.System.TimeSpan.TryFormat(formatProvider) end

---@param s string
---@return boolean
---@return CS.System.TimeSpan
---@overload fun(): boolean, CS.System.TimeSpan
---@overload fun(input: string, formatProvider: CS.System.IFormatProvider): boolean, CS.System.TimeSpan
---@overload fun(formatProvider: CS.System.IFormatProvider): boolean, CS.System.TimeSpan
function CS.System.TimeSpan.TryParse(s) end

---@param input string
---@param format string
---@param formatProvider CS.System.IFormatProvider
---@return boolean
---@return CS.System.TimeSpan
---@overload fun(formatProvider: CS.System.IFormatProvider): boolean, CS.System.TimeSpan
---@overload fun(input: string, formats: string[], formatProvider: CS.System.IFormatProvider): boolean, CS.System.TimeSpan
---@overload fun(formats: string[], formatProvider: CS.System.IFormatProvider): boolean, CS.System.TimeSpan
---@overload fun(input: string, format: string, formatProvider: CS.System.IFormatProvider, styles: CS.System.Globalization.TimeSpanStyles): boolean, CS.System.TimeSpan
---@overload fun(formatProvider: CS.System.IFormatProvider, styles: CS.System.Globalization.TimeSpanStyles): boolean, CS.System.TimeSpan
---@overload fun(input: string, formats: string[], formatProvider: CS.System.IFormatProvider, styles: CS.System.Globalization.TimeSpanStyles): boolean, CS.System.TimeSpan
---@overload fun(formats: string[], formatProvider: CS.System.IFormatProvider, styles: CS.System.Globalization.TimeSpanStyles): boolean, CS.System.TimeSpan
function CS.System.TimeSpan.TryParseExact(input, format, formatProvider) end

---@private
---@param style CS.System.Globalization.TimeSpanStyles
---@param parameterName string
function CS.System.TimeSpan.ValidateStyles(style, parameterName) end

---@class CS.System.Type: CS.System.Reflection.MemberInfo
---@field Assembly CS.System.Reflection.Assembly
---@field AssemblyQualifiedName string
---@field Attributes CS.System.Reflection.TypeAttributes
---@field BaseType CS.System.Type
---@field ContainsGenericParameters boolean
---@field DeclaringMethod CS.System.Reflection.MethodBase
---@field DeclaringType CS.System.Type
---@field DefaultBinder CS.System.Reflection.Binder
---@field FullName string
---@field GUID CS.System.Guid
---@field GenericParameterAttributes CS.System.Reflection.GenericParameterAttributes
---@field GenericParameterPosition integer
---@field GenericTypeArguments CS.System.Type[]
---@field HasElementType boolean
---@field IsAbstract boolean
---@field IsAnsiClass boolean
---@field IsArray boolean
---@field IsAutoClass boolean
---@field IsAutoLayout boolean
---@field IsByRef boolean
---@field IsByRefLike boolean
---@field IsCOMObject boolean
---@field IsClass boolean
---@field IsConstructedGenericType boolean
---@field IsContextful boolean
---@field IsEnum boolean
---@field IsExplicitLayout boolean
---@field IsFunctionPointer boolean
---@field IsGenericMethodParameter boolean
---@field IsGenericParameter boolean
---@field IsGenericType boolean
---@field IsGenericTypeDefinition boolean
---@field IsGenericTypeParameter boolean
---@field IsImport boolean
---@field IsInterface boolean
---@field IsLayoutSequential boolean
---@field IsMarshalByRef boolean
---@field IsNested boolean
---@field IsNestedAssembly boolean
---@field IsNestedFamANDAssem boolean
---@field IsNestedFamORAssem boolean
---@field IsNestedFamily boolean
---@field IsNestedPrivate boolean
---@field IsNestedPublic boolean
---@field IsNotPublic boolean
---@field IsPointer boolean
---@field IsPrimitive boolean
---@field IsPublic boolean
---@field IsSZArray boolean
---@field IsSealed boolean
---@field IsSecurityCritical boolean
---@field IsSecuritySafeCritical boolean
---@field IsSecurityTransparent boolean
---@field IsSerializable boolean
---@field IsSignatureType boolean
---@field IsSpecialName boolean
---@field IsTypeDefinition boolean
---@field IsUnicodeClass boolean
---@field IsUnmanagedFunctionPointer boolean
---@field IsValueType boolean
---@field IsVariableBoundArray boolean
---@field IsVisible boolean
---@field MemberType CS.System.Reflection.MemberTypes
---@field Module CS.System.Reflection.Module
---@field Namespace string
---@field ReflectedType CS.System.Type
---@field StructLayoutAttribute CS.System.Runtime.InteropServices.StructLayoutAttribute
---@field TypeHandle CS.System.RuntimeTypeHandle
---@field TypeInitializer CS.System.Reflection.ConstructorInfo
---@field UnderlyingSystemType CS.System.Type
---@field Delimiter string
---@field EmptyTypes CS.System.Type[]
---@field FilterAttribute fun(m: CS.System.Reflection.MemberInfo, filterCriteria: any): boolean
---@field FilterName fun(m: CS.System.Reflection.MemberInfo, filterCriteria: any): boolean
---@field FilterNameIgnoreCase fun(m: CS.System.Reflection.MemberInfo, filterCriteria: any): boolean
---@field Missing any
---@field private s_defaultBinder CS.System.Reflection.Binder
CS.System.Type = {}

---@private
---@param array CS.System.Array
---@param value any
---@return integer
function CS.System.Type.BinarySearch(array, value) end

---@private
---@param member CS.System.Reflection.MemberInfo
---@return CS.System.ArgumentException
function CS.System.Type.CreateGetMemberWithSameMetadataDefinitionAsNotFoundException(member) end

---@param o any
---@return boolean
---@overload fun(o: CS.System.Type): boolean
function CS.System.Type.Equals(o) end

---@private
---@param m CS.System.Reflection.MemberInfo
---@param filterCriteria any
---@return boolean
function CS.System.Type.FilterAttributeImpl(m, filterCriteria) end

---@private
---@param m CS.System.Reflection.MemberInfo
---@param filterCriteria any
---@param comparison CS.System.StringComparison
---@return boolean
function CS.System.Type.FilterNameImpl(m, filterCriteria, comparison) end

---@param filter fun(m: CS.System.Type, filterCriteria: any): boolean
---@param filterCriteria any
---@return CS.System.Type[]
function CS.System.Type.FindInterfaces(filter, filterCriteria) end

---@param memberType CS.System.Reflection.MemberTypes
---@param bindingAttr CS.System.Reflection.BindingFlags
---@param filter fun(m: CS.System.Reflection.MemberInfo, filterCriteria: any): boolean
---@param filterCriteria any
---@return CS.System.Reflection.MemberInfo[]
function CS.System.Type.FindMembers(memberType, bindingAttr, filter, filterCriteria) end

---@package
---@return string
function CS.System.Type.FormatTypeName() end

---@return integer
function CS.System.Type.GetArrayRank() end

---@protected
---@return CS.System.Reflection.TypeAttributes
function CS.System.Type.GetAttributeFlagsImpl() end

---@param types CS.System.Type[]
---@return CS.System.Reflection.ConstructorInfo
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags, types: CS.System.Type[]): CS.System.Reflection.ConstructorInfo
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.ConstructorInfo
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, callConvention: CS.System.Reflection.CallingConventions, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.ConstructorInfo
function CS.System.Type.GetConstructor(types) end

---@protected
---@param bindingAttr CS.System.Reflection.BindingFlags
---@param binder CS.System.Reflection.Binder
---@param callConvention CS.System.Reflection.CallingConventions
---@param types CS.System.Type[]
---@param modifiers CS.System.Reflection.ParameterModifier[]
---@return CS.System.Reflection.ConstructorInfo
function CS.System.Type.GetConstructorImpl(bindingAttr, binder, callConvention, types, modifiers) end

---@return CS.System.Reflection.ConstructorInfo[]
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.ConstructorInfo[]
function CS.System.Type.GetConstructors() end

---@return CS.System.Reflection.MemberInfo[]
function CS.System.Type.GetDefaultMembers() end

---@return CS.System.Type
function CS.System.Type.GetElementType() end

---@private
---@return nil
---@return string[]
---@return CS.System.Array
function CS.System.Type.GetEnumData() end

---@param value any
---@return string
function CS.System.Type.GetEnumName(value) end

---@return string[]
function CS.System.Type.GetEnumNames() end

---@private
---@return CS.System.Array
function CS.System.Type.GetEnumRawConstantValues() end

---@return CS.System.Type
function CS.System.Type.GetEnumUnderlyingType() end

---@return CS.System.Array
function CS.System.Type.GetEnumValues() end

---@return CS.System.Array
function CS.System.Type.GetEnumValuesAsUnderlyingType() end

---@param name string
---@return CS.System.Reflection.EventInfo
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.EventInfo
function CS.System.Type.GetEvent(name) end

---@return CS.System.Reflection.EventInfo[]
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.EventInfo[]
function CS.System.Type.GetEvents() end

---@param name string
---@return CS.System.Reflection.FieldInfo
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.FieldInfo
function CS.System.Type.GetField(name) end

---@return CS.System.Reflection.FieldInfo[]
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.FieldInfo[]
function CS.System.Type.GetFields() end

---@return CS.System.Type[]
function CS.System.Type.GetFunctionPointerCallingConventions() end

---@return CS.System.Type[]
function CS.System.Type.GetFunctionPointerParameterTypes() end

---@return CS.System.Type
function CS.System.Type.GetFunctionPointerReturnType() end

---@return CS.System.Type[]
function CS.System.Type.GetGenericArguments() end

---@return CS.System.Type[]
function CS.System.Type.GetGenericParameterConstraints() end

---@return CS.System.Type
function CS.System.Type.GetGenericTypeDefinition() end

---@return integer
function CS.System.Type.GetHashCode() end

---@param name string
---@return CS.System.Type
---@overload fun(name: string, ignoreCase: boolean): CS.System.Type
function CS.System.Type.GetInterface(name) end

---@param interfaceType CS.System.Type
---@return CS.System.Reflection.InterfaceMapping
function CS.System.Type.GetInterfaceMap(interfaceType) end

---@return CS.System.Type[]
function CS.System.Type.GetInterfaces() end

---@param name string
---@return CS.System.Reflection.MemberInfo[]
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.MemberInfo[]
---@overload fun(name: string, type: CS.System.Reflection.MemberTypes, bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.MemberInfo[]
function CS.System.Type.GetMember(name) end

---@param member CS.System.Reflection.MemberInfo
---@return CS.System.Reflection.MemberInfo
function CS.System.Type.GetMemberWithSameMetadataDefinitionAs(member) end

---@return CS.System.Reflection.MemberInfo[]
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.MemberInfo[]
function CS.System.Type.GetMembers() end

---@param name string
---@return CS.System.Reflection.MethodInfo
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.MethodInfo
---@overload fun(name: string, types: CS.System.Type[]): CS.System.Reflection.MethodInfo
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags, types: CS.System.Type[]): CS.System.Reflection.MethodInfo
---@overload fun(name: string, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.MethodInfo
---@overload fun(name: string, genericParameterCount: integer, types: CS.System.Type[]): CS.System.Reflection.MethodInfo
---@overload fun(name: string, genericParameterCount: integer, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.MethodInfo
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.MethodInfo
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, callConvention: CS.System.Reflection.CallingConventions, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.MethodInfo
---@overload fun(name: string, genericParameterCount: integer, bindingAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.MethodInfo
---@overload fun(name: string, genericParameterCount: integer, bindingAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, callConvention: CS.System.Reflection.CallingConventions, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.MethodInfo
function CS.System.Type.GetMethod(name) end

---@protected
---@param name string
---@param bindingAttr CS.System.Reflection.BindingFlags
---@param binder CS.System.Reflection.Binder
---@param callConvention CS.System.Reflection.CallingConventions
---@param types CS.System.Type[]
---@param modifiers CS.System.Reflection.ParameterModifier[]
---@return CS.System.Reflection.MethodInfo
---@overload fun(name: string, genericParameterCount: integer, bindingAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, callConvention: CS.System.Reflection.CallingConventions, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.MethodInfo
function CS.System.Type.GetMethodImpl(name, bindingAttr, binder, callConvention, types, modifiers) end

---@return CS.System.Reflection.MethodInfo[]
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.MethodInfo[]
function CS.System.Type.GetMethods() end

---@param name string
---@return CS.System.Type
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Type
function CS.System.Type.GetNestedType(name) end

---@return CS.System.Type[]
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Type[]
function CS.System.Type.GetNestedTypes() end

---@return CS.System.Type[]
function CS.System.Type.GetOptionalCustomModifiers() end

---@return CS.System.Reflection.PropertyInfo[]
---@overload fun(bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.PropertyInfo[]
function CS.System.Type.GetProperties() end

---@param name string
---@return CS.System.Reflection.PropertyInfo
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags): CS.System.Reflection.PropertyInfo
---@overload fun(name: string, returnType: CS.System.Type): CS.System.Reflection.PropertyInfo
---@overload fun(name: string, types: CS.System.Type[]): CS.System.Reflection.PropertyInfo
---@overload fun(name: string, returnType: CS.System.Type, types: CS.System.Type[]): CS.System.Reflection.PropertyInfo
---@overload fun(name: string, returnType: CS.System.Type, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.PropertyInfo
---@overload fun(name: string, bindingAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, returnType: CS.System.Type, types: CS.System.Type[], modifiers: CS.System.Reflection.ParameterModifier[]): CS.System.Reflection.PropertyInfo
function CS.System.Type.GetProperty(name) end

---@protected
---@param name string
---@param bindingAttr CS.System.Reflection.BindingFlags
---@param binder CS.System.Reflection.Binder
---@param returnType CS.System.Type
---@param types CS.System.Type[]
---@param modifiers CS.System.Reflection.ParameterModifier[]
---@return CS.System.Reflection.PropertyInfo
function CS.System.Type.GetPropertyImpl(name, bindingAttr, binder, returnType, types, modifiers) end

---@return CS.System.Type[]
function CS.System.Type.GetRequiredCustomModifiers() end

---@package
---@return CS.System.Type
function CS.System.Type.GetRootElementType() end

---@package
---@param type CS.System.RuntimeType
---@return CS.System.TypeCode
function CS.System.Type.GetRuntimeTypeCode(type) end

---@return CS.System.Type
---@overload fun(typeName: string): CS.System.Type
---@overload fun(typeName: string, throwOnError: boolean): CS.System.Type
---@overload fun(typeName: string, throwOnError: boolean, ignoreCase: boolean): CS.System.Type
---@overload fun(typeName: string, assemblyResolver: (fun(arg: CS.System.Reflection.AssemblyName): CS.System.Reflection.Assembly), typeResolver: (fun(arg1: CS.System.Reflection.Assembly, arg2: string, arg3: boolean): CS.System.Type)): CS.System.Type
---@overload fun(typeName: string, assemblyResolver: (fun(arg: CS.System.Reflection.AssemblyName): CS.System.Reflection.Assembly), typeResolver: (fun(arg1: CS.System.Reflection.Assembly, arg2: string, arg3: boolean): CS.System.Type), throwOnError: boolean): CS.System.Type
---@overload fun(typeName: string, assemblyResolver: (fun(arg: CS.System.Reflection.AssemblyName): CS.System.Reflection.Assembly), typeResolver: (fun(arg1: CS.System.Reflection.Assembly, arg2: string, arg3: boolean): CS.System.Type), throwOnError: boolean, ignoreCase: boolean): CS.System.Type
function CS.System.Type.GetType() end

---@param args any[]
---@return CS.System.Type[]
function CS.System.Type.GetTypeArray(args) end

---@param type CS.System.Type
---@return CS.System.TypeCode
function CS.System.Type.GetTypeCode(type) end

---@protected
---@return CS.System.TypeCode
function CS.System.Type.GetTypeCodeImpl() end

---@param clsid CS.System.Guid
---@return CS.System.Type
---@overload fun(clsid: CS.System.Guid, throwOnError: boolean): CS.System.Type
---@overload fun(clsid: CS.System.Guid, server: string): CS.System.Type
---@overload fun(clsid: CS.System.Guid, server: string, throwOnError: boolean): CS.System.Type
function CS.System.Type.GetTypeFromCLSID(clsid) end

---@param handle CS.System.RuntimeTypeHandle
---@return CS.System.Type
function CS.System.Type.GetTypeFromHandle(handle) end

---@package
---@param handle CS.System.IntPtr
---@return CS.System.RuntimeType
function CS.System.Type.GetTypeFromHandleUnsafe(handle) end

---@param progID string
---@return CS.System.Type
---@overload fun(progID: string, throwOnError: boolean): CS.System.Type
---@overload fun(progID: string, server: string): CS.System.Type
---@overload fun(progID: string, server: string, throwOnError: boolean): CS.System.Type
function CS.System.Type.GetTypeFromProgID(progID) end

---@param o any
---@return CS.System.RuntimeTypeHandle
function CS.System.Type.GetTypeHandle(o) end

---@protected
---@return boolean
function CS.System.Type.HasElementTypeImpl() end

---@package
---@param ifaceType CS.System.Type
---@return boolean
function CS.System.Type.ImplementInterface(ifaceType) end

---@param name string
---@param invokeAttr CS.System.Reflection.BindingFlags
---@param binder CS.System.Reflection.Binder
---@param target any
---@param args any[]
---@return any
---@overload fun(name: string, invokeAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, target: any, args: any[], culture: CS.System.Globalization.CultureInfo): any
---@overload fun(name: string, invokeAttr: CS.System.Reflection.BindingFlags, binder: CS.System.Reflection.Binder, target: any, args: any[], modifiers: CS.System.Reflection.ParameterModifier[], culture: CS.System.Globalization.CultureInfo, namedParameters: string[]): any
function CS.System.Type.InvokeMember(name, invokeAttr, binder, target, args) end

---@protected
---@return boolean
function CS.System.Type.IsArrayImpl() end

---@param c CS.System.Type
---@return boolean
function CS.System.Type.IsAssignableFrom(c) end

---@param targetType CS.System.Type
---@return boolean
function CS.System.Type.IsAssignableTo(targetType) end

---@protected
---@return boolean
function CS.System.Type.IsByRefImpl() end

---@protected
---@return boolean
function CS.System.Type.IsCOMObjectImpl() end

---@protected
---@return boolean
function CS.System.Type.IsContextfulImpl() end

---@param value any
---@return boolean
function CS.System.Type.IsEnumDefined(value) end

---@param other CS.System.Type
---@return boolean
function CS.System.Type.IsEquivalentTo(other) end

---@param o any
---@return boolean
function CS.System.Type.IsInstanceOfType(o) end

---@package
---@param t CS.System.Type
---@return boolean
function CS.System.Type.IsIntegerType(t) end

---@protected
---@return boolean
function CS.System.Type.IsMarshalByRefImpl() end

---@protected
---@return boolean
function CS.System.Type.IsPointerImpl() end

---@protected
---@return boolean
function CS.System.Type.IsPrimitiveImpl() end

---@param c CS.System.Type
---@return boolean
function CS.System.Type.IsSubclassOf(c) end

---@protected
---@return boolean
function CS.System.Type.IsValueTypeImpl() end

---@return CS.System.Type
---@overload fun(rank: integer): CS.System.Type
function CS.System.Type.MakeArrayType() end

---@return CS.System.Type
function CS.System.Type.MakeByRefType() end

---@param position integer
---@return CS.System.Type
function CS.System.Type.MakeGenericMethodParameter(position) end

---@param genericTypeDefinition CS.System.Type
---@param ... CS.System.Type
---@return CS.System.Type
function CS.System.Type.MakeGenericSignatureType(genericTypeDefinition, ...) end

---@param ... CS.System.Type
---@return CS.System.Type
function CS.System.Type.MakeGenericType(...) end

---@return CS.System.Type
function CS.System.Type.MakePointerType() end

---@deprecated
---@param typeName string
---@param throwIfNotFound boolean
---@param ignoreCase boolean
---@return CS.System.Type
function CS.System.Type.ReflectionOnlyGetType(typeName, throwIfNotFound, ignoreCase) end

---@return string
function CS.System.Type.ToString() end

---@class CS.System.UInt16
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.MaxValueDiv10"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt16>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.UInt16,System.UInt16>.AdditiveIdentity"] integer
---@field private ["System.Numerics.IBinaryNumber<System.UInt16>.AllBitsSet"] integer
---@field private ["System.Numerics.IMinMaxValue<System.UInt16>.MaxValue"] integer
---@field private ["System.Numerics.IMinMaxValue<System.UInt16>.MinValue"] integer
---@field private ["System.Numerics.IMultiplicativeIdentity<System.UInt16,System.UInt16>.MultiplicativeIdentity"] integer
---@field private ["System.Numerics.INumberBase<System.UInt16>.One"] integer
---@field private ["System.Numerics.INumberBase<System.UInt16>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.UInt16>.Zero"] integer
---@field private m_value integer
---@field MaxValue integer
---@field MinValue integer
---@overload fun(): integer
CS.System.UInt16 = {}

---@private
---@param value integer
---@return integer
function CS.System.UInt16.Abs(value) end

---@param value integer
---@param min integer
---@param max integer
---@return integer
function CS.System.UInt16.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: integer): integer
function CS.System.UInt16.CompareTo(value) end

---@private
---@param value integer
---@param sign integer
---@return integer
function CS.System.UInt16.CopySign(value, sign) end

---@param left integer
---@param right integer
---@return CS.System.ValueTuple<integer, integer>
function CS.System.UInt16.DivRem(left, right) end

---@param obj any
---@return boolean
---@overload fun(obj: integer): boolean
function CS.System.UInt16.Equals(obj) end

---@private
---@return integer
function CS.System.UInt16.GetByteCount() end

---@return integer
function CS.System.UInt16.GetHashCode() end

---@private
---@return integer
function CS.System.UInt16.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.UInt16.GetTypeCode() end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsCanonical(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsComplexNumber(value) end

---@param value integer
---@return boolean
function CS.System.UInt16.IsEvenInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsFinite(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt16.IsGreaterThanAsUnsigned(left, right) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsImaginaryNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsNaN(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsNegative(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsNegativeInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsNormal(value) end

---@param value integer
---@return boolean
function CS.System.UInt16.IsOddInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsPositive(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsPositiveInfinity(value) end

---@param value integer
---@return boolean
function CS.System.UInt16.IsPow2(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsRealNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsSubnormal(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt16.IsZero(value) end

---@param value integer
---@return integer
function CS.System.UInt16.LeadingZeroCount(value) end

---@param value integer
---@return integer
function CS.System.UInt16.Log2(value) end

---@param x integer
---@param y integer
---@return integer
function CS.System.UInt16.Max(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt16.MaxMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt16.MaxMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt16.MaxNumber(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.UInt16.Min(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt16.MinMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt16.MinMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt16.MinNumber(x, y) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.MultiplyBy10(value) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.MultiplyBy16(value) end

---@param s string
---@return integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
function CS.System.UInt16.Parse(s) end

---@param value integer
---@return integer
function CS.System.UInt16.PopCount(value) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.UInt16.RotateLeft(value, rotateAmount) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.UInt16.RotateRight(value, rotateAmount) end

---@param value integer
---@return integer
function CS.System.UInt16.Sign(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.UInt16.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt16.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.UInt16.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.UInt16.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt16.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt16.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt16.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt16.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt16.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt16.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt16.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.UInt16.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.UInt16.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt16.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt16.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.UInt16.ToUInt64(provider) end

---@param value integer
---@return integer
function CS.System.UInt16.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.UInt16.TryFormat(provider) end

---@param s string
---@return boolean
---@return integer
---@overload fun(): boolean, integer
---@overload fun(): boolean, integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
function CS.System.UInt16.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.UInt16.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.UInt16.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.UInt16.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.UInt16.TryWriteLittleEndian() end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_Addition(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_BitwiseAnd(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_BitwiseOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_CheckedAddition(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.op_CheckedDecrement(value) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.op_CheckedIncrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_CheckedMultiply(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_CheckedSubtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.op_CheckedUnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.op_Decrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_Division(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt16.op_Equality(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_ExclusiveOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt16.op_GreaterThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt16.op_GreaterThanOrEqual(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.op_Increment(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt16.op_Inequality(left, right) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.UInt16.op_LeftShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt16.op_LessThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt16.op_LessThanOrEqual(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_Modulus(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_Multiply(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.op_OnesComplement(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.UInt16.op_RightShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt16.op_Subtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.op_UnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.UInt16.op_UnaryPlus(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.UInt16.op_UnsignedRightShift(value, shiftAmount) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.UInt16.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.UInt16.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.UInt16.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.UInt16.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.UInt16.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.UInt16.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.UInt16.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.UInt16.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.UInt16.TryConvertToTruncating(generic0, value) end

---@class CS.System.UInt32
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.MaxValueDiv10"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt32>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.UInt32,System.UInt32>.AdditiveIdentity"] integer
---@field private ["System.Numerics.IBinaryNumber<System.UInt32>.AllBitsSet"] integer
---@field private ["System.Numerics.IMinMaxValue<System.UInt32>.MaxValue"] integer
---@field private ["System.Numerics.IMinMaxValue<System.UInt32>.MinValue"] integer
---@field private ["System.Numerics.IMultiplicativeIdentity<System.UInt32,System.UInt32>.MultiplicativeIdentity"] integer
---@field private ["System.Numerics.INumberBase<System.UInt32>.One"] integer
---@field private ["System.Numerics.INumberBase<System.UInt32>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.UInt32>.Zero"] integer
---@field private m_value integer
---@field MaxValue integer
---@field MinValue integer
---@overload fun(): integer
CS.System.UInt32 = {}

---@private
---@param value integer
---@return integer
function CS.System.UInt32.Abs(value) end

---@param value integer
---@param min integer
---@param max integer
---@return integer
function CS.System.UInt32.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: integer): integer
function CS.System.UInt32.CompareTo(value) end

---@private
---@param value integer
---@param sign integer
---@return integer
function CS.System.UInt32.CopySign(value, sign) end

---@param left integer
---@param right integer
---@return CS.System.ValueTuple<integer, integer>
function CS.System.UInt32.DivRem(left, right) end

---@param obj any
---@return boolean
---@overload fun(obj: integer): boolean
function CS.System.UInt32.Equals(obj) end

---@private
---@return integer
function CS.System.UInt32.GetByteCount() end

---@return integer
function CS.System.UInt32.GetHashCode() end

---@private
---@return integer
function CS.System.UInt32.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.UInt32.GetTypeCode() end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsCanonical(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsComplexNumber(value) end

---@param value integer
---@return boolean
function CS.System.UInt32.IsEvenInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsFinite(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt32.IsGreaterThanAsUnsigned(left, right) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsImaginaryNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsNaN(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsNegative(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsNegativeInfinity(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsNormal(value) end

---@param value integer
---@return boolean
function CS.System.UInt32.IsOddInteger(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsPositive(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsPositiveInfinity(value) end

---@param value integer
---@return boolean
function CS.System.UInt32.IsPow2(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsRealNumber(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsSubnormal(value) end

---@private
---@param value integer
---@return boolean
function CS.System.UInt32.IsZero(value) end

---@param value integer
---@return integer
function CS.System.UInt32.LeadingZeroCount(value) end

---@param value integer
---@return integer
function CS.System.UInt32.Log2(value) end

---@param x integer
---@param y integer
---@return integer
function CS.System.UInt32.Max(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt32.MaxMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt32.MaxMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt32.MaxNumber(x, y) end

---@param x integer
---@param y integer
---@return integer
function CS.System.UInt32.Min(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt32.MinMagnitude(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt32.MinMagnitudeNumber(x, y) end

---@private
---@param x integer
---@param y integer
---@return integer
function CS.System.UInt32.MinNumber(x, y) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.MultiplyBy10(value) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.MultiplyBy16(value) end

---@param s string
---@return integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(provider: CS.System.IFormatProvider): integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): integer
function CS.System.UInt32.Parse(s) end

---@param value integer
---@return integer
function CS.System.UInt32.PopCount(value) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.UInt32.RotateLeft(value, rotateAmount) end

---@param value integer
---@param rotateAmount integer
---@return integer
function CS.System.UInt32.RotateRight(value, rotateAmount) end

---@param value integer
---@return integer
function CS.System.UInt32.Sign(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.UInt32.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt32.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.UInt32.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.UInt32.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt32.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt32.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt32.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt32.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt32.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt32.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt32.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.UInt32.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.UInt32.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt32.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt32.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.UInt32.ToUInt64(provider) end

---@param value integer
---@return integer
function CS.System.UInt32.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.UInt32.TryFormat(provider) end

---@param s string
---@return boolean
---@return integer
---@overload fun(): boolean, integer
---@overload fun(): boolean, integer
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, integer
function CS.System.UInt32.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.UInt32.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return integer
function CS.System.UInt32.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.UInt32.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.UInt32.TryWriteLittleEndian() end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_Addition(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_BitwiseAnd(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_BitwiseOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_CheckedAddition(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.op_CheckedDecrement(value) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.op_CheckedIncrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_CheckedMultiply(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_CheckedSubtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.op_CheckedUnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.op_Decrement(value) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_Division(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt32.op_Equality(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_ExclusiveOr(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt32.op_GreaterThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt32.op_GreaterThanOrEqual(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.op_Increment(value) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt32.op_Inequality(left, right) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.UInt32.op_LeftShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt32.op_LessThan(left, right) end

---@private
---@param left integer
---@param right integer
---@return boolean
function CS.System.UInt32.op_LessThanOrEqual(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_Modulus(left, right) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_Multiply(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.op_OnesComplement(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.UInt32.op_RightShift(value, shiftAmount) end

---@private
---@param left integer
---@param right integer
---@return integer
function CS.System.UInt32.op_Subtraction(left, right) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.op_UnaryNegation(value) end

---@private
---@param value integer
---@return integer
function CS.System.UInt32.op_UnaryPlus(value) end

---@private
---@param value integer
---@param shiftAmount integer
---@return integer
function CS.System.UInt32.op_UnsignedRightShift(value, shiftAmount) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.UInt32.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.UInt32.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return integer
function CS.System.UInt32.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.UInt32.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.UInt32.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return integer
---@overload fun(generic0: userdata, value: TOther): boolean, integer
function CS.System.UInt32.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.UInt32.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.UInt32.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value integer
---@return boolean
---@return TOther
function CS.System.UInt32.TryConvertToTruncating(generic0, value) end

---@class CS.System.UInt64
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.IsSigned"] boolean
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.MaxDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.MaxHexDigitCount"] integer
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.MaxValueDiv10"] string
---@field private ["System.IBinaryIntegerParseAndFormatInfo<System.UInt64>.OverflowMessage"] string
---@field private ["System.Numerics.IAdditiveIdentity<System.UInt64,System.UInt64>.AdditiveIdentity"] string
---@field private ["System.Numerics.IBinaryNumber<System.UInt64>.AllBitsSet"] string
---@field private ["System.Numerics.IMinMaxValue<System.UInt64>.MaxValue"] string
---@field private ["System.Numerics.IMinMaxValue<System.UInt64>.MinValue"] string
---@field private ["System.Numerics.IMultiplicativeIdentity<System.UInt64,System.UInt64>.MultiplicativeIdentity"] string
---@field private ["System.Numerics.INumberBase<System.UInt64>.One"] string
---@field private ["System.Numerics.INumberBase<System.UInt64>.Radix"] integer
---@field private ["System.Numerics.INumberBase<System.UInt64>.Zero"] string
---@field private m_value string
---@field MaxValue string
---@field MinValue string
---@overload fun(): string
CS.System.UInt64 = {}

---@private
---@param value string
---@return string
function CS.System.UInt64.Abs(value) end

---@param value string
---@param min string
---@param max string
---@return string
function CS.System.UInt64.Clamp(value, min, max) end

---@param value any
---@return integer
---@overload fun(value: string): integer
function CS.System.UInt64.CompareTo(value) end

---@private
---@param value string
---@param sign string
---@return string
function CS.System.UInt64.CopySign(value, sign) end

---@param left string
---@param right string
---@return CS.System.ValueTuple<string, string>
function CS.System.UInt64.DivRem(left, right) end

---@param obj any
---@return boolean
---@overload fun(obj: string): boolean
function CS.System.UInt64.Equals(obj) end

---@private
---@return integer
function CS.System.UInt64.GetByteCount() end

---@return integer
function CS.System.UInt64.GetHashCode() end

---@private
---@return integer
function CS.System.UInt64.GetShortestBitLength() end

---@return CS.System.TypeCode
function CS.System.UInt64.GetTypeCode() end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsCanonical(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsComplexNumber(value) end

---@param value string
---@return boolean
function CS.System.UInt64.IsEvenInteger(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsFinite(value) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.UInt64.IsGreaterThanAsUnsigned(left, right) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsImaginaryNumber(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsInfinity(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsInteger(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsNaN(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsNegative(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsNegativeInfinity(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsNormal(value) end

---@param value string
---@return boolean
function CS.System.UInt64.IsOddInteger(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsPositive(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsPositiveInfinity(value) end

---@param value string
---@return boolean
function CS.System.UInt64.IsPow2(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsRealNumber(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsSubnormal(value) end

---@private
---@param value string
---@return boolean
function CS.System.UInt64.IsZero(value) end

---@param value string
---@return string
function CS.System.UInt64.LeadingZeroCount(value) end

---@param value string
---@return string
function CS.System.UInt64.Log2(value) end

---@param x string
---@param y string
---@return string
function CS.System.UInt64.Max(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.UInt64.MaxMagnitude(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.UInt64.MaxMagnitudeNumber(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.UInt64.MaxNumber(x, y) end

---@param x string
---@param y string
---@return string
function CS.System.UInt64.Min(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.UInt64.MinMagnitude(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.UInt64.MinMagnitudeNumber(x, y) end

---@private
---@param x string
---@param y string
---@return string
function CS.System.UInt64.MinNumber(x, y) end

---@private
---@param value string
---@return string
function CS.System.UInt64.MultiplyBy10(value) end

---@private
---@param value string
---@return string
function CS.System.UInt64.MultiplyBy16(value) end

---@param s string
---@return string
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles): string
---@overload fun(s: string, provider: CS.System.IFormatProvider): string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): string
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): string
---@overload fun(style?: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): string
function CS.System.UInt64.Parse(s) end

---@param value string
---@return string
function CS.System.UInt64.PopCount(value) end

---@param value string
---@param rotateAmount integer
---@return string
function CS.System.UInt64.RotateLeft(value, rotateAmount) end

---@param value string
---@param rotateAmount integer
---@return string
function CS.System.UInt64.RotateRight(value, rotateAmount) end

---@param value string
---@return integer
function CS.System.UInt64.Sign(value) end

---@private
---@param provider CS.System.IFormatProvider
---@return boolean
function CS.System.UInt64.ToBoolean(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt64.ToByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.UInt64.ToChar(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return CS.System.DateTime
function CS.System.UInt64.ToDateTime(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt64.ToDecimal(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt64.ToDouble(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt64.ToInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt64.ToInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt64.ToInt64(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt64.ToSByte(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return number
function CS.System.UInt64.ToSingle(provider) end

---@return string
---@overload fun(provider: CS.System.IFormatProvider): string
---@overload fun(format: string): string
---@overload fun(format: string, provider: CS.System.IFormatProvider): string
function CS.System.UInt64.ToString() end

---@private
---@param type CS.System.Type
---@param provider CS.System.IFormatProvider
---@return any
function CS.System.UInt64.ToType(type, provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt64.ToUInt16(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return integer
function CS.System.UInt64.ToUInt32(provider) end

---@private
---@param provider CS.System.IFormatProvider
---@return string
function CS.System.UInt64.ToUInt64(provider) end

---@param value string
---@return string
function CS.System.UInt64.TrailingZeroCount(value) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param provider CS.System.IFormatProvider
---@return boolean
---@return integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.UInt64.TryFormat(provider) end

---@param s string
---@return boolean
---@return string
---@overload fun(): boolean, string
---@overload fun(): boolean, string
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, string
---@overload fun(provider: CS.System.IFormatProvider): boolean, string
---@overload fun(provider: CS.System.IFormatProvider): boolean, string
---@overload fun(s: string, style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, string
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, string
---@overload fun(style: CS.System.Globalization.NumberStyles, provider: CS.System.IFormatProvider): boolean, string
function CS.System.UInt64.TryParse(s) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return string
function CS.System.UInt64.TryReadBigEndian(isUnsigned) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@private
---@param isUnsigned boolean
---@return boolean
---@return string
function CS.System.UInt64.TryReadLittleEndian(isUnsigned) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.UInt64.TryWriteBigEndian() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@return boolean
---@return integer
function CS.System.UInt64.TryWriteLittleEndian() end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_Addition(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_BitwiseAnd(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_BitwiseOr(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_CheckedAddition(left, right) end

---@private
---@param value string
---@return string
function CS.System.UInt64.op_CheckedDecrement(value) end

---@private
---@param value string
---@return string
function CS.System.UInt64.op_CheckedIncrement(value) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_CheckedMultiply(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_CheckedSubtraction(left, right) end

---@private
---@param value string
---@return string
function CS.System.UInt64.op_CheckedUnaryNegation(value) end

---@private
---@param value string
---@return string
function CS.System.UInt64.op_Decrement(value) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_Division(left, right) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.UInt64.op_Equality(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_ExclusiveOr(left, right) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.UInt64.op_GreaterThan(left, right) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.UInt64.op_GreaterThanOrEqual(left, right) end

---@private
---@param value string
---@return string
function CS.System.UInt64.op_Increment(value) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.UInt64.op_Inequality(left, right) end

---@private
---@param value string
---@param shiftAmount integer
---@return string
function CS.System.UInt64.op_LeftShift(value, shiftAmount) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.UInt64.op_LessThan(left, right) end

---@private
---@param left string
---@param right string
---@return boolean
function CS.System.UInt64.op_LessThanOrEqual(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_Modulus(left, right) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_Multiply(left, right) end

---@private
---@param value string
---@return string
function CS.System.UInt64.op_OnesComplement(value) end

---@private
---@param value string
---@param shiftAmount integer
---@return string
function CS.System.UInt64.op_RightShift(value, shiftAmount) end

---@private
---@param left string
---@param right string
---@return string
function CS.System.UInt64.op_Subtraction(left, right) end

---@private
---@param value string
---@return string
function CS.System.UInt64.op_UnaryNegation(value) end

---@private
---@param value string
---@return string
function CS.System.UInt64.op_UnaryPlus(value) end

---@private
---@param value string
---@param shiftAmount integer
---@return string
function CS.System.UInt64.op_UnsignedRightShift(value, shiftAmount) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return string
function CS.System.UInt64.CreateChecked(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return string
function CS.System.UInt64.CreateSaturating(generic0, value) end

---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return string
function CS.System.UInt64.CreateTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return string
---@overload fun(generic0: userdata, value: TOther): boolean, string
function CS.System.UInt64.TryConvertFromChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return string
---@overload fun(generic0: userdata, value: TOther): boolean, string
function CS.System.UInt64.TryConvertFromSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value TOther
---@return boolean
---@return string
---@overload fun(generic0: userdata, value: TOther): boolean, string
function CS.System.UInt64.TryConvertFromTruncating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value string
---@return boolean
---@return TOther
function CS.System.UInt64.TryConvertToChecked(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value string
---@return boolean
---@return TOther
function CS.System.UInt64.TryConvertToSaturating(generic0, value) end

---@private
---@generic TOther
---@param generic0 userdata
---@param value string
---@return boolean
---@return TOther
function CS.System.UInt64.TryConvertToTruncating(generic0, value) end

---@class CS.System.ValueType
CS.System.ValueType = {}

---@private
---@param obj any
---@return boolean
function CS.System.ValueType.CanCompareBits(obj) end

---@param obj any
---@return boolean
function CS.System.ValueType.Equals(obj) end

---@return integer
function CS.System.ValueType.GetHashCode() end

---@return string
function CS.System.ValueType.ToString() end

---@class CS.System.Void
---@overload fun(): CS.System.Void
CS.System.Void = {}
