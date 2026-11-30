---@meta

--- Auto-generated from BarotraumaCore
--- Auto-generated from DedicatedServer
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
---@field BannedAddresses fun(): CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>
---@field BannedNames fun(): string
---@field BannedPlayers fun(): CS.Barotrauma.Networking.BannedPlayer
---@field private bannedPlayers CS.Barotrauma.Networking.BannedPlayer[]
---@field private LegacySavePath string
---@field private SavePath string
---@overload fun(): CS.Barotrauma.Networking.BanList
CS.Barotrauma.Networking.BanList = {}

---@param name string
---@param endpoint CS.Barotrauma.Networking.Endpoint
---@param reason string
---@param duration CS.System.TimeSpan | nil
---@overload fun(name: string, addressOrAccountId: CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>, reason: string, duration: (CS.System.TimeSpan | nil))
function CS.Barotrauma.Networking.BanList.BanPlayer(name, endpoint, reason, duration) end

---@private
function CS.Barotrauma.Networking.BanList.InitProjectSpecific() end

---@param endpoint CS.Barotrauma.Networking.Endpoint
---@return boolean
---@return string
---@overload fun(address: CS.Barotrauma.Networking.Address): boolean, string
---@overload fun(accountId: CS.Barotrauma.Networking.AccountId): boolean, string
---@overload fun(accountInfo: CS.Barotrauma.Networking.AccountInfo): boolean, string
function CS.Barotrauma.Networking.BanList.IsBanned(endpoint) end

---@private
function CS.Barotrauma.Networking.BanList.LoadBanList() end

---@private
function CS.Barotrauma.Networking.BanList.LoadLegacyBanList() end

---@private
---@param banned CS.Barotrauma.Networking.BannedPlayer
function CS.Barotrauma.Networking.BanList.RemoveBan(banned) end

---@private
function CS.Barotrauma.Networking.BanList.RemoveExpired() end

function CS.Barotrauma.Networking.BanList.Save() end

---@param incMsg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Networking.BanList.ServerAdminRead(incMsg, c) end

---@param outMsg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.BanList.ServerAdminWrite(outMsg, c) end

---@param endpoint CS.Barotrauma.Networking.Endpoint
---@overload fun(addressOrAccountId: CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>)
function CS.Barotrauma.Networking.BanList.UnbanPlayer(endpoint) end

---@class CS.Barotrauma.Networking.BannedPlayer
---@field Expired boolean
---@field AddressOrAccountId CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>
---@field ExpirationTime CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
---@field Name string
---@field Reason string
---@field UniqueIdentifier integer
---@field private LastIdentifier integer
---@overload fun(name: string, addressOrAccountId: CS.Barotrauma.Either<CS.Barotrauma.Networking.Address, CS.Barotrauma.Networking.AccountId>, reason: string, expirationTime: CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>): CS.Barotrauma.Networking.BannedPlayer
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

---@param c CS.Barotrauma.Networking.Client
---@return integer
function CS.Barotrauma.Networking.ChatMessage.EstimateLengthBytesServer(c) end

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

--- Increase the client's chat spam speed and check whether the spam filter should kick in
---@param c CS.Barotrauma.Networking.Client
---@param messageText string
---@param similarityMultiplier? number
---@return nil
---@return boolean
function CS.Barotrauma.Networking.ChatMessage.HandleSpamFilter(c, messageText, similarityMultiplier) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param text string
---@return string
function CS.Barotrauma.Networking.ChatMessage.SanitizeText(client, text) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ChatMessage.ServerRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@return nil
---@return userdata
function CS.Barotrauma.Networking.ChatMessage.ServerWrite(msg, c) end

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
---@field Character CS.Barotrauma.Character
---@field CharacterInfo CS.Barotrauma.CharacterInfo
---@field Connection CS.Barotrauma.Networking.NetworkConnection
---@field HasPermissions boolean
---@field InGame boolean
---@field JobPreferences CS.Barotrauma.JobVariant[]
---@field Karma number
---@field KickVoteCount integer
---@field Muted boolean
---@field SpectatePos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field Spectating boolean
---@field TeamID CS.Barotrauma.CharacterTeamType
---@field VoipQueue CS.Barotrauma.Networking.VoipQueue
---@field AFK boolean
---@field AccountInfo CS.Barotrauma.Networking.AccountInfo
---@field AssignedJob CS.Barotrauma.JobVariant
---@field CharacterID integer
---@field ChatMsgQueue CS.Barotrauma.Networking.ChatMessage[]
---@field ChatSpamCount integer
---@field ChatSpamSpeed number
---@field ChatSpamTimer number
---@field DeleteDisconnectedTimer number
---@field EntityEventLastSent table<integer, number>
---@field FirstNewEventID integer
---@field GivenAchievements fun(): CS.Barotrauma.Identifier
---@field HasJoinedRoundDelegateFired boolean
---@field HasSpawned boolean
---@field InitialLobbyUpdateSent boolean
---@field JoinTime CS.System.DateTime
---@field KarmaKickCount integer
---@field KickAFKTimer number
---@field Language CS.Barotrauma.LanguageIdentifier
---@field LastCampaignSaveSendTime CS.System.ValueTuple<integer, number>
---@field LastChatMsgQueueID integer
---@field LastNameChangeTime CS.System.DateTime
---@field LastRecvCampaignSave integer
---@field LastRecvCampaignUpdate table<CS.Barotrauma.MultiPlayerCampaign.NetFlags, integer>
---@field LastRecvChatMsgID integer
---@field LastRecvClientListUpdate integer
---@field LastRecvEntityEventID integer
---@field LastRecvLobbyUpdate integer
---@field LastRecvServerSettingsUpdate integer
---@field LastSentChatMessages string[]
---@field LastSentChatMsgID integer
---@field LastSentEntityEventID integer
---@field LastSentServerSettingsUpdate integer
---@field MidRoundSyncTimeOut number
---@field Name string
---@field NameId integer
---@field NeedsMidRoundSync boolean
---@field PendingName string
---@field PendingPositionUpdates fun(): CS.Barotrauma.Entity
---@field Permissions CS.Barotrauma.Networking.ClientPermissions
---@field package PermittedConsoleCommands fun(): CS.Barotrauma.DebugConsole.Command
---@field Ping integer
---@field PositionUpdateLastSent table<CS.Barotrauma.Entity, number>
---@field PreferredJob CS.Barotrauma.Identifier
---@field PreferredTeam CS.Barotrauma.CharacterTeamType
---@field PreviousCharacter CS.System.WeakReference<CS.Barotrauma.Character>
---@field ReadyToStart boolean
---@field RejectedName string
--- An ID for this client for the current session. THIS IS NOT A PERSISTENT VALUE. DO NOT STORE THIS LONG-TERM. IT CANNOT BE USED TO IDENTIFY PLAYERS ACROSS SESSIONS.
---@field SessionId integer
---@field SpectateOnly boolean
---@field UnreceivedEntityEventCount integer
--- Is the client using the 'freecam' console command?
---@field UsingFreeCam boolean
---@field VoiceEnabled boolean
---@field VoipServerDecoder CS.Barotrauma.VoipServerDecoder
---@field WaitForNextRoundRespawn boolean | nil
---@field private character CS.Barotrauma.Character
---@field private characterInfo CS.Barotrauma.CharacterInfo
---@field private inGame boolean
---@field private karma number
---@field private kickVoters CS.Barotrauma.Networking.Client[]
---@field private muted boolean
---@field private spectatePos CS.Microsoft.Xna.Framework.Vector2
---@field private syncedKarma number
---@field private teamID CS.Barotrauma.CharacterTeamType
---@field private votes any[]
---@field MaxNameLength integer
---@field NameChangeCoolDown CS.System.TimeSpan
---@overload fun(name: string, sessionId: integer): CS.Barotrauma.Networking.Client
CS.Barotrauma.Networking.Client = {}

