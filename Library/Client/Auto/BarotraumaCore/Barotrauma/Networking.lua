---@meta
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma.Networking

---@class Barotrauma.Networking.AccountId: System.Object
---@field StringRepresentation System.String
CS.Barotrauma.Networking.AccountId = {}

---@nodiscard
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.AccountId.Parse(str) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.AccountId.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.AccountId.GetHashCode() end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.AccountId.ToString() end

---@class Barotrauma.Networking.SteamId: Barotrauma.Networking.AccountId
---@field StringRepresentation System.String
---@field Value System.UInt64
---@field private steam64Prefix System.String
---@field private steam40Prefix System.String
---@field private usualAccountInstance System.UInt64
---@field private usualAccountType System.UInt64
---@overload fun(value: System.UInt64): Barotrauma.Networking.SteamId
CS.Barotrauma.Networking.SteamId = {}

---@private
---@nodiscard
---@param id System.UInt64
---@param offset System.Int32
---@param numberOfBits System.Int32
---@return System.UInt64
function CS.Barotrauma.Networking.SteamId.ExtractBits(id, offset, numberOfBits) end

---@private
---@nodiscard
---@param id System.UInt64
---@return System.UInt64
function CS.Barotrauma.Networking.SteamId.ExtractY(id) end

---@private
---@nodiscard
---@param id System.UInt64
---@return System.UInt64
function CS.Barotrauma.Networking.SteamId.ExtractAccountNumberRemainder(id) end

---@private
---@nodiscard
---@param id System.UInt64
---@return System.UInt64
function CS.Barotrauma.Networking.SteamId.ExtractAccountInstance(id) end

---@private
---@nodiscard
---@param id System.UInt64
---@return System.UInt64
function CS.Barotrauma.Networking.SteamId.ExtractAccountType(id) end

---@private
---@nodiscard
---@param id System.UInt64
---@return System.UInt64
function CS.Barotrauma.Networking.SteamId.ExtractUniverse(id) end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.SteamId.ToString() end

---@nodiscard
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.SteamId>
function CS.Barotrauma.Networking.SteamId.Parse(str) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.SteamId.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.SteamId.GetHashCode() end

---@param value System.UInt64
---@return Barotrauma.Networking.SteamId
function CS.Barotrauma.Networking.SteamId.__new(value) end

---@class Barotrauma.Networking.UnauthenticatedAccountId: Barotrauma.Networking.AccountId
---@field StringRepresentation System.String
---@field private clientName System.String
---@field private Prefix System.String
---@overload fun(clientName: System.String): Barotrauma.Networking.UnauthenticatedAccountId
CS.Barotrauma.Networking.UnauthenticatedAccountId = {}

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.UnauthenticatedAccountId.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.UnauthenticatedAccountId.GetHashCode() end

---@nodiscard
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.UnauthenticatedAccountId>
function CS.Barotrauma.Networking.UnauthenticatedAccountId.Parse(str) end

---@param clientName System.String
---@return Barotrauma.Networking.UnauthenticatedAccountId
function CS.Barotrauma.Networking.UnauthenticatedAccountId.__new(clientName) end

---@class Barotrauma.Networking.Address: System.Object
---@field StringRepresentation System.String
---@field IsLocalHost System.Boolean
CS.Barotrauma.Networking.Address = {}

---@nodiscard
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.Address>
function CS.Barotrauma.Networking.Address.Parse(str) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.Address.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.Address.GetHashCode() end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.Address.ToString() end

---@class Barotrauma.Networking.LidgrenAddress: Barotrauma.Networking.Address
---@field StringRepresentation System.String
---@field IsLocalHost System.Boolean
---@field NetAddress System.Net.IPAddress
---@overload fun(netAddress: System.Net.IPAddress): Barotrauma.Networking.LidgrenAddress
CS.Barotrauma.Networking.LidgrenAddress = {}

---@nodiscard
---@param endpointStr System.String
---@return Barotrauma.Option<Barotrauma.Networking.LidgrenAddress>
function CS.Barotrauma.Networking.LidgrenAddress.Parse(endpointStr) end

---@nodiscard
---@param endpointStr System.String
---@return Barotrauma.Option<Barotrauma.Networking.LidgrenAddress>
function CS.Barotrauma.Networking.LidgrenAddress.ParseHostName(endpointStr) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.LidgrenAddress.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.LidgrenAddress.GetHashCode() end

---@param netAddress System.Net.IPAddress
---@return Barotrauma.Networking.LidgrenAddress
function CS.Barotrauma.Networking.LidgrenAddress.__new(netAddress) end

---@class Barotrauma.Networking.P2PAddress: Barotrauma.Networking.Address
CS.Barotrauma.Networking.P2PAddress = {}

---@nodiscard
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.P2PAddress>
function CS.Barotrauma.Networking.P2PAddress.Parse(str) end

---@class Barotrauma.Networking.PipeAddress: Barotrauma.Networking.Address
---@field StringRepresentation System.String
---@field IsLocalHost System.Boolean
---@overload fun(): Barotrauma.Networking.PipeAddress
CS.Barotrauma.Networking.PipeAddress = {}

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.PipeAddress.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.PipeAddress.GetHashCode() end

---@return Barotrauma.Networking.PipeAddress
function CS.Barotrauma.Networking.PipeAddress.__new() end

---@class Barotrauma.Networking.SteamP2PAddress: Barotrauma.Networking.P2PAddress
---@field StringRepresentation System.String
---@field IsLocalHost System.Boolean
---@field SteamId Barotrauma.Networking.SteamId
---@overload fun(steamId: Barotrauma.Networking.SteamId): Barotrauma.Networking.SteamP2PAddress
CS.Barotrauma.Networking.SteamP2PAddress = {}

---@nodiscard
---@param endpointStr System.String
---@return Barotrauma.Option<Barotrauma.Networking.SteamP2PAddress>
function CS.Barotrauma.Networking.SteamP2PAddress.Parse(endpointStr) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.SteamP2PAddress.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.SteamP2PAddress.GetHashCode() end

---@param steamId Barotrauma.Networking.SteamId
---@return Barotrauma.Networking.SteamP2PAddress
function CS.Barotrauma.Networking.SteamP2PAddress.__new(steamId) end

---@class Barotrauma.Networking.UnknownAddress: Barotrauma.Networking.Address
---@field StringRepresentation System.String
---@field IsLocalHost System.Boolean
---@overload fun(): Barotrauma.Networking.UnknownAddress
CS.Barotrauma.Networking.UnknownAddress = {}

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.UnknownAddress.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.UnknownAddress.GetHashCode() end

---@return Barotrauma.Networking.UnknownAddress
function CS.Barotrauma.Networking.UnknownAddress.__new() end

---@enum Barotrauma.Networking.DeliveryMethod
CS.Barotrauma.Networking.DeliveryMethod = {
    Unreliable = 0,
    Reliable = 1,
}

---@enum Barotrauma.Networking.ConnectionInitialization
CS.Barotrauma.Networking.ConnectionInitialization = {
    Success = 0,
    AuthInfoAndVersion = 1,
    ContentPackageOrder = 2,
    Password = 3,
    ConnectionStarted = 4,
}

---@enum Barotrauma.Networking.PacketHeader
CS.Barotrauma.Networking.PacketHeader = {
    None = 0,
    IsCompressed = 1,
    IsConnectionInitializationStep = 2,
    IsDisconnectMessage = 4,
    IsServerMessage = 8,
    IsHeartbeatMessage = 16,
    IsDataFragment = 32,
    IsDoSProtectionMessage = 64,
}
