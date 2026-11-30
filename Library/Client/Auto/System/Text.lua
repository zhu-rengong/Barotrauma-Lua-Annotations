---@meta

--- Auto-generated from System.Runtime
--- Namespace: System.Text

---@class CS.System.Text.StringBuilder
---@field Capacity integer
---@field Length integer
---@field MaxCapacity integer
---@field package m_ChunkChars string[]
---@field package m_ChunkLength integer
---@field package m_ChunkOffset integer
---@field package m_ChunkPrevious CS.System.Text.StringBuilder
---@field package m_MaxCapacity integer
---@field [integer] string
---@operator len: integer
---@overload fun(): CS.System.Text.StringBuilder
---@overload fun(capacity: integer): CS.System.Text.StringBuilder
---@overload fun(value: string): CS.System.Text.StringBuilder
---@overload fun(from: CS.System.Text.StringBuilder): CS.System.Text.StringBuilder
---@overload fun(value: string, capacity: integer): CS.System.Text.StringBuilder
---@overload fun(capacity: integer, maxCapacity: integer): CS.System.Text.StringBuilder
---@overload fun(info: CS.System.Runtime.Serialization.SerializationInfo, context: CS.System.Runtime.Serialization.StreamingContext): CS.System.Text.StringBuilder
---@overload fun(size: integer, maxCapacity: integer, previousBlock: CS.System.Text.StringBuilder): CS.System.Text.StringBuilder
---@overload fun(value: string, startIndex: integer, length: integer, capacity: integer): CS.System.Text.StringBuilder
CS.System.Text.StringBuilder = {}

---@param value string
---@return CS.System.Text.StringBuilder
---@overload fun(value: CS.System.Text.StringBuilder): CS.System.Text.StringBuilder
---@overload fun(value: boolean): CS.System.Text.StringBuilder
---@overload fun(value: string): CS.System.Text.StringBuilder
---@overload fun(value: integer): CS.System.Text.StringBuilder
---@overload fun(value: integer): CS.System.Text.StringBuilder
---@overload fun(value: integer): CS.System.Text.StringBuilder
---@overload fun(value: integer): CS.System.Text.StringBuilder
---@overload fun(value: integer): CS.System.Text.StringBuilder
---@overload fun(value: number): CS.System.Text.StringBuilder
---@overload fun(value: number): CS.System.Text.StringBuilder
---@overload fun(value: number): CS.System.Text.StringBuilder
---@overload fun(value: integer): CS.System.Text.StringBuilder
---@overload fun(value: integer): CS.System.Text.StringBuilder
---@overload fun(value: string): CS.System.Text.StringBuilder
---@overload fun(value: any): CS.System.Text.StringBuilder
---@overload fun(value: string[]): CS.System.Text.StringBuilder
---@overload fun(): CS.System.Text.StringBuilder
---@overload fun(value: CS.System.ReadOnlyMemory<string>): CS.System.Text.StringBuilder
---@overload fun(handler: CS.System.Text.StringBuilder.AppendInterpolatedStringHandler): CS.System.Text.StringBuilder, CS.System.Text.StringBuilder.AppendInterpolatedStringHandler
---@overload fun(value: string, repeatCount: integer): CS.System.Text.StringBuilder
---@overload fun(provider: CS.System.IFormatProvider, handler: CS.System.Text.StringBuilder.AppendInterpolatedStringHandler): CS.System.Text.StringBuilder, CS.System.Text.StringBuilder.AppendInterpolatedStringHandler
---@overload fun(value: string, valueCount: integer): nil, string
---@overload fun(value: string[], startIndex: integer, charCount: integer): CS.System.Text.StringBuilder
---@overload fun(value: string, startIndex: integer, count: integer): CS.System.Text.StringBuilder
---@overload fun(value: CS.System.Text.StringBuilder, startIndex: integer, count: integer): CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.Append(value) end

---@private
---@param value CS.System.Text.StringBuilder
---@param startIndex integer
---@param count integer
---@return CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendCore(value, startIndex, count) end

---@param format string
---@param arg0 any
---@return CS.System.Text.StringBuilder
---@overload fun(format: string, ...: any): CS.System.Text.StringBuilder
---@overload fun(format: string, arg0: any, arg1: any): CS.System.Text.StringBuilder
---@overload fun(provider: CS.System.IFormatProvider, format: string, arg0: any): CS.System.Text.StringBuilder
---@overload fun(provider: CS.System.IFormatProvider, format: string, ...: any): CS.System.Text.StringBuilder
---@overload fun(provider: CS.System.IFormatProvider, format: CS.System.Text.CompositeFormat, ...: any): CS.System.Text.StringBuilder
---@overload fun(provider: CS.System.IFormatProvider, format: CS.System.Text.CompositeFormat): CS.System.Text.StringBuilder
---@overload fun(format: string, arg0: any, arg1: any, arg2: any): CS.System.Text.StringBuilder
---@overload fun(provider: CS.System.IFormatProvider, format: string, arg0: any, arg1: any): CS.System.Text.StringBuilder
---@overload fun(provider: CS.System.IFormatProvider, format: string, arg0: any, arg1: any, arg2: any): CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendFormat(format, arg0) end

--- parameter 'args' is a ref struct and cannot be passed from Lua
---@package
---@param provider CS.System.IFormatProvider
---@param format string
---@return CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendFormatHelper(provider, format) end

---@param separator string
---@param ... any
---@return CS.System.Text.StringBuilder
---@overload fun(separator: string, ...: string): CS.System.Text.StringBuilder
---@overload fun(separator: string, ...: any): CS.System.Text.StringBuilder
---@overload fun(separator: string, ...: string): CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendJoin(separator, ...) end

