---@meta
--- Auto-generated from Facepunch.Steamworks.Win64
--- Namespace: Steamworks

---@class Steamworks.SteamServer: Steamworks.SteamServerClass<Steamworks.SteamServer>
---@field package Internal Steamworks.ISteamGameServer
---@field IsValid System.Boolean
---@field DedicatedServer System.Boolean
---@field MaxPlayers System.Int32
---@field BotCount System.Int32
---@field MapName System.String
---@field ModDir System.String
---@field Product System.String
---@field GameDescription System.String
---@field ServerName System.String
---@field Passworded System.Boolean
---@field GameTags System.String
---@field SteamId Steamworks.SteamId
---@field LoggedOn System.Boolean
---@field PublicIp System.Net.IPAddress
---@field AutomaticHeartbeats System.Boolean
---@field AdvertiseServer System.Boolean
---@field private openInterfaces System.Collections.Generic.List<Steamworks.SteamClass>
---@field private _dedicatedServer System.Boolean
---@field private _maxplayers System.Int32
---@field private _botcount System.Int32
---@field private _mapname System.String
---@field private _modDir System.String
---@field private _product System.String
---@field private _gameDescription System.String
---@field private _serverName System.String
---@field private _passworded System.Boolean
---@field private _gametags System.String
---@field private KeyValue System.Collections.Generic.Dictionary<System.String, System.String>
---@overload fun(): Steamworks.SteamServer
CS.Steamworks.SteamServer = {}

---@package
---@nodiscard
---@param server System.Boolean
---@return System.Boolean
function CS.Steamworks.SteamServer.InitializeInterface(server) end

---@package
function CS.Steamworks.SteamServer.InstallEvents() end

---@param appid Steamworks.AppId
---@param init Steamworks.SteamServerInit
---@param asyncCallbacks? System.Boolean
function CS.Steamworks.SteamServer.Init(appid, init, asyncCallbacks) end

---@package
function CS.Steamworks.SteamServer.ShutdownInterfaces() end

function CS.Steamworks.SteamServer.Shutdown() end

function CS.Steamworks.SteamServer.RunCallbacks() end

function CS.Steamworks.SteamServer.LogOnAnonymous() end

function CS.Steamworks.SteamServer.LogOff() end

---@deprecated
function CS.Steamworks.SteamServer.ForceHeartbeat() end

---@param steamid Steamworks.SteamId
---@param name System.String
---@param score System.Int32
function CS.Steamworks.SteamServer.UpdatePlayer(steamid, name, score) end

---@param Key System.String
---@param Value System.String
function CS.Steamworks.SteamServer.SetKey(Key, Value) end

function CS.Steamworks.SteamServer.ClearKeys() end

---@nodiscard
---@param data System.Byte[]
---@param steamid Steamworks.SteamId
---@return Steamworks.BeginAuthResult
function CS.Steamworks.SteamServer.BeginAuthSession(data, steamid) end

---@param steamid Steamworks.SteamId
function CS.Steamworks.SteamServer.EndAuthSession(steamid) end

---@nodiscard
---@return System.Boolean
---@return Steamworks.Data.OutgoingPacket # packet
function CS.Steamworks.SteamServer.GetOutgoingPacket() end

---@overload fun(ptr: System.IntPtr, size: System.Int32, address: System.UInt32, port: System.UInt16)
---@param data System.Byte[]
---@param size System.Int32
---@param address System.UInt32
---@param port System.UInt16
function CS.Steamworks.SteamServer.HandleIncomingPacket(data, size, address, port) end

---@nodiscard
---@param steamid Steamworks.SteamId
---@param appid Steamworks.AppId
---@return Steamworks.UserHasLicenseForAppResult
function CS.Steamworks.SteamServer.UserHasLicenseForApp(steamid, appid) end

---@package
---@generic T : Steamworks.SteamClass
---@param generic0 userdata
function CS.Steamworks.SteamServer.AddInterface(generic0) end

---@return Steamworks.SteamServer
function CS.Steamworks.SteamServer.__new() end

---@class Steamworks.Friend: System.ValueType
---@field IsMe System.Boolean
---@field IsFriend System.Boolean
---@field IsBlocked System.Boolean
---@field IsPlayingThisGame System.Boolean
---@field IsOnline System.Boolean
---@field IsAway System.Boolean
---@field IsBusy System.Boolean
---@field IsSnoozing System.Boolean
---@field Relationship Steamworks.Relationship
---@field State Steamworks.FriendState
---@field Name System.String
---@field Nickname System.String
---@field NameHistory System.Collections.Generic.IEnumerable<System.String>
---@field SteamLevel System.Int32
---@field GameInfo Steamworks.Friend.FriendGameInfo | nil
---@field Id Steamworks.SteamId
---@overload fun(steamid: Steamworks.SteamId): Steamworks.Friend
CS.Steamworks.Friend = {}

---@nodiscard
---@return System.String
function CS.Steamworks.Friend.ToString() end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task
function CS.Steamworks.Friend.RequestInfoAsync() end

---@nodiscard
---@param group_or_room Steamworks.SteamId
---@return System.Boolean
function CS.Steamworks.Friend.IsIn(group_or_room) end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<Steamworks.Data.Image | nil>
function CS.Steamworks.Friend.GetSmallAvatarAsync() end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<Steamworks.Data.Image | nil>
function CS.Steamworks.Friend.GetMediumAvatarAsync() end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<Steamworks.Data.Image | nil>
function CS.Steamworks.Friend.GetLargeAvatarAsync() end

---@nodiscard
---@param key System.String
---@return System.String
function CS.Steamworks.Friend.GetRichPresence(key) end

---@nodiscard
---@param Text System.String
---@return System.Boolean
function CS.Steamworks.Friend.InviteToGame(Text) end

---@nodiscard
---@param message System.String
---@return System.Boolean
function CS.Steamworks.Friend.SendMessage(message) end

---@nodiscard
---@async
---@return System.Threading.Tasks.Task<System.Boolean>
function CS.Steamworks.Friend.RequestUserStatsAsync() end

---@nodiscard
---@param statName System.String
---@param defult? System.Single
---@return System.Single
function CS.Steamworks.Friend.GetStatFloat(statName, defult) end

---@nodiscard
---@param statName System.String
---@param defult? System.Int32
---@return System.Int32
function CS.Steamworks.Friend.GetStatInt(statName, defult) end

---@nodiscard
---@param statName System.String
---@param defult? System.Boolean
---@return System.Boolean
function CS.Steamworks.Friend.GetAchievement(statName, defult) end

---@nodiscard
---@param statName System.String
---@return System.DateTime
function CS.Steamworks.Friend.GetAchievementUnlockTime(statName) end

---@param steamid Steamworks.SteamId
---@return Steamworks.Friend
function CS.Steamworks.Friend.__new(steamid) end
