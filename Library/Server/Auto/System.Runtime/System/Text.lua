---@meta
--- Auto-generated from System.Runtime
--- Namespace: System.Text

---@class System.Text.StringBuilder: System.Object, System.Runtime.Serialization.ISerializable
---@field Capacity System.Int32
---@field MaxCapacity System.Int32
---@field Length System.Int32
---@field private RemainingCurrentChunk System.Span<System.Char>
---@field package m_ChunkChars System.Char[]
---@field package m_ChunkPrevious System.Text.StringBuilder
---@field package m_ChunkLength System.Int32
---@field package m_ChunkOffset System.Int32
---@field package m_MaxCapacity System.Int32
---@field [System.Int32] System.Char
---@overload fun(): System.Text.StringBuilder
---@overload fun(capacity: System.Int32): System.Text.StringBuilder
---@overload fun(value: System.String): System.Text.StringBuilder
---@overload fun(value: System.String, capacity: System.Int32): System.Text.StringBuilder
---@overload fun(capacity: System.Int32, maxCapacity: System.Int32): System.Text.StringBuilder
---@overload fun(value: System.String, startIndex: System.Int32, length: System.Int32, capacity: System.Int32): System.Text.StringBuilder
CS.System.Text.StringBuilder = {}

---@private
---@nodiscard
---@param requiredCapacity System.Int32
---@return System.Int32
function CS.System.Text.StringBuilder.GetReplaceBufferCapacity(requiredCapacity) end

---@package
---@param newBuffer userdata
---@param newLength System.Int32
function CS.System.Text.StringBuilder.ReplaceBufferInternal(newBuffer, newLength) end

---@package
---@param source System.ReadOnlySpan<System.Byte>
function CS.System.Text.StringBuilder.ReplaceBufferUtf8Internal(source) end

---@package
---@param newBuffer userdata
---@param newLength System.Int32
function CS.System.Text.StringBuilder.ReplaceBufferAnsiInternal(newBuffer, newLength) end

---@package
---@param dest System.IntPtr
---@param charLen System.Int32
function CS.System.Text.StringBuilder.InternalCopy(dest, charLen) end

---@private
---@param info System.Runtime.Serialization.SerializationInfo
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Text.StringBuilder.GetObjectData(info, context) end

---@nodiscard
---@param capacity System.Int32
---@return System.Int32
function CS.System.Text.StringBuilder.EnsureCapacity(capacity) end

---@nodiscard
---@overload fun(startIndex: System.Int32, length: System.Int32): System.String
---@return System.String
function CS.System.Text.StringBuilder.ToString() end

---@nodiscard
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.Clear() end

---@nodiscard
---@return System.Text.StringBuilder.ChunkEnumerator
function CS.System.Text.StringBuilder.GetChunks() end

---@nodiscard
---@overload fun(value: System.Text.StringBuilder): System.Text.StringBuilder
---@overload fun(value: System.Boolean): System.Text.StringBuilder
---@overload fun(value: System.Char): System.Text.StringBuilder
---@overload fun(value: System.SByte): System.Text.StringBuilder
---@overload fun(value: System.Byte): System.Text.StringBuilder
---@overload fun(value: System.Int16): System.Text.StringBuilder
---@overload fun(value: System.Int32): System.Text.StringBuilder
---@overload fun(value: System.Int64): System.Text.StringBuilder
---@overload fun(value: System.Single): System.Text.StringBuilder
---@overload fun(value: System.Double): System.Text.StringBuilder
---@overload fun(value: System.Decimal): System.Text.StringBuilder
---@overload fun(value: System.UInt16): System.Text.StringBuilder
---@overload fun(value: System.UInt32): System.Text.StringBuilder
---@overload fun(value: System.UInt64): System.Text.StringBuilder
---@overload fun(value: System.Object): System.Text.StringBuilder
---@overload fun(value: System.Char[]): System.Text.StringBuilder
---@overload fun(value: System.ReadOnlySpan<System.Char>): System.Text.StringBuilder
---@overload fun(value: System.ReadOnlyMemory<System.Char>): System.Text.StringBuilder
---@overload fun(handler: System.Text.StringBuilder.AppendInterpolatedStringHandler): System.Text.StringBuilder, System.Text.StringBuilder.AppendInterpolatedStringHandler
---@overload fun(value: System.Char, repeatCount: System.Int32): System.Text.StringBuilder
---@overload fun(provider: System.IFormatProvider, handler: System.Text.StringBuilder.AppendInterpolatedStringHandler): System.Text.StringBuilder, System.Text.StringBuilder.AppendInterpolatedStringHandler
---@overload fun(value: userdata, valueCount: System.Int32): System.Text.StringBuilder
---@overload fun(value: System.Char[], startIndex: System.Int32, charCount: System.Int32): System.Text.StringBuilder
---@overload fun(value: System.String, startIndex: System.Int32, count: System.Int32): System.Text.StringBuilder
---@overload fun(value: System.Text.StringBuilder, startIndex: System.Int32, count: System.Int32): System.Text.StringBuilder
---@param value System.String
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.Append(value) end

