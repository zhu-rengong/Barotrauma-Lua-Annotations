---@meta

--- Auto-generated from System.Net.Primitives
--- Namespace: System.Net

---@class CS.System.Net.IPAddress
---@field Address integer
---@field AddressFamily CS.System.Net.Sockets.AddressFamily
---@field private IsIPv4 boolean
---@field IsIPv4MappedToIPv6 boolean
---@field private IsIPv6 boolean
---@field IsIPv6LinkLocal boolean
---@field IsIPv6Multicast boolean
---@field IsIPv6SiteLocal boolean
---@field IsIPv6Teredo boolean
---@field IsIPv6UniqueLocal boolean
---@field package PrivateAddress integer
---@field private PrivateScopeId integer
---@field ScopeId integer
---@field private _addressOrScopeId integer
---@field private _hashCode integer
---@field private _numbers integer[]
---@field private _toString string
---@field Any CS.System.Net.IPAddress
---@field Broadcast CS.System.Net.IPAddress
---@field IPv6Any CS.System.Net.IPAddress
---@field IPv6Loopback CS.System.Net.IPAddress
---@field IPv6None CS.System.Net.IPAddress
---@field Loopback CS.System.Net.IPAddress
---@field None CS.System.Net.IPAddress
---@field private s_loopbackMappedToIPv6 CS.System.Net.IPAddress
---@overload fun(newAddress: integer): CS.System.Net.IPAddress
---@overload fun(address: integer[]): CS.System.Net.IPAddress
---@overload fun(): CS.System.Net.IPAddress
---@overload fun(address: integer[], scopeid: integer): CS.System.Net.IPAddress
---@overload fun(scopeid: integer): CS.System.Net.IPAddress
---@overload fun(scopeid: integer): CS.System.Net.IPAddress
---@overload fun(numbers: integer[], scopeid: integer): CS.System.Net.IPAddress
CS.System.Net.IPAddress = {}

---@param comparand any
---@return boolean
---@overload fun(comparand: CS.System.Net.IPAddress): boolean
function CS.System.Net.IPAddress.Equals(comparand) end

---@return integer[]
function CS.System.Net.IPAddress.GetAddressBytes() end

---@return integer
function CS.System.Net.IPAddress.GetHashCode() end

---@param host integer
---@return integer
---@overload fun(host: integer): integer
---@overload fun(host: integer): integer
function CS.System.Net.IPAddress.HostToNetworkOrder(host) end

---@param address CS.System.Net.IPAddress
---@return boolean
function CS.System.Net.IPAddress.IsLoopback(address) end

---@return CS.System.Net.IPAddress
function CS.System.Net.IPAddress.MapToIPv4() end

---@return CS.System.Net.IPAddress
function CS.System.Net.IPAddress.MapToIPv6() end

---@param network integer
---@return integer
---@overload fun(network: integer): integer
---@overload fun(network: integer): integer
function CS.System.Net.IPAddress.NetworkToHostOrder(network) end

---@param ipString string
---@return CS.System.Net.IPAddress
---@overload fun(): CS.System.Net.IPAddress
---@overload fun(provider: CS.System.IFormatProvider): CS.System.Net.IPAddress
---@overload fun(s: string, provider: CS.System.IFormatProvider): CS.System.Net.IPAddress
function CS.System.Net.IPAddress.Parse(ipString) end

--- parameter 'address' is a ref struct and cannot be passed from Lua
---@private
---@return integer[]
function CS.System.Net.IPAddress.ReadUInt16NumbersFromBytes() end

---@private
---@return integer[]
function CS.System.Net.IPAddress.ThrowAddressNullException() end

---@private
function CS.System.Net.IPAddress.ThrowSocketOperationNotSupported() end

---@return string
---@overload fun(format: string, formatProvider: CS.System.IFormatProvider): string
function CS.System.Net.IPAddress.ToString() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@return boolean
---@return integer
---@overload fun(): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
---@overload fun(provider: CS.System.IFormatProvider): boolean, integer
function CS.System.Net.IPAddress.TryFormat() end

---@param ipString string
---@return boolean
---@return CS.System.Net.IPAddress
---@overload fun(): boolean, CS.System.Net.IPAddress
---@overload fun(s: string, provider: CS.System.IFormatProvider): boolean, CS.System.Net.IPAddress
---@overload fun(provider: CS.System.IFormatProvider): boolean, CS.System.Net.IPAddress
function CS.System.Net.IPAddress.TryParse(ipString) end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@return boolean
---@return integer
function CS.System.Net.IPAddress.TryWriteBytes() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
function CS.System.Net.IPAddress.WriteIPv4Bytes() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
function CS.System.Net.IPAddress.WriteIPv6Bytes() end

--- parameter 'destination' is a ref struct and cannot be passed from Lua
---@private
---@generic TChar
---@param generic0 userdata
---@return boolean
---@return integer
function CS.System.Net.IPAddress.TryFormatCore(generic0) end
