---@meta
--- Auto-generated from System.Net.Primitives
--- Namespace: System.Net

---@class System.Net.IPAddress: System.Object
---@field private IsIPv4 System.Boolean
---@field private IsIPv6 System.Boolean
---@field package PrivateAddress System.UInt32
---@field private PrivateScopeId System.UInt32
---@field AddressFamily System.Net.Sockets.AddressFamily
---@field ScopeId System.Int64
---@field IsIPv6Multicast System.Boolean
---@field IsIPv6LinkLocal System.Boolean
---@field IsIPv6SiteLocal System.Boolean
---@field IsIPv6Teredo System.Boolean
---@field IsIPv6UniqueLocal System.Boolean
---@field IsIPv4MappedToIPv6 System.Boolean
---@field Address System.Int64
---@field private _addressOrScopeId System.UInt32
---@field private _numbers System.UInt16[]
---@field private _toString System.String
---@field private _hashCode System.Int32
---@field Any System.Net.IPAddress
---@field Loopback System.Net.IPAddress
---@field Broadcast System.Net.IPAddress
---@field None System.Net.IPAddress
---@field IPv6Any System.Net.IPAddress
---@field IPv6Loopback System.Net.IPAddress
---@field IPv6None System.Net.IPAddress
---@field private s_loopbackMappedToIPv6 System.Net.IPAddress
---@overload fun(newAddress: System.Int64): System.Net.IPAddress
---@overload fun(address: System.Byte[]): System.Net.IPAddress
---@overload fun(address: System.ReadOnlySpan<System.Byte>): System.Net.IPAddress
---@overload fun(address: System.Byte[], scopeid: System.Int64): System.Net.IPAddress
---@overload fun(address: System.ReadOnlySpan<System.Byte>, scopeid: System.Int64): System.Net.IPAddress
CS.System.Net.IPAddress = {}

---@private
---@nodiscard
---@param address System.ReadOnlySpan<System.Byte>
---@return System.UInt16[]
function CS.System.Net.IPAddress.ReadUInt16NumbersFromBytes(address) end

---@nodiscard
---@overload fun(ipSpan: System.ReadOnlySpan<System.Char>): System.Boolean, System.Net.IPAddress
---@param ipString System.String
---@return System.Boolean
---@return System.Net.IPAddress # address
function CS.System.Net.IPAddress.TryParse(ipString) end

---@private
---@nodiscard
---@overload fun(s: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Net.IPAddress
---@param s System.String
---@param provider System.IFormatProvider
---@return System.Boolean
---@return System.Net.IPAddress # result
function CS.System.Net.IPAddress.TryParse(s, provider) end

---@nodiscard
---@overload fun(ipSpan: System.ReadOnlySpan<System.Char>): System.Net.IPAddress
---@param ipString System.String
---@return System.Net.IPAddress
function CS.System.Net.IPAddress.Parse(ipString) end

---@private
---@nodiscard
---@overload fun(s: System.String, provider: System.IFormatProvider): System.Net.IPAddress
---@param s System.ReadOnlySpan<System.Char>
---@param provider System.IFormatProvider
---@return System.Net.IPAddress
function CS.System.Net.IPAddress.Parse(s, provider) end

---@nodiscard
---@param destination System.Span<System.Byte>
---@return System.Boolean
---@return System.Int32 # bytesWritten
function CS.System.Net.IPAddress.TryWriteBytes(destination) end

---@private
---@param destination System.Span<System.Byte>
function CS.System.Net.IPAddress.WriteIPv6Bytes(destination) end

---@private
---@param destination System.Span<System.Byte>
function CS.System.Net.IPAddress.WriteIPv4Bytes(destination) end

---@nodiscard
---@return System.Byte[]
function CS.System.Net.IPAddress.GetAddressBytes() end

---@nodiscard
---@return System.String
function CS.System.Net.IPAddress.ToString() end

---@private
---@nodiscard
---@param format System.String
---@param formatProvider System.IFormatProvider
---@return System.String
function CS.System.Net.IPAddress.ToString(format, formatProvider) end

---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Net.IPAddress.TryFormat(destination) end

---@private
---@nodiscard
---@overload fun(utf8Destination: System.Span<System.Byte>, format: System.ReadOnlySpan<System.Char>, provider: System.IFormatProvider): System.Boolean, System.Int32
---@param destination System.Span<System.Char>
---@param format System.ReadOnlySpan<System.Char>
---@param provider System.IFormatProvider
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Net.IPAddress.TryFormat(destination, format, provider) end

---@nodiscard
---@overload fun(host: System.Int32): System.Int32
---@overload fun(host: System.Int16): System.Int16
---@param host System.Int64
---@return System.Int64
function CS.System.Net.IPAddress.HostToNetworkOrder(host) end

---@nodiscard
---@overload fun(network: System.Int32): System.Int32
---@overload fun(network: System.Int16): System.Int16
---@param network System.Int64
---@return System.Int64
function CS.System.Net.IPAddress.NetworkToHostOrder(network) end

---@nodiscard
---@param address System.Net.IPAddress
---@return System.Boolean
function CS.System.Net.IPAddress.IsLoopback(address) end

---@nodiscard
---@param comparand System.Object
---@return System.Boolean
function CS.System.Net.IPAddress.Equals(comparand) end

---@package
---@nodiscard
---@param comparand System.Net.IPAddress
---@return System.Boolean
function CS.System.Net.IPAddress.Equals(comparand) end

---@nodiscard
---@return System.Int32
function CS.System.Net.IPAddress.GetHashCode() end

---@nodiscard
---@return System.Net.IPAddress
function CS.System.Net.IPAddress.MapToIPv6() end

---@nodiscard
---@return System.Net.IPAddress
function CS.System.Net.IPAddress.MapToIPv4() end

---@private
---@nodiscard
---@return System.Byte[]
function CS.System.Net.IPAddress.ThrowAddressNullException() end

---@private
function CS.System.Net.IPAddress.ThrowSocketOperationNotSupported() end

---@private
---@nodiscard
---@generic TChar : System.ValueType
---@param generic0 userdata
---@param destination System.Span<TChar>
---@return System.Boolean
---@return System.Int32 # charsWritten
function CS.System.Net.IPAddress.TryFormatCore(generic0, destination) end

---@overload fun(address: System.Byte[]): System.Net.IPAddress
---@overload fun(address: System.ReadOnlySpan<System.Byte>): System.Net.IPAddress
---@overload fun(address: System.Byte[], scopeid: System.Int64): System.Net.IPAddress
---@overload fun(address: System.ReadOnlySpan<System.Byte>, scopeid: System.Int64): System.Net.IPAddress
---@param newAddress System.Int64
---@return System.Net.IPAddress
function CS.System.Net.IPAddress.__new(newAddress) end