---@param voter CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.Client.AddKickVote(voter) end

---@param address CS.Barotrauma.Networking.Address
---@return boolean
function CS.Barotrauma.Networking.Client.AddressMatches(address) end

function CS.Barotrauma.Networking.Client.Dispose() end

---@private
function CS.Barotrauma.Networking.Client.DisposeProjSpecific() end

---@param permission CS.Barotrauma.Networking.ClientPermissions
function CS.Barotrauma.Networking.Client.GivePermission(permission) end

---@param voter CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Networking.Client.HasKickVoteFrom(voter) end

---@param id integer
---@return boolean
function CS.Barotrauma.Networking.Client.HasKickVoteFromSessionId(id) end

---@param permission CS.Barotrauma.Networking.ClientPermissions
---@return boolean
function CS.Barotrauma.Networking.Client.HasPermission(permission) end

function CS.Barotrauma.Networking.Client.InitClientSync() end

---@private
function CS.Barotrauma.Networking.Client.InitProjSpecific() end

---@param name string
---@param serverSettings CS.Barotrauma.Networking.ServerSettings
---@return boolean
function CS.Barotrauma.Networking.Client.IsValidName(name, serverSettings) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@overload fun(inc: CS.Barotrauma.Networking.IReadMessage): nil, CS.Barotrauma.Networking.ClientPermissions, CS.Barotrauma.DebugConsole.Command[]
function CS.Barotrauma.Networking.Client.ReadPermissions(inc) end

---@param voter CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.Client.RemoveKickVote(voter) end

---@param permission CS.Barotrauma.Networking.ClientPermissions
function CS.Barotrauma.Networking.Client.RemovePermission(permission) end

function CS.Barotrauma.Networking.Client.ResetSync() end

--- Reset what this client has voted for and the kick votes given to this client
---@param resetKickVotes boolean
function CS.Barotrauma.Networking.Client.ResetVotes(resetKickVotes) end

--- Strips out newlines and some common non-renderable symbols (ASCII codes below 32) out of the name, and optionally limits the maximum size.
---@param name string
---@param maxLength? integer
---@return string
function CS.Barotrauma.Networking.Client.SanitizeName(name, maxLength) end

---@param userId string
---@return boolean
function CS.Barotrauma.Networking.Client.SessionOrAccountIdMatches(userId) end

---@package
---@param permissions CS.Barotrauma.Networking.ClientPermissions
---@param permittedConsoleCommands fun(): CS.Barotrauma.DebugConsole.Command
function CS.Barotrauma.Networking.Client.SetPermissions(permissions, permittedConsoleCommands) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@param value any
function CS.Barotrauma.Networking.Client.SetVote(voteType, value) end

---@param botCharacter CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Networking.Client.TryTakeOverBot(botCharacter) end

---@param connectedClients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.Client.UpdateKickVotes(connectedClients) end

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

---@class CS.Barotrauma.Networking.FileSender
---@field ActiveTransfers fun(): CS.Barotrauma.Networking.FileSender.FileTransferOut
---@field OnEnded fun(fileStreamReceiver: CS.Barotrauma.Networking.FileSender.FileTransferOut)
---@field OnStarted fun(fileStreamReceiver: CS.Barotrauma.Networking.FileSender.FileTransferOut)
---@field private activeTransfers CS.Barotrauma.Networking.FileSender.FileTransferOut[]
---@field private chunkLen integer
---@field private peer CS.Barotrauma.Networking.ServerPeer
---@field private MaxTransferCount integer
---@field private MaxTransferCountPerRecipient integer
---@field StartTime CS.System.DateTime
---@overload fun(serverPeer: CS.Barotrauma.Networking.ServerPeer, mtu: integer): CS.Barotrauma.Networking.FileSender
CS.Barotrauma.Networking.FileSender = {}

---@param transfer CS.Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.FileSender.CancelTransfer(transfer) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.FileSender.ReadFileRequest(inc, client) end

---@private
---@param transfer CS.Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.FileSender.Send(transfer) end

---@param recipient CS.Barotrauma.Networking.NetworkConnection
---@param fileType CS.Barotrauma.Networking.FileTransferType
---@param filePath string
---@return CS.Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.FileSender.StartTransfer(recipient, fileType, filePath) end

---@param deltaTime number
function CS.Barotrauma.Networking.FileSender.Update(deltaTime) end

---@class CS.Barotrauma.Networking.FileSender.FileTransferOut
---@field Connection CS.Barotrauma.Networking.NetworkConnection
---@field Data integer[]
---@field FileName string
---@field FilePath string
---@field FileType CS.Barotrauma.Networking.FileTransferType
---@field PacketsPerUpdate number
---@field Progress number
---@field SentOffset integer
---@field StartingTime CS.System.DateTime
---@field WaitTimer number
---@field Acknowledged boolean
---@field ID integer
---@field KnownReceivedOffset integer
---@field Status CS.Barotrauma.Networking.FileTransferStatus
---@field private waitTimer number
---@field MaxPacketsPerUpdate integer
---@overload fun(recipient: CS.Barotrauma.Networking.NetworkConnection, fileType: CS.Barotrauma.Networking.FileTransferType, filePath: string): CS.Barotrauma.Networking.FileSender.FileTransferOut
CS.Barotrauma.Networking.FileSender.FileTransferOut = {}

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

---@class CS.Barotrauma.Networking.GameServer: CS.Barotrauma.Networking.NetworkMember
---@field ConnectedClients fun(): CS.Barotrauma.Networking.Client
---@field EndRoundDelay number
---@field EndRoundTimeRemaining number
---@field EndRoundTimer number
---@field EntityEventManager CS.Barotrauma.Networking.ServerEntityEventManager
---@field package FileSender CS.Barotrauma.Networking.FileSender
---@field IsClient boolean
---@field IsServer boolean
---@field ModSender CS.Barotrauma.Networking.ModSender
---@field OwnerConnection CS.Barotrauma.Networking.NetworkConnection
---@field Port integer
---@field QueryPort integer
---@field ServerName string
---@field package ServerPeer CS.Barotrauma.Networking.ServerPeer
---@field private Team1Count integer
---@field private Team2Count integer
---@field TraitorManager CS.Barotrauma.TraitorManager
---@field package VoipServer CS.Barotrauma.Networking.VoipServer
---@field Voting CS.Barotrauma.Voting
---@field JobAssignmentDebugLog string[]
---@field SubmarineSwitchLoad boolean
---@field private autoRestartTimerRunning boolean
---@field private charInfoRateLimiter CS.Barotrauma.RateLimiter
--- For keeping track of disconnected clients in case they reconnect shortly after.
---@field private clientsAttemptingToReconnectSoon CS.Barotrauma.Networking.Client[]
---@field private connectedClients CS.Barotrauma.Networking.Client[]
---@field private dosProtection CS.Barotrauma.DoSProtection
---@field private entityEventManager CS.Barotrauma.Networking.ServerEntityEventManager
---@field private initiatedStartGame boolean
---@field private isRoundStartWarningActive boolean
---@field private lastPingData integer[]
---@field private lastPingTime number
---@field private ownerEndpoint CS.Barotrauma.Option<CS.Barotrauma.Networking.P2PEndpoint>
---@field private ownerKey CS.Barotrauma.Option<integer>
---@field private previousPlayers CS.Barotrauma.Networking.PreviousPlayer[]
---@field private refreshMasterInterval CS.System.TimeSpan
---@field private refreshMasterTimer CS.System.DateTime
---@field private registeredToSteamMaster boolean
---@field private roundStartSeed integer
---@field private roundStartTime CS.System.DateTime
---@field private serverPeer CS.Barotrauma.Networking.ServerPeer
---@field private startGameCoroutine CS.Barotrauma.CoroutineHandle
---@field private started boolean
---@field private traitorManager CS.Barotrauma.TraitorManager
---@field private wasReadyToStartAutomatically boolean
---@field private PvpAutoBalanceCountdown integer
--- Chat messages that get sent to the owner of the server when the owner is determined
---@field private pendingMessagesToOwner fun(): CS.Barotrauma.Networking.ChatMessage
---@field private pvpAutoBalanceCountdownRemaining number
---@overload fun(name: string, port: integer, queryPort: integer, isPublic: boolean, password: string, attemptUPnP: boolean, maxPlayers: integer, ownerKey: CS.Barotrauma.Option<integer>, ownerEndpoint: CS.Barotrauma.Option<CS.Barotrauma.Networking.P2PEndpoint>): CS.Barotrauma.Networking.GameServer
CS.Barotrauma.Networking.GameServer = {}

