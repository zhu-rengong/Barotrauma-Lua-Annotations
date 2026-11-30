---@meta

--- Auto-generated from BarotraumaCore
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Networking

---@class CS.Barotrauma.Networking.AccountId
---@field StringRepresentation string
CS.Barotrauma.Networking.AccountId = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.AccountId.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.AccountId.GetHashCode() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.AccountId.Parse(str) end

---@return string
function CS.Barotrauma.Networking.AccountId.ToString() end

---@class CS.Barotrauma.Networking.AccountInfo
---@field IsNone boolean
--- The primary ID for a given user
---@field AccountId CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
--- Other user IDs that this user might be closely tied to, such as the owner of the current copy of Barotrauma
---@field OtherMatchingIds CS.Barotrauma.Networking.AccountId[]
---@field None CS.Barotrauma.Networking.AccountInfo
---@overload fun(accountId: CS.Barotrauma.Networking.AccountId, ...: CS.Barotrauma.Networking.AccountId): CS.Barotrauma.Networking.AccountInfo
---@overload fun(accountId: CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>, ...: CS.Barotrauma.Networking.AccountId): CS.Barotrauma.Networking.AccountInfo
CS.Barotrauma.Networking.AccountInfo = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.AccountInfo.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.AccountInfo.GetHashCode() end

---@param accountId CS.Barotrauma.Networking.AccountId
---@return boolean
function CS.Barotrauma.Networking.AccountInfo.Matches(accountId) end

---@class CS.Barotrauma.Networking.Address
---@field IsLocalHost boolean
---@field StringRepresentation string
CS.Barotrauma.Networking.Address = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.Address.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.Address.GetHashCode() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.Address>
function CS.Barotrauma.Networking.Address.Parse(str) end

---@return string
function CS.Barotrauma.Networking.Address.ToString() end

---@class CS.Barotrauma.Networking.AuthenticationTicket
---@field Data integer[]
---@field Kind CS.Barotrauma.Networking.AuthenticationTicketKind
---@overload fun(Kind: CS.Barotrauma.Networking.AuthenticationTicketKind, Data: integer[]): CS.Barotrauma.Networking.AuthenticationTicket
CS.Barotrauma.Networking.AuthenticationTicket = {}

---@param serverEndpoint CS.Barotrauma.Networking.Endpoint
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.AuthenticationTicket>
function CS.Barotrauma.Networking.AuthenticationTicket.Create(serverEndpoint) end

---@enum CS.Barotrauma.Networking.AuthenticationTicketKind
CS.Barotrauma.Networking.AuthenticationTicketKind = {
    SteamAuthTicketForSteamHost = 0,
}

---@class CS.Barotrauma.Networking.Authenticator
CS.Barotrauma.Networking.Authenticator = {}

---@param accountInfo CS.Barotrauma.Networking.AccountInfo
---@return boolean
function CS.Barotrauma.Networking.Authenticator.CheckContentPackageAppLicenseOwnership(accountInfo) end

---@param accountId CS.Barotrauma.Networking.AccountId
function CS.Barotrauma.Networking.Authenticator.EndAuthSession(accountId) end

---@param ownerEndpointOption CS.Barotrauma.Option<CS.Barotrauma.Networking.Endpoint>
---@return table<CS.Barotrauma.Networking.AuthenticationTicketKind, CS.Barotrauma.Networking.Authenticator>
function CS.Barotrauma.Networking.Authenticator.GetAuthenticatorsForHost(ownerEndpointOption) end

---@async
---@param ticket CS.Barotrauma.Networking.AuthenticationTicket
---@return CS.System.Threading.Tasks.Task<CS.Barotrauma.Networking.AccountInfo>
function CS.Barotrauma.Networking.Authenticator.VerifyTicket(ticket) end

---@class CS.Barotrauma.Networking.BanList
---@field BanFrame CS.Barotrauma.GUIComponent
---@field BannedAddresses fun(): CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>
---@field BannedNames fun(): string
---@field BannedPlayers fun(): CS.Barotrauma.Networking.BannedPlayer
---@field private bannedPlayers CS.Barotrauma.Networking.BannedPlayer[]
---@field localRemovedBans integer[]
---@overload fun(): CS.Barotrauma.Networking.BanList
CS.Barotrauma.Networking.BanList = {}

---@param incMsg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.BanList.ClientAdminRead(incMsg) end

---@param outMsg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.BanList.ClientAdminWrite(outMsg) end

---@param parent CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.BanList.CreateBanFrame(parent) end

---@private
function CS.Barotrauma.Networking.BanList.RecreateBanFrame() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.Networking.BanList.RemoveBan(button, obj) end

---@class CS.Barotrauma.Networking.BannedPlayer
---@field AddressOrAccountId CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>
---@field ExpirationTime CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
---@field Name string
---@field Reason string
---@field UniqueIdentifier integer
---@overload fun(uniqueIdentifier: integer, name: string, addressOrAccountId: CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>, reason: string, expiration: CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>): CS.Barotrauma.Networking.BannedPlayer
CS.Barotrauma.Networking.BannedPlayer = {}

---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Networking.BannedPlayer.MatchesClient(client) end

---@enum CS.Barotrauma.Networking.BotSpawnMode
CS.Barotrauma.Networking.BotSpawnMode = {
    Normal = 0,
    Fill = 1,
}