---@private
---@overload fun(value: System.Char, repeatCount: System.Int32)
---@overload fun(value: System.Char, valueCount: System.Int32): nil, System.Char
---@param value System.Char
function CS.System.Text.StringBuilder.AppendWithExpansion(value) end

---@private
---@nodiscard
---@param value System.Text.StringBuilder
---@param startIndex System.Int32
---@param count System.Int32
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendCore(value, startIndex, count) end

---@nodiscard
---@overload fun(value: System.String): System.Text.StringBuilder
---@overload fun(handler: System.Text.StringBuilder.AppendInterpolatedStringHandler): System.Text.StringBuilder, System.Text.StringBuilder.AppendInterpolatedStringHandler
---@overload fun(provider: System.IFormatProvider, handler: System.Text.StringBuilder.AppendInterpolatedStringHandler): System.Text.StringBuilder, System.Text.StringBuilder.AppendInterpolatedStringHandler
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendLine() end

---@overload fun(sourceIndex: System.Int32, destination: System.Char[], destinationIndex: System.Int32, count: System.Int32)
---@param sourceIndex System.Int32
---@param destination System.Span<System.Char>
---@param count System.Int32
function CS.System.Text.StringBuilder.CopyTo(sourceIndex, destination, count) end

---@nodiscard
---@overload fun(index: System.Int32, value: System.Boolean): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.SByte): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Byte): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Int16): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Char): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Char[]): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Int32): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Int64): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Single): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Double): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Decimal): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.UInt16): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.UInt32): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.UInt64): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Object): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.ReadOnlySpan<System.Char>): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.String, count: System.Int32): System.Text.StringBuilder
---@overload fun(index: System.Int32, value: System.Char[], startIndex: System.Int32, charCount: System.Int32): System.Text.StringBuilder
---@param index System.Int32
---@param value System.String
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.Insert(index, value) end

---@private
---@nodiscard
---@overload fun(index: System.Int32, value: System.Char, valueCount: System.Int32): nil, System.Char
---@param index System.Int32
---@param value System.ReadOnlySpan<System.Char>
---@param count System.Int32
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.Insert(index, value, count) end

---@nodiscard
---@param startIndex System.Int32
---@param length System.Int32
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.Remove(startIndex, length) end

---@nodiscard
---@overload fun(separator: System.String, ...: System.String): System.Text.StringBuilder
---@overload fun(separator: System.Char, ...: System.Object): System.Text.StringBuilder
---@overload fun(separator: System.Char, ...: System.String): System.Text.StringBuilder
---@param separator System.String
---@param ... System.Object
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendJoin(separator, ...) end

---@nodiscard
---@overload fun(format: System.String, ...: System.Object): System.Text.StringBuilder
---@overload fun(format: System.String, arg0: System.Object, arg1: System.Object): System.Text.StringBuilder
---@overload fun(provider: System.IFormatProvider, format: System.String, arg0: System.Object): System.Text.StringBuilder
---@overload fun(provider: System.IFormatProvider, format: System.String, ...: System.Object): System.Text.StringBuilder
---@overload fun(provider: System.IFormatProvider, format: System.Text.CompositeFormat, ...: System.Object): System.Text.StringBuilder
---@overload fun(provider: System.IFormatProvider, format: System.Text.CompositeFormat, args: System.ReadOnlySpan<System.Object>): System.Text.StringBuilder
---@overload fun(format: System.String, arg0: System.Object, arg1: System.Object, arg2: System.Object): System.Text.StringBuilder
---@overload fun(provider: System.IFormatProvider, format: System.String, arg0: System.Object, arg1: System.Object): System.Text.StringBuilder
---@overload fun(provider: System.IFormatProvider, format: System.String, arg0: System.Object, arg1: System.Object, arg2: System.Object): System.Text.StringBuilder
---@param format System.String
---@param arg0 System.Object
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendFormat(format, arg0) end

---@package
---@nodiscard
---@param provider System.IFormatProvider
---@param format System.String
---@param args System.ReadOnlySpan<System.Object>
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendFormatHelper(provider, format, args) end

---@nodiscard
---@overload fun(oldChar: System.Char, newChar: System.Char): System.Text.StringBuilder
---@overload fun(oldValue: System.String, newValue: System.String, startIndex: System.Int32, count: System.Int32): System.Text.StringBuilder
---@overload fun(oldChar: System.Char, newChar: System.Char, startIndex: System.Int32, count: System.Int32): System.Text.StringBuilder
---@param oldValue System.String
---@param newValue System.String
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.Replace(oldValue, newValue) end

