---@meta

--- Auto-generated from Facepunch.Steamworks.Win64
--- Namespace: Steamworks

---@class CS.Steamworks.Friend
---@field GameInfo CS.Steamworks.Friend.FriendGameInfo | nil
--- Returns true if this friend is marked as away
---@field IsAway boolean
--- Returns true if you have this user blocked
---@field IsBlocked boolean
--- Returns true if this friend is marked as busy
---@field IsBusy boolean
--- Return true if this is a friend
---@field IsFriend boolean
--- Returns true if this is the local user
---@field IsMe boolean
--- Returns true if this friend is online
---@field IsOnline boolean
--- Return true if this user is playing the game we're running
---@field IsPlayingThisGame boolean
--- Returns true if this friend is marked as snoozing
---@field IsSnoozing boolean
--- Returns the player's current Steam name. Steam returns nicknames here if "Append nicknames to friends' names" is disabled in the Steam client.
---@field Name string
--- Returns the player's Steam name history.
---@field NameHistory fun(): string
--- Returns the nickname that was set for this Steam player, if any. Steam will never return nicknames if "Append nicknames to friends' names" is disabled in the Steam client.
---@field Nickname string
---@field Relationship CS.Steamworks.Relationship
---@field State CS.Steamworks.FriendState
---@field SteamLevel integer
---@field Id CS.Steamworks.SteamId
---@overload fun(steamid: CS.Steamworks.SteamId): CS.Steamworks.Friend
CS.Steamworks.Friend = {}

--- Gets a user achievement state. Must call RequestUserStats first.
---@param statName string
---@param defult? boolean
---@return boolean
function CS.Steamworks.Friend.GetAchievement(statName, defult) end

--- Gets a the time this achievement was unlocked.
---@param statName string
---@return CS.System.DateTime
function CS.Steamworks.Friend.GetAchievementUnlockTime(statName) end

---@async
---@return CS.System.Threading.Tasks.Task<CS.Steamworks.Data.Image | nil>
function CS.Steamworks.Friend.GetLargeAvatarAsync() end

---@async
---@return CS.System.Threading.Tasks.Task<CS.Steamworks.Data.Image | nil>
function CS.Steamworks.Friend.GetMediumAvatarAsync() end

---@param key string
---@return string
function CS.Steamworks.Friend.GetRichPresence(key) end

---@async
---@return CS.System.Threading.Tasks.Task<CS.Steamworks.Data.Image | nil>
function CS.Steamworks.Friend.GetSmallAvatarAsync() end

--- Gets a user stat. Must call RequestUserStats first.
---@param statName string
---@param defult? number
---@return number
function CS.Steamworks.Friend.GetStatFloat(statName, defult) end

--- Gets a user stat. Must call RequestUserStats first.
---@param statName string
---@param defult? integer
---@return integer
function CS.Steamworks.Friend.GetStatInt(statName, defult) end

--- Invite this friend to the game that we are playing
---@param Text string
---@return boolean
function CS.Steamworks.Friend.InviteToGame(Text) end

---@param group_or_room CS.Steamworks.SteamId
---@return boolean
function CS.Steamworks.Friend.IsIn(group_or_room) end

--- Sometimes we don't know the user's name. This will wait until we have downloaded the information on this user.
---@async
---@return CS.System.Threading.Tasks.Task
function CS.Steamworks.Friend.RequestInfoAsync() end

--- Tries to get download the latest user stats
---@async
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Steamworks.Friend.RequestUserStatsAsync() end

--- Sends a message to a Steam friend. Returns true if success
---@param message string
---@return boolean
function CS.Steamworks.Friend.SendMessage(message) end

---@return string
function CS.Steamworks.Friend.ToString() end