---@class CS.Barotrauma.Networking.ChatMessage
---@field ChatMode CS.Barotrauma.ChatMode
---@field Color CS.Microsoft.Xna.Framework.Color
---@field NetStateID integer
---@field SenderCharacter CS.Barotrauma.Character
---@field TextWithSender string
---@field TranslatedText string
---@field ChangeType CS.Barotrauma.Networking.PlayerConnectionChangeType
---@field IconStyle string
---@field Sender CS.Barotrauma.Entity
---@field SenderClient CS.Barotrauma.Networking.Client
---@field SenderName string
---@field Text string
---@field Type CS.Barotrauma.Networking.ChatMessageType
---@field private customTextColor CS.Microsoft.Xna.Framework.Color | nil
---@field private translatedText string
---@field BlockedBySpamFilterTime number
---@field LastID integer
---@field MaxLength integer
---@field MaxMessagesPerPacket integer
---@field MessageColor CS.Microsoft.Xna.Framework.Color[]
--- Garble amounts below this don't affect the message at all.
---@field private MinGarbleAmount number
---@field SpeakRange number
--- This is shorter than the text chat speak range, because the voice chat is still intelligible (just quiet) close to the maximum range, while the text chat (which drops letters from the message) becomes unintelligible sooner
---@field SpeakRangeVOIP number
---@field private dateTimeFormatLongTimePattern string
---@overload fun(senderName: string, text: string, type: CS.Barotrauma.Networking.ChatMessageType, sender: CS.Barotrauma.Entity, client: CS.Barotrauma.Networking.Client, changeType?: CS.Barotrauma.Networking.PlayerConnectionChangeType, textColor: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.Networking.ChatMessage
CS.Barotrauma.Networking.ChatMessage = {}

---@param listener CS.Barotrauma.Entity
---@return string
---@overload fun(text: string, garbleAmount: number): string
---@overload fun(message: string, type: CS.Barotrauma.Networking.ChatMessageType, sender: CS.Barotrauma.Character, receiver: CS.Barotrauma.Character): string
---@overload fun(listener: CS.Barotrauma.Entity, sender: CS.Barotrauma.Entity, text: string, range: number, obstructionMultiplier?: number): string
function CS.Barotrauma.Networking.ChatMessage.ApplyDistanceEffect(listener) end

---@param sender CS.Barotrauma.Character
---@param ignoreJamming? boolean
---@return boolean
---@overload fun(sender: CS.Barotrauma.Character, ignoreJamming?: boolean): boolean, CS.Barotrauma.Items.Components.WifiComponent
function CS.Barotrauma.Networking.ChatMessage.CanUseRadio(sender, ignoreJamming) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ChatMessage.ClientRead(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@return nil
---@return userdata
function CS.Barotrauma.Networking.ChatMessage.ClientWrite(msg) end

---@param senderName string
---@param text string
---@param type CS.Barotrauma.Networking.ChatMessageType
---@param sender CS.Barotrauma.Entity
---@param client CS.Barotrauma.Networking.Client
---@param changeType? CS.Barotrauma.Networking.PlayerConnectionChangeType
---@param textColor CS.Microsoft.Xna.Framework.Color | nil
---@return CS.Barotrauma.Networking.ChatMessage
function CS.Barotrauma.Networking.ChatMessage.Create(senderName, text, type, sender, client, changeType, textColor) end

---@return integer
function CS.Barotrauma.Networking.ChatMessage.EstimateLengthBytesClient() end

---@param message string
---@return string
---@return string
function CS.Barotrauma.Networking.ChatMessage.GetChatMessageCommand(message) end

--- How much messages sent by sender should get garbled. Takes the distance between the entities and optionally the obstructions between them into account (see obstructionMultiplier).
---@param listener CS.Barotrauma.Entity
---@param sender CS.Barotrauma.Entity
---@param range number
---@param obstructionMultiplier? number
---@return number
function CS.Barotrauma.Networking.ChatMessage.GetGarbleAmount(listener, sender, range, obstructionMultiplier) end

---@return string
function CS.Barotrauma.Networking.ChatMessage.GetTimeStamp() end

---@enum CS.Barotrauma.Networking.ChatMessageType
CS.Barotrauma.Networking.ChatMessageType = {
    Default = 0,
    Error = 1,
    Dead = 2,
    Server = 3,
    Radio = 4,
    Private = 5,
    Console = 6,
    MessageBox = 7,
    Order = 8,
    ServerLog = 9,
    ServerMessageBox = 10,
    ServerMessageBoxInGame = 11,
    Team = 12,
    BlockedBySpamFilter = 13,
}

---@class CS.Barotrauma.Networking.Client
--- The ID of the account used to authenticate this session. This value can be used as a persistent value to identify players in the banlist and campaign saves.
---@field AccountId CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
---@field AllowKicking boolean
---@field Character CS.Barotrauma.Character
---@field HasPermissions boolean
---@field InGame boolean
---@field Muted boolean
---@field MutedLocally boolean
---@field RadioNoise number
---@field SpectatePos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field Spectating boolean
---@field TeamID CS.Barotrauma.CharacterTeamType
---@field VoiceVolume number
---@field VoipQueue CS.Barotrauma.Networking.VoipQueue
---@field VoipSound CS.Barotrauma.Sounds.VoipSound
---@field AccountInfo CS.Barotrauma.Networking.AccountInfo
---@field CharacterID integer
---@field GivenAchievements fun(): CS.Barotrauma.Identifier
---@field HasSpawned boolean
---@field IsDownloading boolean
---@field IsOwner boolean
---@field Karma number
---@field Language CS.Barotrauma.LanguageIdentifier
---@field Name string
---@field NameId integer
---@field Permissions CS.Barotrauma.Networking.ClientPermissions
---@field package PermittedConsoleCommands fun(): CS.Barotrauma.DebugConsole.Command
---@field Ping integer
---@field PreferredJob CS.Barotrauma.Identifier
---@field PreferredTeam CS.Barotrauma.CharacterTeamType
--- An ID for this client for the current session. THIS IS NOT A PERSISTENT VALUE. DO NOT STORE THIS LONG-TERM. IT CANNOT BE USED TO IDENTIFY PLAYERS ACROSS SESSIONS.
---@field SessionId integer
--- Is the client using the 'freecam' console command?
---@field UsingFreeCam boolean
---@field private character CS.Barotrauma.Character
---@field private inGame boolean
---@field private muted boolean
---@field private mutedLocally boolean
---@field private radioNoise number
---@field private radioNoiseChannel CS.Barotrauma.Sounds.SoundChannel
---@field private spectatePos CS.Microsoft.Xna.Framework.Vector2
---@field private teamID CS.Barotrauma.CharacterTeamType
---@field private voiceVolume number
---@field private votes any[]
---@field MaxNameLength integer
---@field MaxVoiceChatBoost number
---@overload fun(name: string, sessionId: integer): CS.Barotrauma.Networking.Client
CS.Barotrauma.Networking.Client = {}

function CS.Barotrauma.Networking.Client.Dispose() end

---@private
function CS.Barotrauma.Networking.Client.DisposeProjSpecific() end

---@param permission CS.Barotrauma.Networking.ClientPermissions
function CS.Barotrauma.Networking.Client.GivePermission(permission) end

---@param permission CS.Barotrauma.Networking.ClientPermissions
---@return boolean
function CS.Barotrauma.Networking.Client.HasPermission(permission) end

---@private
function CS.Barotrauma.Networking.Client.InitProjSpecific() end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@overload fun(inc: CS.Barotrauma.Networking.IReadMessage): nil, CS.Barotrauma.Networking.ClientPermissions, CS.Barotrauma.DebugConsole.Command[]
function CS.Barotrauma.Networking.Client.ReadPermissions(inc) end

---@param permission CS.Barotrauma.Networking.ClientPermissions
function CS.Barotrauma.Networking.Client.RemovePermission(permission) end

function CS.Barotrauma.Networking.Client.ResetVotes() end

--- Strips out newlines and some common non-renderable symbols (ASCII codes below 32) out of the name, and optionally limits the maximum size.
---@param name string
---@param maxLength? integer
---@return string
function CS.Barotrauma.Networking.Client.SanitizeName(name, maxLength) end

---@param userId string
---@return boolean
function CS.Barotrauma.Networking.Client.SessionOrAccountIdMatches(userId) end

---@param permissions CS.Barotrauma.Networking.ClientPermissions
---@param permittedConsoleCommands fun(): CS.Barotrauma.Identifier
---@overload fun(permissions: CS.Barotrauma.Networking.ClientPermissions, permittedConsoleCommands: (fun(): CS.Barotrauma.DebugConsole.Command))
function CS.Barotrauma.Networking.Client.SetPermissions(permissions, permittedConsoleCommands) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@param value any
function CS.Barotrauma.Networking.Client.SetVote(voteType, value) end

function CS.Barotrauma.Networking.Client.UpdateVoipSound() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.Client.WritePermissions(msg) end

---@generic T
---@param generic0 userdata
---@param voteType CS.Barotrauma.Networking.VoteType
---@return T
function CS.Barotrauma.Networking.Client.GetVote(generic0, voteType) end

---@class CS.Barotrauma.Networking.ClientAuthTicketAndVersionPacket
---@field AccountId CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
---@field AuthTicket CS.Barotrauma.Option<CS.Barotrauma.Networking.AuthenticationTicket>
---@field GameVersion string
---@field Language CS.Barotrauma.Identifier
---@field Name string
---@field OwnerKey CS.Barotrauma.Option<integer>
---@overload fun(): CS.Barotrauma.Networking.ClientAuthTicketAndVersionPacket
CS.Barotrauma.Networking.ClientAuthTicketAndVersionPacket = {}

---@class CS.Barotrauma.Networking.ClientEntityEvent: CS.Barotrauma.Networking.NetEntityEvent
---@field CharacterStateID integer
---@field Serializable CS.Barotrauma.Networking.IClientSerializable
---@overload fun(entity: CS.Barotrauma.Networking.IClientSerializable, eventId: integer, characterStateId: integer, pluginContentPackageHash: CS.Barotrauma.Option<integer>): CS.Barotrauma.Networking.ClientEntityEvent
CS.Barotrauma.Networking.ClientEntityEvent = {}

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.ClientEntityEvent.Write(msg) end

---@class CS.Barotrauma.Networking.ClientEntityEventManager: CS.Barotrauma.Networking.NetEntityEventManager
---@field LastReceivedID integer
---@field MidRoundSyncing boolean
---@field MidRoundSyncingDone boolean
---@field private ID integer
---@field eventLastSent table<integer, number>
---@field private events CS.Barotrauma.Networking.ClientEntityEvent[]
---@field private firstNewID integer | nil
---@field private lastReceivedID integer
---@field private tempEntityList CS.Barotrauma.Networking.IServerSerializable[]
---@field private thisClient CS.Barotrauma.Networking.GameClient
---@overload fun(client: CS.Barotrauma.Networking.GameClient): CS.Barotrauma.Networking.ClientEntityEventManager
CS.Barotrauma.Networking.ClientEntityEventManager = {}

function CS.Barotrauma.Networking.ClientEntityEventManager.Clear() end

--- Clears events generated by the current client, used when resynchronizing with the server after a timeout.
function CS.Barotrauma.Networking.ClientEntityEventManager.ClearSelf() end

---@param entity CS.Barotrauma.Networking.IClientSerializable
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
---@param requireControlledCharacter? boolean
---@param pluginContentPackageHash CS.Barotrauma.Option<integer>
function CS.Barotrauma.Networking.ClientEntityEventManager.CreateEvent(entity, extraData, requireControlledCharacter, pluginContentPackageHash) end

--- Read the events from the message, ignoring ones we've already received. Returns false if reading the events fails.
---@param type CS.Barotrauma.Networking.ServerNetSegment
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
---@return boolean
function CS.Barotrauma.Networking.ClientEntityEventManager.Read(type, msg, sendingTime) end

---@protected
---@param buffer CS.Barotrauma.Networking.IReadMessage
---@param entity CS.Barotrauma.Networking.IServerSerializable
---@param sendingTime number
function CS.Barotrauma.Networking.ClientEntityEventManager.ReadEvent(buffer, entity, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param serverConnection CS.Barotrauma.Networking.NetworkConnection
---@return nil
---@return userdata
function CS.Barotrauma.Networking.ClientEntityEventManager.Write(msg, serverConnection) end

---@protected
---@param buffer CS.Barotrauma.Networking.IWriteMessage
---@param entityEvent CS.Barotrauma.Networking.NetEntityEvent
---@param recipient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ClientEntityEventManager.WriteEvent(buffer, entityEvent, recipient) end

---@enum CS.Barotrauma.Networking.ClientNetError
CS.Barotrauma.Networking.ClientNetError = {
    MISSING_EVENT = 0,
    MISSING_ENTITY = 1,
}

---@enum CS.Barotrauma.Networking.ClientNetSegment
CS.Barotrauma.Networking.ClientNetSegment = {
    SyncIds = 0,
    ChatMessage = 1,
    Vote = 2,
    CharacterInput = 3,
    EntityState = 4,
    SpectatingPos = 5,
}

---@enum CS.Barotrauma.Networking.ClientPacketHeader
CS.Barotrauma.Networking.ClientPacketHeader = {
    UPDATE_LOBBY = 0,
    UPDATE_INGAME = 1,
    SERVER_SETTINGS = 2,
    SERVER_SETTINGS_PERKS = 3,
    CAMPAIGN_SETUP_INFO = 4,
    FILE_REQUEST = 5,
    VOICE = 6,
    PING_RESPONSE = 7,
    RESPONSE_CANCEL_STARTGAME = 8,
    RESPONSE_STARTGAME = 9,
    SERVER_COMMAND = 10,
    ENDROUND_SELF = 11,
    EVENTMANAGER_RESPONSE = 12,
    REQUEST_STARTGAMEFINALIZE = 13,
    UPDATE_CHARACTERINFO = 14,
    ERROR = 15,
    CREW = 16,
    MEDICAL = 17,
    TRANSFER_MONEY = 18,
    REWARD_DISTRIBUTION = 19,
    RESET_REWARD_DISTRIBUTION = 20,
    CIRCUITBOX = 21,
    READY_CHECK = 22,
    READY_TO_SPAWN = 23,
    TAKEOVERBOT = 24,
    TOGGLE_RESERVE_BENCH = 25,
    REQUEST_BACKUP_INDICES = 26,
    PLUGIN_SETTINGS = 27,
    PLUGIN_CUSTOM = 28,
}

---@class CS.Barotrauma.Networking.ClientPeer
---@field AllowModDownloads boolean
---@field ContentPackageOrderReceived boolean
--- Has the ClientPeer been started? Set to true in Start, set to false when shutting the client down PeerDisconnectPacket).
---@field IsActive boolean
---@field protected IsOwner boolean
---@field ServerConnection CS.Barotrauma.Networking.NetworkConnection
---@field ServerContentPackages CS.Barotrauma.Networking.ServerContentPackage[]
---@field WaitingForPassword boolean
---@field AllServerEndpoints CS.Barotrauma.Networking.Endpoint[]
---@field AutomaticallyAttemptedPassword string
---@field ServerEndpoint CS.Barotrauma.Networking.Endpoint
---@field protected authTicket CS.Barotrauma.Option<CS.Barotrauma.Networking.AuthenticationTicket>
---@field protected callbacks CS.Barotrauma.Networking.ClientPeer.Callbacks
---@field protected initializationStep CS.Barotrauma.Networking.ConnectionInitialization
---@field protected isActive boolean
---@field protected ownerKey CS.Barotrauma.Option<integer>
---@field private passwordMsgBox CS.Barotrauma.GUIMessageBox
---@field protected passwordSalt integer
CS.Barotrauma.Networking.ClientPeer = {}

---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.ClientPeer.Close(peerDisconnectPacket) end

---@protected
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.ClientPeer.GetAccountId() end

---@protected
function CS.Barotrauma.Networking.ClientPeer.OnInitializationComplete() end

---@protected
---@param inc CS.Barotrauma.Networking.ClientPeer.IncomingInitializationMessage
function CS.Barotrauma.Networking.ClientPeer.ReadConnectionInitializationStep(inc) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? boolean
function CS.Barotrauma.Networking.ClientPeer.Send(msg, deliveryMethod, compressPastThreshold) end

---@protected
---@param headers CS.Barotrauma.Networking.PeerPacketHeaders
---@param body CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.ClientPeer.SendMsgInternal(headers, body) end

---@param password string
function CS.Barotrauma.Networking.ClientPeer.SendPassword(password) end

function CS.Barotrauma.Networking.ClientPeer.Start() end

---@param deltaTime number
function CS.Barotrauma.Networking.ClientPeer.Update(deltaTime) end

---@class CS.Barotrauma.Networking.ClientPeer.Callbacks
---@field OnDisconnect fun(disconnectPacket: CS.Barotrauma.Networking.PeerDisconnectPacket)
---@field OnInitializationComplete fun()
---@field OnMessageReceived fun(message: CS.Barotrauma.Networking.IReadMessage)
---@overload fun(OnMessageReceived: (fun(message: CS.Barotrauma.Networking.IReadMessage)), OnDisconnect: (fun(disconnectPacket: CS.Barotrauma.Networking.PeerDisconnectPacket)), OnInitializationComplete: (fun())): CS.Barotrauma.Networking.ClientPeer.Callbacks
CS.Barotrauma.Networking.ClientPeer.Callbacks = {}

---@alias CS.Barotrauma.Networking.ClientPeer.Callbacks.DisconnectCallback fun(disconnectPacket: CS.Barotrauma.Networking.PeerDisconnectPacket)

---@alias CS.Barotrauma.Networking.ClientPeer.Callbacks.InitializationCompleteCallback fun()

---@alias CS.Barotrauma.Networking.ClientPeer.Callbacks.MessageCallback fun(message: CS.Barotrauma.Networking.IReadMessage)

---@class CS.Barotrauma.Networking.ClientPeer.IncomingInitializationMessage
---@field InitializationStep CS.Barotrauma.Networking.ConnectionInitialization
---@field Message CS.Barotrauma.Networking.IReadMessage
---@overload fun(): CS.Barotrauma.Networking.ClientPeer.IncomingInitializationMessage
CS.Barotrauma.Networking.ClientPeer.IncomingInitializationMessage = {}

---@class CS.Barotrauma.Networking.ClientPeerPasswordPacket
---@field Password integer[]
---@overload fun(): CS.Barotrauma.Networking.ClientPeerPasswordPacket
CS.Barotrauma.Networking.ClientPeerPasswordPacket = {}

---@enum CS.Barotrauma.Networking.ClientPermissions
CS.Barotrauma.Networking.ClientPermissions = {
    None = 0,
    ManageRound = 1,
    Kick = 2,
    Ban = 4,
    Unban = 8,
    SelectSub = 16,
    SelectMode = 32,
    ManageCampaign = 64,
    ConsoleCommands = 128,
    ServerLog = 256,
    ManageSettings = 512,
    ManagePermissions = 1024,
    KarmaImmunity = 2048,
    ManageMoney = 4096,
    SellInventoryItems = 8192,
    SellSubItems = 16384,
    ManageMap = 32768,
    ManageHires = 65536,
    ManageBotTalents = 131072,
    SpamImmunity = 262144,
    All = 524287,
}

---@class CS.Barotrauma.Networking.ConnectCommand
---@field NameAndLidgrenEndpointOption CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint>
---@field NameAndP2PEndpointsOption CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints>
---@field SteamLobbyIdOption CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand.SteamLobbyId>
---@overload fun(lobbyId: CS.Barotrauma.Networking.ConnectCommand.SteamLobbyId): CS.Barotrauma.Networking.ConnectCommand
---@overload fun(serverName: string, endpoint: CS.Barotrauma.Networking.Endpoint): CS.Barotrauma.Networking.ConnectCommand
---@overload fun(serverName: string, endpoints: CS.Barotrauma.Networking.P2PEndpoint[]): CS.Barotrauma.Networking.ConnectCommand
---@overload fun(serverName: string, endpoint: CS.Barotrauma.Networking.LidgrenEndpoint): CS.Barotrauma.Networking.ConnectCommand
---@overload fun(NameAndP2PEndpointsOption: CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints>, NameAndLidgrenEndpointOption: CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint>, SteamLobbyIdOption: CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand.SteamLobbyId>): CS.Barotrauma.Networking.ConnectCommand
CS.Barotrauma.Networking.ConnectCommand = {}

---@return boolean
function CS.Barotrauma.Networking.ConnectCommand.IsClientConnectedToEndpoint() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand>
---@overload fun(args: (fun(): string)): CS.Barotrauma.Option<CS.Barotrauma.Networking.ConnectCommand>
function CS.Barotrauma.Networking.ConnectCommand.Parse(str) end

---@return string
function CS.Barotrauma.Networking.ConnectCommand.ToString() end

---@class CS.Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint
---@field Endpoint CS.Barotrauma.Networking.LidgrenEndpoint
---@field ServerName string
---@overload fun(ServerName: string, Endpoint: CS.Barotrauma.Networking.LidgrenEndpoint): CS.Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint
CS.Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint = {}

---@class CS.Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints
---@field Endpoints CS.Barotrauma.Networking.P2PEndpoint[]
---@field ServerName string
---@overload fun(ServerName: string, Endpoints: CS.Barotrauma.Networking.P2PEndpoint[]): CS.Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints
CS.Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints = {}

---@class CS.Barotrauma.Networking.ConnectCommand.SteamLobbyId
---@field Value string
---@overload fun(Value: string): CS.Barotrauma.Networking.ConnectCommand.SteamLobbyId
CS.Barotrauma.Networking.ConnectCommand.SteamLobbyId = {}

---@enum CS.Barotrauma.Networking.ConnectionInitialization
CS.Barotrauma.Networking.ConnectionInitialization = {
    Success = 0,
    AuthInfoAndVersion = 1,
    ContentPackageOrder = 2,
    Password = 3,
    ConnectionStarted = 4,
}

---@enum CS.Barotrauma.Networking.DeliveryMethod
CS.Barotrauma.Networking.DeliveryMethod = {
    Unreliable = 0,
    Reliable = 1,
}

---@enum CS.Barotrauma.Networking.DisconnectReason
CS.Barotrauma.Networking.DisconnectReason = {
    Unknown = 0,
    Disconnected = 1,
    Banned = 2,
    Kicked = 3,
    ServerShutdown = 4,
    ServerCrashed = 5,
    ServerFull = 6,
    AuthenticationRequired = 7,
    AuthenticationFailed = 8,
    DLCAuthenticationFailed = 9,
    SessionTaken = 10,
    TooManyFailedLogins = 11,
    InvalidName = 12,
    NameTaken = 13,
    InvalidVersion = 14,
    SteamP2PError = 15,
    MalformedData = 16,
    Timeout = 17,
    ExcessiveDesyncOldEvent = 18,
    ExcessiveDesyncRemovedEvent = 19,
    SyncTimeout = 20,
    SteamP2PTimeOut = 21,
}

---@class CS.Barotrauma.Networking.Endpoint
---@field ServerTypeString CS.Barotrauma.LocalizedString
---@field StringRepresentation string
---@field Address CS.Barotrauma.Networking.Address
CS.Barotrauma.Networking.Endpoint = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.Endpoint.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.Endpoint.GetHashCode() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.Endpoint>
function CS.Barotrauma.Networking.Endpoint.Parse(str) end

---@return string
function CS.Barotrauma.Networking.Endpoint.ToString() end

---@class CS.Barotrauma.Networking.EntityEventException: CS.System.Exception
---@field Entity CS.Barotrauma.Entity
---@overload fun(errorMessage: string, causingEntity: CS.Barotrauma.Entity, innerException: CS.System.Exception): CS.Barotrauma.Networking.EntityEventException
CS.Barotrauma.Networking.EntityEventException = {}

---@class CS.Barotrauma.Networking.FileReceiver
---@field ActiveTransfers fun(): CS.Barotrauma.Networking.FileReceiver.FileTransferIn
---@field HasActiveTransfers boolean
---@field OnFinished fun(fileStreamReceiver: CS.Barotrauma.Networking.FileReceiver.FileTransferIn)
---@field OnTransferFailed fun(fileStreamReceiver: CS.Barotrauma.Networking.FileReceiver.FileTransferIn)
---@field private activeTransfers CS.Barotrauma.Networking.FileReceiver.FileTransferIn[]
---@field private downloadFolders table<CS.Barotrauma.Networking.FileTransferType, string>
---@field private finishedTransfers CS.System.ValueTuple<integer, number>[]
---@overload fun(): CS.Barotrauma.Networking.FileReceiver
CS.Barotrauma.Networking.FileReceiver = {}

---@private
---@param fileTransferType CS.Barotrauma.Networking.FileTransferType
---@return integer
function CS.Barotrauma.Networking.FileReceiver.GetMaxFileSizeInBytes(fileTransferType) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.GameClient
function CS.Barotrauma.Networking.FileReceiver.ReadMessage(inc, client) end

---@param transfer CS.Barotrauma.Networking.FileReceiver.FileTransferIn
---@param deleteFile? boolean
function CS.Barotrauma.Networking.FileReceiver.StopTransfer(transfer, deleteFile) end

---@private
---@param type integer
---@param fileName string
---@param fileSize integer
---@return boolean
---@return string
function CS.Barotrauma.Networking.FileReceiver.ValidateInitialData(type, fileName, fileSize) end

---@private
---@param fileTransfer CS.Barotrauma.Networking.FileReceiver.FileTransferIn
---@return boolean
---@return string
function CS.Barotrauma.Networking.FileReceiver.ValidateReceivedData(fileTransfer) end

---@class CS.Barotrauma.Networking.FileReceiver.FileTransferIn
---@field BytesPerSecond number
---@field Connection CS.Barotrauma.Networking.NetworkConnection
---@field FileName string
---@field FilePath string
---@field FileSize integer
---@field FileType CS.Barotrauma.Networking.FileTransferType
---@field LastOffsetAckTime CS.System.DateTime
---@field LastSeen integer
---@field Progress number
---@field Received integer
---@field Status CS.Barotrauma.Networking.FileTransferStatus
---@field TimeStarted integer
---@field WriteStream CS.Barotrauma.IO.FileStream
---@field DataBuffer table<integer, integer[]>
---@field ID integer
---@field private disposed boolean
---@field DataBufferSize integer
---@overload fun(connection: CS.Barotrauma.Networking.NetworkConnection, filePath: string, fileType: CS.Barotrauma.Networking.FileTransferType): CS.Barotrauma.Networking.FileReceiver.FileTransferIn
CS.Barotrauma.Networking.FileReceiver.FileTransferIn = {}

function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.Dispose() end

function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.OpenStream() end

---@param data integer[]
---@overload fun(inc: CS.Barotrauma.Networking.IReadMessage, bytesToRead: integer)
function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.ReadBytes(data) end

function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.RecordOffsetAckTime() end

---@enum CS.Barotrauma.Networking.FileTransferStatus
CS.Barotrauma.Networking.FileTransferStatus = {
    NotStarted = 0,
    Sending = 1,
    Receiving = 2,
    Finished = 3,
    Canceled = 4,
    Error = 5,
}

---@enum CS.Barotrauma.Networking.FileTransferType
CS.Barotrauma.Networking.FileTransferType = {
    Submarine = 0,
    CampaignSave = 1,
    Mod = 2,
}

---@class CS.Barotrauma.Networking.GameClient: CS.Barotrauma.Networking.NetworkMember
---@field Character CS.Barotrauma.Character
---@field CharacterInfo CS.Barotrauma.CharacterInfo
---@field ChatBox CS.Barotrauma.ChatBox
---@field package ClientPeer CS.Barotrauma.Networking.ClientPeer
---@field ConnectedClients fun(): CS.Barotrauma.Networking.Client
---@field EndRoundTimeRemaining number
---@field FollowSubTickBox CS.Barotrauma.GUITickBox
---@field InGameHUD CS.Barotrauma.GUIFrame
---@field IsBlockedBySpamFilter boolean
---@field IsClient boolean
---@field IsFollowSubTickBoxVisible boolean
---@field IsServer boolean
---@field IsServerOwner boolean
---@field MidRoundSyncing boolean
---@field MyClient CS.Barotrauma.Networking.Client
---@field Name string
---@field Ping CS.Barotrauma.Option<integer>
---@field PreviouslyConnectedClients fun(): CS.Barotrauma.Networking.Client
---@field RoundStarting boolean
---@field ServerName string
---@field SessionId integer
--- Forces the client to report the last received event ID as always being 1, making the server believe the client is always behind.
---@field SpoofEntityManagerReceivedId boolean
---@field package VoipClient CS.Barotrauma.Networking.VoipClient
---@field Voting CS.Barotrauma.Voting
---@field package VotingInterface CS.Barotrauma.VotingInterface
---@field WaitForNextRoundRespawn boolean | nil
---@field BlockedBySpamFilterTimer number
---@field EndCinematic CS.Barotrauma.CameraTransition
---@field EndVoteTickBox CS.Barotrauma.GUITickBox
---@field package EntityEventManager CS.Barotrauma.Networking.ClientEntityEventManager
---@field package FileReceiver CS.Barotrauma.Networking.FileReceiver
---@field HasRequestedPluginSettings boolean
---@field HasSpawned boolean
---@field private LastMissingCampaignSubRequestTime number
---@field LastSentEntityEventID integer
---@field LateCampaignJoin boolean
---@field package NetStats CS.Barotrauma.Networking.NetStats
---@field OnPermissionChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Networking.GameClient.PermissionChangedEvent>
---@field PendingName string
---@field ServerSubmarines CS.Barotrauma.SubmarineInfo[]
---@field ShowLogButton CS.Barotrauma.GUIButton
---@field TraitorFirstObjective CS.Barotrauma.LocalizedString
---@field TraitorMission CS.Barotrauma.TraitorEventPrefab
---@field private buttonContainer CS.Barotrauma.GUIComponent
---@field protected cameraFollowsSub CS.Barotrauma.GUITickBox
---@field private canStart boolean
---@field protected characterInfo CS.Barotrauma.CharacterInfo
---@field protected chatBox CS.Barotrauma.ChatBox
---@field private chatMsgQueue CS.Barotrauma.Networking.ChatMessage[]
---@field private connectCancelled boolean
---@field private connected boolean
---@field private debugEntityList CS.Barotrauma.Networking.IServerSerializable[]
---@field private debugStartGameCampaignSaveID integer | nil
---@field endRoundVoteText CS.Barotrauma.LocalizedString
---@field private eventErrorWritten boolean
---@field private hasPermissionToUseLogButton boolean
---@field protected inGameHUD CS.Barotrauma.GUIFrame
---@field private incomingMessagesToProcess CS.Barotrauma.Networking.IReadMessage[]
---@field private initialUpdateReceived boolean
---@field private lastQueueChatMsgID integer
---@field private lastSentChatMsgID integer
---@field protected myCharacter CS.Barotrauma.Character
---@field private nameId integer
---@field private otherClients CS.Barotrauma.Networking.Client[]
---@field private ownerKey CS.Barotrauma.Option<integer>
--- Messages that we've received that aren't yet ready to be processed (data received during the loading screen)
---@field private pendingIncomingMessages CS.Barotrauma.Networking.IReadMessage[]
---@field private permissions CS.Barotrauma.Networking.ClientPermissions
---@field private permittedConsoleCommands CS.Barotrauma.Identifier[]
---@field private previouslyConnectedClients CS.Barotrauma.Networking.Client[]
---@field private reconnectBox CS.Barotrauma.GUIMessageBox
---@field private requestNewRoundStart boolean
---@field private roundInitStatus CS.Barotrauma.Networking.GameClient.RoundInitStatus
---@field private serverEndpoints CS.Barotrauma.Networking.Endpoint[]
---@field private startGameCoroutine CS.Barotrauma.CoroutineHandle
---@field private votingInterface CS.Barotrauma.VotingInterface
---@field private waitInServerQueueBox CS.Barotrauma.GUIMessageBox
---@field CampaignSaveTransferTimeOut CS.System.TimeSpan
---@field LevelTransitionTimeOut CS.System.TimeSpan
---@field private MissingCampaignSubRequestInterval number
---@overload fun(newName: string, endpoint: CS.Barotrauma.Networking.Endpoint, serverName: string, ownerKey: CS.Barotrauma.Option<integer>): CS.Barotrauma.Networking.GameClient
---@overload fun(newName: string, endpoints: CS.Barotrauma.Networking.Endpoint[], serverName: string, ownerKey: CS.Barotrauma.Option<integer>): CS.Barotrauma.Networking.GameClient
CS.Barotrauma.Networking.GameClient = {}

---@param message CS.Barotrauma.Networking.ChatMessage
function CS.Barotrauma.Networking.GameClient.AddChatMessage(message) end

function CS.Barotrauma.Networking.GameClient.AddToGUIUpdateList() end

---@private
---@param errorMsg string
---@param e CS.System.Exception
---@return nil
---@return string
---@return CS.Barotrauma.Entity
function CS.Barotrauma.Networking.GameClient.AppendExceptionInfo(errorMsg, e) end

---@private
function CS.Barotrauma.Networking.GameClient.ApplyDisembarkPerk() end

---@private
function CS.Barotrauma.Networking.GameClient.AskToWaitInQueue() end

---@private
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.GameClient.AttemptReconnect(peerDisconnectPacket) end

---@param kickedName string
---@param reason string
---@param duration CS.System.TimeSpan | nil
function CS.Barotrauma.Networking.GameClient.BanPlayer(kickedName, reason, duration) end

---@private
function CS.Barotrauma.Networking.GameClient.CancelConnect() end

---@package
---@param transfer CS.Barotrauma.Networking.FileReceiver.FileTransferIn
---@overload fun(id: integer)
function CS.Barotrauma.Networking.GameClient.CancelFileTransfer(transfer) end

---@private
function CS.Barotrauma.Networking.GameClient.CloseReconnectBox() end

---@package
---@param entity CS.Barotrauma.Networking.INetSerializable
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
---@param pluginContentPackageHash CS.Barotrauma.Option<integer>
---@overload fun(entity: CS.Barotrauma.Networking.INetSerializable, extraData: CS.Barotrauma.Networking.NetEntityEvent.IData, requireControlledCharacter: boolean, pluginContentPackageHash: CS.Barotrauma.Option<integer>)
function CS.Barotrauma.Networking.GameClient.CreateEntityEvent(entity, extraData, pluginContentPackageHash) end

---@param clientName string
---@param ban boolean
function CS.Barotrauma.Networking.GameClient.CreateKickReasonPrompt(clientName, ban) end

---@private
---@return CS.Barotrauma.Networking.ClientPeer
function CS.Barotrauma.Networking.GameClient.CreateNetPeer() end

---@private
---@param headerText CS.Barotrauma.LocalizedString
---@param bodyText CS.Barotrauma.LocalizedString
function CS.Barotrauma.Networking.GameClient.CreateReconnectBox(headerText, bodyText) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param frame CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.GameClient.CreateSelectionRelatedButtons(client, frame) end

function CS.Barotrauma.Networking.GameClient.CreateServerCrashMessage() end

---@return CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.Networking.GameClient.CreateServerInfoFromSettings() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Networking.GameClient.Draw(spriteBatch) end

---@param endMessage string
---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
---@param traitorResults CS.Barotrauma.TraitorManager.TraitorResults | nil
---@param forceWorldStepCount integer | nil
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Networking.GameClient.EndGame(endMessage, transitionType, traitorResults, forceWorldStepCount) end

--- End the round locally (just returning to the lobby without ending the round for everyone).
function CS.Barotrauma.Networking.GameClient.EndRoundForSelf() end

---@param textBox CS.Barotrauma.GUITextBox
---@param message string
---@return boolean
function CS.Barotrauma.Networking.GameClient.EnterChatMessage(textBox, message) end

function CS.Barotrauma.Networking.GameClient.ForceNameJobTeamUpdate() end

--- Checks if the exception or any of its inner exceptions are EntityEventExceptions, and returns the entity that caused the innermost EntityEventException.
---@private
---@param e CS.System.Exception
---@return CS.Barotrauma.Entity
function CS.Barotrauma.Networking.GameClient.GetCausingEntity(e) end

---@param commandName CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Networking.GameClient.HasConsoleCommandPermission(commandName) end

---@param permission CS.Barotrauma.Networking.ClientPermissions
---@return boolean
function CS.Barotrauma.Networking.GameClient.HasPermission(permission) end

---@private
function CS.Barotrauma.Networking.GameClient.InitiateServerJoin() end

---@param sub CS.Barotrauma.SubmarineInfo
---@param transferItems boolean
---@param voteType CS.Barotrauma.Networking.VoteType
function CS.Barotrauma.Networking.GameClient.InitiateSubmarineChange(sub, transferItems, voteType) end

---@param kickedName string
---@param reason string
function CS.Barotrauma.Networking.GameClient.KickPlayer(kickedName, reason) end

--- Fires when the ClientPeer gets disconnected from the server. Does not necessarily mean the client is shutting down, we may still be able to reconnect.
---@private
---@param disconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.GameClient.OnClientPeerDisconnect(disconnectPacket) end

---@private
function CS.Barotrauma.Networking.GameClient.OnConnectionInitializationComplete() end

---@private
---@param transfer CS.Barotrauma.Networking.FileReceiver.FileTransferIn
function CS.Barotrauma.Networking.GameClient.OnFileReceived(transfer) end

---@private
---@param transfer CS.Barotrauma.Networking.FileReceiver.FileTransferIn
function CS.Barotrauma.Networking.GameClient.OnTransferFailed(transfer) end

function CS.Barotrauma.Networking.GameClient.Quit() end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadAchievement(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadAchievementStat(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadCircuitBoxMessage(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadClientList(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadDataMessage(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadDebugValues(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadIngameUpdate(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadInitialUpdate(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadLobbyUpdate(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadPermissions(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadStartGameFinalize(inc) end

---@package
---@param error CS.Barotrauma.Networking.ClientNetError
---@param expectedId? integer
---@param eventId? integer
---@param entityId? integer
function CS.Barotrauma.Networking.GameClient.ReportError(error, expectedId, eventId, entityId) end

--- Tell the server to end the round (permission required).
---@param save boolean
---@param quitCampaign? boolean
function CS.Barotrauma.Networking.GameClient.RequestEndRound(save, quitCampaign) end

---@param fileType CS.Barotrauma.Networking.FileTransferType
---@param file string
---@param fileHash string
function CS.Barotrauma.Networking.GameClient.RequestFile(fileType, file, fileHash) end

--- Tell the server to select a mode (permission required)
---@param modeIndex integer
function CS.Barotrauma.Networking.GameClient.RequestSelectMode(modeIndex) end

--- Tell the server to select a submarine (permission required)
---@param sub CS.Barotrauma.SubmarineInfo
---@param type CS.Barotrauma.SelectedSubType
function CS.Barotrauma.Networking.GameClient.RequestSelectSub(sub, type) end

--- Tell the server to start the round (permission required)
---@param continueCampaign? boolean
function CS.Barotrauma.Networking.GameClient.RequestStartRound(continueCampaign) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.Networking.GameClient.ReturnToPreviousMenu(button, obj) end

---@param character CS.Barotrauma.Character
---@param frame CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.Networking.GameClient.SelectCrewCharacter(character, frame) end

---@param client CS.Barotrauma.Networking.Client
---@param frame CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.Networking.GameClient.SelectCrewClient(client, frame) end

function CS.Barotrauma.Networking.GameClient.SendCampaignState() end

---@param newName string
function CS.Barotrauma.Networking.GameClient.SendCharacterInfo(newName) end

---@param msg CS.Barotrauma.Networking.ChatMessage
---@overload fun(message: string, type?: CS.Barotrauma.Networking.ChatMessageType)
function CS.Barotrauma.Networking.GameClient.SendChatMessage(msg) end

---@param command string
function CS.Barotrauma.Networking.GameClient.SendConsoleCommand(command) end

---@private
function CS.Barotrauma.Networking.GameClient.SendIngameUpdate() end

---@param joinButton CS.Barotrauma.GUIButton
---@return boolean
function CS.Barotrauma.Networking.GameClient.SendJoinOngoingRequest(joinButton) end

---@private
function CS.Barotrauma.Networking.GameClient.SendLobbyUpdate() end

---@param waitForNextRoundRespawn boolean
function CS.Barotrauma.Networking.GameClient.SendRespawnPromptResponse(waitForNextRoundRespawn) end

--- Lets the server know whether we're spectating without sending the rest of the character info (the server otherwise only learns about it when the round is starting, which may be too late if the response is delayed).
function CS.Barotrauma.Networking.GameClient.SendSpectateStatus() end

---@private
---@param readyToStart boolean
function CS.Barotrauma.Networking.GameClient.SendStartGameResponse(readyToStart) end

---@param bot CS.Barotrauma.CharacterInfo
function CS.Barotrauma.Networking.GameClient.SendTakeOverBotRequest(bot) end

---@param isPublic boolean
function CS.Barotrauma.Networking.GameClient.SetLobbyPublic(isPublic) end

---@private
---@param newPermissions CS.Barotrauma.Networking.ClientPermissions
---@param permittedConsoleCommands fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.GameClient.SetMyPermissions(newPermissions, permittedConsoleCommands) end

---@param value string
function CS.Barotrauma.Networking.GameClient.SetName(value) end

---@param tickBox CS.Barotrauma.GUITickBox
---@return boolean
function CS.Barotrauma.Networking.GameClient.SetReadyToStart(tickBox) end

---@param filePath string
---@param backupIndex CS.Barotrauma.Option<integer>
function CS.Barotrauma.Networking.GameClient.SetupLoadCampaign(filePath, backupIndex) end

---@param sub CS.Barotrauma.SubmarineInfo
---@param saveName string
---@param mapSeed string
---@param settings CS.Barotrauma.CampaignSettings
function CS.Barotrauma.Networking.GameClient.SetupNewCampaign(sub, saveName, mapSeed, settings) end

---@param starter CS.Barotrauma.Networking.Client
---@param from CS.Barotrauma.Networking.Client
---@param amount integer
---@param to CS.Barotrauma.Networking.Client
---@param timeOut number
function CS.Barotrauma.Networking.GameClient.ShowMoneyTransferVoteInterface(starter, from, amount, to, timeOut) end

---@param starter CS.Barotrauma.Networking.Client
---@param info CS.Barotrauma.SubmarineInfo
---@param type CS.Barotrauma.Networking.VoteType
---@param transferItems boolean
---@param timeOut number
function CS.Barotrauma.Networking.GameClient.ShowSubmarineChangeVoteInterface(starter, info, type, transferItems, timeOut) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Networking.GameClient.StartGame(inc) end

---@param tickBox CS.Barotrauma.GUITickBox
---@return boolean
function CS.Barotrauma.Networking.GameClient.ToggleEndRoundVote(tickBox) end

---@param bot CS.Barotrauma.CharacterInfo
---@param pendingHire? boolean
function CS.Barotrauma.Networking.GameClient.ToggleReserveBench(bot, pendingHire) end

function CS.Barotrauma.Networking.GameClient.TryRequestMissingCampaignSubs() end

---@param textBox CS.Barotrauma.GUITextBox
---@param text string
---@return boolean
function CS.Barotrauma.Networking.GameClient.TypingChatMessage(textBox, text) end

---@param playerName string
---@overload fun(endpoint: CS.Barotrauma.Networking.Endpoint)
function CS.Barotrauma.Networking.GameClient.UnbanPlayer(playerName) end

---@param deltaTime number
function CS.Barotrauma.Networking.GameClient.Update(deltaTime) end

---@param targetClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameClient.UpdateClientPermissions(targetClient) end

---@package
---@param transfer CS.Barotrauma.Networking.FileReceiver.FileTransferIn
---@param expecting integer
---@param lastSeen integer
---@param reliable? boolean
function CS.Barotrauma.Networking.GameClient.UpdateFileTransfer(transfer, expecting, lastSeen, reliable) end

---@param deltaTime number
function CS.Barotrauma.Networking.GameClient.UpdateHUD(deltaTime) end

function CS.Barotrauma.Networking.GameClient.UpdateLogButtonPermissions() end

---@private
function CS.Barotrauma.Networking.GameClient.UpdateLogButtonVisibility() end

---@private
---@param connectCommand string
function CS.Barotrauma.Networking.GameClient.UpdatePresence(connectCommand) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@param data any
function CS.Barotrauma.Networking.GameClient.Vote(voteType, data) end

---@param votedClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameClient.VoteForKick(votedClient) end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Networking.GameClient.WaitForStartingInfo() end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Networking.GameClient.WaitInServerQueue() end

--- Writes the client's character info and whether the client wants to spectate into the message.
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param newName string
---@param includeFullCharacterInfo? boolean
function CS.Barotrauma.Networking.GameClient.WriteCharacterInfo(msg, newName, includeFullCharacterInfo) end

---@private
---@param error CS.Barotrauma.Networking.ClientNetError
---@param expectedID integer
---@param eventID integer
---@param entityID integer
function CS.Barotrauma.Networking.GameClient.WriteEventErrorData(error, expectedID, eventID, entityID) end

---@class CS.Barotrauma.Networking.GameClient.PermissionChangedEvent
---@field NewPermissions CS.Barotrauma.Networking.ClientPermissions
---@field NewPermittedConsoleCommands CS.Barotrauma.Identifier[]
---@overload fun(newPermissions: CS.Barotrauma.Networking.ClientPermissions, newPermittedConsoleCommands: (fun(): CS.Barotrauma.Identifier)): CS.Barotrauma.Networking.GameClient.PermissionChangedEvent
CS.Barotrauma.Networking.GameClient.PermissionChangedEvent = {}

---@enum CS.Barotrauma.Networking.GameClient.RoundInitStatus
CS.Barotrauma.Networking.GameClient.RoundInitStatus = {
    NotStarted = 0,
    Starting = 1,
    WaitingForStartGameFinalize = 2,
    Started = 3,
    Error = 4,
    Interrupted = 5,
}

--- Interface for entities that the clients can send events to the server
---@class CS.Barotrauma.Networking.IClientSerializable: CS.Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IClientSerializable = {}

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Networking.IClientSerializable.ClientEventWrite(msg, extraData) end

---@class CS.Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.INetSerializable = {}

---@class CS.Barotrauma.Networking.IReadMessage
---@field BitPosition integer
---@field Buffer integer[]
---@field BytePosition integer
---@field LengthBits integer
---@field LengthBytes integer
---@field Sender CS.Barotrauma.Networking.NetworkConnection
CS.Barotrauma.Networking.IReadMessage = {}

---@return integer
function CS.Barotrauma.Networking.IReadMessage.PeekByte() end

---@return boolean
function CS.Barotrauma.Networking.IReadMessage.ReadBoolean() end

---@return integer
function CS.Barotrauma.Networking.IReadMessage.ReadByte() end

---@param numberOfBytes integer
---@return integer[]
function CS.Barotrauma.Networking.IReadMessage.ReadBytes(numberOfBytes) end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.IReadMessage.ReadColorR8G8B8() end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.IReadMessage.ReadColorR8G8B8A8() end

---@return number
function CS.Barotrauma.Networking.IReadMessage.ReadDouble() end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.IReadMessage.ReadIdentifier() end

---@return integer
function CS.Barotrauma.Networking.IReadMessage.ReadInt16() end

---@return integer
function CS.Barotrauma.Networking.IReadMessage.ReadInt32() end

---@return integer
function CS.Barotrauma.Networking.IReadMessage.ReadInt64() end

function CS.Barotrauma.Networking.IReadMessage.ReadPadBits() end

---@param min integer
---@param max integer
---@return integer
function CS.Barotrauma.Networking.IReadMessage.ReadRangedInteger(min, max) end

---@param min number
---@param max number
---@param bitCount integer
---@return number
function CS.Barotrauma.Networking.IReadMessage.ReadRangedSingle(min, max, bitCount) end

---@return number
function CS.Barotrauma.Networking.IReadMessage.ReadSingle() end

---@return string
function CS.Barotrauma.Networking.IReadMessage.ReadString() end

---@return integer
function CS.Barotrauma.Networking.IReadMessage.ReadUInt16() end

---@return integer
function CS.Barotrauma.Networking.IReadMessage.ReadUInt32() end

---@return string
function CS.Barotrauma.Networking.IReadMessage.ReadUInt64() end

---@return integer
function CS.Barotrauma.Networking.IReadMessage.ReadVariableUInt32() end

--- Interface for entities that handle ServerNetObject.ENTITY_POSITION
---@class CS.Barotrauma.Networking.IServerPositionSync: CS.Barotrauma.Networking.IServerSerializable
CS.Barotrauma.Networking.IServerPositionSync = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Networking.IServerPositionSync.ClientReadPosition(msg, sendingTime) end

--- Interface for entities that the server can send events to the clients
---@class CS.Barotrauma.Networking.IServerSerializable: CS.Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IServerSerializable = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Networking.IServerSerializable.ClientEventRead(msg, sendingTime) end

---@class CS.Barotrauma.Networking.IWriteMessage
---@field BitPosition integer
---@field Buffer integer[]
---@field BytePosition integer
---@field LengthBits integer
---@field LengthBytes integer
CS.Barotrauma.Networking.IWriteMessage = {}

---@param compressPastThreshold boolean
---@return integer[]
---@return boolean
---@return integer
function CS.Barotrauma.Networking.IWriteMessage.PrepareForSending(compressPastThreshold) end

---@param val boolean
function CS.Barotrauma.Networking.IWriteMessage.WriteBoolean(val) end

---@param val integer
function CS.Barotrauma.Networking.IWriteMessage.WriteByte(val) end

---@param val integer[]
---@param startIndex integer
---@param length integer
function CS.Barotrauma.Networking.IWriteMessage.WriteBytes(val, startIndex, length) end

---@param val CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.IWriteMessage.WriteColorR8G8B8(val) end

---@param val CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.IWriteMessage.WriteColorR8G8B8A8(val) end

---@param val number
function CS.Barotrauma.Networking.IWriteMessage.WriteDouble(val) end

---@param val CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.IWriteMessage.WriteIdentifier(val) end

---@param val integer
function CS.Barotrauma.Networking.IWriteMessage.WriteInt16(val) end

---@param val integer
function CS.Barotrauma.Networking.IWriteMessage.WriteInt32(val) end

---@param val integer
function CS.Barotrauma.Networking.IWriteMessage.WriteInt64(val) end

function CS.Barotrauma.Networking.IWriteMessage.WritePadBits() end

---@param val integer
---@param min integer
---@param max integer
function CS.Barotrauma.Networking.IWriteMessage.WriteRangedInteger(val, min, max) end

---@param val number
---@param min number
---@param max number
---@param bitCount integer
function CS.Barotrauma.Networking.IWriteMessage.WriteRangedSingle(val, min, max, bitCount) end

---@param val number
function CS.Barotrauma.Networking.IWriteMessage.WriteSingle(val) end

---@param val string
function CS.Barotrauma.Networking.IWriteMessage.WriteString(val) end

---@param val integer
function CS.Barotrauma.Networking.IWriteMessage.WriteUInt16(val) end

---@param val integer
function CS.Barotrauma.Networking.IWriteMessage.WriteUInt32(val) end

---@param val string
function CS.Barotrauma.Networking.IWriteMessage.WriteUInt64(val) end

---@param val integer
function CS.Barotrauma.Networking.IWriteMessage.WriteVariableUInt32(val) end

---@class CS.Barotrauma.Networking.LidgrenAddress: CS.Barotrauma.Networking.Address
---@field IsLocalHost boolean
---@field StringRepresentation string
---@field NetAddress CS.System.Net.IPAddress
---@overload fun(netAddress: CS.System.Net.IPAddress): CS.Barotrauma.Networking.LidgrenAddress
CS.Barotrauma.Networking.LidgrenAddress = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.LidgrenAddress.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.LidgrenAddress.GetHashCode() end

---@param endpointStr string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.LidgrenAddress>
function CS.Barotrauma.Networking.LidgrenAddress.Parse(endpointStr) end

---@param endpointStr string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.LidgrenAddress>
function CS.Barotrauma.Networking.LidgrenAddress.ParseHostName(endpointStr) end

---@class CS.Barotrauma.Networking.LidgrenClientPeer: CS.Barotrauma.Networking.ClientPeer<CS.Barotrauma.Networking.LidgrenEndpoint>
---@field private incomingLidgrenMessages CS.Lidgren.Network.NetIncomingMessage[]
---@field private netClient CS.Lidgren.Network.NetClient
---@field private netPeerConfiguration CS.Lidgren.Network.NetPeerConfiguration
---@overload fun(endpoint: CS.Barotrauma.Networking.LidgrenEndpoint, callbacks: CS.Barotrauma.Networking.ClientPeer.Callbacks, ownerKey: CS.Barotrauma.Option<integer>): CS.Barotrauma.Networking.LidgrenClientPeer
CS.Barotrauma.Networking.LidgrenClientPeer = {}

---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.LidgrenClientPeer.Close(peerDisconnectPacket) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@return CS.Lidgren.Network.NetSendResult
function CS.Barotrauma.Networking.LidgrenClientPeer.ForwardToLidgren(msg, deliveryMethod) end

---@protected
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.LidgrenClientPeer.GetAccountId() end

---@private
---@param lidgrenMsg CS.Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenClientPeer.HandleDataMessage(lidgrenMsg) end

---@private
---@param inc CS.Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenClientPeer.HandleStatusChanged(inc) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? boolean
function CS.Barotrauma.Networking.LidgrenClientPeer.Send(msg, deliveryMethod, compressPastThreshold) end

---@protected
---@param headers CS.Barotrauma.Networking.PeerPacketHeaders
---@param body CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.LidgrenClientPeer.SendMsgInternal(headers, body) end

---@param password string
function CS.Barotrauma.Networking.LidgrenClientPeer.SendPassword(password) end

function CS.Barotrauma.Networking.LidgrenClientPeer.Start() end

---@param deltaTime number
function CS.Barotrauma.Networking.LidgrenClientPeer.Update(deltaTime) end

---@class CS.Barotrauma.Networking.LidgrenConnection: CS.Barotrauma.Networking.NetworkConnection<CS.Barotrauma.Networking.LidgrenEndpoint>
---@field NetConnection CS.Lidgren.Network.NetConnection
---@overload fun(netConnection: CS.Lidgren.Network.NetConnection): CS.Barotrauma.Networking.LidgrenConnection
CS.Barotrauma.Networking.LidgrenConnection = {}

---@param other CS.Barotrauma.Networking.NetworkConnection
---@return boolean
function CS.Barotrauma.Networking.LidgrenConnection.AddressMatches(other) end

---@class CS.Barotrauma.Networking.LidgrenEndpoint: CS.Barotrauma.Networking.Endpoint
---@field Port integer
---@field ServerTypeString CS.Barotrauma.LocalizedString
---@field StringRepresentation string
---@field NetEndpoint CS.System.Net.IPEndPoint
---@overload fun(netEndpoint: CS.System.Net.IPEndPoint): CS.Barotrauma.Networking.LidgrenEndpoint
---@overload fun(address: CS.System.Net.IPAddress, port: integer): CS.Barotrauma.Networking.LidgrenEndpoint
CS.Barotrauma.Networking.LidgrenEndpoint = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.LidgrenEndpoint.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.LidgrenEndpoint.GetHashCode() end

---@param endpointStr string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.LidgrenEndpoint>
function CS.Barotrauma.Networking.LidgrenEndpoint.Parse(endpointStr) end

---@param endpointStr string
---@param tryParseHostName boolean
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.LidgrenEndpoint>
function CS.Barotrauma.Networking.LidgrenEndpoint.ParseFromWithHostNameCheck(endpointStr, tryParseHostName) end

---@enum CS.Barotrauma.Networking.LootedMoneyDestination
CS.Barotrauma.Networking.LootedMoneyDestination = {
    Bank = 0,
    Wallet = 1,
}

---@class CS.Barotrauma.Networking.MessageDefragmenter
---@field private partialMessages table<integer, CS.Barotrauma.Networking.MessageFragment[]>
---@overload fun(): CS.Barotrauma.Networking.MessageDefragmenter
CS.Barotrauma.Networking.MessageDefragmenter = {}

---@param fragment CS.Barotrauma.Networking.MessageFragment
---@return CS.Barotrauma.Option<integer[]>
function CS.Barotrauma.Networking.MessageDefragmenter.ProcessIncomingFragment(fragment) end

---@class CS.Barotrauma.Networking.MessageFragment
---@field Data integer[]
---@field FragmentId CS.Barotrauma.Networking.MessageFragment.Id
---@field MaxSize integer
---@overload fun(FragmentId: CS.Barotrauma.Networking.MessageFragment.Id, Data: integer[]): CS.Barotrauma.Networking.MessageFragment
CS.Barotrauma.Networking.MessageFragment = {}

---@class CS.Barotrauma.Networking.MessageFragment.Id
---@field FragmentCount integer
---@field FragmentIndex integer
---@field MessageId integer
---@overload fun(FragmentIndex: integer, FragmentCount: integer, MessageId: integer): CS.Barotrauma.Networking.MessageFragment.Id
CS.Barotrauma.Networking.MessageFragment.Id = {}

---@class CS.Barotrauma.Networking.MessageFragmenter
---@field private fragments CS.Barotrauma.Networking.MessageFragment[]
---@field private nextFragmentedMessageId integer
---@overload fun(): CS.Barotrauma.Networking.MessageFragmenter
CS.Barotrauma.Networking.MessageFragmenter = {}

--- parameter 'bytes' is a ref struct and cannot be passed from Lua
---@return CS.Barotrauma.Networking.MessageFragment[]
function CS.Barotrauma.Networking.MessageFragmenter.FragmentMessage() end

---@class CS.Barotrauma.Networking.NetConfig
---@field DefaultPort integer
---@field DefaultQueryPort integer
---@field DeleteDisconnectedTime number
---@field DisableCharacterIfPositionDataMissingDelay number
---@field FreezeCharacterIfPositionDataMissingDelay number
---@field HighPrioCharacterPositionUpdateDistance number
---@field HighPrioCharacterPositionUpdateInterval number
---@field HullUpdateDistance number
---@field HullUpdateInterval number
---@field ItemConditionUpdateInterval number
---@field LevelObjectUpdateInterval number
---@field LowPrioCharacterPositionUpdateDistance number
---@field LowPrioCharacterPositionUpdateInterval number
---@field MaxEventPacketsPerUpdate integer
---@field MaxHealthUpdateInterval number
---@field MaxHealthUpdateIntervalDead number
---@field MaxPhysicsBodyAngularVelocity number
---@field MaxPhysicsBodyVelocity number
---@field MaxPlayers integer
---@field ServerMessageMaxLength integer
---@field ServerNameMaxLength integer
---@field SparseHullUpdateInterval number
--- When enabled, uses more lenient Lidgren handshake timeouts (longer connection timeout, more retry attempts). Useful for local testing when running multiple instances on the same machine under heavy load.
---@field UseLenientHandshake boolean
CS.Barotrauma.Networking.NetConfig = {}

--- Interpolates the cursor position error towards zero.
---@param cursorPositionError CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Networking.NetConfig.InterpolateCursorPositionError(cursorPositionError) end

--- Interpolates the rotational error of a physics body towards zero.
---@param rotationError number
---@return number
function CS.Barotrauma.Networking.NetConfig.InterpolateRotationError(rotationError) end

---@param simPositionError CS.Microsoft.Xna.Framework.Vector2
---@param smoothingFactor number | nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Networking.NetConfig.InterpolateSimPositionError(simPositionError, smoothingFactor) end

--- Quantizes the value so it's "as accurate as it can be" when the value is represented using the specified number of bits. Relevant e.g. when writing float values into network messages using some specific number of bits.
---@param value CS.Microsoft.Xna.Framework.Vector2
---@param min number
---@param max number
---@param numberOfBits integer
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(value: number, min: number, max: number, numberOfBits: integer): number
function CS.Barotrauma.Networking.NetConfig.Quantize(value, min, max, numberOfBits) end

---@class CS.Barotrauma.Networking.NetEntityEvent
---@field Data CS.Barotrauma.Networking.NetEntityEvent.IData
---@field EntityID integer
---@field Entity CS.Barotrauma.Entity
---@field ID integer
--- Optional hash of the plugin content package that the entity event may be associated with. None in the case of a vanilla event and Some in the case of an event sent by a plugin via IData). Used to determine if the event should be handled via vanilla methods or passed to custom plugin-defined methods via Client)
---@field PluginContentPackageHash CS.Barotrauma.Option<integer>
---@field Sent boolean
CS.Barotrauma.Networking.NetEntityEvent = {}

---@param other CS.Barotrauma.Networking.NetEntityEvent
---@return boolean
function CS.Barotrauma.Networking.NetEntityEvent.IsDuplicate(other) end

---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Networking.NetEntityEvent.SetData(data) end

---@class CS.Barotrauma.Networking.NetEntityEvent.IData
CS.Barotrauma.Networking.NetEntityEvent.IData = {}

---@class CS.Barotrauma.Networking.NetEntityEventManager
---@field MaxEventBufferLength integer
--- Default hash to mark that the event is not associated with any plugin content package. There might be a very low chance that a plugin content package hash is the same as this value. However, it's so unlikely to happen that there are lengthy discussions on the internet about if it's even possible since not even an empty file will result in this hash. And the nature of hashes prevents finding concrete proof about it since they are designed to be irreversible and have mitigations against brute force attacks. Even if we are truncating the 128-bit MD5 hash to 32 bits, the chance of a collision is still astronomically low. A quick look on the internet shows that the lowest MD5 hash that I could find was found in 2016 by Jiyong Youn and has 14 leading zeros, which is still very far from 32 leading zeros. https://web.archive.org/web/20171201071711/http://www.crysys.hu/hashgame/allrecord.php Besides, hash collisions is something that high security researchers and cryptographers should worry about. Not game developers. :D
---@field VanillaEventHash integer
CS.Barotrauma.Networking.NetEntityEventManager = {}

---@protected
---@param entity CS.Barotrauma.Networking.INetSerializable
---@return boolean
function CS.Barotrauma.Networking.NetEntityEventManager.ValidateEntity(entity) end

---@protected
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param eventsToSync CS.Barotrauma.Networking.NetEntityEvent[]
---@param recipient CS.Barotrauma.Networking.Client
---@return nil
---@return CS.Barotrauma.Networking.NetEntityEvent[]
function CS.Barotrauma.Networking.NetEntityEventManager.Write(msg, eventsToSync, recipient) end

---@protected
---@param buffer CS.Barotrauma.Networking.IWriteMessage
---@param entityEvent CS.Barotrauma.Networking.NetEntityEvent
---@param recipient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.NetEntityEventManager.WriteEvent(buffer, entityEvent, recipient) end

---@class CS.Barotrauma.Networking.NetStats
---@field private graphs CS.Barotrauma.Graph[]
---@field private largestReceivedPacketHeader CS.Barotrauma.Networking.ServerPacketHeader
--- Largest message received from the server (after decompression).
---@field private largestReceivedPacketSize integer
--- Largest message sent to the server, before and after compression.
---@field private largestSentPacketCompressedSize integer
---@field private largestSentPacketHeader CS.Barotrauma.Networking.ClientPacketHeader
--- Largest message sent to the server, before and after compression.
---@field private largestSentPacketSize integer
---@field private lastValue number[]
---@field private totalValue number[]
---@field private updateTimer number
---@field private UpdateInterval number
---@overload fun(): CS.Barotrauma.Networking.NetStats
CS.Barotrauma.Networking.NetStats = {}

---@param statType CS.Barotrauma.Networking.NetStats.NetStatType
---@param value number
function CS.Barotrauma.Networking.NetStats.AddValue(statType, value) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Networking.NetStats.Draw(spriteBatch, rect) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.NetStats.RegisterReceivedPacket(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param sentBytes integer
function CS.Barotrauma.Networking.NetStats.RegisterSentPacket(msg, sentBytes) end

---@param deltaTime number
function CS.Barotrauma.Networking.NetStats.Update(deltaTime) end

---@enum CS.Barotrauma.Networking.NetStats.NetStatType
CS.Barotrauma.Networking.NetStats.NetStatType = {
    SentBytes = 0,
    ReceivedBytes = 1,
    ResentMessages = 2,
}

---@class CS.Barotrauma.Networking.NetworkConnection
---@field AccountInfo CS.Barotrauma.Networking.AccountInfo
---@field Language CS.Barotrauma.LanguageIdentifier
---@field TimeoutThresholdInGame number
---@field TimeoutThresholdNotInGame number
---@field Endpoint CS.Barotrauma.Networking.Endpoint
---@field Status CS.Barotrauma.Networking.NetworkConnectionStatus
CS.Barotrauma.Networking.NetworkConnection = {}

--- Similar to EndpointMatches but ignores port on LidgrenEndpoint
---@param other CS.Barotrauma.Networking.NetworkConnection
---@return boolean
function CS.Barotrauma.Networking.NetworkConnection.AddressMatches(other) end

---@param endPoint CS.Barotrauma.Networking.Endpoint
---@return boolean
function CS.Barotrauma.Networking.NetworkConnection.EndpointMatches(endPoint) end

---@param newInfo CS.Barotrauma.Networking.AccountInfo
function CS.Barotrauma.Networking.NetworkConnection.SetAccountInfo(newInfo) end

---@return string
function CS.Barotrauma.Networking.NetworkConnection.ToString() end

---@enum CS.Barotrauma.Networking.NetworkConnectionStatus
CS.Barotrauma.Networking.NetworkConnectionStatus = {
    Connected = 1,
    Disconnected = 2,
}

---@class CS.Barotrauma.Networking.NetworkMember
---@field ConnectedClients fun(): CS.Barotrauma.Networking.Client
---@field GameStarted boolean
---@field IsClient boolean
---@field IsServer boolean
---@field KarmaManager CS.Barotrauma.KarmaManager
---@field LastClientListUpdateID integer
---@field RespawnManager CS.Barotrauma.Networking.RespawnManager
---@field ServerSettings CS.Barotrauma.Networking.ServerSettings
---@field UpdateInterval CS.System.TimeSpan
---@field Voting CS.Barotrauma.Voting
---@field ShowNetStats boolean
---@field SimulatedDuplicatesChance number
---@field SimulatedLoss number
---@field SimulatedMinimumLatency number
---@field SimulatedRandomLatency number
---@field protected updateTimer CS.System.DateTime
---@field protected MaxSubNameLengthInErrorMessages integer
CS.Barotrauma.Networking.NetworkMember = {}

---@param message CS.Barotrauma.Networking.ChatMessage
---@overload fun(message: string, type: CS.Barotrauma.Networking.ChatMessageType, senderName?: string, senderClient: CS.Barotrauma.Networking.Client, senderEntity: CS.Barotrauma.Entity, changeType?: CS.Barotrauma.Networking.PlayerConnectionChangeType, textColor: (CS.Microsoft.Xna.Framework.Color | nil))
function CS.Barotrauma.Networking.NetworkMember.AddChatMessage(message) end

---@param kickedName string
---@param reason string
---@param duration CS.System.TimeSpan | nil
function CS.Barotrauma.Networking.NetworkMember.BanPlayer(kickedName, reason, duration) end

---@param client CS.Barotrauma.Networking.Client
---@param name string
---@return string
function CS.Barotrauma.Networking.NetworkMember.ClientLogName(client, name) end

---@package
---@param entity CS.Barotrauma.Networking.INetSerializable
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
---@param pluginContentPackageHash CS.Barotrauma.Option<integer>
function CS.Barotrauma.Networking.NetworkMember.CreateEntityEvent(entity, extraData, pluginContentPackageHash) end

--- Check if the two version are compatible (= if they can play together in multiplayer).
---@param myVersion CS.System.Version
---@param remoteVersion CS.System.Version
---@return boolean
function CS.Barotrauma.Networking.NetworkMember.IsCompatible(myVersion, remoteVersion) end

---@param kickedName string
---@param reason string
function CS.Barotrauma.Networking.NetworkMember.KickPlayer(kickedName, reason) end

---@param playerName string
---@overload fun(endpoint: CS.Barotrauma.Networking.Endpoint)
function CS.Barotrauma.Networking.NetworkMember.UnbanPlayer(playerName) end

---@class CS.Barotrauma.Networking.OrderChatMessage: CS.Barotrauma.Networking.ChatMessage
---@field IsNewOrder boolean
---@field OrderOption CS.Barotrauma.Identifier
---@field OrderPriority integer
---@field TargetEntity CS.Barotrauma.ISpatialEntity
--- Used when the order targets a wall
---@field WallSectionIndex integer | nil
---@field Order CS.Barotrauma.Order
---@field TargetCharacter CS.Barotrauma.Character
---@overload fun(order: CS.Barotrauma.Order, targetCharacter: CS.Barotrauma.Character, sender: CS.Barotrauma.Character, isNewOrder?: boolean): CS.Barotrauma.Networking.OrderChatMessage
---@overload fun(order: CS.Barotrauma.Order, text: string, targetCharacter: CS.Barotrauma.Character, sender: CS.Barotrauma.Entity, isNewOrder?: boolean): CS.Barotrauma.Networking.OrderChatMessage
CS.Barotrauma.Networking.OrderChatMessage = {}

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@return nil
---@return userdata
function CS.Barotrauma.Networking.OrderChatMessage.ClientWrite(msg) end

---@param entity CS.Barotrauma.Entity
---@return string
function CS.Barotrauma.Networking.OrderChatMessage.NameFromEntityOrNull(entity) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@return CS.Barotrauma.Networking.OrderChatMessage.OrderMessageInfo
function CS.Barotrauma.Networking.OrderChatMessage.ReadOrder(msg) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@overload fun(msg: CS.Barotrauma.Networking.IWriteMessage, order: CS.Barotrauma.Order, targetCharacter: CS.Barotrauma.Entity, isNewOrder: boolean)
function CS.Barotrauma.Networking.OrderChatMessage.WriteOrder(msg) end

---@class CS.Barotrauma.Networking.OrderChatMessage.OrderMessageInfo
---@field IsNewOrder boolean
---@field OrderIdentifier CS.Barotrauma.Identifier
---@field OrderOption CS.Barotrauma.Identifier
---@field OrderOptionIndex integer | nil
---@field OrderPrefab CS.Barotrauma.OrderPrefab
---@field Priority integer
---@field TargetCharacter CS.Barotrauma.Character
---@field TargetEntity CS.Barotrauma.Entity
---@field TargetPosition CS.Barotrauma.OrderTarget
---@field TargetType CS.Barotrauma.Order.OrderTargetType
---@field WallSectionIndex integer | nil
---@overload fun(orderIdentifier: CS.Barotrauma.Identifier, orderOption: CS.Barotrauma.Identifier, orderOptionIndex: (integer | nil), targetCharacter: CS.Barotrauma.Character, targetType: CS.Barotrauma.Order.OrderTargetType, targetEntity: CS.Barotrauma.Entity, targetPosition: CS.Barotrauma.OrderTarget, wallSectionIndex: (integer | nil), orderPriority: integer, isNewOrder: boolean): CS.Barotrauma.Networking.OrderChatMessage.OrderMessageInfo
CS.Barotrauma.Networking.OrderChatMessage.OrderMessageInfo = {}

---@class CS.Barotrauma.Networking.P2PAddress: CS.Barotrauma.Networking.Address
CS.Barotrauma.Networking.P2PAddress = {}

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.P2PAddress>
function CS.Barotrauma.Networking.P2PAddress.Parse(str) end

---@class CS.Barotrauma.Networking.P2PClientPeer: CS.Barotrauma.Networking.ClientPeer<CS.Barotrauma.Networking.P2PEndpoint>
---@field private defragmenter CS.Barotrauma.Networking.MessageDefragmenter
---@field private fragmenter CS.Barotrauma.Networking.MessageFragmenter
---@field private heartbeatTimer number
---@field private incomingDataMessages CS.Barotrauma.Networking.IReadMessage[]
---@field private incomingInitializationMessages CS.Barotrauma.Networking.ClientPeer.IncomingInitializationMessage[]
---@field private receivedBytes integer
---@field private sentBytes integer
---@field private socket CS.Barotrauma.Networking.P2PSocket
---@field private timeout number
---@overload fun(allEndpoints: CS.Barotrauma.Networking.P2PEndpoint[], callbacks: CS.Barotrauma.Networking.ClientPeer.Callbacks): CS.Barotrauma.Networking.P2PClientPeer
CS.Barotrauma.Networking.P2PClientPeer = {}

---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2PClientPeer.Close(peerDisconnectPacket) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.Networking.P2PClientPeer.ForwardToRemotePeer(msg, deliveryMethod) end

---@protected
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.P2PClientPeer.GetAccountId() end

---@private
---@param allEndpoints CS.Barotrauma.Networking.P2PEndpoint[]
---@return CS.Barotrauma.Networking.P2PEndpoint
function CS.Barotrauma.Networking.P2PClientPeer.GetPrimaryEndpoint(allEndpoints) end

---@private
---@param remoteEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2PClientPeer.OnConnectionClosed(remoteEndpoint, peerDisconnectPacket) end

---@private
---@param endpoint CS.Barotrauma.Networking.P2PEndpoint
---@param shouldBan boolean
function CS.Barotrauma.Networking.P2PClientPeer.OnExcessivePackets(endpoint, shouldBan) end

---@private
---@param remoteEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@return boolean
function CS.Barotrauma.Networking.P2PClientPeer.OnIncomingConnection(remoteEndpoint) end

---@private
---@param senderEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2PClientPeer.OnP2PData(senderEndpoint, inc) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? boolean
function CS.Barotrauma.Networking.P2PClientPeer.Send(msg, deliveryMethod, compressPastThreshold) end

---@protected
---@param headers CS.Barotrauma.Networking.PeerPacketHeaders
---@param body CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.P2PClientPeer.SendMsgInternal(headers, body) end

---@param password string
function CS.Barotrauma.Networking.P2PClientPeer.SendPassword(password) end

function CS.Barotrauma.Networking.P2PClientPeer.Start() end

---@param deltaTime number
function CS.Barotrauma.Networking.P2PClientPeer.Update(deltaTime) end

---@class CS.Barotrauma.Networking.P2PConnection: CS.Barotrauma.Networking.NetworkConnection<CS.Barotrauma.Networking.P2PEndpoint>
---@field Timeout number
CS.Barotrauma.Networking.P2PConnection = {}

---@param deltaTime number
function CS.Barotrauma.Networking.P2PConnection.Decay(deltaTime) end

function CS.Barotrauma.Networking.P2PConnection.Heartbeat() end

---@class CS.Barotrauma.Networking.P2PEndpoint: CS.Barotrauma.Networking.Endpoint
CS.Barotrauma.Networking.P2PEndpoint = {}

---@return CS.Barotrauma.Networking.P2PConnection
function CS.Barotrauma.Networking.P2PEndpoint.MakeConnectionFromEndpoint() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.P2PEndpoint>
function CS.Barotrauma.Networking.P2PEndpoint.Parse(str) end

---@class CS.Barotrauma.Networking.P2POwnerPeer: CS.Barotrauma.Networking.ClientPeer<CS.Barotrauma.Networking.PipeEndpoint>
---@field private authenticators table<CS.Barotrauma.Networking.AuthenticationTicketKind, CS.Barotrauma.Networking.Authenticator>
---@field private receivedBytes integer
---@field private remotePeers CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer[]
---@field private selfAccountInfo CS.Barotrauma.Networking.AccountInfo
---@field private selfPrimaryEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@field private sentBytes integer
---@field private socket CS.Barotrauma.Networking.P2PSocket
---@overload fun(callbacks: CS.Barotrauma.Networking.ClientPeer.Callbacks, ownerKey: integer, allEndpoints: CS.Barotrauma.Networking.P2PEndpoint[]): CS.Barotrauma.Networking.P2POwnerPeer
CS.Barotrauma.Networking.P2POwnerPeer = {}

---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2POwnerPeer.Close(peerDisconnectPacket) end

---@private
---@param peer CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2POwnerPeer.CommunicateDisconnectToRemotePeer(peer, peerDisconnectPacket) end

---@private
---@param peer CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2POwnerPeer.CommunicatePeerDisconnectToServerProcess(peer, peerDisconnectPacket) end

---@private
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param recipient CS.Barotrauma.Networking.P2PEndpoint
---@param outMsg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.P2POwnerPeer.ForwardToRemotePeer(deliveryMethod, recipient, outMsg) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.P2POwnerPeer.ForwardToServerProcess(msg) end

---@protected
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.P2POwnerPeer.GetAccountId() end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@return integer[]
function CS.Barotrauma.Networking.P2POwnerPeer.GetRemainingBytes(msg) end

---@private
---@param peerPacketHeaders CS.Barotrauma.Networking.PeerPacketHeaders
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2POwnerPeer.HandleMessageForOwner(peerPacketHeaders, inc) end

---@private
---@param peerPacketHeaders CS.Barotrauma.Networking.PeerPacketHeaders
---@param recipientEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2POwnerPeer.HandleMessageForRemotePeer(peerPacketHeaders, recipientEndpoint, inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2POwnerPeer.HandleServerMessage(inc) end

---@private
---@param remoteEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@param disconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2POwnerPeer.OnConnectionClosed(remoteEndpoint, disconnectPacket) end

---@private
---@param endpoint CS.Barotrauma.Networking.P2PEndpoint
---@param shouldBan boolean
function CS.Barotrauma.Networking.P2POwnerPeer.OnExcessivePackets(endpoint, shouldBan) end

---@private
---@param remoteEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@return boolean
function CS.Barotrauma.Networking.P2POwnerPeer.OnIncomingConnection(remoteEndpoint) end

---@private
---@param senderEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2POwnerPeer.OnP2PData(senderEndpoint, inc) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? boolean
function CS.Barotrauma.Networking.P2POwnerPeer.Send(msg, deliveryMethod, compressPastThreshold) end

---@protected
---@param headers CS.Barotrauma.Networking.PeerPacketHeaders
---@param body CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.P2POwnerPeer.SendMsgInternal(headers, body) end

---@param password string
function CS.Barotrauma.Networking.P2POwnerPeer.SendPassword(password) end

function CS.Barotrauma.Networking.P2POwnerPeer.Start() end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param remotePeer CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer
function CS.Barotrauma.Networking.P2POwnerPeer.StartAuthTask(inc, remotePeer) end

---@param deltaTime number
function CS.Barotrauma.Networking.P2POwnerPeer.Update(deltaTime) end

---@class CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer
---@field AccountInfo CS.Barotrauma.Networking.AccountInfo
---@field AuthStatus CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.AuthenticationStatus
---@field Endpoint CS.Barotrauma.Networking.P2PEndpoint
---@field PendingDisconnect CS.Barotrauma.Option<CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo>
---@field UnauthedMessages CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage[]
---@overload fun(endpoint: CS.Barotrauma.Networking.P2PEndpoint): CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer
CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer = {}

---@enum CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.AuthenticationStatus
CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.AuthenticationStatus = {
    NotAuthenticated = 0,
    AuthenticationPending = 1,
    SuccessfullyAuthenticated = 2,
}

---@class CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo
---@field Packet CS.Barotrauma.Networking.PeerDisconnectPacket
---@field TimeToGiveUp number
---@overload fun(TimeToGiveUp: number, Packet: CS.Barotrauma.Networking.PeerDisconnectPacket): CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo
CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo = {}

---@class CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage
---@field Bytes integer[]
---@field LengthBytes integer
---@overload fun(Bytes: integer[], LengthBytes: integer): CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage
CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage = {}

---@class CS.Barotrauma.Networking.P2PSocket
---@field Type CS.Barotrauma.Networking.P2PSocket.OwnerOrClient
---@field protected callbacks CS.Barotrauma.Networking.P2PSocket.Callbacks
---@field dosProtection CS.Barotrauma.P2POwnerDoSProtection
CS.Barotrauma.Networking.P2PSocket = {}

---@param endpoint CS.Barotrauma.Networking.P2PEndpoint
function CS.Barotrauma.Networking.P2PSocket.CloseConnection(endpoint) end

function CS.Barotrauma.Networking.P2PSocket.Dispose() end

function CS.Barotrauma.Networking.P2PSocket.ProcessIncomingMessages() end

---@param endpoint CS.Barotrauma.Networking.P2PEndpoint
---@param outMsg CS.Barotrauma.Networking.IWriteMessage
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@return boolean
function CS.Barotrauma.Networking.P2PSocket.SendMessage(endpoint, outMsg, deliveryMethod) end

---@class CS.Barotrauma.Networking.P2PSocket.Callbacks
---@field OnConnectionClosed fun(arg1: CS.Barotrauma.Networking.P2PEndpoint, arg2: CS.Barotrauma.Networking.PeerDisconnectPacket)
---@field OnData fun(arg1: CS.Barotrauma.Networking.P2PEndpoint, arg2: CS.Barotrauma.Networking.IReadMessage)
---@field OnExcessivePackets fun(endpoint: CS.Barotrauma.Networking.P2PEndpoint, shouldBan: boolean)
---@field OnIncomingConnection fun(obj: CS.Barotrauma.Networking.P2PEndpoint): boolean
---@overload fun(OnIncomingConnection: (fun(obj: CS.Barotrauma.Networking.P2PEndpoint): boolean), OnConnectionClosed: (fun(arg1: CS.Barotrauma.Networking.P2PEndpoint, arg2: CS.Barotrauma.Networking.PeerDisconnectPacket)), OnExcessivePackets: (fun(endpoint: CS.Barotrauma.Networking.P2PEndpoint, shouldBan: boolean)), OnData: (fun(arg1: CS.Barotrauma.Networking.P2PEndpoint, arg2: CS.Barotrauma.Networking.IReadMessage))): CS.Barotrauma.Networking.P2PSocket.Callbacks
CS.Barotrauma.Networking.P2PSocket.Callbacks = {}

---@enum CS.Barotrauma.Networking.P2PSocket.OwnerOrClient
CS.Barotrauma.Networking.P2PSocket.OwnerOrClient = {
    Client = 0,
    Owner = 1,
}

---@enum CS.Barotrauma.Networking.PacketHeader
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

---@class CS.Barotrauma.Networking.PeerDisconnectPacket
---@field ConnectionChangeType CS.Barotrauma.Networking.PlayerConnectionChangeType
---@field IsEventSyncError boolean
---@field private MsgWithReason CS.Barotrauma.LocalizedString
---@field PopupMessage CS.Barotrauma.LocalizedString
---@field ReconnectMessage CS.Barotrauma.LocalizedString
---@field private ServerMessage CS.Barotrauma.LocalizedString
---@field ShouldAttemptReconnect boolean
---@field ShouldCreateAnalyticsEvent boolean
---@field AdditionalInformation string
---@field DisconnectReason CS.Barotrauma.Networking.DisconnectReason
---@overload fun(disconnectReason: CS.Barotrauma.Networking.DisconnectReason, additionalInformation?: string): CS.Barotrauma.Networking.PeerDisconnectPacket
CS.Barotrauma.Networking.PeerDisconnectPacket = {}

---@param msg string
---@return CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.Banned(msg) end

---@param name string
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Networking.PeerDisconnectPacket.ChatMessage(name) end

---@param customMessage string
---@return CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.Custom(customMessage) end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.PeerDisconnectPacket>
function CS.Barotrauma.Networking.PeerDisconnectPacket.FromLidgrenStringRepresentation(str) end

---@return CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.InvalidVersion() end

---@param msg string
---@return CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.Kicked(msg) end

---@param error CS.Steamworks.BeginAuthResult
---@return CS.Barotrauma.Networking.PeerDisconnectPacket
---@overload fun(error: CS.Steamworks.AuthResponse): CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.SteamAuthError(error) end

---@param error CS.Steamworks.P2PSessionError
---@return CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.SteamP2PError(error) end

--- This exists because Lidgren doesn't readily support sending anything other than a string through a disconnect packet, so this thing needs a sufficiently nasty string representation that can be decoded with some certainty that it won't get mangled by user input.
---@return string
function CS.Barotrauma.Networking.PeerDisconnectPacket.ToLidgrenStringRepresentation() end

---@param disconnectReason CS.Barotrauma.Networking.DisconnectReason
---@return CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.WithReason(disconnectReason) end

---@class CS.Barotrauma.Networking.PeerPacketHeaders
---@field DeliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@field Initialization CS.Barotrauma.Networking.ConnectionInitialization | nil
---@field PacketHeader CS.Barotrauma.Networking.PacketHeader
---@overload fun(): CS.Barotrauma.Networking.PeerPacketHeaders
CS.Barotrauma.Networking.PeerPacketHeaders = {}

---@return nil
---@return CS.Barotrauma.Networking.DeliveryMethod
---@return CS.Barotrauma.Networking.PacketHeader
---@return CS.Barotrauma.Networking.ConnectionInitialization | nil
function CS.Barotrauma.Networking.PeerPacketHeaders.Deconstruct() end

---@class CS.Barotrauma.Networking.PeerPacketMessage
---@field Length integer
---@field Buffer integer[]
---@operator len: integer
---@overload fun(): CS.Barotrauma.Networking.PeerPacketMessage
CS.Barotrauma.Networking.PeerPacketMessage = {}

---@param isCompressed boolean
---@param conn CS.Barotrauma.Networking.NetworkConnection
---@return CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.PeerPacketMessage.GetReadMessage(isCompressed, conn) end

---@return CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.PeerPacketMessage.GetReadMessageUncompressed() end

---@class CS.Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler
---@field private action fun(obj: CS.Steamworks.Data.Lobby)
---@overload fun(action: (fun(obj: CS.Steamworks.Data.Lobby))): CS.Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler
CS.Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler = {}

function CS.Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler.Dispose() end

---@class CS.Barotrauma.Networking.PipeAddress: CS.Barotrauma.Networking.Address
---@field IsLocalHost boolean
---@field StringRepresentation string
---@overload fun(): CS.Barotrauma.Networking.PipeAddress
CS.Barotrauma.Networking.PipeAddress = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.PipeAddress.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.PipeAddress.GetHashCode() end

---@class CS.Barotrauma.Networking.PipeConnection: CS.Barotrauma.Networking.NetworkConnection<CS.Barotrauma.Networking.PipeEndpoint>
---@overload fun(accountId: CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>): CS.Barotrauma.Networking.PipeConnection
CS.Barotrauma.Networking.PipeConnection = {}

---@param other CS.Barotrauma.Networking.NetworkConnection
---@return boolean
function CS.Barotrauma.Networking.PipeConnection.AddressMatches(other) end

---@class CS.Barotrauma.Networking.PipeEndpoint: CS.Barotrauma.Networking.Endpoint
---@field ServerTypeString CS.Barotrauma.LocalizedString
---@field StringRepresentation string
---@overload fun(): CS.Barotrauma.Networking.PipeEndpoint
CS.Barotrauma.Networking.PipeEndpoint = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.PipeEndpoint.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.PipeEndpoint.GetHashCode() end

---@enum CS.Barotrauma.Networking.PlayStyle
CS.Barotrauma.Networking.PlayStyle = {
    Serious = 0,
    Casual = 1,
    Roleplay = 2,
    Rampage = 3,
    SomethingDifferent = 4,
}

---@enum CS.Barotrauma.Networking.PlayerConnectionChangeType
CS.Barotrauma.Networking.PlayerConnectionChangeType = {
    None = 0,
    Joined = 1,
    Kicked = 2,
    Disconnected = 3,
    Banned = 4,
}

---@class CS.Barotrauma.Networking.ReadOnlyMessage
---@field BitPosition integer
---@field Buffer integer[]
---@field BytePosition integer
--- How long it took to decompress the message (zero if it wasn't compressed). Decompression happens before the message is passed on to be processed, so the server uses this to include it in the DoS protection measurements.
---@field DecompressionTime CS.System.TimeSpan
---@field LengthBits integer
---@field LengthBytes integer
---@field Sender CS.Barotrauma.Networking.NetworkConnection
---@field private lengthBits integer
---@field private seekPos integer
---@overload fun(inBuf: integer[], isCompressed: boolean, startPos: integer, byteLength: integer, sender: CS.Barotrauma.Networking.NetworkConnection): CS.Barotrauma.Networking.ReadOnlyMessage
CS.Barotrauma.Networking.ReadOnlyMessage = {}

---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.PeekByte() end

---@return boolean
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadBoolean() end

---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadByte() end

---@param numberOfBytes integer
---@return integer[]
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadBytes(numberOfBytes) end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadColorR8G8B8() end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadColorR8G8B8A8() end

---@return number
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadDouble() end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadIdentifier() end

---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadInt16() end

---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadInt32() end

---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadInt64() end

function CS.Barotrauma.Networking.ReadOnlyMessage.ReadPadBits() end

---@param min integer
---@param max integer
---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadRangedInteger(min, max) end

---@param min number
---@param max number
---@param bitCount integer
---@return number
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadRangedSingle(min, max, bitCount) end

---@return number
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadSingle() end

---@return string
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadString() end

---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadUInt16() end

---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadUInt32() end

---@return string
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadUInt64() end

---@return integer
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadVariableUInt32() end

---@class CS.Barotrauma.Networking.ReadWriteMessage
---@field BitPosition integer
---@field Buffer integer[]
---@field BytePosition integer
---@field LengthBits integer
---@field LengthBytes integer
---@field Sender CS.Barotrauma.Networking.NetworkConnection
---@field private buf integer[]
---@field private lengthBits integer
---@field private seekPos integer
---@overload fun(): CS.Barotrauma.Networking.ReadWriteMessage
---@overload fun(b: integer[], bitPos: integer, lBits: integer, copyBuf: boolean): CS.Barotrauma.Networking.ReadWriteMessage
CS.Barotrauma.Networking.ReadWriteMessage = {}

---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.PeekByte() end

---@param compressPastThreshold boolean
---@return integer[]
---@return boolean
---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.PrepareForSending(compressPastThreshold) end

---@return boolean
function CS.Barotrauma.Networking.ReadWriteMessage.ReadBoolean() end

---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.ReadByte() end

---@param numberOfBytes integer
---@return integer[]
function CS.Barotrauma.Networking.ReadWriteMessage.ReadBytes(numberOfBytes) end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadWriteMessage.ReadColorR8G8B8() end

---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadWriteMessage.ReadColorR8G8B8A8() end

---@return number
function CS.Barotrauma.Networking.ReadWriteMessage.ReadDouble() end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.ReadWriteMessage.ReadIdentifier() end

---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.ReadInt16() end

---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.ReadInt32() end

---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.ReadInt64() end

function CS.Barotrauma.Networking.ReadWriteMessage.ReadPadBits() end

---@param min integer
---@param max integer
---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.ReadRangedInteger(min, max) end

---@param min number
---@param max number
---@param bitCount integer
---@return number
function CS.Barotrauma.Networking.ReadWriteMessage.ReadRangedSingle(min, max, bitCount) end

---@return number
function CS.Barotrauma.Networking.ReadWriteMessage.ReadSingle() end

---@return string
function CS.Barotrauma.Networking.ReadWriteMessage.ReadString() end

---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.ReadUInt16() end

---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.ReadUInt32() end

---@return string
function CS.Barotrauma.Networking.ReadWriteMessage.ReadUInt64() end

---@return integer
function CS.Barotrauma.Networking.ReadWriteMessage.ReadVariableUInt32() end

---@param val boolean
function CS.Barotrauma.Networking.ReadWriteMessage.WriteBoolean(val) end

---@param val integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteByte(val) end

---@param val integer[]
---@param startPos integer
---@param length integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteBytes(val, startPos, length) end

---@param val CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadWriteMessage.WriteColorR8G8B8(val) end

---@param val CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadWriteMessage.WriteColorR8G8B8A8(val) end

---@param val number
function CS.Barotrauma.Networking.ReadWriteMessage.WriteDouble(val) end

---@param val CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.ReadWriteMessage.WriteIdentifier(val) end

---@param val integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteInt16(val) end

---@param val integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteInt32(val) end

---@param val integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteInt64(val) end

function CS.Barotrauma.Networking.ReadWriteMessage.WritePadBits() end

---@param val integer
---@param min integer
---@param max integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteRangedInteger(val, min, max) end

---@param val number
---@param min number
---@param max number
---@param bitCount integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteRangedSingle(val, min, max, bitCount) end

---@param val number
function CS.Barotrauma.Networking.ReadWriteMessage.WriteSingle(val) end

---@param val string
function CS.Barotrauma.Networking.ReadWriteMessage.WriteString(val) end

---@param val integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteUInt16(val) end

---@param val integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteUInt32(val) end

---@param val string
function CS.Barotrauma.Networking.ReadWriteMessage.WriteUInt64(val) end

---@param val integer
function CS.Barotrauma.Networking.ReadWriteMessage.WriteVariableUInt32(val) end

---@class CS.Barotrauma.Networking.RespawnManager: CS.Barotrauma.Entity
---@field CurrentState CS.Barotrauma.Networking.RespawnManager.State
---@field ForceSpawnInMainSub boolean
---@field PendingRespawnCount integer
---@field RequiredRespawnCount integer
---@field RespawnCountdownStarted boolean
---@field RespawnShuttles fun(): CS.Barotrauma.Submarine
---@field RespawnTime CS.System.DateTime
---@field ReturnCountdownStarted boolean
---@field ReturnTime CS.System.DateTime
--- How much skills drop towards the job's default skill levels when dying
---@field SkillLossPercentageOnDeath number
--- How much more the skills drop towards the job's default skill levels when dying, in addition to SkillLossPercentageOnDeath, if the player chooses to respawn in the middle of the round
---@field SkillLossPercentageOnImmediateRespawn number
---@field UseDeathPrompt boolean
---@field UsingShuttle boolean
---@field private lastShuttleLeavingWarningTime CS.System.DateTime
---@field private maxTransportTime number
---@field private networkMember CS.Barotrauma.Networking.NetworkMember
---@field private respawnContainers table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Items.Components.ItemContainer[]>
---@field private respawnShuttles table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Submarine>
---@field private shuttleDoors table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Items.Components.Door[]>
---@field private shuttleSteering table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Items.Components.Steering[]>
---@field private teamSpecificStates table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Networking.RespawnManager.TeamSpecificState>
---@field private updateReturnTimer number
---@overload fun(networkMember: CS.Barotrauma.Networking.NetworkMember, shuttleInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.Networking.RespawnManager
CS.Barotrauma.Networking.RespawnManager = {}

---@param team CS.Barotrauma.CharacterTeamType
---@return boolean
function CS.Barotrauma.Networking.RespawnManager.CanRespawnAgain(team) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Networking.RespawnManager.ClientEventRead(msg, sendingTime) end

---@param respawnShuttle CS.Barotrauma.Submarine
---@param mainSub CS.Barotrauma.Submarine
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Networking.RespawnManager.FindSpawnPos(respawnShuttle, mainSub) end

---@private
---@param respawnShuttle CS.Barotrauma.Submarine
---@param minWidth number
---@param minHeight number
---@param minDistFromSubs number
---@param minDistFromCharacters number
---@return CS.Barotrauma.Level.InterestingPosition[]
function CS.Barotrauma.Networking.RespawnManager.FindValidSpawnPoints(respawnShuttle, minWidth, minHeight, minDistFromSubs, minDistFromCharacters) end

function CS.Barotrauma.Networking.RespawnManager.ForceRespawn() end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@param skill CS.Barotrauma.Skill
---@param skillLossPercentage number
---@param currentSkillLevel number | nil
---@return number
function CS.Barotrauma.Networking.RespawnManager.GetReducedSkill(characterInfo, skill, skillLossPercentage, currentSkillLevel) end

---@return CS.Barotrauma.Affliction
function CS.Barotrauma.Networking.RespawnManager.GetRespawnPenaltyAffliction() end

---@return CS.Barotrauma.AfflictionPrefab
function CS.Barotrauma.Networking.RespawnManager.GetRespawnPenaltyAfflictionPrefab() end

---@private
---@param team CS.Barotrauma.CharacterTeamType
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Networking.RespawnManager.GetShuttle(team) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Networking.RespawnManager.GiveRespawnPenaltyAffliction(character) end

---@private
---@param sender CS.FarseerPhysics.Dynamics.Fixture
---@param other CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Networking.RespawnManager.OnShuttleCollision(sender, other, contact) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.ResetShuttle(teamSpecificState) end

---@param shuttlePos CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Networking.RespawnManager.RespawnCharacters(shuttlePos) end

---@private
---@param team CS.Barotrauma.CharacterTeamType
---@param bodyType CS.FarseerPhysics.BodyType
function CS.Barotrauma.Networking.RespawnManager.SetShuttleBodyType(team, bodyType) end

---@param delay? number
function CS.Barotrauma.Networking.RespawnManager.ShowDeathPromptIfNeeded(delay) end

---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.Update(deltaTime) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.UpdateReturning(teamSpecificState, deltaTime) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.UpdateTransporting(teamSpecificState, deltaTime) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.UpdateTransportingProjSpecific(teamSpecificState, deltaTime) end

---@enum CS.Barotrauma.Networking.RespawnManager.State
CS.Barotrauma.Networking.RespawnManager.State = {
    Waiting = 0,
    Transporting = 1,
    Returning = 2,
}

---@class CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@field CurrentState CS.Barotrauma.Networking.RespawnManager.State
---@field DespawnTime CS.System.DateTime
---@field PendingRespawnCount integer
---@field PrevPendingRespawnCount integer
---@field PrevRequiredRespawnCount integer
---@field RequiredRespawnCount integer
---@field RespawnCountdownStarted boolean
---@field RespawnItems CS.Barotrauma.Item[]
---@field RespawnTime CS.System.DateTime
---@field RespawnedCharacters CS.Barotrauma.Character[]
---@field ReturnCountdownStarted boolean
---@field ReturnTime CS.System.DateTime
---@field State CS.Barotrauma.Networking.RespawnManager.State
---@field TeamID CS.Barotrauma.CharacterTeamType
---@overload fun(teamID: CS.Barotrauma.CharacterTeamType): CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
CS.Barotrauma.Networking.RespawnManager.TeamSpecificState = {}

---@enum CS.Barotrauma.Networking.RespawnMode
CS.Barotrauma.Networking.RespawnMode = {
    None = 0,
    MidRound = 1,
    BetweenRounds = 2,
    Permadeath = 3,
}

---@class CS.Barotrauma.Networking.Segment<T>
---@field Identifier T
---@field Pointer integer
---@overload fun(Identifier: T, Pointer: integer): CS.Barotrauma.Networking.Segment<T>
CS.Barotrauma.Networking.Segment = {}

---@enum CS.Barotrauma.Networking.SegmentTableReader.BreakSegmentReading
CS.Barotrauma.Networking.SegmentTableReader.BreakSegmentReading = {
    No = 0,
    Yes = 1,
}

---@deprecated
---@class CS.Barotrauma.Networking.SegmentTableWriter<T>
---@field PointerLocation integer
---@field private message CS.Barotrauma.Networking.IWriteMessage
---@field private segments CS.Barotrauma.Networking.Segment<T>[]
---@overload fun(message: CS.Barotrauma.Networking.IWriteMessage, pointerLocation: integer): userdata
CS.Barotrauma.Networking.SegmentTableWriter = {}

---@enum CS.Barotrauma.Networking.SelectionMode
CS.Barotrauma.Networking.SelectionMode = {
    Manual = 0,
    Random = 1,
    Vote = 2,
}

---@class CS.Barotrauma.Networking.ServerContentPackage
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field CorePackage CS.Barotrauma.CorePackage
---@field Hash CS.Barotrauma.Md5Hash
---@field InstallTime CS.System.DateTime
---@field RegularPackage CS.Barotrauma.RegularPackage
---@field CanBeDownloaded boolean
---@field HashBytes integer[]
---@field InstallTimeDiffInSeconds integer
---@field IsMandatory boolean
---@field IsVanilla boolean
---@field Name string
---@field SteamAppId string
---@field UgcId string
---@field Version string
---@field private cachedDateTime CS.System.DateTime | nil
---@field private cachedHash CS.Barotrauma.Md5Hash
---@overload fun(): CS.Barotrauma.Networking.ServerContentPackage
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, referenceTime: CS.Barotrauma.SerializableDateTime): CS.Barotrauma.Networking.ServerContentPackage
CS.Barotrauma.Networking.ServerContentPackage = {}

---@return string
function CS.Barotrauma.Networking.ServerContentPackage.GetPackageStr() end

---@class CS.Barotrauma.Networking.ServerInfo
---@field AllowRespawn boolean
---@field AllowSpectating boolean
---@field private ["Barotrauma.ISerializableEntity.Name"] string
---@field Endpoints CS.Barotrauma.Networking.Endpoint[]
---@field FriendlyFireEnabled boolean
---@field GameMode CS.Barotrauma.Identifier
---@field GameStarted boolean
---@field GameVersion CS.System.Version
---@field HasPassword boolean
---@field IsModded boolean
---@field KarmaEnabled boolean
---@field Language CS.Barotrauma.LanguageIdentifier
---@field MaxPlayers integer
---@field ModeSelectionMode CS.Barotrauma.Networking.SelectionMode
---@field NormalizedGameMode string
---@field NormalizedServerMessage string
---@field NormalizedServerName string
---@field PlayStyle CS.Barotrauma.Networking.PlayStyle
---@field PlayerCount integer
---@field SelectedSub string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field ServerMessage string
---@field ServerName string
---@field SubSelectionMode CS.Barotrauma.Networking.SelectionMode
---@field TraitorProbability number
---@field VoipEnabled boolean
---@field Checked boolean
---@field ContentPackageCount integer
---@field ContentPackages CS.Barotrauma.Networking.ServerListContentPackageInfo[]
---@field MetadataSource CS.Barotrauma.Option<CS.Barotrauma.Networking.ServerInfo.DataSource>
---@field Ping CS.Barotrauma.Option<integer>
---@field private cachedNormalizedGameMode string
---@field private cachedNormalizedMessage string
---@field private cachedNormalizedName string
---@field private gameMode CS.Barotrauma.Identifier
---@field private serverMessage string
---@field private serverName string
---@overload fun(...: CS.Barotrauma.Networking.Endpoint): CS.Barotrauma.Networking.ServerInfo
---@overload fun(endpoints: CS.Barotrauma.Networking.Endpoint[]): CS.Barotrauma.Networking.ServerInfo
CS.Barotrauma.Networking.ServerInfo = {}

---@param frame CS.Barotrauma.GUIFrame
function CS.Barotrauma.Networking.ServerInfo.CreatePreviewWindow(frame) end

---@param obj any
---@return boolean
---@overload fun(other: CS.Barotrauma.Networking.ServerInfo): boolean
function CS.Barotrauma.Networking.ServerInfo.Equals(obj) end

---@private
---@param serverName string
---@param valueGetter fun(arg: string): string
---@return CS.Barotrauma.Networking.ServerListContentPackageInfo[]
function CS.Barotrauma.Networking.ServerInfo.ExtractContentPackageInfo(serverName, valueGetter) end

---@private
---@param valueGetter fun(arg: string): string
---@return string
function CS.Barotrauma.Networking.ServerInfo.ExtractServerMessage(valueGetter) end

---@param endpoints CS.Barotrauma.Networking.Endpoint[]
---@param serverSettings CS.Barotrauma.Networking.ServerSettings
---@return CS.Barotrauma.Networking.ServerInfo
function CS.Barotrauma.Networking.ServerInfo.FromServerEndpoints(endpoints, serverSettings) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.ServerInfo>
function CS.Barotrauma.Networking.ServerInfo.FromXElement(element) end

---@return integer
function CS.Barotrauma.Networking.ServerInfo.GetHashCode() end

---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.ServerInfo.GetPlayStyleTags() end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Networking.ServerInfo.ToXElement() end

---@param valueGetter fun(arg: string): string
function CS.Barotrauma.Networking.ServerInfo.UpdateInfo(valueGetter) end

---@class CS.Barotrauma.Networking.ServerInfo.DataSource
CS.Barotrauma.Networking.ServerInfo.DataSource = {}

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.ServerInfo.DataSource>
function CS.Barotrauma.Networking.ServerInfo.DataSource.Parse(element) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Networking.ServerInfo.DataSource.Write(element) end

---@class CS.Barotrauma.Networking.ServerListContentPackageInfo
---@field Hash string
---@field Id CS.Barotrauma.Option<CS.Barotrauma.ContentPackageId>
---@field Name string
---@overload fun(pkg: CS.Barotrauma.ContentPackage): CS.Barotrauma.Networking.ServerListContentPackageInfo
---@overload fun(Name: string, Hash: string, Id: CS.Barotrauma.Option<CS.Barotrauma.ContentPackageId>): CS.Barotrauma.Networking.ServerListContentPackageInfo
CS.Barotrauma.Networking.ServerListContentPackageInfo = {}

---@param singleEntry string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.ServerListContentPackageInfo>
function CS.Barotrauma.Networking.ServerListContentPackageInfo.ParseSingleEntry(singleEntry) end

---@return string
function CS.Barotrauma.Networking.ServerListContentPackageInfo.ToString() end

---@class CS.Barotrauma.Networking.ServerLog
---@field LinesPerFile integer
---@field LogFrame CS.Barotrauma.GUIButton
---@field ServerName string
---@field private lines fun(): CS.Barotrauma.Networking.ServerLog.LogMessage
---@field private linesPerFile integer
---@field private listBox CS.Barotrauma.GUIListBox
---@field private messageColor table<CS.Barotrauma.Networking.ServerLog.MessageType, CS.Microsoft.Xna.Framework.Color>
---@field private messageTypeName table<CS.Barotrauma.Networking.ServerLog.MessageType, string>
---@field private msgFilter string
---@field private msgTypeHidden boolean[]
---@field private reverseButton CS.Barotrauma.GUIButton
---@field private reverseOrder boolean
---@field private unsavedLines fun(): CS.Barotrauma.Networking.ServerLog.LogMessage
---@field private MaxLines integer
---@field SavePath string
---@overload fun(serverName: string): CS.Barotrauma.Networking.ServerLog
CS.Barotrauma.Networking.ServerLog = {}

---@private
---@param line CS.Barotrauma.Networking.ServerLog.LogMessage
function CS.Barotrauma.Networking.ServerLog.AddLine(line) end

---@param inReverseButton CS.Barotrauma.GUIButton
---@param inListBox CS.Barotrauma.GUIListBox
---@param tickBoxContainer CS.Barotrauma.GUIComponent
---@param searchBox CS.Barotrauma.GUITextBox
function CS.Barotrauma.Networking.ServerLog.AssignLogFrame(inReverseButton, inListBox, tickBoxContainer, searchBox) end

---@param button CS.Barotrauma.GUIComponent
---@param _ any
---@return boolean
function CS.Barotrauma.Networking.ServerLog.ClearFilter(button, _) end

function CS.Barotrauma.Networking.ServerLog.CreateLogFrame() end

---@private
---@return boolean
function CS.Barotrauma.Networking.ServerLog.FilterMessages() end

---@private
---@param btn CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.Networking.ServerLog.OnReverseClicked(btn, obj) end

function CS.Barotrauma.Networking.ServerLog.Save() end

---@private
---@param reverse boolean
function CS.Barotrauma.Networking.ServerLog.SetMessageReversal(reverse) end

---@private
---@param message CS.Barotrauma.Networking.ServerLog.LogMessage
---@return boolean
function CS.Barotrauma.Networking.ServerLog.ShouldFilterMessage(message) end

---@param line string
---@param messageType CS.Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.Networking.ServerLog.WriteLine(line, messageType) end

---@class CS.Barotrauma.Networking.ServerLog.LogMessage
---@field Text CS.Barotrauma.RichString
---@field Type CS.Barotrauma.Networking.ServerLog.MessageType
---@overload fun(text: string, type: CS.Barotrauma.Networking.ServerLog.MessageType): CS.Barotrauma.Networking.ServerLog.LogMessage
CS.Barotrauma.Networking.ServerLog.LogMessage = {}

---@enum CS.Barotrauma.Networking.ServerLog.MessageType
CS.Barotrauma.Networking.ServerLog.MessageType = {
    Chat = 0,
    ItemInteraction = 1,
    Inventory = 2,
    Attack = 3,
    Spawning = 4,
    Wiring = 5,
    ServerMessage = 6,
    ConsoleUsage = 7,
    Money = 8,
    DoSProtection = 9,
    Karma = 10,
    Talent = 11,
    Traitors = 12,
    Error = 13,
}

---@enum CS.Barotrauma.Networking.ServerNetSegment
CS.Barotrauma.Networking.ServerNetSegment = {
    SyncIds = 0,
    ChatMessage = 1,
    Vote = 2,
    ClientList = 3,
    EntityPosition = 4,
    EntityEvent = 5,
    EntityEventInitial = 6,
}

---@enum CS.Barotrauma.Networking.ServerPacketHeader
CS.Barotrauma.Networking.ServerPacketHeader = {
    AUTH_RESPONSE = 0,
    AUTH_FAILURE = 1,
    UPDATE_LOBBY = 2,
    UPDATE_INGAME = 3,
    PERMISSIONS = 4,
    ACHIEVEMENT = 5,
    ACHIEVEMENT_STAT = 6,
    DEBUG_VALUES = 7,
    CAMPAIGN_SETUP_INFO = 8,
    FILE_TRANSFER = 9,
    VOICE = 10,
    VOICE_AMPLITUDE_DEBUG = 11,
    PING_REQUEST = 12,
    CLIENT_PINGS = 13,
    QUERY_STARTGAME = 14,
    WARN_STARTGAME = 15,
    CANCEL_STARTGAME = 16,
    STARTGAME = 17,
    STARTGAMEFINALIZE = 18,
    ENDGAME = 19,
    MISSION = 20,
    EVENTACTION = 21,
    TRAITOR_MESSAGE = 22,
    CREW = 23,
    MEDICAL = 24,
    CIRCUITBOX = 25,
    MONEY = 26,
    READY_CHECK = 27,
    UNLOCKRECIPE = 28,
    STORES = 29,
    STORE_CHANGES_REJECTED = 30,
    SEND_BACKUP_INDICES = 31,
    PLUGIN_SETTINGS = 32,
    PLUGIN_CUSTOM = 33,
}

---@class CS.Barotrauma.Networking.ServerSettings
---@field AllowAFK boolean
---@field AllowBotTakeoverOnPermadeath boolean
---@field AllowDisguises boolean
---@field AllowDragAndDropGive boolean
---@field AllowEndVoting boolean
---@field AllowFileTransfers boolean
---@field AllowFriendlyFire boolean
---@field AllowImmediateItemDelivery boolean
---@field AllowLinkingWifiToChat boolean
---@field AllowModDownloads boolean
---@field AllowModeVoting boolean
--- Does the server allow interacting with NPCs that offer services (e.g. stores) remotely? Can be enabled if you're using mods that allow remote interactions - disabled by default to prevent modified clients from cheating.
---@field AllowRemoteCampaignInteractions boolean
---@field AllowRewiring boolean
---@field AllowSpectating boolean
---@field AllowSubVoting boolean
---@field AllowVoteKick boolean
--- A list of int pairs that represent the ranges of UTF-16 codes allowed in client names
---@field AllowedClientNameChars CS.Barotrauma.Range<integer>[]
--- Wrapper for MissionTypes.
---@field AllowedRandomMissionTypes CS.Barotrauma.Identifier[]
---@field AutoBanTime number
---@field AutoRestart boolean
---@field AutoRestartInterval number
---@field BanAfterWrongPassword boolean
---@field BanList CS.Barotrauma.Networking.BanList
---@field Biome CS.Barotrauma.Identifier
---@field BotCount integer
---@field BotSpawnMode CS.Barotrauma.Networking.BotSpawnMode
---@field CampaignSettings CS.Barotrauma.CampaignSettings
---@field ClientPermissions CS.Barotrauma.Networking.ServerSettings.SavedClientPermission[]
--- The number of seconds a disconnected player's Character remains in the world until despawned, in permadeath mode. The Character is helpless and vulnerable, this should be short enough to avoid unintended permadeath, but also long enough to discourage disconnecting just to avoid a potential incoming permadeath.
---@field DespawnDisconnectedPermadeathTime number
---@field DestructibleOutposts boolean
---@field DisableBotConversations boolean
---@field DisallowKickVoteTime number
---@field DisembarkPointAllowance integer
---@field EnableDoSProtection boolean
---@field EndVoteRequiredRatio number
--- How long the server keeps events that everyone currently synced has received
---@field EventRemovalTime number
---@field ExtraCargo table<CS.Barotrauma.ItemPrefab, integer>
---@field GameModeIdentifier CS.Barotrauma.Identifier
---@field HasPassword boolean
---@field HiddenSubs fun(): string
---@field IronmanMode boolean
---@field IronmanModeActive boolean
---@field IsPublic boolean
---@field KarmaEnabled boolean
---@field KarmaPreset string
---@field KickAFKTime number
---@field KickVoteRequiredRatio number
--- The number of seconds a disconnected player's Character remains in the world until despawned (via "braindeath").
---@field KillDisconnectedTime number
---@field KillableNPCs boolean
---@field Language CS.Barotrauma.LanguageIdentifier
---@field LinesPerLogFile integer
---@field LockAllDefaultWires boolean
---@field LootedMoneyDestination CS.Barotrauma.Networking.LootedMoneyDestination
---@field LosMode CS.Barotrauma.LosMode
---@field MaxAutoBanTime number
---@field MaxBotCount integer
---@field MaxLagCompensation integer
---@field MaxLagCompensationSeconds number
---@field MaxPacketAmount integer
---@field MaxPasswordRetriesBeforeBan integer
---@field MaxPlayers integer
---@field MaxTransportTime number
---@field MaximumMoneyTransferRequest integer
---@field MinPercentageOfPlayersForTraitorAccusation number
---@field MinRespawnRatio number
---@field MinimumMidRoundSyncTimeout number
---@field MissionTypes string
---@field ModeSelectionMode CS.Barotrauma.Networking.SelectionMode
---@field MonsterEnabled table<CS.Barotrauma.Identifier, boolean>
---@field Name string
---@field NewCampaignDefaultSalary number
--- If a client hasn't received an event after this time, they get kicked
---@field OldEventKickTime number
--- If a client hasn't received an event that has been succesfully sent to someone within this time, they get kicked
---@field OldReceivedEventKickTime number
---@field PlayStyle CS.Barotrauma.Networking.PlayStyle
---@field PvPSpawnMonsters boolean
---@field PvPSpawnWrecks boolean
---@field PvPStunResist number
---@field PvpAutoBalanceThreshold integer
---@field PvpTeamSelectionMode CS.Barotrauma.PvpTeamSelectionMode
---@field RandomizeSeed boolean
---@field ReplaceCostPercentage number
---@field RequireAuthentication boolean
---@field RespawnInterval number
---@field RespawnMode CS.Barotrauma.Networking.RespawnMode
--- How long the server waits for the clients to get in sync after the round has started before kicking them
---@field RoundStartSyncDuration number
---@field SaveServerLogs boolean
---@field SelectedCoalitionPerks CS.Barotrauma.Identifier[]
---@field SelectedLevelDifficulty number
---@field SelectedOutpostName CS.Barotrauma.Identifier
---@field SelectedSeparatistsPerks CS.Barotrauma.Identifier[]
---@field SelectedShuttle string
---@field SelectedSubmarine string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field ServerMessageText string
---@field ServerName string
---@field ShowEnemyHealthBars CS.Barotrauma.EnemyHealthBarMode
---@field SkillLossPercentageOnDeath number
---@field SkillLossPercentageOnImmediateRespawn number
---@field StartWhenClientsReady boolean
---@field StartWhenClientsReadyRatio number
---@field SubSelectionMode CS.Barotrauma.Networking.SelectionMode
---@field TickRate integer
--- Amount of seconds before connections between the server and the clients time out (i.e. if the client fails to receive messages from the server for this amount of time or vice versa, they get disconnected). Used when a round is running.
---@field TimeoutThresholdInGame number
--- Amount of seconds before connections between the server and the clients time out (i.e. if the client fails to receive messages from the server for this amount of time or vice versa, they get disconnected). Used when a round is not currently running, i.e. in the lobby or in loading screens.
---@field TimeoutThresholdNotInGame number
---@field TrackOpponentInPvP boolean
---@field TraitorDangerLevel integer
---@field TraitorProbability number
---@field TraitorsMinPlayerCount integer
---@field UseRespawnShuttle boolean
---@field VoiceChatEnabled boolean
---@field VoteRequiredRatio number
---@field VoteTimeout number
--- The score required to win a PvP mission (if it is a mission with some scoring system, such as a deathmatch mission)
---@field WinScorePvP integer
---@field AutoRestartTimer number
---@field EnableUPnP boolean
---@field Port integer
---@field QueryPort integer
--- Have some of the properties listed in the server list changed
---@field ServerDetailsChanged boolean
---@field ServerLog CS.Barotrauma.Networking.ServerLog
---@field private allowAFK boolean
---@field private allowModeVoting boolean
---@field private allowSpectating boolean
---@field private allowSubVoting boolean
---@field private autoRestart boolean
---@field private extraCargoButton CS.Barotrauma.GUIButton
---@field private extraCargoPanel CS.Barotrauma.GUIComponent
---@field private karmaElements CS.Barotrauma.GUIComponent[]
---@field private karmaEnabled boolean
---@field private karmaPreset string
---@field private karmaPresetDD CS.Barotrauma.GUIDropDown
---@field private karmaSettingsList CS.Barotrauma.GUIListBox
---@field private maxLagCompensation integer
---@field private maxPlayers integer
---@field private modeSelectionMode CS.Barotrauma.Networking.SelectionMode
---@field private monstersEnabledButton CS.Barotrauma.GUIButton
---@field private monstersEnabledPanel CS.Barotrauma.GUIComponent
---@field private netProperties table<integer, CS.Barotrauma.Networking.ServerSettings.NetPropertyData>
---@field private password string
---@field private playstyleSelection CS.Barotrauma.Networking.PlayStyle
---@field private respawnMode CS.Barotrauma.Networking.RespawnMode
---@field private selectedLevelDifficulty number
---@field private selectedTab CS.Barotrauma.Networking.ServerSettings.SettingsTab
---@field private serverMessageText string
---@field private serverName string
---@field private settingsFrame CS.Barotrauma.GUIFrame
---@field private settingsTabs table<CS.Barotrauma.Networking.ServerSettings.SettingsTab, CS.Barotrauma.GUIComponent>
---@field private subSelectionMode CS.Barotrauma.Networking.SelectionMode
---@field private tabButtons table<CS.Barotrauma.Networking.ServerSettings.SettingsTab, CS.Barotrauma.GUIButton>
---@field private tempMonsterEnabled table<CS.Barotrauma.Identifier, boolean>
---@field private tickRate integer
---@field private traitorDangerLevel integer
---@field private traitorProbability number
---@field private traitorsMinPlayerCount integer
---@field private voiceChatEnabled boolean
---@field DefaultTickRate integer
---@field MaxExtraCargoItemTypes integer
---@field MaxExtraCargoItemsOfType integer
---@field PacketLimitDefault integer
---@field PacketLimitMax integer
---@field PacketLimitMin integer
---@field PacketLimitWarning integer
---@field PermissionPresetFile string
---@field PermissionPresetFileCustom string
---@field SettingsFile string
---@field SuppressNetworkMessages boolean
---@field private packetAmountTooltip CS.Barotrauma.LocalizedString
---@field private packetAmountTooltipWarning CS.Barotrauma.RichString
---@overload fun(networkMember: CS.Barotrauma.Networking.NetworkMember, serverName: string, port: integer, queryPort: integer, maxPlayers: integer, isPublic: boolean, enableUPnP: boolean): CS.Barotrauma.Networking.ServerSettings
CS.Barotrauma.Networking.ServerSettings = {}

function CS.Barotrauma.Networking.ServerSettings.AddToGUIUpdateList() end

---@param propertyName string
---@param component CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.AssignGUIComponent(propertyName, component) end

---@param incMsg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.ClientAdminRead(incMsg) end

---@param dataToSend CS.Barotrauma.Networking.ServerSettings.NetFlags
---@param addedMissionType CS.Barotrauma.Identifier
---@param removedMissionType CS.Barotrauma.Identifier
---@param traitorDangerLevel? integer
function CS.Barotrauma.Networking.ServerSettings.ClientAdminWrite(dataToSend, addedMissionType, removedMissionType, traitorDangerLevel) end

function CS.Barotrauma.Networking.ServerSettings.ClientAdminWritePerks() end

---@param incMsg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.ClientRead(incMsg) end

function CS.Barotrauma.Networking.ServerSettings.Close() end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateAntigriefingTab(parent) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateBanlistTab(parent) end

---@private
function CS.Barotrauma.Networking.ServerSettings.CreateChangePasswordPrompt() end

---@private
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateExtraCargoPanel() end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateGeneralTab(parent) end

---@private
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateMonstersEnabledPanel() end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateServerIdentityTab(parent) end

---@private
function CS.Barotrauma.Networking.ServerSettings.CreateSettingsFrame() end

---@private
---@param monsterEnabled fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, boolean>
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.ServerSettings.ExtractAndSortKeys(monsterEnabled) end

---@private
---@param name string
---@return CS.Barotrauma.Networking.ServerSettings.NetPropertyData
function CS.Barotrauma.Networking.ServerSettings.GetPropertyData(name) end

---@return boolean
function CS.Barotrauma.Networking.ServerSettings.HasPermissionToChangePerks() end

---@private
function CS.Barotrauma.Networking.ServerSettings.InitMonstersEnabled() end

---@private
function CS.Barotrauma.Networking.ServerSettings.InitProjSpecific() end

---@param input integer[]
---@param salt integer
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.IsPasswordCorrect(input, salt) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.ReadExtraCargo(msg) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.ReadHiddenSubs(msg) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.ReadMonsterEnabled(inc) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.ReadPerks(msg) end

---@param password integer[]
---@param salt integer
---@return integer[]
function CS.Barotrauma.Networking.ServerSettings.SaltPassword(password, salt) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.SelectSettingsTab(button, obj) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param interactable boolean
function CS.Barotrauma.Networking.ServerSettings.SetElementInteractability(parent, interactable) end

---@param password string
function CS.Barotrauma.Networking.ServerSettings.SetPassword(password) end

---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.ToggleSettingsFrame(button, obj) end

---@param setter fun(arg1: CS.Barotrauma.Identifier, arg2: any)
function CS.Barotrauma.Networking.ServerSettings.UpdateServerListInfo(setter) end

--- Ensures that there's at least one mission type selected for both co-op and PvP game modes.
---@private
---@overload fun(availableMissionClasses: (fun(): CS.System.Type))
function CS.Barotrauma.Networking.ServerSettings.ValidateMissionTypes() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.ServerSettings.WriteExtraCargo(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.ServerSettings.WriteHiddenSubs(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param monsterEnabled table<CS.Barotrauma.Identifier, boolean>
function CS.Barotrauma.Networking.ServerSettings.WriteMonsterEnabled(msg, monsterEnabled) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.ServerSettings.WritePerks(msg) end

---@enum CS.Barotrauma.Networking.ServerSettings.NetFlags
CS.Barotrauma.Networking.ServerSettings.NetFlags = {
    None = 0,
    Properties = 4,
    Misc = 8,
    LevelSeed = 16,
    HiddenSubs = 32,
}

---@class CS.Barotrauma.Networking.ServerSettings.NetPropertyData
---@field ChangedLocally boolean
---@field GUIComponentValue any
---@field Name CS.Barotrauma.Identifier
---@field Value any
---@field GUIComponent CS.Barotrauma.GUIComponent
---@field TempValue any
---@field private parentObject any
---@field private property CS.Barotrauma.SerializableProperty
---@field private typeString string
---@overload fun(parentObject: any, property: CS.Barotrauma.SerializableProperty, typeString: string): CS.Barotrauma.Networking.ServerSettings.NetPropertyData
CS.Barotrauma.Networking.ServerSettings.NetPropertyData = {}

---@param component CS.Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.AssignGUIComponent(component) end

---@param a any
---@param b any
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.PropEquals(a, b) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.Read(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param overrideValue any
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.Write(msg, overrideValue) end

---@class CS.Barotrauma.Networking.ServerSettings.SavedClientPermission
---@field AddressOrAccountId CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>
---@field Name string
---@field Permissions CS.Barotrauma.Networking.ClientPermissions
---@field package PermittedCommands fun(): CS.Barotrauma.DebugConsole.Command
---@overload fun(name: string, addressOrAccountId: CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>, permissions: CS.Barotrauma.Networking.ClientPermissions, permittedCommands: (fun(): CS.Barotrauma.DebugConsole.Command)): CS.Barotrauma.Networking.ServerSettings.SavedClientPermission
CS.Barotrauma.Networking.ServerSettings.SavedClientPermission = {}

---@enum CS.Barotrauma.Networking.ServerSettings.SettingsTab
CS.Barotrauma.Networking.ServerSettings.SettingsTab = {
    ServerIdentity = 0,
    General = 1,
    Antigriefing = 2,
    Banlist = 3,
}

---@class CS.Barotrauma.Networking.SteamId: CS.Barotrauma.Networking.AccountId
---@field StringRepresentation string
---@field Value string
---@field private steam40Prefix string
---@field private steam64Prefix string
---@field private usualAccountInstance string
---@field private usualAccountType string
---@overload fun(value: string): CS.Barotrauma.Networking.SteamId
CS.Barotrauma.Networking.SteamId = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.SteamId.Equals(obj) end

---@private
---@param id string
---@return string
function CS.Barotrauma.Networking.SteamId.ExtractAccountInstance(id) end

---@private
---@param id string
---@return string
function CS.Barotrauma.Networking.SteamId.ExtractAccountNumberRemainder(id) end

---@private
---@param id string
---@return string
function CS.Barotrauma.Networking.SteamId.ExtractAccountType(id) end

---@private
---@param id string
---@param offset integer
---@param numberOfBits integer
---@return string
function CS.Barotrauma.Networking.SteamId.ExtractBits(id, offset, numberOfBits) end

---@private
---@param id string
---@return string
function CS.Barotrauma.Networking.SteamId.ExtractUniverse(id) end

---@private
---@param id string
---@return string
function CS.Barotrauma.Networking.SteamId.ExtractY(id) end

---@return integer
function CS.Barotrauma.Networking.SteamId.GetHashCode() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.SteamId>
function CS.Barotrauma.Networking.SteamId.Parse(str) end

---@return string
function CS.Barotrauma.Networking.SteamId.ToString() end

---@class CS.Barotrauma.Networking.SteamP2PAddress: CS.Barotrauma.Networking.P2PAddress
---@field IsLocalHost boolean
---@field StringRepresentation string
---@field SteamId CS.Barotrauma.Networking.SteamId
---@overload fun(steamId: CS.Barotrauma.Networking.SteamId): CS.Barotrauma.Networking.SteamP2PAddress
CS.Barotrauma.Networking.SteamP2PAddress = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.SteamP2PAddress.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.SteamP2PAddress.GetHashCode() end

---@param endpointStr string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.SteamP2PAddress>
function CS.Barotrauma.Networking.SteamP2PAddress.Parse(endpointStr) end

---@class CS.Barotrauma.Networking.SteamP2PConnection: CS.Barotrauma.Networking.P2PConnection<CS.Barotrauma.Networking.SteamP2PEndpoint>
---@overload fun(steamId: CS.Barotrauma.Networking.SteamId): CS.Barotrauma.Networking.SteamP2PConnection
---@overload fun(endpoint: CS.Barotrauma.Networking.SteamP2PEndpoint): CS.Barotrauma.Networking.SteamP2PConnection
CS.Barotrauma.Networking.SteamP2PConnection = {}

---@param other CS.Barotrauma.Networking.NetworkConnection
---@return boolean
function CS.Barotrauma.Networking.SteamP2PConnection.AddressMatches(other) end

---@class CS.Barotrauma.Networking.SteamP2PEndpoint: CS.Barotrauma.Networking.P2PEndpoint
---@field ServerTypeString CS.Barotrauma.LocalizedString
---@field SteamId CS.Barotrauma.Networking.SteamId
---@field StringRepresentation string
---@overload fun(steamId: CS.Barotrauma.Networking.SteamId): CS.Barotrauma.Networking.SteamP2PEndpoint
CS.Barotrauma.Networking.SteamP2PEndpoint = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.SteamP2PEndpoint.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.SteamP2PEndpoint.GetHashCode() end

---@return CS.Barotrauma.Networking.P2PConnection
function CS.Barotrauma.Networking.SteamP2PEndpoint.MakeConnectionFromEndpoint() end

---@param endpointStr string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.SteamP2PEndpoint>
function CS.Barotrauma.Networking.SteamP2PEndpoint.Parse(endpointStr) end

---@class CS.Barotrauma.Networking.TempClient
---@field AccountInfo CS.Barotrauma.Networking.AccountInfo
---@field CharacterId integer
---@field HasPermissions boolean
---@field InGame boolean
---@field IsDownloading boolean
---@field IsOwner boolean
---@field Karma number
---@field Muted boolean
---@field Name string
---@field NameId integer
---@field PreferredJob CS.Barotrauma.Identifier
---@field PreferredTeam CS.Barotrauma.CharacterTeamType
---@field SessionId integer
---@field TeamID CS.Barotrauma.CharacterTeamType
---@overload fun(): CS.Barotrauma.Networking.TempClient
CS.Barotrauma.Networking.TempClient = {}

--- Represents an account ID of a client that has not been authenticated in any way. The account ID is only based on the client's name. Only used on servers that allow joining without Steam authentication (such as when playing in a local network with no internet connection).
---@class CS.Barotrauma.Networking.UnauthenticatedAccountId: CS.Barotrauma.Networking.AccountId
---@field StringRepresentation string
---@field private clientName string
---@field private Prefix string
---@overload fun(clientName: string): CS.Barotrauma.Networking.UnauthenticatedAccountId
CS.Barotrauma.Networking.UnauthenticatedAccountId = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.UnauthenticatedAccountId.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.UnauthenticatedAccountId.GetHashCode() end

---@param str string
---@return CS.Barotrauma.Option<CS.Barotrauma.Networking.UnauthenticatedAccountId>
function CS.Barotrauma.Networking.UnauthenticatedAccountId.Parse(str) end

---@class CS.Barotrauma.Networking.UnknownAddress: CS.Barotrauma.Networking.Address
---@field IsLocalHost boolean
---@field StringRepresentation string
---@overload fun(): CS.Barotrauma.Networking.UnknownAddress
CS.Barotrauma.Networking.UnknownAddress = {}

---@param obj any
---@return boolean
function CS.Barotrauma.Networking.UnknownAddress.Equals(obj) end

---@return integer
function CS.Barotrauma.Networking.UnknownAddress.GetHashCode() end

---@class CS.Barotrauma.Networking.VoipCapture: CS.Barotrauma.Networking.VoipQueue
---@field Disconnected boolean
---@field Gain number
---@field Instance CS.Barotrauma.Networking.VoipCapture
---@field LastAmplitude number
---@field LastdB number
---@field QueueID integer
---@field CanDetectDisconnect boolean
---@field LastEnqueueAudio CS.System.DateTime
---@field private captureDevice CS.System.IntPtr
---@field private captureThread CS.System.Threading.Thread
---@field private captureTimer integer
---@field private capturing boolean
---@field private encoder CS.Concentus.Structs.OpusEncoder
---@field private nativeBuffer CS.System.IntPtr
---@field private overrideBuf integer[]
---@field private overridePos integer
---@field private overrideSound CS.Barotrauma.Sounds.Sound
---@field private prevCaptured boolean
---@field private prevUncompressedBuffer integer[]
---@field private uncompressedBuffer integer[]
---@overload fun(deviceName: string): CS.Barotrauma.Networking.VoipCapture
CS.Barotrauma.Networking.VoipCapture = {}

---@param deviceName string
function CS.Barotrauma.Networking.VoipCapture.ChangeCaptureDevice(deviceName) end

---@param deviceName string
---@param storedBufferID integer | nil
function CS.Barotrauma.Networking.VoipCapture.Create(deviceName, storedBufferID) end

function CS.Barotrauma.Networking.VoipCapture.Dispose() end

---@private
function CS.Barotrauma.Networking.VoipCapture.FillBuffer() end

---@return fun(): string
function CS.Barotrauma.Networking.VoipCapture.GetCaptureDeviceNames() end

---@param fileName string
function CS.Barotrauma.Networking.VoipCapture.SetOverrideSound(fileName) end

function CS.Barotrauma.Networking.VoipCapture.TryRefreshDevice() end

---@private
function CS.Barotrauma.Networking.VoipCapture.UpdateCapture() end

---@class CS.Barotrauma.Networking.VoipClient
---@field private gameClient CS.Barotrauma.Networking.GameClient
---@field private lastSendTime CS.System.DateTime
---@field private netClient CS.Barotrauma.Networking.ClientPeer
---@field private queues CS.Barotrauma.Networking.VoipQueue[]
---@field private storedBufferID integer
--- The "near" range of the voice chat (a percentage of either SpeakRange or radio range), further than this the volume starts to diminish
---@field private RangeNear number
---@field private voiceIconSheetRects CS.Microsoft.Xna.Framework.Rectangle[]
---@overload fun(gClient: CS.Barotrauma.Networking.GameClient, nClient: CS.Barotrauma.Networking.ClientPeer): CS.Barotrauma.Networking.VoipClient
CS.Barotrauma.Networking.VoipClient = {}

function CS.Barotrauma.Networking.VoipClient.Dispose() end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.VoipClient.Read(msg) end

---@param queue CS.Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipClient.RegisterQueue(queue) end

function CS.Barotrauma.Networking.VoipClient.SendToServer() end

---@param queue CS.Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipClient.UnregisterQueue(queue) end

---@param soundIcon CS.Barotrauma.GUIImage
---@param voipAmplitude number
---@param deltaTime number
function CS.Barotrauma.Networking.VoipClient.UpdateVoiceIndicator(soundIcon, voipAmplitude, deltaTime) end

---@class CS.Barotrauma.Networking.VoipConfig
---@field BITRATE integer
---@field BUFFER_SIZE integer
---@field FREQUENCY integer
---@field MAX_COMPRESSED_SIZE integer
---@field SEND_INTERVAL CS.System.TimeSpan
CS.Barotrauma.Networking.VoipConfig = {}

---@return CS.Concentus.Structs.OpusDecoder
function CS.Barotrauma.Networking.VoipConfig.CreateDecoder() end

---@return CS.Concentus.Structs.OpusEncoder
function CS.Barotrauma.Networking.VoipConfig.CreateEncoder() end

---@class CS.Barotrauma.Networking.VoipQueue
---@field BufferToQueue integer[]
---@field CanReceive boolean
---@field CanSend boolean
---@field EnqueuedTotalLength integer
---@field ForceLocal boolean
---@field LastReadTime CS.System.DateTime
---@field LatestBufferID integer
---@field QueueID integer
---@field protected bufferLengths integer[]
---@field protected buffers integer[][]
---@field protected firstRead boolean
---@field protected newestBufferInd integer
---@field BUFFER_COUNT integer
---@overload fun(id: integer, canSend: boolean, canReceive: boolean): CS.Barotrauma.Networking.VoipQueue
CS.Barotrauma.Networking.VoipQueue = {}

function CS.Barotrauma.Networking.VoipQueue.Dispose() end

---@param length integer
function CS.Barotrauma.Networking.VoipQueue.EnqueueBuffer(length) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param discardData? boolean
---@return boolean
function CS.Barotrauma.Networking.VoipQueue.Read(msg, discardData) end

---@param id integer
---@return nil
---@return integer
---@return integer[]
function CS.Barotrauma.Networking.VoipQueue.RetrieveBuffer(id) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.VoipQueue.Write(msg) end

---@enum CS.Barotrauma.Networking.VoteType
CS.Barotrauma.Networking.VoteType = {
    Unknown = 0,
    Sub = 1,
    Mode = 2,
    EndRound = 3,
    Kick = 4,
    StartRound = 5,
    PurchaseAndSwitchSub = 6,
    PurchaseSub = 7,
    SwitchSub = 8,
    TransferMoney = 9,
    Traitor = 10,
}

---@class CS.Barotrauma.Networking.WriteOnlyMessage
---@field BitPosition integer
---@field Buffer integer[]
---@field BytePosition integer
---@field LengthBits integer
---@field LengthBytes integer
---@field private buf integer[]
---@field private lengthBits integer
---@field private seekPos integer
---@overload fun(): CS.Barotrauma.Networking.WriteOnlyMessage
CS.Barotrauma.Networking.WriteOnlyMessage = {}

---@param compressPastThreshold boolean
---@return integer[]
---@return boolean
---@return integer
function CS.Barotrauma.Networking.WriteOnlyMessage.PrepareForSending(compressPastThreshold) end

---@param val boolean
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteBoolean(val) end

---@param val integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteByte(val) end

---@param val integer[]
---@param startPos integer
---@param length integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteBytes(val, startPos, length) end

---@param val CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteColorR8G8B8(val) end

---@param val CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteColorR8G8B8A8(val) end

---@param val number
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteDouble(val) end

---@param val CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteIdentifier(val) end

---@param val integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteInt16(val) end

---@param val integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteInt32(val) end

---@param val integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteInt64(val) end

function CS.Barotrauma.Networking.WriteOnlyMessage.WritePadBits() end

---@param val integer
---@param min integer
---@param max integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteRangedInteger(val, min, max) end

---@param val number
---@param min number
---@param max number
---@param bitCount integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteRangedSingle(val, min, max, bitCount) end

---@param val number
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteSingle(val) end

---@param val string
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteString(val) end

---@param val integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteUInt16(val) end

---@param val integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteUInt32(val) end

---@param val string
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteUInt64(val) end

---@param val integer
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteVariableUInt32(val) end