---@nodiscard
---@overload fun(span: System.ReadOnlySpan<System.Char>): System.Boolean
---@param sb System.Text.StringBuilder
---@return System.Boolean
function CS.System.Text.StringBuilder.Equals(sb) end

---@private
---@param value System.Char
---@param valueCount System.Int32
---@return nil
---@return System.Char # value
function CS.System.Text.StringBuilder.Append(value, valueCount) end

---@private
---@param replacements System.ReadOnlySpan<System.Int32>
---@param sourceChunk System.Text.StringBuilder
---@param removeCount System.Int32
---@param value System.String
function CS.System.Text.StringBuilder.ReplaceAllInChunk(replacements, sourceChunk, removeCount, value) end

---@private
---@nodiscard
---@param chunk System.Text.StringBuilder
---@param indexInChunk System.Int32
---@param count System.Int32
---@param value System.String
---@return System.Boolean
function CS.System.Text.StringBuilder.StartsWith(chunk, indexInChunk, count, value) end

---@private
---@param chunk System.Text.StringBuilder
---@param indexInChunk System.Int32
---@param value System.Char
---@param count System.Int32
---@return nil
---@return System.Text.StringBuilder # chunk
---@return System.Int32 # indexInChunk
---@return System.Char # value
function CS.System.Text.StringBuilder.ReplaceInPlaceAtChunk(chunk, indexInChunk, value, count) end

---@private
---@nodiscard
---@param index System.Int32
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.FindChunkForIndex(index) end

---@private
---@nodiscard
---@param chunk System.Text.StringBuilder
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.Next(chunk) end

---@private
---@param minBlockCharCount System.Int32
function CS.System.Text.StringBuilder.ExpandByABlock(minBlockCharCount) end

---@private
---@param index System.Int32
---@param count System.Int32
---@param doNotMoveFollowingChars System.Boolean
---@return nil
---@return System.Text.StringBuilder # chunk
---@return System.Int32 # indexInChunk
function CS.System.Text.StringBuilder.MakeRoom(index, count, doNotMoveFollowingChars) end

---@private
---@param startIndex System.Int32
---@param count System.Int32
---@return nil
---@return System.Text.StringBuilder # chunk
---@return System.Int32 # indexInChunk
function CS.System.Text.StringBuilder.Remove(startIndex, count) end

---@private
---@nodiscard
---@generic T : System.ISpanFormattable
---@param generic0 userdata
---@param value T
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendSpanFormattable(generic0, value) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param separator System.String
---@param values System.Collections.Generic.IEnumerable<T>
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendJoin(generic0, separator, values) end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param separator System.Char
---@param values System.Collections.Generic.IEnumerable<T>
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendJoin(generic0, separator, values) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param separator System.Char
---@param separatorLength System.Int32
---@param values System.Collections.Generic.IEnumerable<T>
---@return System.Text.StringBuilder
---@return System.Char # separator
function CS.System.Text.StringBuilder.AppendJoinCore(generic0, separator, separatorLength, values) end

---@private
---@nodiscard
---@generic T
---@param generic0 userdata
---@param separator System.Char
---@param separatorLength System.Int32
---@param values T[]
---@return System.Text.StringBuilder
---@return System.Char # separator
function CS.System.Text.StringBuilder.AppendJoinCore(generic0, separator, separatorLength, values) end

---@private
---@nodiscard
---@generic T : System.ISpanFormattable
---@param generic0 userdata
---@param index System.Int32
---@param value T
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.InsertSpanFormattable(generic0, index, value) end

---@nodiscard
---@generic TArg0
---@param generic0 userdata
---@param provider System.IFormatProvider
---@param format System.Text.CompositeFormat
---@param arg0 TArg0
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendFormat(generic0, provider, format, arg0) end

---@nodiscard
---@generic TArg0
---@generic TArg1
---@param generic0 userdata
---@param generic1 userdata
---@param provider System.IFormatProvider
---@param format System.Text.CompositeFormat
---@param arg0 TArg0
---@param arg1 TArg1
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendFormat(generic0, generic1, provider, format, arg0, arg1) end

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
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendFormat(generic0, generic1, generic2, provider, format, arg0, arg1, arg2) end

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
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendFormat(generic0, generic1, generic2, provider, format, arg0, arg1, arg2, args) end

---@overload fun(capacity: System.Int32): System.Text.StringBuilder
---@overload fun(value: System.String): System.Text.StringBuilder
---@overload fun(value: System.String, capacity: System.Int32): System.Text.StringBuilder
---@overload fun(capacity: System.Int32, maxCapacity: System.Int32): System.Text.StringBuilder
---@overload fun(value: System.String, startIndex: System.Int32, length: System.Int32, capacity: System.Int32): System.Text.StringBuilder
---@return System.Text.StringBuilder
function CS.System.Text.StringBuilder.__new() end