---@private
function CS.Barotrauma.Networking.GameServer.AbortStartGameIfWarningActive() end

---@param message CS.Barotrauma.Networking.ChatMessage
function CS.Barotrauma.Networking.GameServer.AddChatMessage(message) end

--- Creates a message that gets sent to the server owner once the connection is initialized. Can be used to for example notify the owner of problems during initialization
---@param message string
---@param messageType CS.Barotrauma.Networking.ChatMessageType
function CS.Barotrauma.Networking.GameServer.AddPendingMessageToOwner(message, messageType) end

---@param bots CS.Barotrauma.CharacterInfo[]
---@param teamID CS.Barotrauma.CharacterTeamType
---@param isPvP boolean
function CS.Barotrauma.Networking.GameServer.AssignBotJobs(bots, teamID, isPvP) end

--- Assign a team for single clients who join the server when a round is already running.
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.AssignClientToPvpTeamMidgame(client) end

---@param unassigned CS.Barotrauma.Networking.Client[]
function CS.Barotrauma.Networking.GameServer.AssignJobs(unassigned) end

---@param client CS.Barotrauma.Networking.Client
---@param reason string
---@param duration CS.System.TimeSpan | nil
function CS.Barotrauma.Networking.GameServer.BanClient(client, reason, duration) end

---@param playerName string
---@param reason string
---@param duration CS.System.TimeSpan | nil
function CS.Barotrauma.Networking.GameServer.BanPlayer(playerName, reason, duration) end

---@param previousPlayer CS.Barotrauma.Networking.PreviousPlayer
---@param reason string
---@param duration CS.System.TimeSpan | nil
function CS.Barotrauma.Networking.GameServer.BanPreviousPlayer(previousPlayer, reason, duration) end

---@param character CS.Barotrauma.Character
---@return string
function CS.Barotrauma.Networking.GameServer.CharacterLogName(character) end

---@private
---@param team1Sub CS.Barotrauma.SubmarineInfo
---@param team2Sub CS.Barotrauma.SubmarineInfo
---@param preset CS.Barotrauma.GameModePreset
---@return boolean
---@return CS.Barotrauma.PerkCollection
function CS.Barotrauma.Networking.GameServer.CheckIfAnyPerksAreIncompatible(team1Sub, team2Sub, preset) end