--- Provides the core of the Steam Game Servers API
---@class CS.Steamworks.SteamServer: CS.Steamworks.SteamServerClass<CS.Steamworks.SteamServer>
--- Enable or disable heartbeats, which are sent regularly to the master server. Enabled by default.
---@field AdvertiseServer boolean
--- Enable or disable heartbeats, which are sent regularly to the master server. Enabled by default.
---@field AutomaticHeartbeats boolean
--- Gets or sets the current BotCount. This doesn't enforce any kind of limit, it just updates the master server.
---@field BotCount integer
--- Sets whether this should be marked as a dedicated server. If not, it is assumed to be a listen server.
---@field DedicatedServer boolean
--- Gets or sets the current Product.
---@field GameDescription string
--- Gets or sets the current GameTags. This is a comma seperated list of tags for this server. When querying the server list you can filter by these tags.
---@field GameTags string
---@field package Internal CS.Steamworks.ISteamGameServer
---@field IsValid boolean
--- Returns true if the server is connected and registered with the Steam master server You should have called LogOnAnonymous etc on startup.
---@field LoggedOn boolean
--- Gets or sets the current Map Name.
---@field MapName string
--- Gets or sets the current MaxPlayers. This doesn't enforce any kind of limit, it just updates the master server.
---@field MaxPlayers integer
--- Gets or sets the current ModDir.
---@field ModDir string
--- Set whether the server should report itself as passworded.
---@field Passworded boolean
--- Gets the current product.
---@field Product string
--- To the best of its ability this tries to get the server's current public IP address. Be aware that this is likely to return for the first few seconds after initialization.
---@field PublicIp CS.System.Net.IPAddress
--- Gets or sets the current ServerName.
---@field ServerName string
--- Gets the SteamId of the server.
---@field SteamId CS.Steamworks.SteamId
---@field private KeyValue table<string, string>
---@field private _botcount integer
---@field private _dedicatedServer boolean
---@field private _gameDescription string
---@field private _gametags string
---@field private _mapname string
---@field private _maxplayers integer
---@field private _modDir string
---@field private _passworded boolean
---@field private _product string
---@field private _serverName string
---@field private openInterfaces CS.Steamworks.SteamClass[]
--- Invoked when a connection to the Steam back-end has been established. This means the server now is logged on and has a working connection to the Steam master server.
---@field OnSteamServersConnected CS.EventFacade<fun()>
---@overload fun(): CS.Steamworks.SteamServer
CS.Steamworks.SteamServer = {}

--- Start authorizing a ticket. This user isn't authorized yet. Wait for a call to OnValidateAuthTicketResponse.
---@param data integer[]
---@param steamid CS.Steamworks.SteamId
---@return CS.Steamworks.BeginAuthResult
function CS.Steamworks.SteamServer.BeginAuthSession(data, steamid) end

--- Remove all key values.
function CS.Steamworks.SteamServer.ClearKeys() end

--- Forget this guy. They're no longer in the game.
---@param steamid CS.Steamworks.SteamId
function CS.Steamworks.SteamServer.EndAuthSession(steamid) end

--- Force send a heartbeat to the master server instead of waiting for the next automatic update (if you've left them enabled)
---@deprecated
function CS.Steamworks.SteamServer.ForceHeartbeat() end

--- If true, Steam wants to send a packet. You should respond by sending this packet in an unconnected way to the returned Address and Port.
---@return boolean
---@return CS.Steamworks.Data.OutgoingPacket
function CS.Steamworks.SteamServer.GetOutgoingPacket() end

--- We have received a server query on our game port. Pass it to Steam to handle.
---@param data integer[]
---@param size integer
---@param address integer
---@param port integer
---@overload fun(ptr: CS.System.IntPtr, size: integer, address: integer, port: integer)
function CS.Steamworks.SteamServer.HandleIncomingPacket(data, size, address, port) end

--- Initialize the steam server. If asyncCallbacks is you need to call RunCallbacks manually every frame.
---@param appid CS.Steamworks.AppId
---@param init CS.Steamworks.SteamServerInit
---@param asyncCallbacks? boolean
function CS.Steamworks.SteamServer.Init(appid, init, asyncCallbacks) end

---@package
---@param server boolean
---@return boolean
function CS.Steamworks.SteamServer.InitializeInterface(server) end

---@package
function CS.Steamworks.SteamServer.InstallEvents() end

--- Log off of Steam.
function CS.Steamworks.SteamServer.LogOff() end

--- Log onto Steam anonymously.
function CS.Steamworks.SteamServer.LogOnAnonymous() end

--- Run the callbacks. This is also called in Async callbacks.
function CS.Steamworks.SteamServer.RunCallbacks() end

--- Sets a Key Value. These can be anything you like, and are accessible when querying servers from the server list. Information describing gamemodes are common here.
---@param Key string
---@param Value string
function CS.Steamworks.SteamServer.SetKey(Key, Value) end

function CS.Steamworks.SteamServer.Shutdown() end

---@package
function CS.Steamworks.SteamServer.ShutdownInterfaces() end

--- Update this connected player's information. You should really call this any time a player's name or score changes. This keeps the information shown to server queries up to date.
---@param steamid CS.Steamworks.SteamId
---@param name string
---@param score integer
function CS.Steamworks.SteamServer.UpdatePlayer(steamid, name, score) end

--- Does the user own this app (which could be DLC).
---@param steamid CS.Steamworks.SteamId
---@param appid CS.Steamworks.AppId
---@return CS.Steamworks.UserHasLicenseForAppResult
function CS.Steamworks.SteamServer.UserHasLicenseForApp(steamid, appid) end

---@package
---@generic T
---@param generic0 userdata
function CS.Steamworks.SteamServer.AddInterface(generic0) end