---@return CS.System.Text.StringBuilder
---@overload fun(value: string): CS.System.Text.StringBuilder
---@overload fun(handler: CS.System.Text.StringBuilder.AppendInterpolatedStringHandler): CS.System.Text.StringBuilder, CS.System.Text.StringBuilder.AppendInterpolatedStringHandler
---@overload fun(provider: CS.System.IFormatProvider, handler: CS.System.Text.StringBuilder.AppendInterpolatedStringHandler): CS.System.Text.StringBuilder, CS.System.Text.StringBuilder.AppendInterpolatedStringHandler
function CS.System.Text.StringBuilder.AppendLine() end

---@private
---@param value string
---@overload fun(value: string, repeatCount: integer)
---@overload fun(value: string, valueCount: integer): nil, string
function CS.System.Text.StringBuilder.AppendWithExpansion(value) end

---@return CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.Clear() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@param sourceIndex integer
---@param count integer
---@overload fun(sourceIndex: integer, destination: string[], destinationIndex: integer, count: integer)
function CS.System.Text.StringBuilder.CopyTo(sourceIndex, count) end

---@param capacity integer
---@return integer
function CS.System.Text.StringBuilder.EnsureCapacity(capacity) end

---@param sb CS.System.Text.StringBuilder
---@return boolean
---@overload fun(): boolean
function CS.System.Text.StringBuilder.Equals(sb) end

---@private
---@param minBlockCharCount integer
function CS.System.Text.StringBuilder.ExpandByABlock(minBlockCharCount) end

---@private
---@param index integer
---@return CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.FindChunkForIndex(index) end

---@return CS.System.Text.StringBuilder.ChunkEnumerator
function CS.System.Text.StringBuilder.GetChunks() end

---@private
---@param info CS.System.Runtime.Serialization.SerializationInfo
---@param context CS.System.Runtime.Serialization.StreamingContext
function CS.System.Text.StringBuilder.GetObjectData(info, context) end

---@private
---@param requiredCapacity integer
---@return integer
function CS.System.Text.StringBuilder.GetReplaceBufferCapacity(requiredCapacity) end

---@param index integer
---@param value string
---@return CS.System.Text.StringBuilder
---@overload fun(index: integer, value: boolean): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: string): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: string[]): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: number): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: number): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: number): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: string): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: any): CS.System.Text.StringBuilder
---@overload fun(index: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: string, count: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, count: integer): CS.System.Text.StringBuilder
---@overload fun(index: integer, value: string, valueCount: integer): nil, string
---@overload fun(index: integer, value: string[], startIndex: integer, charCount: integer): CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.Insert(index, value) end

---@package
---@param dest CS.System.IntPtr
---@param charLen integer
function CS.System.Text.StringBuilder.InternalCopy(dest, charLen) end

---@private
---@param index integer
---@param count integer
---@param doNotMoveFollowingChars boolean
---@return nil
---@return CS.System.Text.StringBuilder
---@return integer
function CS.System.Text.StringBuilder.MakeRoom(index, count, doNotMoveFollowingChars) end

---@private
---@param chunk CS.System.Text.StringBuilder
---@return CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.Next(chunk) end

---@param startIndex integer
---@param length integer
---@return CS.System.Text.StringBuilder
---@overload fun(startIndex: integer, count: integer): nil, CS.System.Text.StringBuilder, integer
function CS.System.Text.StringBuilder.Remove(startIndex, length) end

---@param oldValue string
---@param newValue string
---@return CS.System.Text.StringBuilder
---@overload fun(oldChar: string, newChar: string): CS.System.Text.StringBuilder
---@overload fun(oldValue: string, newValue: string, startIndex: integer, count: integer): CS.System.Text.StringBuilder
---@overload fun(oldChar: string, newChar: string, startIndex: integer, count: integer): CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.Replace(oldValue, newValue) end

--- parameter 'replacements' is a ref struct and cannot be passed from Lua
---@private
---@param sourceChunk CS.System.Text.StringBuilder
---@param removeCount integer
---@param value string
function CS.System.Text.StringBuilder.ReplaceAllInChunk(sourceChunk, removeCount, value) end

--- parameter 'source' is a ref struct and cannot be passed from Lua
---@package
function CS.System.Text.StringBuilder.ReplaceBufferUtf8Internal() end

---@private
---@param chunk CS.System.Text.StringBuilder
---@param indexInChunk integer
---@param value string
---@param count integer
---@return nil
---@return CS.System.Text.StringBuilder
---@return integer
---@return string
function CS.System.Text.StringBuilder.ReplaceInPlaceAtChunk(chunk, indexInChunk, value, count) end

---@private
---@param chunk CS.System.Text.StringBuilder
---@param indexInChunk integer
---@param count integer
---@param value string
---@return boolean
function CS.System.Text.StringBuilder.StartsWith(chunk, indexInChunk, count, value) end

---@return string
---@overload fun(startIndex: integer, length: integer): string
function CS.System.Text.StringBuilder.ToString() end

---@private
---@generic T
---@param generic0 userdata
---@param separator string
---@param separatorLength integer
---@param values fun(): T
---@return CS.System.Text.StringBuilder
---@return string
---@overload fun(generic0: userdata, separator: string, separatorLength: integer, values: T[]): CS.System.Text.StringBuilder, string
function CS.System.Text.StringBuilder.AppendJoinCore(generic0, separator, separatorLength, values) end

---@private
---@generic T
---@param generic0 userdata
---@param value T
---@return CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.AppendSpanFormattable(generic0, value) end

---@private
---@generic T
---@param generic0 userdata
---@param index integer
---@param value T
---@return CS.System.Text.StringBuilder
function CS.System.Text.StringBuilder.InsertSpanFormattable(generic0, index, value) end