function CS.Barotrauma.Networking.GameServer.ClearRecentlyDisconnectedClients() end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameServer.ClientReadIngame(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameServer.ClientReadLobby(inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameServer.ClientReadServerCommand(inc) end

---@private
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ClientWrite(c) end

---@private
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ClientWriteIngame(c) end

--- Write info that the client needs when joining the server
---@private
---@param c CS.Barotrauma.Networking.Client
---@param outmsg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.GameServer.ClientWriteInitial(c, outmsg) end

---@private
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ClientWriteLobby(c) end

---@package
---@param entity CS.Barotrauma.Networking.INetSerializable
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
---@param pluginContentPackageHash CS.Barotrauma.Option<integer>
function CS.Barotrauma.Networking.GameServer.CreateEntityEvent(entity, extraData, pluginContentPackageHash) end

---@param senderConnection CS.Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
---@overload fun(client: CS.Barotrauma.Networking.Client, peerDisconnectPacket: CS.Barotrauma.Networking.PeerDisconnectPacket)
function CS.Barotrauma.Networking.GameServer.DisconnectClient(senderConnection, peerDisconnectPacket) end

---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
---@param wasSaved? boolean
---@param missions fun(): CS.Barotrauma.Mission
---@param forceWorldStepCount integer | nil
function CS.Barotrauma.Networking.GameServer.EndGame(transitionType, wasSaved, missions, forceWorldStepCount) end

---@private
---@param transfer CS.Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.GameServer.FileTransferChanged(transfer) end

---@param conn CS.Barotrauma.Networking.NetworkConnection
---@return boolean
function CS.Barotrauma.Networking.GameServer.FindAndRemoveRecentlyDisconnectedConnection(conn) end

---@private
---@param clients CS.Barotrauma.Networking.Client[]
---@param job CS.Barotrauma.JobPrefab
---@param forceAssign? boolean
---@return CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.FindClientWithJobPreference(clients, job, forceAssign) end

---@private
---@return integer
function CS.Barotrauma.Networking.GameServer.GetNewClientSessionId() end

--- Returns a list of clients who are currently playing or opting to play (not AFK or spectating).
---@return CS.Barotrauma.Networking.Client[]
function CS.Barotrauma.Networking.GameServer.GetPlayingClients() end

---@param character CS.Barotrauma.Character
---@param achievementIdentifier CS.Barotrauma.Identifier
---@overload fun(client: CS.Barotrauma.Networking.Client, achievementIdentifier: CS.Barotrauma.Identifier)
function CS.Barotrauma.Networking.GameServer.GiveAchievement(character, achievementIdentifier) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.HandleClientError(inc, c) end

---@param character CS.Barotrauma.Character
---@param stat CS.Barotrauma.AchievementStat
---@param amount integer
---@overload fun(client: CS.Barotrauma.Networking.Client, stat: CS.Barotrauma.AchievementStat, amount: integer)
function CS.Barotrauma.Networking.GameServer.IncrementStat(character, stat, amount) end

---@private
---@param selectedSub CS.Barotrauma.SubmarineInfo
---@param selectedEnemySub CS.Barotrauma.Option<CS.Barotrauma.SubmarineInfo>
---@param selectedShuttle CS.Barotrauma.SubmarineInfo
---@param selectedMode CS.Barotrauma.GameModePreset
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Networking.GameServer.InitiateStartGame(selectedSub, selectedEnemySub, selectedShuttle, selectedMode) end

---@param c CS.Barotrauma.Networking.Client
---@param newName string
---@param clientRenamingSelf? boolean
---@return boolean
function CS.Barotrauma.Networking.GameServer.IsNameValid(c, newName, clientRenamingSelf) end

---@private
---@return boolean
function CS.Barotrauma.Networking.GameServer.IsUsingRespawnShuttle() end

---@param conn CS.Barotrauma.Networking.NetworkConnection
---@param reason string
---@overload fun(client: CS.Barotrauma.Networking.Client, reason: string, resetKarma?: boolean)
function CS.Barotrauma.Networking.GameServer.KickClient(conn, reason) end

---@param playerName string
---@param reason string
function CS.Barotrauma.Networking.GameServer.KickPlayer(playerName, reason) end

---@param line string
---@param messageType CS.Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.Networking.GameServer.Log(line, messageType) end

---@param message CS.Barotrauma.LocalizedString
function CS.Barotrauma.Networking.GameServer.LogAndSendToChat(message) end

function CS.Barotrauma.Networking.GameServer.NotifyCrash() end

---@private
---@param connection CS.Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.GameServer.OnClientDisconnect(connection, peerDisconnectPacket) end

---@private
---@param connection CS.Barotrauma.Networking.NetworkConnection
---@param clientName string
function CS.Barotrauma.Networking.GameServer.OnInitializationComplete(connection, clientName) end

---@private
---@param connection CS.Barotrauma.Networking.NetworkConnection
function CS.Barotrauma.Networking.GameServer.OnOwnerDetermined(connection) end

function CS.Barotrauma.Networking.GameServer.Quit() end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadCircuitBoxMessage(inc, sender) end

---@private
---@param c CS.Barotrauma.Networking.Client
---@param inc CS.Barotrauma.Networking.IReadMessage
---@return boolean
function CS.Barotrauma.Networking.GameServer.ReadClientNameChange(c, inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadCrewMessage(inc, sender) end

---@private
---@param sender CS.Barotrauma.Networking.NetworkConnection
---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameServer.ReadDataMessage(sender, inc) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadMedicalMessage(inc, sender) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadMoneyMessage(inc, sender) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadReadyToSpawnMessage(inc, sender) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadRewardDistributionMessage(inc, sender) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadTakeOverBotMessage(inc, sender) end

--- Assigns currently playing clients into PvP teams according to current server settings.
---@param assignUnassignedNow? boolean
---@param autoBalanceNow? boolean
function CS.Barotrauma.Networking.GameServer.RefreshPvpTeamAssignments(assignUnassignedNow, autoBalanceNow) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ResetRewardDistribution(client) end

function CS.Barotrauma.Networking.GameServer.SaveAndQuitRound() end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@param connectedClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendBackupIndices(inc, connectedClient) end

---@package
---@param transfer CS.Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.GameServer.SendCancelTransferMsg(transfer) end

---@param message string
---@param type CS.Barotrauma.Networking.ChatMessageType | nil
---@param senderClient CS.Barotrauma.Networking.Client
---@param senderCharacter CS.Barotrauma.Character
---@param changeType? CS.Barotrauma.Networking.PlayerConnectionChangeType
---@param chatMode? CS.Barotrauma.ChatMode
---@param ignoreClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendChatMessage(message, type, senderClient, senderCharacter, changeType, chatMode, ignoreClient) end

---@private
---@param recipient CS.Barotrauma.Networking.Client
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendClientPermissions(recipient, client) end

---@private
---@param recipient CS.Barotrauma.Networking.Client
---@param client CS.Barotrauma.Networking.Client
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Networking.GameServer.SendClientPermissionsAfterClientListSynced(recipient, client) end

---@param txt string
---@param recipient CS.Barotrauma.Networking.Client
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Networking.GameServer.SendConsoleMessage(txt, recipient, color) end

---@param msg CS.Barotrauma.Networking.ChatMessage
---@param recipient CS.Barotrauma.Networking.Client
---@overload fun(txt: string, recipient: CS.Barotrauma.Networking.Client, messageType?: CS.Barotrauma.Networking.ChatMessageType)
function CS.Barotrauma.Networking.GameServer.SendDirectChatMessage(msg, recipient) end

---@param message CS.Barotrauma.Networking.OrderChatMessage
function CS.Barotrauma.Networking.GameServer.SendOrderChatMessage(message) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendRoundStartFinalize(client) end

---@private
---@param seed integer
---@param levelSeed string
---@param gameSession CS.Barotrauma.GameSession
---@param clients CS.Barotrauma.Networking.Client[]
---@param includesFinalize boolean
---@overload fun(seed: integer, levelSeed: string, gameSession: CS.Barotrauma.GameSession, client: CS.Barotrauma.Networking.Client, includesFinalize: boolean)
function CS.Barotrauma.Networking.GameServer.SendStartMessage(seed, levelSeed, gameSession, clients, includesFinalize) end

---@param msg CS.Barotrauma.Networking.WriteOnlyMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendTraitorMessage(msg, client) end

---@param recipients CS.Barotrauma.Networking.Client[]
function CS.Barotrauma.Networking.GameServer.SendVoteStatus(recipients) end

---@param client CS.Barotrauma.Networking.Client
---@param newCharacter CS.Barotrauma.Character
function CS.Barotrauma.Networking.GameServer.SetClientCharacter(client, newCharacter) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param botInfo CS.Barotrauma.CharacterInfo
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SpawnAndTakeOverBot(campaign, botInfo, client) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param botInfo CS.Barotrauma.CharacterInfo
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SpawnAndTakeOverBotInShuttle(campaign, botInfo, client) end

---@private
---@param selectedSub CS.Barotrauma.SubmarineInfo
---@param selectedShuttle CS.Barotrauma.SubmarineInfo
---@param selectedEnemySub CS.Barotrauma.Option<CS.Barotrauma.SubmarineInfo>
---@param selectedMode CS.Barotrauma.GameModePreset
---@param settings CS.Barotrauma.CampaignSettings
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Networking.GameServer.StartGame(selectedSub, selectedShuttle, selectedEnemySub, selectedMode, settings) end

---@param registerToServerList boolean
function CS.Barotrauma.Networking.GameServer.StartServer(registerToServerList) end

---@private
function CS.Barotrauma.Networking.GameServer.StopAutoBalanceCountdown() end

--- Syncs debug values. If client is null, broadcasts to all clients, otherwise sends to just that client.
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SyncDebugValues(client) end

---@private
---@param campaign CS.Barotrauma.CampaignMode
---@param botInfo CS.Barotrauma.CharacterInfo
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.TransferPreviousSalaryToBot(campaign, botInfo, client) end

---@param c CS.Barotrauma.Networking.Client
---@param newName string
---@param clientRenamingSelf? boolean
---@return boolean
function CS.Barotrauma.Networking.GameServer.TryChangeClientName(c, newName, clientRenamingSelf) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Networking.GameServer.TrySendCampaignSetupInfo(client) end

---@return CS.Barotrauma.Networking.GameServer.TryStartGameResult
function CS.Barotrauma.Networking.GameServer.TryStartGame() end

---@return boolean
function CS.Barotrauma.Networking.GameServer.TrySwitchSubmarine() end

---@param playerName string
---@overload fun(endpoint: CS.Barotrauma.Networking.Endpoint)
function CS.Barotrauma.Networking.GameServer.UnbanPlayer(playerName) end

---@param team CS.Barotrauma.CharacterTeamType
---@param identifier CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.GameServer.UnlockRecipe(team, identifier) end

---@param deltaTime number
function CS.Barotrauma.Networking.GameServer.Update(deltaTime) end

---@private
---@param message CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.UpdateCharacterInfo(message, sender) end

---@private
function CS.Barotrauma.Networking.GameServer.UpdateClientLobbies() end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.UpdateClientPermissions(client) end

---@private
function CS.Barotrauma.Networking.GameServer.UpdateCrewFrame() end

---@param mission CS.Barotrauma.Mission
function CS.Barotrauma.Networking.GameServer.UpdateMissionState(mission) end

---@private
function CS.Barotrauma.Networking.GameServer.UpdatePing() end

---@param checkActiveVote? boolean
function CS.Barotrauma.Networking.GameServer.UpdateVoteStatus(checkActiveVote) end

---@private
---@param incompatiblePerks CS.Barotrauma.PerkCollection
---@param selectedSub CS.Barotrauma.SubmarineInfo
---@param selectedEnemySub CS.Barotrauma.Option<CS.Barotrauma.SubmarineInfo>
---@param selectedShuttle CS.Barotrauma.SubmarineInfo
---@param selectedMode CS.Barotrauma.GameModePreset
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Networking.GameServer.WarnAndDelayStartGame(incompatiblePerks, selectedSub, selectedEnemySub, selectedShuttle, selectedMode) end

---@private
---@param outmsg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@return nil
---@return userdata
function CS.Barotrauma.Networking.GameServer.WriteChatMessages(outmsg, c) end

---@private
---@param c CS.Barotrauma.Networking.Client
---@param outmsg CS.Barotrauma.Networking.IWriteMessage
---@return nil
---@return userdata
function CS.Barotrauma.Networking.GameServer.WriteClientList(c, outmsg) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param errorStr string
function CS.Barotrauma.Networking.GameServer.WriteEventErrorData(client, errorStr) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.WriteRoundStartFinalize(msg, client) end

---@enum CS.Barotrauma.Networking.GameServer.TryStartGameResult
CS.Barotrauma.Networking.GameServer.TryStartGameResult = {
    Success = 0,
    GameAlreadyStarted = 1,
    PerksExceedAllowance = 2,
    SubmarineNotFound = 3,
    GameModeNotSelected = 4,
    CannotStartMultiplayerCampaign = 5,
}

--- Interface for entities that the clients can send events to the server
---@class CS.Barotrauma.Networking.IClientSerializable: CS.Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IClientSerializable = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.IClientSerializable.ServerEventRead(msg, c) end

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

---@param tempBuffer CS.Barotrauma.Networking.ReadWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.IServerPositionSync.ServerWritePosition(tempBuffer, c) end

--- Interface for entities that the server can send events to the clients
---@class CS.Barotrauma.Networking.IServerSerializable: CS.Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IServerSerializable = {}

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Networking.IServerSerializable.ServerEventWrite(msg, c, extraData) end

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

---@class CS.Barotrauma.Networking.LidgrenServerPeer: CS.Barotrauma.Networking.ServerPeer<CS.Barotrauma.Networking.LidgrenConnection>
---@field private authenticators table<CS.Barotrauma.Networking.AuthenticationTicketKind, CS.Barotrauma.Networking.Authenticator>
--- Connections we've disconnected, but which Lidgren hasn't reported as disconnected yet. NetConnection.Status only changes when the status change message is read, so messages that were received before that (e.g. the rest of the same batch) would otherwise be handled as coming from an unauthenticated connection, and the disconnect reason would get overridden with AuthenticationRequired.
---@field private disconnectingConnections fun(): CS.Lidgren.Network.NetConnection
---@field private incomingLidgrenMessages CS.Lidgren.Network.NetIncomingMessage[]
---@field private netPeerConfiguration CS.Lidgren.Network.NetPeerConfiguration
---@field private netServer CS.Lidgren.Network.NetServer
---@overload fun(ownKey: CS.Barotrauma.Option<integer>, settings: CS.Barotrauma.Networking.ServerSettings, callbacks: CS.Barotrauma.Networking.ServerPeer.Callbacks): CS.Barotrauma.Networking.LidgrenServerPeer
CS.Barotrauma.Networking.LidgrenServerPeer = {}

---@protected
---@param pendingClient CS.Barotrauma.Networking.ServerPeer.PendingClient<CS.Barotrauma.Networking.LidgrenConnection>
function CS.Barotrauma.Networking.LidgrenServerPeer.CheckOwnership(pendingClient) end

function CS.Barotrauma.Networking.LidgrenServerPeer.Close() end

---@param conn CS.Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.LidgrenServerPeer.Disconnect(conn, peerDisconnectPacket) end

---@private
---@return boolean
function CS.Barotrauma.Networking.LidgrenServerPeer.DiscoveringUPnP() end

---@private
function CS.Barotrauma.Networking.LidgrenServerPeer.FinishUPnP() end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param connection CS.Barotrauma.Networking.NetworkConnection
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@return CS.Lidgren.Network.NetSendResult
function CS.Barotrauma.Networking.LidgrenServerPeer.ForwardToLidgren(msg, connection, deliveryMethod) end

---@private
---@param inc CS.Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenServerPeer.HandleConnection(inc) end

---@private
---@param lidgrenMsg CS.Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenServerPeer.HandleDataMessage(lidgrenMsg) end

---@private
---@param inc CS.Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenServerPeer.HandleStatusChanged(inc) end

---@private
function CS.Barotrauma.Networking.LidgrenServerPeer.InitUPnP() end

---@private
---@param steamId CS.Steamworks.SteamId
---@param ownerId CS.Steamworks.SteamId
---@param status CS.Steamworks.AuthResponse
function CS.Barotrauma.Networking.LidgrenServerPeer.OnSteamAuthChange(steamId, ownerId, status) end

---@protected
---@param packet CS.Barotrauma.Networking.ClientAuthTicketAndVersionPacket
---@param pendingClient CS.Barotrauma.Networking.ServerPeer.PendingClient<CS.Barotrauma.Networking.LidgrenConnection>
function CS.Barotrauma.Networking.LidgrenServerPeer.ProcessAuthTicket(packet, pendingClient) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param conn CS.Barotrauma.Networking.NetworkConnection
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? boolean
function CS.Barotrauma.Networking.LidgrenServerPeer.Send(msg, conn, deliveryMethod, compressPastThreshold) end

---@protected
---@param conn CS.Barotrauma.Networking.LidgrenConnection
---@param headers CS.Barotrauma.Networking.PeerPacketHeaders
---@param body CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.LidgrenServerPeer.SendMsgInternal(conn, headers, body) end

function CS.Barotrauma.Networking.LidgrenServerPeer.Start() end

---@param deltaTime number
function CS.Barotrauma.Networking.LidgrenServerPeer.Update(deltaTime) end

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

---@class CS.Barotrauma.Networking.ModSender
---@field IsDisposed boolean
---@field Ready boolean
---@field Extension string
---@field UploadFolder string
---@overload fun(): CS.Barotrauma.Networking.ModSender
CS.Barotrauma.Networking.ModSender = {}

---@async
---@param mod CS.Barotrauma.ContentPackage
---@return CS.System.Threading.Tasks.Task
function CS.Barotrauma.Networking.ModSender.CompressMod(mod) end

---@private
function CS.Barotrauma.Networking.ModSender.DeleteDir() end

function CS.Barotrauma.Networking.ModSender.Dispose() end

---@param mod CS.Barotrauma.ContentPackage
---@return string
function CS.Barotrauma.Networking.ModSender.GetCompressedModPath(mod) end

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
---@field Character CS.Barotrauma.Character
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

---@param entity CS.Barotrauma.Entity
---@return string
function CS.Barotrauma.Networking.OrderChatMessage.NameFromEntityOrNull(entity) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@return CS.Barotrauma.Networking.OrderChatMessage.OrderMessageInfo
function CS.Barotrauma.Networking.OrderChatMessage.ReadOrder(msg) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@return nil
---@return userdata
function CS.Barotrauma.Networking.OrderChatMessage.ServerWrite(msg, c) end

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

---@class CS.Barotrauma.Networking.P2PServerPeer: CS.Barotrauma.Networking.ServerPeer<CS.Barotrauma.Networking.P2PConnection>
---@field private ownerEndpoint CS.Barotrauma.Networking.P2PEndpoint
---@field private started boolean
---@overload fun(ownerEp: CS.Barotrauma.Networking.P2PEndpoint, ownerKey: integer, settings: CS.Barotrauma.Networking.ServerSettings, callbacks: CS.Barotrauma.Networking.ServerPeer.Callbacks): CS.Barotrauma.Networking.P2PServerPeer
CS.Barotrauma.Networking.P2PServerPeer = {}

function CS.Barotrauma.Networking.P2PServerPeer.Close() end

---@param conn CS.Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2PServerPeer.Disconnect(conn, peerDisconnectPacket) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.P2PServerPeer.ForwardToOwnerProcess(msg) end

---@private
---@param inc CS.Barotrauma.Networking.IReadMessage
---@return nil
---@return CS.Barotrauma.Networking.P2PEndpoint
function CS.Barotrauma.Networking.P2PServerPeer.HandleDataMessage(inc) end

---@protected
---@param packet CS.Barotrauma.Networking.ClientAuthTicketAndVersionPacket
---@param pendingClient CS.Barotrauma.Networking.ServerPeer.PendingClient<CS.Barotrauma.Networking.P2PConnection>
function CS.Barotrauma.Networking.P2PServerPeer.ProcessAuthTicket(packet, pendingClient) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param conn CS.Barotrauma.Networking.NetworkConnection
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? boolean
function CS.Barotrauma.Networking.P2PServerPeer.Send(msg, conn, deliveryMethod, compressPastThreshold) end

---@private
---@param endpoint CS.Barotrauma.Networking.P2PEndpoint
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2PServerPeer.SendDisconnectMessage(endpoint, peerDisconnectPacket) end

---@protected
---@param conn CS.Barotrauma.Networking.P2PConnection
---@param headers CS.Barotrauma.Networking.PeerPacketHeaders
---@param body CS.Barotrauma.INetSerializableStruct
---@overload fun(connEndpoint: CS.Barotrauma.Networking.P2PEndpoint, headers: CS.Barotrauma.Networking.PeerPacketHeaders, body: CS.Barotrauma.INetSerializableStruct)
function CS.Barotrauma.Networking.P2PServerPeer.SendMsgInternal(conn, headers, body) end

function CS.Barotrauma.Networking.P2PServerPeer.Start() end

---@param deltaTime number
function CS.Barotrauma.Networking.P2PServerPeer.Update(deltaTime) end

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

---@class CS.Barotrauma.Networking.PreviousPlayer
---@field AccountInfo CS.Barotrauma.Networking.AccountInfo
---@field Address CS.Barotrauma.Networking.Address
---@field Karma number
---@field KarmaKickCount integer
---@field KickVoters CS.Barotrauma.Networking.Client[]
---@field Name string
---@overload fun(c: CS.Barotrauma.Networking.Client): CS.Barotrauma.Networking.PreviousPlayer
CS.Barotrauma.Networking.PreviousPlayer = {}

---@param c CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Networking.PreviousPlayer.MatchesClient(c) end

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
---@field IsShuttleInsideLevel boolean
---@field RespawnShuttles fun(): CS.Barotrauma.Submarine
--- How much skills drop towards the job's default skill levels when dying
---@field SkillLossPercentageOnDeath number
--- How much more the skills drop towards the job's default skill levels when dying, in addition to SkillLossPercentageOnDeath, if the player chooses to respawn in the middle of the round
---@field SkillLossPercentageOnImmediateRespawn number
---@field UseDeathPrompt boolean
---@field UsingShuttle boolean
---@field private maxTransportTime number
---@field private networkMember CS.Barotrauma.Networking.NetworkMember
---@field private respawnContainers table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Items.Components.ItemContainer[]>
---@field private respawnShuttles table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Submarine>
---@field private shuttleDoors table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Items.Components.Door[]>
---@field private shuttleEmptyTimer number
---@field private shuttleSteering table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Items.Components.Steering[]>
---@field private teamSpecificStates table<CS.Barotrauma.CharacterTeamType, CS.Barotrauma.Networking.RespawnManager.TeamSpecificState>
---@field private updateReturnTimer number
---@overload fun(networkMember: CS.Barotrauma.Networking.NetworkMember, shuttleInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.Networking.RespawnManager
CS.Barotrauma.Networking.RespawnManager = {}

---@param team CS.Barotrauma.CharacterTeamType
---@return boolean
function CS.Barotrauma.Networking.RespawnManager.CanRespawnAgain(team) end

---@private
---@param deltaTime number
---@return boolean
function CS.Barotrauma.Networking.RespawnManager.CheckShuttleEmpty(deltaTime) end

---@private
---@param c CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Networking.RespawnManager.ClientHasChosenNewBotViaShuttle(c) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.DispatchShuttle(teamSpecificState) end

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

---@private
---@param teamId CS.Barotrauma.CharacterTeamType
---@return CS.Barotrauma.CharacterInfo[]
function CS.Barotrauma.Networking.RespawnManager.GetBotsToRespawn(teamId) end

---@private
---@param teamId CS.Barotrauma.CharacterTeamType
---@return fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.RespawnManager.GetClientsToRespawn(teamId) end

---@private
---@return integer
function CS.Barotrauma.Networking.RespawnManager.GetMinCharactersToRespawn() end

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
---@return string
function CS.Barotrauma.Networking.RespawnManager.GetRespawnShuttleText(team) end

---@private
---@param team CS.Barotrauma.CharacterTeamType
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Networking.RespawnManager.GetShuttle(team) end

---@private
---@param team CS.Barotrauma.CharacterTeamType
---@return string
function CS.Barotrauma.Networking.RespawnManager.GetTeamNameText(team) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Networking.RespawnManager.GiveRespawnPenaltyAffliction(character) end

---@private
---@param c CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Networking.RespawnManager.IsRespawnDecisionPendingForClient(c) end

---@private
---@param sender CS.FarseerPhysics.Dynamics.Fixture
---@param other CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Networking.RespawnManager.OnShuttleCollision(sender, other, contact) end

--- Reduce any skill gains the character may have made over the job's default skill levels by percentages defined in server settings. There are two reductions, a base one that always applies, and an extra loss that only applies when the player chooses to respawn ASAP rather than wait.
---@param characterInfo CS.Barotrauma.CharacterInfo
---@param applyExtraSkillLoss? boolean
function CS.Barotrauma.Networking.RespawnManager.ReduceCharacterSkillsOnDeath(characterInfo, applyExtraSkillLoss) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.ResetShuttle(teamSpecificState) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@overload fun(shuttlePos: (CS.Microsoft.Xna.Framework.Vector2 | nil))
function CS.Barotrauma.Networking.RespawnManager.RespawnCharacters(teamSpecificState) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Networking.RespawnManager.ServerEventWrite(msg, c, extraData) end

---@private
---@param team CS.Barotrauma.CharacterTeamType
---@param bodyType CS.FarseerPhysics.BodyType
function CS.Barotrauma.Networking.RespawnManager.SetShuttleBodyType(team, bodyType) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@return boolean
---@overload fun(characterToRespawnCount: integer): boolean
function CS.Barotrauma.Networking.RespawnManager.ShouldStartRespawnCountdown(teamSpecificState) end

---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.Update(deltaTime) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.UpdateReturning(teamSpecificState, deltaTime) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.UpdateReturningProjSpecific(teamSpecificState, deltaTime) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.UpdateTransporting(teamSpecificState, deltaTime) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime number
function CS.Barotrauma.Networking.RespawnManager.UpdateTransportingProjSpecific(teamSpecificState, deltaTime) end

---@private
---@param teamSpecificState CS.Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.UpdateWaiting(teamSpecificState) end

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

---@class CS.Barotrauma.Networking.ServerEntityEvent: CS.Barotrauma.Networking.NetEntityEvent
---@field CreateTime number
---@field Serializable CS.Barotrauma.Networking.IServerSerializable
---@field private createTime number
---@overload fun(serializableEntity: CS.Barotrauma.Networking.IServerSerializable, id: integer, pluginContentPackageHash: CS.Barotrauma.Option<integer>): CS.Barotrauma.Networking.ServerEntityEvent
CS.Barotrauma.Networking.ServerEntityEvent = {}

function CS.Barotrauma.Networking.ServerEntityEvent.ResetCreateTime() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param recipient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEvent.Write(msg, recipient) end

---@class CS.Barotrauma.Networking.ServerEntityEventManager: CS.Barotrauma.Networking.NetEntityEventManager
---@field Events CS.Barotrauma.Networking.ServerEntityEvent[]
---@field UniqueEvents CS.Barotrauma.Networking.ServerEntityEvent[]
---@field private ID integer
---@field private bufferedEvents CS.Barotrauma.Networking.ServerEntityEventManager.BufferedEvent[]
---@field private events CS.Barotrauma.Networking.ServerEntityEvent[]
---@field private lastEventCountHighWarning number
---@field private lastSentToAll integer
---@field private lastSentToAnyone integer
---@field private lastSentToAnyoneTime number
---@field private lastWarningTime number
---@field private server CS.Barotrauma.Networking.GameServer
---@field private uniqueEvents CS.Barotrauma.Networking.ServerEntityEvent[]
---@overload fun(server: CS.Barotrauma.Networking.GameServer): CS.Barotrauma.Networking.ServerEntityEventManager
CS.Barotrauma.Networking.ServerEntityEventManager = {}

---@private
---@param bufferedEvent CS.Barotrauma.Networking.ServerEntityEventManager.BufferedEvent
function CS.Barotrauma.Networking.ServerEntityEventManager.BufferEvent(bufferedEvent) end

function CS.Barotrauma.Networking.ServerEntityEventManager.Clear() end

---@param entity CS.Barotrauma.Networking.IServerSerializable
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
---@param pluginContentPackageHash CS.Barotrauma.Option<integer>
function CS.Barotrauma.Networking.ServerEntityEventManager.CreateEvent(entity, extraData, pluginContentPackageHash) end

--- Returns a list of events that should be sent to the client from the eventList
---@private
---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.Networking.NetEntityEvent[]
function CS.Barotrauma.Networking.ServerEntityEventManager.GetEventsToSync(client) end

---@private
---@param events fun(): CS.Barotrauma.Networking.NetEntityEvent
---@param maxEventsToList integer
---@return string
function CS.Barotrauma.Networking.ServerEntityEventManager.GetHighEventCountsWarning(events, maxEventsToList) end

--- Returns the number of seconds since the last event the client hasn't yet received was created - or, in other words, how many seconds the client is behind on the events. 0 if the client is up-to-date (received all the events the server has created).
---@param client CS.Barotrauma.Networking.Client
---@return number
function CS.Barotrauma.Networking.ServerEntityEventManager.HowManySecondsClientIsBehind(client) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEventManager.InitClientMidRoundSync(client) end

--- Read the events from the message, ignoring ones we've already received
---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEventManager.Read(msg, sender) end

---@protected
---@param buffer CS.Barotrauma.Networking.IReadMessage
---@param entity CS.Barotrauma.Networking.INetSerializable
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEventManager.ReadEvent(buffer, entity, sender) end

---@param clients CS.Barotrauma.Networking.Client[]
function CS.Barotrauma.Networking.ServerEntityEventManager.Update(clients) end

---@param client CS.Barotrauma.Networking.Client
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@return nil
---@return userdata
---@overload fun(client: CS.Barotrauma.Networking.Client, msg: CS.Barotrauma.Networking.IWriteMessage): nil, userdata, CS.Barotrauma.Networking.NetEntityEvent[]
function CS.Barotrauma.Networking.ServerEntityEventManager.Write(client, msg) end

---@protected
---@param buffer CS.Barotrauma.Networking.IWriteMessage
---@param entityEvent CS.Barotrauma.Networking.NetEntityEvent
---@param recipient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEventManager.WriteEvent(buffer, entityEvent, recipient) end

---@class CS.Barotrauma.Networking.ServerEntityEventManager.BufferedEvent
---@field Character CS.Barotrauma.Character
---@field CharacterStateID integer
---@field Data CS.Barotrauma.Networking.ReadWriteMessage
---@field IsProcessed boolean
---@field PluginContentPackageHash integer
---@field RequireCharacter boolean
---@field Sender CS.Barotrauma.Networking.Client
---@field TargetEntity CS.Barotrauma.Networking.IClientSerializable
---@overload fun(pluginContentPackageHash: integer, sender: CS.Barotrauma.Networking.Client, senderCharacter: CS.Barotrauma.Character, characterStateID: integer, targetEntity: CS.Barotrauma.Networking.IClientSerializable, data: CS.Barotrauma.Networking.ReadWriteMessage): CS.Barotrauma.Networking.ServerEntityEventManager.BufferedEvent
CS.Barotrauma.Networking.ServerEntityEventManager.BufferedEvent = {}

---@class CS.Barotrauma.Networking.ServerLog
---@field LinesPerFile integer
---@field ServerName string
---@field private lines fun(): CS.Barotrauma.Networking.ServerLog.LogMessage
---@field private linesPerFile integer
---@field private messageColor table<CS.Barotrauma.Networking.ServerLog.MessageType, CS.Microsoft.Xna.Framework.Color>
---@field private messageTypeName table<CS.Barotrauma.Networking.ServerLog.MessageType, string>
---@field private unsavedLines fun(): CS.Barotrauma.Networking.ServerLog.LogMessage
---@field SavePath string
---@overload fun(serverName: string): CS.Barotrauma.Networking.ServerLog
CS.Barotrauma.Networking.ServerLog = {}

function CS.Barotrauma.Networking.ServerLog.Save() end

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

---@class CS.Barotrauma.Networking.ServerPeer
---@field protected callbacks CS.Barotrauma.Networking.ServerPeer.Callbacks
CS.Barotrauma.Networking.ServerPeer = {}

function CS.Barotrauma.Networking.ServerPeer.Close() end

---@param conn CS.Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket CS.Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.ServerPeer.Disconnect(conn, peerDisconnectPacket) end

---@protected
---@overload fun(conn: CS.Barotrauma.Networking.NetworkConnection)
function CS.Barotrauma.Networking.ServerPeer.LogMalformedMessage() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param conn CS.Barotrauma.Networking.NetworkConnection
---@param deliveryMethod CS.Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? boolean
function CS.Barotrauma.Networking.ServerPeer.Send(msg, conn, deliveryMethod, compressPastThreshold) end

---@protected
---@param serverSettings CS.Barotrauma.Networking.ServerSettings
---@param connection CS.Barotrauma.Networking.NetworkConnection
---@return boolean
function CS.Barotrauma.Networking.ServerPeer.ShouldAskForPassword(serverSettings, connection) end

function CS.Barotrauma.Networking.ServerPeer.Start() end

---@param deltaTime number
function CS.Barotrauma.Networking.ServerPeer.Update(deltaTime) end

---@class CS.Barotrauma.Networking.ServerPeer.Callbacks
---@field OnDisconnect fun(connection: CS.Barotrauma.Networking.NetworkConnection, peerDisconnectPacket: CS.Barotrauma.Networking.PeerDisconnectPacket)
---@field OnInitializationComplete fun(connection: CS.Barotrauma.Networking.NetworkConnection, clientName: string)
---@field OnMessageReceived fun(connection: CS.Barotrauma.Networking.NetworkConnection, message: CS.Barotrauma.Networking.IReadMessage)
---@field OnOwnerDetermined fun(connection: CS.Barotrauma.Networking.NetworkConnection)
---@field OnShutdown fun()
---@overload fun(OnMessageReceived: (fun(connection: CS.Barotrauma.Networking.NetworkConnection, message: CS.Barotrauma.Networking.IReadMessage)), OnDisconnect: (fun(connection: CS.Barotrauma.Networking.NetworkConnection, peerDisconnectPacket: CS.Barotrauma.Networking.PeerDisconnectPacket)), OnInitializationComplete: (fun(connection: CS.Barotrauma.Networking.NetworkConnection, clientName: string)), OnShutdown: (fun()), OnOwnerDetermined: (fun(connection: CS.Barotrauma.Networking.NetworkConnection))): CS.Barotrauma.Networking.ServerPeer.Callbacks
CS.Barotrauma.Networking.ServerPeer.Callbacks = {}

---@class CS.Barotrauma.Networking.ServerPeer.ClientConnectionData<TConnection>
---@field Connection TConnection
---@field Defragmenter CS.Barotrauma.Networking.MessageDefragmenter
---@field Fragmenter CS.Barotrauma.Networking.MessageFragmenter
---@overload fun(connection: TConnection): CS.Barotrauma.Networking.ServerPeer.ClientConnectionData<TConnection>
CS.Barotrauma.Networking.ServerPeer.ClientConnectionData = {}

---@class CS.Barotrauma.Networking.ServerPeer.PendingClient<TConnection>
---@field AccountInfo CS.Barotrauma.Networking.AccountInfo
---@field AuthSessionStarted boolean
---@field Connection TConnection
---@field InitializationStep CS.Barotrauma.Networking.ConnectionInitialization
---@field Name string
---@field OwnerKey CS.Barotrauma.Option<integer>
---@field PasswordRetries integer
---@field PasswordSalt integer | nil
---@field TimeOut number
---@field UpdateTime number
---@overload fun(conn: TConnection): CS.Barotrauma.Networking.ServerPeer.PendingClient<TConnection>
CS.Barotrauma.Networking.ServerPeer.PendingClient = {}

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
---@field LastUpdateIdForFlag table<CS.Barotrauma.Networking.ServerSettings.NetFlags, integer>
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
---@field private karmaEnabled boolean
---@field private karmaPreset string
---@field private maxLagCompensation integer
---@field private maxPlayers integer
---@field private modeSelectionMode CS.Barotrauma.Networking.SelectionMode
---@field private netProperties table<integer, CS.Barotrauma.Networking.ServerSettings.NetPropertyData>
---@field private password string
---@field private playstyleSelection CS.Barotrauma.Networking.PlayStyle
---@field private respawnMode CS.Barotrauma.Networking.RespawnMode
---@field private selectedLevelDifficulty number
---@field private serverMessageText string
---@field private serverName string
---@field private subSelectionMode CS.Barotrauma.Networking.SelectionMode
---@field private tickRate integer
---@field private traitorDangerLevel integer
---@field private traitorProbability number
---@field private traitorsMinPlayerCount integer
---@field private voiceChatEnabled boolean
---@field ClientPermissionsFile string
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
---@field SubmarineSeparatorChar string
---@overload fun(networkMember: CS.Barotrauma.Networking.NetworkMember, serverName: string, port: integer, queryPort: integer, maxPlayers: integer, isPublic: boolean, enableUPnP: boolean): CS.Barotrauma.Networking.ServerSettings
CS.Barotrauma.Networking.ServerSettings = {}

---@private
---@param monsterEnabled fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, boolean>
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.Networking.ServerSettings.ExtractAndSortKeys(monsterEnabled) end

function CS.Barotrauma.Networking.ServerSettings.ForcePropertyUpdate() end

---@param c CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.Networking.ServerSettings.NetFlags
function CS.Barotrauma.Networking.ServerSettings.GetRequiredFlags(c) end

---@private
function CS.Barotrauma.Networking.ServerSettings.InitMonstersEnabled() end

---@private
function CS.Barotrauma.Networking.ServerSettings.InitProjSpecific() end

---@private
---@param c CS.Barotrauma.Networking.Client
---@param flag CS.Barotrauma.Networking.ServerSettings.NetFlags
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.IsFlagRequired(c, flag) end

---@param input integer[]
---@param salt integer
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.IsPasswordCorrect(input, salt) end

function CS.Barotrauma.Networking.ServerSettings.LoadClientPermissions() end

---@private
function CS.Barotrauma.Networking.ServerSettings.LoadSettings() end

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
---@overload fun(incMsg: CS.Barotrauma.Networking.IReadMessage, c: CS.Barotrauma.Networking.Client)
function CS.Barotrauma.Networking.ServerSettings.ReadPerks(msg) end

---@param password integer[]
---@param salt integer
---@return integer[]
function CS.Barotrauma.Networking.ServerSettings.SaltPassword(password, salt) end

function CS.Barotrauma.Networking.ServerSettings.SaveClientPermissions() end

function CS.Barotrauma.Networking.ServerSettings.SaveSettings() end

---@param current string
---@return string
function CS.Barotrauma.Networking.ServerSettings.SelectNonHiddenSubmarine(current) end

---@param outMsg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerSettings.ServerAdminWrite(outMsg, c) end

---@param incMsg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerSettings.ServerRead(incMsg, c) end

---@param outMsg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerSettings.ServerWrite(outMsg, c) end

---@param password string
function CS.Barotrauma.Networking.ServerSettings.SetPassword(password) end

---@return CS.Barotrauma.Networking.ServerSettings.NetFlags
function CS.Barotrauma.Networking.ServerSettings.UnsentFlags() end

---@param flag CS.Barotrauma.Networking.ServerSettings.NetFlags
function CS.Barotrauma.Networking.ServerSettings.UpdateFlag(flag) end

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

---@private
---@param outMsg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerSettings.WriteNetProperties(outMsg, c) end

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
---@field LastUpdateID integer
---@field Name CS.Barotrauma.Identifier
---@field Value any
---@field private lastSyncedValue any
---@field private parentObject any
---@field private property CS.Barotrauma.SerializableProperty
---@field private typeString string
---@overload fun(parentObject: any, property: CS.Barotrauma.SerializableProperty, typeString: string): CS.Barotrauma.Networking.ServerSettings.NetPropertyData
CS.Barotrauma.Networking.ServerSettings.NetPropertyData = {}

function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.ForceUpdate() end

---@param a any
---@param b any
---@return boolean
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.PropEquals(a, b) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.Read(msg) end

function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.SyncValue() end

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

---@class CS.Barotrauma.Networking.VoipConfig
---@field BITRATE integer
---@field BUFFER_SIZE integer
---@field FREQUENCY integer
---@field MAX_COMPRESSED_SIZE integer
---@field SEND_INTERVAL CS.System.TimeSpan
CS.Barotrauma.Networking.VoipConfig = {}

---@return CS.Concentus.Structs.OpusDecoder
function CS.Barotrauma.Networking.VoipConfig.CreateDecoder() end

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

---@class CS.Barotrauma.Networking.VoipServer
---@field private lastSendTime table<CS.Barotrauma.Networking.VoipQueue, CS.System.DateTime>
---@field private netServer CS.Barotrauma.Networking.ServerPeer
---@field private queues CS.Barotrauma.Networking.VoipQueue[]
---@overload fun(server: CS.Barotrauma.Networking.ServerPeer): CS.Barotrauma.Networking.VoipServer
CS.Barotrauma.Networking.VoipServer = {}

---@private
---@param sender CS.Barotrauma.Networking.Client
---@param recipient CS.Barotrauma.Networking.Client
---@return boolean
---@return number
---@return boolean
function CS.Barotrauma.Networking.VoipServer.CanReceive(sender, recipient) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param connectedClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Networking.VoipServer.Read(inc, connectedClient) end

---@param queue CS.Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipServer.RegisterQueue(queue) end

---@param clients CS.Barotrauma.Networking.Client[]
function CS.Barotrauma.Networking.VoipServer.SendToClients(clients) end

---@param queue CS.Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipServer.UnregisterQueue(queue) end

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
