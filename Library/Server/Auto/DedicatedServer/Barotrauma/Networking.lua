---@meta
--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.Networking

---@class Barotrauma.Networking.BannedPlayer: System.Object
---@field Expired System.Boolean
---@field Name System.String
---@field AddressOrAccountId Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>
---@field Reason System.String
---@field ExpirationTime Barotrauma.Option<Barotrauma.SerializableDateTime>
---@field UniqueIdentifier System.UInt32
---@field private LastIdentifier System.UInt32
---@overload fun(name: System.String, addressOrAccountId: Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>, reason: System.String, expirationTime: Barotrauma.Option<Barotrauma.SerializableDateTime>): Barotrauma.Networking.BannedPlayer
CS.Barotrauma.Networking.BannedPlayer = {}

---@nodiscard
---@param client Barotrauma.Networking.Client
---@return System.Boolean
function CS.Barotrauma.Networking.BannedPlayer.MatchesClient(client) end

---@param name System.String
---@param addressOrAccountId Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>
---@param reason System.String
---@param expirationTime Barotrauma.Option<Barotrauma.SerializableDateTime>
---@return Barotrauma.Networking.BannedPlayer
function CS.Barotrauma.Networking.BannedPlayer.__new(name, addressOrAccountId, reason, expirationTime) end

---@class Barotrauma.Networking.BanList: System.Object
---@field BannedPlayers System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.BannedPlayer>
---@field BannedNames System.Collections.Generic.IEnumerable<System.String>
---@field BannedAddresses System.Collections.Generic.IEnumerable<Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>>
---@field private bannedPlayers System.Collections.Generic.List<Barotrauma.Networking.BannedPlayer>
---@field private SavePath System.String
---@field private LegacySavePath System.String
---@overload fun(): Barotrauma.Networking.BanList
CS.Barotrauma.Networking.BanList = {}

---@private
function CS.Barotrauma.Networking.BanList.LoadLegacyBanList() end

---@private
function CS.Barotrauma.Networking.BanList.LoadBanList() end

---@private
function CS.Barotrauma.Networking.BanList.RemoveExpired() end

---@nodiscard
---@overload fun(address: Barotrauma.Networking.Address): System.Boolean, System.String
---@overload fun(accountId: Barotrauma.Networking.AccountId): System.Boolean, System.String
---@overload fun(accountInfo: Barotrauma.Networking.AccountInfo): System.Boolean, System.String
---@param endpoint Barotrauma.Networking.Endpoint
---@return System.Boolean
---@return System.String # reason
function CS.Barotrauma.Networking.BanList.IsBanned(endpoint) end

---@overload fun(name: System.String, addressOrAccountId: Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>, reason: System.String, duration: System.TimeSpan | nil)
---@param name System.String
---@param endpoint Barotrauma.Networking.Endpoint
---@param reason System.String
---@param duration System.TimeSpan | nil
function CS.Barotrauma.Networking.BanList.BanPlayer(name, endpoint, reason, duration) end

---@overload fun(addressOrAccountId: Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>)
---@param endpoint Barotrauma.Networking.Endpoint
function CS.Barotrauma.Networking.BanList.UnbanPlayer(endpoint) end

---@private
---@param banned Barotrauma.Networking.BannedPlayer
function CS.Barotrauma.Networking.BanList.RemoveBan(banned) end

function CS.Barotrauma.Networking.BanList.Save() end

---@param outMsg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.BanList.ServerAdminWrite(outMsg, c) end

---@nodiscard
---@param incMsg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
---@return System.Boolean
function CS.Barotrauma.Networking.BanList.ServerAdminRead(incMsg, c) end

---@private
function CS.Barotrauma.Networking.BanList.InitProjectSpecific() end

---@return Barotrauma.Networking.BanList
function CS.Barotrauma.Networking.BanList.__new() end

---@class Barotrauma.Networking.ChatMessage: System.Object
---@field TranslatedText System.String
---@field SenderCharacter Barotrauma.Character
---@field Color Microsoft.Xna.Framework.Color
---@field TextWithSender System.String
---@field NetStateID System.UInt16
---@field ChatMode Barotrauma.ChatMode
---@field Text System.String
---@field private translatedText System.String
---@field Type Barotrauma.Networking.ChatMessageType
---@field ChangeType Barotrauma.Networking.PlayerConnectionChangeType
---@field IconStyle System.String
---@field Sender Barotrauma.Entity
---@field SenderClient Barotrauma.Networking.Client
---@field SenderName System.String
---@field private customTextColor Microsoft.Xna.Framework.Color | nil
---@field MaxLength System.Int32
---@field MaxMessagesPerPacket System.Int32
---@field SpeakRange System.Single
---@field SpeakRangeVOIP System.Single
---@field BlockedBySpamFilterTime System.Single
---@field private dateTimeFormatLongTimePattern System.String
---@field MessageColor Microsoft.Xna.Framework.Color[]
---@field LastID System.UInt16
---@field private MinGarbleAmount System.Single
CS.Barotrauma.Networking.ChatMessage = {}

---@private
---@nodiscard
---@param client Barotrauma.Networking.Client
---@param text System.String
---@return System.String
function CS.Barotrauma.Networking.ChatMessage.SanitizeText(client, text) end

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ChatMessage.ServerRead(msg, c) end

---@param c Barotrauma.Networking.Client
---@param messageText System.String
---@param similarityMultiplier? System.Single
---@return nil
---@return System.Boolean # flaggedAsSpam
function CS.Barotrauma.Networking.ChatMessage.HandleSpamFilter(c, messageText, similarityMultiplier) end

---@nodiscard
---@param c Barotrauma.Networking.Client
---@return System.Int32
function CS.Barotrauma.Networking.ChatMessage.EstimateLengthBytesServer(c) end

---@param segmentTable Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment>
---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@return nil
---@return Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment> # segmentTable
function CS.Barotrauma.Networking.ChatMessage.ServerWrite(segmentTable, msg, c) end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.ChatMessage.GetTimeStamp() end

---@nodiscard
---@param senderName System.String
---@param text System.String
---@param type Barotrauma.Networking.ChatMessageType
---@param sender Barotrauma.Entity
---@param client? Barotrauma.Networking.Client
---@param changeType? Barotrauma.Networking.PlayerConnectionChangeType
---@param textColor? Microsoft.Xna.Framework.Color | nil
---@return Barotrauma.Networking.ChatMessage
function CS.Barotrauma.Networking.ChatMessage.Create(senderName, text, type, sender, client, changeType, textColor) end

---@nodiscard
---@param message System.String
---@return System.String
---@return System.String # messageWithoutCommand
function CS.Barotrauma.Networking.ChatMessage.GetChatMessageCommand(message) end

---@nodiscard
---@param listener Barotrauma.Entity
---@param sender Barotrauma.Entity
---@param range System.Single
---@param obstructionMultiplier? System.Single
---@return System.Single
function CS.Barotrauma.Networking.ChatMessage.GetGarbleAmount(listener, sender, range, obstructionMultiplier) end

---@nodiscard
---@overload fun(text: System.String, garbleAmount: System.Single): System.String
---@overload fun(message: System.String, type: Barotrauma.Networking.ChatMessageType, sender: Barotrauma.Character, receiver: Barotrauma.Character): System.String
---@overload fun(listener: Barotrauma.Entity, sender: Barotrauma.Entity, text: System.String, range: System.Single, obstructionMultiplier?: System.Single): System.String
---@param listener Barotrauma.Entity
---@return System.String
function CS.Barotrauma.Networking.ChatMessage.ApplyDistanceEffect(listener) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.ChatMessage.EstimateLengthBytesClient() end

---@nodiscard
---@overload fun(sender: Barotrauma.Character, ignoreJamming?: System.Boolean): System.Boolean, Barotrauma.Items.Components.WifiComponent
---@param sender Barotrauma.Character
---@param ignoreJamming? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Networking.ChatMessage.CanUseRadio(sender, ignoreJamming) end

---@class Barotrauma.Networking.Client: System.Object
---@field JobPreferences System.Collections.Generic.List<Barotrauma.JobVariant>
---@field CharacterInfo Barotrauma.CharacterInfo
---@field Connection Barotrauma.Networking.NetworkConnection
---@field Karma System.Single
---@field KickVoteCount System.Int32
---@field AccountId Barotrauma.Option<Barotrauma.Networking.AccountId>
---@field TeamID Barotrauma.CharacterTeamType
---@field Character Barotrauma.Character
---@field SpectatePos Microsoft.Xna.Framework.Vector2 | nil
---@field Spectating System.Boolean
---@field Muted System.Boolean
---@field HasPermissions System.Boolean
---@field VoipQueue Barotrauma.Networking.VoipQueue
---@field InGame System.Boolean
---@field VoiceEnabled System.Boolean
---@field VoipServerDecoder Barotrauma.VoipServerDecoder
---@field LastRecvClientListUpdate System.UInt16
---@field LastSentServerSettingsUpdate System.UInt16
---@field LastRecvServerSettingsUpdate System.UInt16
---@field LastRecvLobbyUpdate System.UInt16
---@field InitialLobbyUpdateSent System.Boolean
---@field LastSentChatMsgID System.UInt16
---@field LastRecvChatMsgID System.UInt16
---@field LastSentEntityEventID System.UInt16
---@field LastRecvEntityEventID System.UInt16
---@field LastRecvCampaignUpdate System.Collections.Generic.Dictionary<Barotrauma.MultiPlayerCampaign.NetFlags, System.UInt16>
---@field LastRecvCampaignSave System.UInt16
---@field LastCampaignSaveSendTime System.ValueTuple<System.UInt16, System.Single>
---@field ChatMsgQueue System.Collections.Generic.List<Barotrauma.Networking.ChatMessage>
---@field LastChatMsgQueueID System.UInt16
---@field LastSentChatMessages System.Collections.Generic.List<System.String>
---@field ChatSpamSpeed System.Single
---@field ChatSpamTimer System.Single
---@field ChatSpamCount System.Int32
---@field RejectedName System.String
---@field KickAFKTimer System.Single
---@field MidRoundSyncTimeOut System.Double
---@field NeedsMidRoundSync System.Boolean
---@field UnreceivedEntityEventCount System.UInt16
---@field FirstNewEventID System.UInt16
---@field HasJoinedRoundDelegateFired System.Boolean
---@field EntityEventLastSent System.Collections.Generic.Dictionary<System.UInt16, System.Double>
---@field PositionUpdateLastSent System.Collections.Generic.Dictionary<Barotrauma.Entity, System.Single>
---@field PendingPositionUpdates System.Collections.Generic.Queue<Barotrauma.Entity>
---@field ReadyToStart System.Boolean
---@field AssignedJob Barotrauma.JobVariant
---@field DeleteDisconnectedTimer System.Single
---@field JoinTime System.DateTime
---@field LastNameChangeTime System.DateTime
---@field private characterInfo Barotrauma.CharacterInfo
---@field PendingName System.String
---@field SpectateOnly System.Boolean
---@field AFK System.Boolean
---@field WaitForNextRoundRespawn System.Boolean | nil
---@field KarmaKickCount System.Int32
---@field private syncedKarma System.Single
---@field private karma System.Single
---@field private kickVoters System.Collections.Generic.List<Barotrauma.Networking.Client>
---@field PreviousCharacter System.WeakReference<Barotrauma.Character>
---@field Name System.String
---@field NameId System.UInt16
---@field SessionId System.Byte
---@field AccountInfo Barotrauma.Networking.AccountInfo
---@field Language Barotrauma.LanguageIdentifier
---@field Ping System.UInt16
---@field PreferredJob Barotrauma.Identifier
---@field private teamID Barotrauma.CharacterTeamType
---@field PreferredTeam Barotrauma.CharacterTeamType
---@field private character Barotrauma.Character
---@field UsingFreeCam System.Boolean
---@field CharacterID System.UInt16
---@field private spectatePos Microsoft.Xna.Framework.Vector2
---@field private muted System.Boolean
---@field private inGame System.Boolean
---@field HasSpawned System.Boolean
---@field GivenAchievements System.Collections.Generic.HashSet<Barotrauma.Identifier>
---@field Permissions Barotrauma.Networking.ClientPermissions
---@field package PermittedConsoleCommands System.Collections.Generic.HashSet<Barotrauma.DebugConsole.Command>
---@field private votes System.Object[]
---@field NameChangeCoolDown System.TimeSpan
---@field MaxNameLength System.Int32
---@overload fun(name: System.String, sessionId: System.Byte): Barotrauma.Networking.Client
CS.Barotrauma.Networking.Client = {}

function CS.Barotrauma.Networking.Client.InitClientSync() end

---@nodiscard
---@param name System.String
---@param serverSettings Barotrauma.Networking.ServerSettings
---@return System.Boolean
function CS.Barotrauma.Networking.Client.IsValidName(name, serverSettings) end

---@nodiscard
---@param address Barotrauma.Networking.Address
---@return System.Boolean
function CS.Barotrauma.Networking.Client.AddressMatches(address) end

---@param voter Barotrauma.Networking.Client
function CS.Barotrauma.Networking.Client.AddKickVote(voter) end

---@param voter Barotrauma.Networking.Client
function CS.Barotrauma.Networking.Client.RemoveKickVote(voter) end

---@nodiscard
---@param voter Barotrauma.Networking.Client
---@return System.Boolean
function CS.Barotrauma.Networking.Client.HasKickVoteFrom(voter) end

---@nodiscard
---@param id System.Int32
---@return System.Boolean
function CS.Barotrauma.Networking.Client.HasKickVoteFromSessionId(id) end

---@param connectedClients System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.Client>
function CS.Barotrauma.Networking.Client.UpdateKickVotes(connectedClients) end

---@param resetKickVotes System.Boolean
function CS.Barotrauma.Networking.Client.ResetVotes(resetKickVotes) end

---@package
---@param permissions Barotrauma.Networking.ClientPermissions
---@param permittedConsoleCommands System.Collections.Generic.IEnumerable<Barotrauma.DebugConsole.Command>
function CS.Barotrauma.Networking.Client.SetPermissions(permissions, permittedConsoleCommands) end

---@param permission Barotrauma.Networking.ClientPermissions
function CS.Barotrauma.Networking.Client.GivePermission(permission) end

---@param permission Barotrauma.Networking.ClientPermissions
function CS.Barotrauma.Networking.Client.RemovePermission(permission) end

---@nodiscard
---@param permission Barotrauma.Networking.ClientPermissions
---@return System.Boolean
function CS.Barotrauma.Networking.Client.HasPermission(permission) end

---@nodiscard
---@param botCharacter Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Networking.Client.TryTakeOverBot(botCharacter) end

function CS.Barotrauma.Networking.Client.ResetSync() end

---@private
function CS.Barotrauma.Networking.Client.InitProjSpecific() end

---@private
function CS.Barotrauma.Networking.Client.DisposeProjSpecific() end

---@param voteType Barotrauma.Networking.VoteType
---@param value System.Object
function CS.Barotrauma.Networking.Client.SetVote(voteType, value) end

---@nodiscard
---@param userId System.String
---@return System.Boolean
function CS.Barotrauma.Networking.Client.SessionOrAccountIdMatches(userId) end

---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.Client.WritePermissions(msg) end

---@package
---@param inc Barotrauma.Networking.IReadMessage
---@return nil
---@return Barotrauma.Networking.ClientPermissions # permissions
---@return System.Collections.Generic.List<Barotrauma.DebugConsole.Command> # permittedCommands
function CS.Barotrauma.Networking.Client.ReadPermissions(inc) end

---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.Client.ReadPermissions(inc) end

---@nodiscard
---@param name System.String
---@param maxLength? System.Int32
---@return System.String
function CS.Barotrauma.Networking.Client.SanitizeName(name, maxLength) end

function CS.Barotrauma.Networking.Client.Dispose() end

---@nodiscard
---@generic T
---@param generic0 userdata
---@param voteType Barotrauma.Networking.VoteType
---@return T
function CS.Barotrauma.Networking.Client.GetVote(generic0, voteType) end

---@param name System.String
---@param sessionId System.Byte
---@return Barotrauma.Networking.Client
function CS.Barotrauma.Networking.Client.__new(name, sessionId) end

---@class Barotrauma.Networking.FileSender: System.Object
---@field ActiveTransfers System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.FileSender.FileTransferOut>
---@field OnStarted fun(fileStreamReceiver: Barotrauma.Networking.FileSender.FileTransferOut)
---@field OnEnded fun(fileStreamReceiver: Barotrauma.Networking.FileSender.FileTransferOut)
---@field private activeTransfers System.Collections.Generic.List<Barotrauma.Networking.FileSender.FileTransferOut>
---@field private chunkLen System.Int32
---@field private peer Barotrauma.Networking.ServerPeer
---@field private MaxTransferCount System.Int32
---@field private MaxTransferCountPerRecipient System.Int32
---@field StartTime System.DateTime
---@overload fun(serverPeer: Barotrauma.Networking.ServerPeer, mtu: System.Int32): Barotrauma.Networking.FileSender
CS.Barotrauma.Networking.FileSender = {}

---@nodiscard
---@param recipient Barotrauma.Networking.NetworkConnection
---@param fileType Barotrauma.Networking.FileTransferType
---@param filePath System.String
---@return Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.FileSender.StartTransfer(recipient, fileType, filePath) end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.FileSender.Update(deltaTime) end

---@private
---@param transfer Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.FileSender.Send(transfer) end

---@param transfer Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.FileSender.CancelTransfer(transfer) end

---@param inc Barotrauma.Networking.IReadMessage
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.FileSender.ReadFileRequest(inc, client) end

---@param serverPeer Barotrauma.Networking.ServerPeer
---@param mtu System.Int32
---@return Barotrauma.Networking.FileSender
function CS.Barotrauma.Networking.FileSender.__new(serverPeer, mtu) end

---@class Barotrauma.Networking.ModSender: System.Object
---@field Ready System.Boolean
---@field IsDisposed System.Boolean
---@field UploadFolder System.String
---@field Extension System.String
---@overload fun(): Barotrauma.Networking.ModSender
CS.Barotrauma.Networking.ModSender = {}

---@nodiscard
---@param mod Barotrauma.ContentPackage
---@return System.String
function CS.Barotrauma.Networking.ModSender.GetCompressedModPath(mod) end

---@nodiscard
---@async
---@param mod Barotrauma.ContentPackage
---@return System.Threading.Tasks.Task
function CS.Barotrauma.Networking.ModSender.CompressMod(mod) end

---@private
function CS.Barotrauma.Networking.ModSender.DeleteDir() end

function CS.Barotrauma.Networking.ModSender.Dispose() end

---@return Barotrauma.Networking.ModSender
function CS.Barotrauma.Networking.ModSender.__new() end

---@class Barotrauma.Networking.GameServer: Barotrauma.Networking.NetworkMember
---@field IsServer System.Boolean
---@field IsClient System.Boolean
---@field Voting Barotrauma.Voting
---@field ServerName System.String
---@field package ServerPeer Barotrauma.Networking.ServerPeer
---@field EndRoundTimer System.Single
---@field EndRoundDelay System.Single
---@field EndRoundTimeRemaining System.Single
---@field private Team1Count System.Int32
---@field private Team2Count System.Int32
---@field package VoipServer Barotrauma.Networking.VoipServer
---@field package FileSender Barotrauma.Networking.FileSender
---@field ModSender Barotrauma.Networking.ModSender
---@field TraitorManager Barotrauma.TraitorManager
---@field ConnectedClients System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.Client>
---@field EntityEventManager Barotrauma.Networking.ServerEntityEventManager
---@field Port System.Int32
---@field QueryPort System.Int32
---@field OwnerConnection Barotrauma.Networking.NetworkConnection
---@field SubmarineSwitchLoad System.Boolean
---@field private connectedClients System.Collections.Generic.List<Barotrauma.Networking.Client>
---@field private clientsAttemptingToReconnectSoon System.Collections.Generic.List<Barotrauma.Networking.Client>
---@field private previousPlayers System.Collections.Generic.List<Barotrauma.Networking.PreviousPlayer>
---@field private roundStartSeed System.Int32
---@field private started System.Boolean
---@field private serverPeer Barotrauma.Networking.ServerPeer
---@field private refreshMasterTimer System.DateTime
---@field private refreshMasterInterval System.TimeSpan
---@field private registeredToSteamMaster System.Boolean
---@field private roundStartTime System.DateTime
---@field private wasReadyToStartAutomatically System.Boolean
---@field private autoRestartTimerRunning System.Boolean
---@field private initiatedStartGame System.Boolean
---@field private startGameCoroutine Barotrauma.CoroutineHandle
---@field private entityEventManager Barotrauma.Networking.ServerEntityEventManager
---@field private traitorManager Barotrauma.TraitorManager
---@field private ownerKey Barotrauma.Option<System.Int32>
---@field private ownerEndpoint Barotrauma.Option<Barotrauma.Networking.P2PEndpoint>
---@field private lastPingTime System.Double
---@field private lastPingData System.Byte[]
---@field private dosProtection Barotrauma.DoSProtection
---@field private isRoundStartWarningActive System.Boolean
---@field private charInfoRateLimiter Barotrauma.RateLimiter
---@field JobAssignmentDebugLog System.Collections.Generic.List<System.String>
---@field private PvpAutoBalanceCountdown System.Int32
---@field private pvpAutoBalanceCountdownRemaining System.Single
---@field private pendingMessagesToOwner System.Collections.Generic.Queue<Barotrauma.Networking.ChatMessage>
---@overload fun(name: System.String, port: System.Int32, queryPort: System.Int32, isPublic: System.Boolean, password: System.String, attemptUPnP: System.Boolean, maxPlayers: System.Int32, ownerKey: Barotrauma.Option<System.Int32>, ownerEndpoint: Barotrauma.Option<Barotrauma.Networking.P2PEndpoint>): Barotrauma.Networking.GameServer
CS.Barotrauma.Networking.GameServer = {}

function CS.Barotrauma.Networking.GameServer.ClearRecentlyDisconnectedClients() end

---@nodiscard
---@param conn Barotrauma.Networking.NetworkConnection
---@return System.Boolean
function CS.Barotrauma.Networking.GameServer.FindAndRemoveRecentlyDisconnectedConnection(conn) end

---@param registerToServerList System.Boolean
function CS.Barotrauma.Networking.GameServer.StartServer(registerToServerList) end

---@param message System.String
---@param messageType Barotrauma.Networking.ChatMessageType
function CS.Barotrauma.Networking.GameServer.AddPendingMessageToOwner(message, messageType) end

---@private
---@param connection Barotrauma.Networking.NetworkConnection
function CS.Barotrauma.Networking.GameServer.OnOwnerDetermined(connection) end

function CS.Barotrauma.Networking.GameServer.NotifyCrash() end

---@private
---@param connection Barotrauma.Networking.NetworkConnection
---@param clientName System.String
function CS.Barotrauma.Networking.GameServer.OnInitializationComplete(connection, clientName) end

---@private
---@param connection Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.GameServer.OnClientDisconnect(connection, peerDisconnectPacket) end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.GameServer.Update(deltaTime) end

---@private
function CS.Barotrauma.Networking.GameServer.UpdatePing() end

---@private
---@param sender Barotrauma.Networking.NetworkConnection
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameServer.ReadDataMessage(sender, inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param connectedClient Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendBackupIndices(inc, connectedClient) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.HandleClientError(inc, c) end

---@private
---@param client Barotrauma.Networking.Client
---@param errorStr System.String
function CS.Barotrauma.Networking.GameServer.WriteEventErrorData(client, errorStr) end

---@package
---@param entity Barotrauma.Networking.INetSerializable
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
---@param pluginContentPackageHash? Barotrauma.Option<System.UInt32>
function CS.Barotrauma.Networking.GameServer.CreateEntityEvent(entity, extraData, pluginContentPackageHash) end

---@private
---@nodiscard
---@return System.Byte
function CS.Barotrauma.Networking.GameServer.GetNewClientSessionId() end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameServer.ClientReadLobby(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameServer.ClientReadIngame(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadCrewMessage(inc, sender) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadMoneyMessage(inc, sender) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadRewardDistributionMessage(inc, sender) end

---@private
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ResetRewardDistribution(client) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadMedicalMessage(inc, sender) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadCircuitBoxMessage(inc, sender) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadReadyToSpawnMessage(inc, sender) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ReadTakeOverBotMessage(inc, sender) end

---@private
---@param campaign Barotrauma.CampaignMode
---@param botInfo Barotrauma.CharacterInfo
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SpawnAndTakeOverBot(campaign, botInfo, client) end

---@private
---@param campaign Barotrauma.CampaignMode
---@param botInfo Barotrauma.CharacterInfo
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SpawnAndTakeOverBotInShuttle(campaign, botInfo, client) end

---@private
---@param campaign Barotrauma.CampaignMode
---@param botInfo Barotrauma.CharacterInfo
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.TransferPreviousSalaryToBot(campaign, botInfo, client) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameServer.ClientReadServerCommand(inc) end

---@private
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ClientWrite(c) end

---@private
---@param c Barotrauma.Networking.Client
---@param outmsg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.GameServer.ClientWriteInitial(c, outmsg) end

---@private
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ClientWriteIngame(c) end

---@private
---@param segmentTable Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment>
---@param c Barotrauma.Networking.Client
---@param outmsg Barotrauma.Networking.IWriteMessage
---@return nil
---@return Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment> # segmentTable
function CS.Barotrauma.Networking.GameServer.WriteClientList(segmentTable, c, outmsg) end

---@private
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.ClientWriteLobby(c) end

---@private
---@param segmentTable Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment>
---@param outmsg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@return nil
---@return Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment> # segmentTable
function CS.Barotrauma.Networking.GameServer.WriteChatMessages(segmentTable, outmsg, c) end

---@nodiscard
---@return Barotrauma.Networking.GameServer.TryStartGameResult
function CS.Barotrauma.Networking.GameServer.TryStartGame() end

---@private
---@nodiscard
---@param team1Sub Barotrauma.SubmarineInfo
---@param team2Sub Barotrauma.SubmarineInfo
---@param preset Barotrauma.GameModePreset
---@return System.Boolean
---@return Barotrauma.PerkCollection # incompatiblePerks
function CS.Barotrauma.Networking.GameServer.CheckIfAnyPerksAreIncompatible(team1Sub, team2Sub, preset) end

---@private
function CS.Barotrauma.Networking.GameServer.AbortStartGameIfWarningActive() end

---@private
---@nodiscard
---@param incompatiblePerks Barotrauma.PerkCollection
---@param selectedSub Barotrauma.SubmarineInfo
---@param selectedEnemySub Barotrauma.Option<Barotrauma.SubmarineInfo>
---@param selectedShuttle Barotrauma.SubmarineInfo
---@param selectedMode Barotrauma.GameModePreset
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Networking.GameServer.WarnAndDelayStartGame(incompatiblePerks, selectedSub, selectedEnemySub, selectedShuttle, selectedMode) end

---@private
---@nodiscard
---@param selectedSub Barotrauma.SubmarineInfo
---@param selectedEnemySub Barotrauma.Option<Barotrauma.SubmarineInfo>
---@param selectedShuttle Barotrauma.SubmarineInfo
---@param selectedMode Barotrauma.GameModePreset
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Networking.GameServer.InitiateStartGame(selectedSub, selectedEnemySub, selectedShuttle, selectedMode) end

---@private
---@nodiscard
---@param selectedSub Barotrauma.SubmarineInfo
---@param selectedShuttle Barotrauma.SubmarineInfo
---@param selectedEnemySub Barotrauma.Option<Barotrauma.SubmarineInfo>
---@param selectedMode Barotrauma.GameModePreset
---@param settings Barotrauma.CampaignSettings
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Networking.GameServer.StartGame(selectedSub, selectedShuttle, selectedEnemySub, selectedMode, settings) end

---@private
---@overload fun(seed: System.Int32, levelSeed: System.String, gameSession: Barotrauma.GameSession, client: Barotrauma.Networking.Client, includesFinalize: System.Boolean)
---@param seed System.Int32
---@param levelSeed System.String
---@param gameSession Barotrauma.GameSession
---@param clients System.Collections.Generic.List<Barotrauma.Networking.Client>
---@param includesFinalize System.Boolean
function CS.Barotrauma.Networking.GameServer.SendStartMessage(seed, levelSeed, gameSession, clients, includesFinalize) end

---@private
---@nodiscard
---@param client Barotrauma.Networking.Client
---@return System.Boolean
function CS.Barotrauma.Networking.GameServer.TrySendCampaignSetupInfo(client) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.GameServer.IsUsingRespawnShuttle() end

---@private
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendRoundStartFinalize(client) end

---@private
---@param msg Barotrauma.Networking.IWriteMessage
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.WriteRoundStartFinalize(msg, client) end

function CS.Barotrauma.Networking.GameServer.SaveAndQuitRound() end

---@param transitionType? Barotrauma.CampaignMode.TransitionType
---@param wasSaved? System.Boolean
---@param missions? System.Collections.Generic.IEnumerable<Barotrauma.Mission>
---@param forceWorldStepCount? System.Int32 | nil
function CS.Barotrauma.Networking.GameServer.EndGame(transitionType, wasSaved, missions, forceWorldStepCount) end

---@param message Barotrauma.Networking.ChatMessage
function CS.Barotrauma.Networking.GameServer.AddChatMessage(message) end

---@private
---@nodiscard
---@param c Barotrauma.Networking.Client
---@param inc Barotrauma.Networking.IReadMessage
---@return System.Boolean
function CS.Barotrauma.Networking.GameServer.ReadClientNameChange(c, inc) end

---@nodiscard
---@param c Barotrauma.Networking.Client
---@param newName System.String
---@param clientRenamingSelf? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Networking.GameServer.TryChangeClientName(c, newName, clientRenamingSelf) end

---@nodiscard
---@param c Barotrauma.Networking.Client
---@param newName System.String
---@param clientRenamingSelf? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Networking.GameServer.IsNameValid(c, newName, clientRenamingSelf) end

---@param playerName System.String
---@param reason System.String
function CS.Barotrauma.Networking.GameServer.KickPlayer(playerName, reason) end

---@overload fun(client: Barotrauma.Networking.Client, reason: System.String, resetKarma?: System.Boolean)
---@param conn Barotrauma.Networking.NetworkConnection
---@param reason System.String
function CS.Barotrauma.Networking.GameServer.KickClient(conn, reason) end

---@param playerName System.String
---@param reason System.String
---@param duration? System.TimeSpan | nil
function CS.Barotrauma.Networking.GameServer.BanPlayer(playerName, reason, duration) end

---@param client Barotrauma.Networking.Client
---@param reason System.String
---@param duration? System.TimeSpan | nil
function CS.Barotrauma.Networking.GameServer.BanClient(client, reason, duration) end

---@param previousPlayer Barotrauma.Networking.PreviousPlayer
---@param reason System.String
---@param duration? System.TimeSpan | nil
function CS.Barotrauma.Networking.GameServer.BanPreviousPlayer(previousPlayer, reason, duration) end

---@overload fun(endpoint: Barotrauma.Networking.Endpoint)
---@param playerName System.String
function CS.Barotrauma.Networking.GameServer.UnbanPlayer(playerName) end

---@overload fun(client: Barotrauma.Networking.Client, peerDisconnectPacket: Barotrauma.Networking.PeerDisconnectPacket)
---@param senderConnection Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.GameServer.DisconnectClient(senderConnection, peerDisconnectPacket) end

---@private
function CS.Barotrauma.Networking.GameServer.UpdateCrewFrame() end

---@overload fun(txt: System.String, recipient: Barotrauma.Networking.Client, messageType?: Barotrauma.Networking.ChatMessageType)
---@param msg Barotrauma.Networking.ChatMessage
---@param recipient Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendDirectChatMessage(msg, recipient) end

---@param txt System.String
---@param recipient Barotrauma.Networking.Client
---@param color? Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Networking.GameServer.SendConsoleMessage(txt, recipient, color) end

---@param message Barotrauma.LocalizedString
function CS.Barotrauma.Networking.GameServer.LogAndSendToChat(message) end

---@param message System.String
---@param type? Barotrauma.Networking.ChatMessageType | nil
---@param senderClient? Barotrauma.Networking.Client
---@param senderCharacter? Barotrauma.Character
---@param changeType? Barotrauma.Networking.PlayerConnectionChangeType
---@param chatMode? Barotrauma.ChatMode
---@param ignoreClient? Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendChatMessage(message, type, senderClient, senderCharacter, changeType, chatMode, ignoreClient) end

---@param message Barotrauma.Networking.OrderChatMessage
function CS.Barotrauma.Networking.GameServer.SendOrderChatMessage(message) end

---@private
---@param transfer Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.GameServer.FileTransferChanged(transfer) end

---@package
---@param transfer Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.GameServer.SendCancelTransferMsg(transfer) end

---@param checkActiveVote? System.Boolean
function CS.Barotrauma.Networking.GameServer.UpdateVoteStatus(checkActiveVote) end

---@param recipients System.Collections.Generic.List<Barotrauma.Networking.Client>
function CS.Barotrauma.Networking.GameServer.SendVoteStatus(recipients) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.GameServer.TrySwitchSubmarine() end

---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.UpdateClientPermissions(client) end

---@private
---@nodiscard
---@param recipient Barotrauma.Networking.Client
---@param client Barotrauma.Networking.Client
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Networking.GameServer.SendClientPermissionsAfterClientListSynced(recipient, client) end

---@private
---@param recipient Barotrauma.Networking.Client
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendClientPermissions(recipient, client) end

---@overload fun(client: Barotrauma.Networking.Client, achievementIdentifier: Barotrauma.Identifier)
---@param character Barotrauma.Character
---@param achievementIdentifier Barotrauma.Identifier
function CS.Barotrauma.Networking.GameServer.GiveAchievement(character, achievementIdentifier) end

---@overload fun(client: Barotrauma.Networking.Client, stat: Barotrauma.AchievementStat, amount: System.Int32)
---@param character Barotrauma.Character
---@param stat Barotrauma.AchievementStat
---@param amount System.Int32
function CS.Barotrauma.Networking.GameServer.IncrementStat(character, stat, amount) end

---@param team Barotrauma.CharacterTeamType
---@param identifier Barotrauma.Identifier
function CS.Barotrauma.Networking.GameServer.UnlockRecipe(team, identifier) end

---@param msg Barotrauma.Networking.WriteOnlyMessage
---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SendTraitorMessage(msg, client) end

---@param client? Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.SyncDebugValues(client) end

---@param client Barotrauma.Networking.Client
---@param newCharacter Barotrauma.Character
function CS.Barotrauma.Networking.GameServer.SetClientCharacter(client, newCharacter) end

---@private
---@param message Barotrauma.Networking.IReadMessage
---@param sender Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.UpdateCharacterInfo(message, sender) end

---@param unassigned System.Collections.Generic.List<Barotrauma.Networking.Client>
function CS.Barotrauma.Networking.GameServer.AssignJobs(unassigned) end

---@param bots System.Collections.Generic.List<Barotrauma.CharacterInfo>
---@param teamID Barotrauma.CharacterTeamType
---@param isPvP System.Boolean
function CS.Barotrauma.Networking.GameServer.AssignBotJobs(bots, teamID, isPvP) end

---@private
---@nodiscard
---@param clients System.Collections.Generic.List<Barotrauma.Networking.Client>
---@param job Barotrauma.JobPrefab
---@param forceAssign? System.Boolean
---@return Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.FindClientWithJobPreference(clients, job, forceAssign) end

---@param mission Barotrauma.Mission
function CS.Barotrauma.Networking.GameServer.UpdateMissionState(mission) end

---@nodiscard
---@param character Barotrauma.Character
---@return System.String
function CS.Barotrauma.Networking.GameServer.CharacterLogName(character) end

---@param line System.String
---@param messageType Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.Networking.GameServer.Log(line, messageType) end

function CS.Barotrauma.Networking.GameServer.Quit() end

---@private
function CS.Barotrauma.Networking.GameServer.UpdateClientLobbies() end

---@nodiscard
---@return System.Collections.Generic.List<Barotrauma.Networking.Client>
function CS.Barotrauma.Networking.GameServer.GetPlayingClients() end

---@param assignUnassignedNow? System.Boolean
---@param autoBalanceNow? System.Boolean
function CS.Barotrauma.Networking.GameServer.RefreshPvpTeamAssignments(assignUnassignedNow, autoBalanceNow) end

---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameServer.AssignClientToPvpTeamMidgame(client) end

---@private
function CS.Barotrauma.Networking.GameServer.StopAutoBalanceCountdown() end

---@param name System.String
---@param port System.Int32
---@param queryPort System.Int32
---@param isPublic System.Boolean
---@param password System.String
---@param attemptUPnP System.Boolean
---@param maxPlayers System.Int32
---@param ownerKey Barotrauma.Option<System.Int32>
---@param ownerEndpoint Barotrauma.Option<Barotrauma.Networking.P2PEndpoint>
---@return Barotrauma.Networking.GameServer
function CS.Barotrauma.Networking.GameServer.__new(name, port, queryPort, isPublic, password, attemptUPnP, maxPlayers, ownerKey, ownerEndpoint) end

---@class Barotrauma.Networking.PreviousPlayer: System.Object
---@field Name System.String
---@field Address Barotrauma.Networking.Address
---@field AccountInfo Barotrauma.Networking.AccountInfo
---@field Karma System.Single
---@field KarmaKickCount System.Int32
---@field KickVoters System.Collections.Generic.List<Barotrauma.Networking.Client>
---@overload fun(c: Barotrauma.Networking.Client): Barotrauma.Networking.PreviousPlayer
CS.Barotrauma.Networking.PreviousPlayer = {}

---@nodiscard
---@param c Barotrauma.Networking.Client
---@return System.Boolean
function CS.Barotrauma.Networking.PreviousPlayer.MatchesClient(c) end

---@param c Barotrauma.Networking.Client
---@return Barotrauma.Networking.PreviousPlayer
function CS.Barotrauma.Networking.PreviousPlayer.__new(c) end

---@class Barotrauma.Networking.ServerEntityEvent: Barotrauma.Networking.NetEntityEvent
---@field CreateTime System.Double
---@field Serializable Barotrauma.Networking.IServerSerializable
---@field private createTime System.Double
---@overload fun(serializableEntity: Barotrauma.Networking.IServerSerializable, id: System.UInt16, pluginContentPackageHash: Barotrauma.Option<System.UInt32>): Barotrauma.Networking.ServerEntityEvent
CS.Barotrauma.Networking.ServerEntityEvent = {}

function CS.Barotrauma.Networking.ServerEntityEvent.ResetCreateTime() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param recipient Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEvent.Write(msg, recipient) end

---@param serializableEntity Barotrauma.Networking.IServerSerializable
---@param id System.UInt16
---@param pluginContentPackageHash Barotrauma.Option<System.UInt32>
---@return Barotrauma.Networking.ServerEntityEvent
function CS.Barotrauma.Networking.ServerEntityEvent.__new(serializableEntity, id, pluginContentPackageHash) end

---@class Barotrauma.Networking.ServerEntityEventManager: Barotrauma.Networking.NetEntityEventManager
---@field Events System.Collections.Generic.List<Barotrauma.Networking.ServerEntityEvent>
---@field UniqueEvents System.Collections.Generic.List<Barotrauma.Networking.ServerEntityEvent>
---@field private events System.Collections.Generic.List<Barotrauma.Networking.ServerEntityEvent>
---@field private uniqueEvents System.Collections.Generic.List<Barotrauma.Networking.ServerEntityEvent>
---@field private lastSentToAll System.UInt16
---@field private lastSentToAnyone System.UInt16
---@field private lastSentToAnyoneTime System.Double
---@field private lastWarningTime System.Double
---@field private bufferedEvents System.Collections.Generic.List<Barotrauma.Networking.ServerEntityEventManager.BufferedEvent>
---@field private ID System.UInt16
---@field private server Barotrauma.Networking.GameServer
---@field private lastEventCountHighWarning System.Double
---@overload fun(server: Barotrauma.Networking.GameServer): Barotrauma.Networking.ServerEntityEventManager
CS.Barotrauma.Networking.ServerEntityEventManager = {}

---@param entity Barotrauma.Networking.IServerSerializable
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
---@param pluginContentPackageHash? Barotrauma.Option<System.UInt32>
function CS.Barotrauma.Networking.ServerEntityEventManager.CreateEvent(entity, extraData, pluginContentPackageHash) end

---@nodiscard
---@param client Barotrauma.Networking.Client
---@return System.Single
function CS.Barotrauma.Networking.ServerEntityEventManager.HowManySecondsClientIsBehind(client) end

---@param clients System.Collections.Generic.List<Barotrauma.Networking.Client>
function CS.Barotrauma.Networking.ServerEntityEventManager.Update(clients) end

---@private
---@param bufferedEvent Barotrauma.Networking.ServerEntityEventManager.BufferedEvent
function CS.Barotrauma.Networking.ServerEntityEventManager.BufferEvent(bufferedEvent) end

---@overload fun(segmentTable: Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment>, client: Barotrauma.Networking.Client, msg: Barotrauma.Networking.IWriteMessage): nil, Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment>, System.Collections.Generic.List<Barotrauma.Networking.NetEntityEvent>
---@param segmentTable Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment>
---@param client Barotrauma.Networking.Client
---@param msg Barotrauma.Networking.IWriteMessage
---@return nil
---@return Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment> # segmentTable
function CS.Barotrauma.Networking.ServerEntityEventManager.Write(segmentTable, client, msg) end

---@private
---@nodiscard
---@param events System.Collections.Generic.IEnumerable<Barotrauma.Networking.NetEntityEvent>
---@param maxEventsToList System.Int32
---@return System.String
function CS.Barotrauma.Networking.ServerEntityEventManager.GetHighEventCountsWarning(events, maxEventsToList) end

---@private
---@nodiscard
---@param client Barotrauma.Networking.Client
---@return System.Collections.Generic.List<Barotrauma.Networking.NetEntityEvent>
function CS.Barotrauma.Networking.ServerEntityEventManager.GetEventsToSync(client) end

---@param client Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEventManager.InitClientMidRoundSync(client) end

---@param msg Barotrauma.Networking.IReadMessage
---@param sender? Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEventManager.Read(msg, sender) end

---@protected
---@param buffer Barotrauma.Networking.IWriteMessage
---@param entityEvent Barotrauma.Networking.NetEntityEvent
---@param recipient? Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEventManager.WriteEvent(buffer, entityEvent, recipient) end

---@protected
---@param buffer Barotrauma.Networking.IReadMessage
---@param entity Barotrauma.Networking.INetSerializable
---@param sender? Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerEntityEventManager.ReadEvent(buffer, entity, sender) end

function CS.Barotrauma.Networking.ServerEntityEventManager.Clear() end

---@param server Barotrauma.Networking.GameServer
---@return Barotrauma.Networking.ServerEntityEventManager
function CS.Barotrauma.Networking.ServerEntityEventManager.__new(server) end

---@class Barotrauma.Networking.NetworkMember: System.Object
---@field Character Barotrauma.Character
---@field LastClientListUpdateID System.UInt16
---@field IsServer System.Boolean
---@field IsClient System.Boolean
---@field Voting Barotrauma.Voting
---@field KarmaManager Barotrauma.KarmaManager
---@field GameStarted System.Boolean
---@field ConnectedClients System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.Client>
---@field RespawnManager Barotrauma.Networking.RespawnManager
---@field ServerSettings Barotrauma.Networking.ServerSettings
---@field UpdateInterval System.TimeSpan
---@field protected updateTimer System.DateTime
---@field ShowNetStats System.Boolean
---@field SimulatedRandomLatency System.Single
---@field SimulatedMinimumLatency System.Single
---@field SimulatedLoss System.Single
---@field SimulatedDuplicatesChance System.Single
---@field protected MaxSubNameLengthInErrorMessages System.Int32
CS.Barotrauma.Networking.NetworkMember = {}

---@package
---@param entity Barotrauma.Networking.INetSerializable
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
---@param pluginContentPackageHash? Barotrauma.Option<System.UInt32>
function CS.Barotrauma.Networking.NetworkMember.CreateEntityEvent(entity, extraData, pluginContentPackageHash) end

---@overload fun(message: System.String, type: Barotrauma.Networking.ChatMessageType, senderName?: System.String, senderClient?: Barotrauma.Networking.Client, senderEntity?: Barotrauma.Entity, changeType?: Barotrauma.Networking.PlayerConnectionChangeType, textColor?: Microsoft.Xna.Framework.Color | nil)
---@param message Barotrauma.Networking.ChatMessage
function CS.Barotrauma.Networking.NetworkMember.AddChatMessage(message) end

---@nodiscard
---@param client Barotrauma.Networking.Client
---@param name? System.String
---@return System.String
function CS.Barotrauma.Networking.NetworkMember.ClientLogName(client, name) end

---@param kickedName System.String
---@param reason System.String
function CS.Barotrauma.Networking.NetworkMember.KickPlayer(kickedName, reason) end

---@param kickedName System.String
---@param reason System.String
---@param duration? System.TimeSpan | nil
function CS.Barotrauma.Networking.NetworkMember.BanPlayer(kickedName, reason, duration) end

---@overload fun(endpoint: Barotrauma.Networking.Endpoint)
---@param playerName System.String
function CS.Barotrauma.Networking.NetworkMember.UnbanPlayer(playerName) end

---@nodiscard
---@param myVersion System.Version
---@param remoteVersion System.Version
---@return System.Boolean
function CS.Barotrauma.Networking.NetworkMember.IsCompatible(myVersion, remoteVersion) end

---@class Barotrauma.Networking.OrderChatMessage: Barotrauma.Networking.ChatMessage
---@field TargetEntity Barotrauma.ISpatialEntity
---@field OrderOption Barotrauma.Identifier
---@field OrderPriority System.Int32
---@field WallSectionIndex System.Int32 | nil
---@field IsNewOrder System.Boolean
---@field Order Barotrauma.Order
---@field TargetCharacter Barotrauma.Character
---@overload fun(order: Barotrauma.Order, targetCharacter: Barotrauma.Character, sender: Barotrauma.Character, isNewOrder?: System.Boolean): Barotrauma.Networking.OrderChatMessage
---@overload fun(order: Barotrauma.Order, text: System.String, targetCharacter: Barotrauma.Character, sender: Barotrauma.Entity, isNewOrder?: System.Boolean): Barotrauma.Networking.OrderChatMessage
CS.Barotrauma.Networking.OrderChatMessage = {}

---@param segmentTable Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment>
---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@return nil
---@return Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ServerNetSegment> # segmentTable
function CS.Barotrauma.Networking.OrderChatMessage.ServerWrite(segmentTable, msg, c) end

---@nodiscard
---@param entity Barotrauma.Entity
---@return System.String
function CS.Barotrauma.Networking.OrderChatMessage.NameFromEntityOrNull(entity) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param order Barotrauma.Order
---@param targetCharacter Barotrauma.Entity
---@param isNewOrder System.Boolean
function CS.Barotrauma.Networking.OrderChatMessage.WriteOrder(msg, order, targetCharacter, isNewOrder) end

---@private
---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.OrderChatMessage.WriteOrder(msg) end

---@nodiscard
---@param msg Barotrauma.Networking.IReadMessage
---@return Barotrauma.Networking.OrderChatMessage.OrderMessageInfo
function CS.Barotrauma.Networking.OrderChatMessage.ReadOrder(msg) end

---@overload fun(order: Barotrauma.Order, text: System.String, targetCharacter: Barotrauma.Character, sender: Barotrauma.Entity, isNewOrder?: System.Boolean): Barotrauma.Networking.OrderChatMessage
---@param order Barotrauma.Order
---@param targetCharacter Barotrauma.Character
---@param sender Barotrauma.Character
---@param isNewOrder? System.Boolean
---@return Barotrauma.Networking.OrderChatMessage
function CS.Barotrauma.Networking.OrderChatMessage.__new(order, targetCharacter, sender, isNewOrder) end

---@class Barotrauma.Networking.LidgrenServerPeer: Barotrauma.Networking.ServerPeer<Barotrauma.Networking.LidgrenConnection>
---@field private netPeerConfiguration Lidgren.Network.NetPeerConfiguration
---@field private authenticators System.Collections.Immutable.ImmutableDictionary<Barotrauma.Networking.AuthenticationTicketKind, Barotrauma.Networking.Authenticator>
---@field private netServer Lidgren.Network.NetServer
---@field private incomingLidgrenMessages System.Collections.Generic.List<Lidgren.Network.NetIncomingMessage>
---@field private disconnectingConnections System.Collections.Generic.HashSet<Lidgren.Network.NetConnection>
---@overload fun(ownKey: Barotrauma.Option<System.Int32>, settings: Barotrauma.Networking.ServerSettings, callbacks: Barotrauma.Networking.ServerPeer.Callbacks): Barotrauma.Networking.LidgrenServerPeer
CS.Barotrauma.Networking.LidgrenServerPeer = {}

function CS.Barotrauma.Networking.LidgrenServerPeer.Start() end

function CS.Barotrauma.Networking.LidgrenServerPeer.Close() end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.LidgrenServerPeer.Update(deltaTime) end

---@private
function CS.Barotrauma.Networking.LidgrenServerPeer.InitUPnP() end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.LidgrenServerPeer.DiscoveringUPnP() end

---@private
function CS.Barotrauma.Networking.LidgrenServerPeer.FinishUPnP() end

---@private
---@param inc Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenServerPeer.HandleConnection(inc) end

---@private
---@param lidgrenMsg Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenServerPeer.HandleDataMessage(lidgrenMsg) end

---@private
---@param inc Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenServerPeer.HandleStatusChanged(inc) end

---@private
---@param steamId Steamworks.SteamId
---@param ownerId Steamworks.SteamId
---@param status Steamworks.AuthResponse
function CS.Barotrauma.Networking.LidgrenServerPeer.OnSteamAuthChange(steamId, ownerId, status) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param conn Barotrauma.Networking.NetworkConnection
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? System.Boolean
function CS.Barotrauma.Networking.LidgrenServerPeer.Send(msg, conn, deliveryMethod, compressPastThreshold) end

---@param conn Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.LidgrenServerPeer.Disconnect(conn, peerDisconnectPacket) end

---@protected
---@param conn Barotrauma.Networking.LidgrenConnection
---@param headers Barotrauma.Networking.PeerPacketHeaders
---@param body Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.LidgrenServerPeer.SendMsgInternal(conn, headers, body) end

---@protected
---@param pendingClient Barotrauma.Networking.ServerPeer.PendingClient<Barotrauma.Networking.LidgrenConnection>
function CS.Barotrauma.Networking.LidgrenServerPeer.CheckOwnership(pendingClient) end

---@protected
---@param packet Barotrauma.Networking.ClientAuthTicketAndVersionPacket
---@param pendingClient Barotrauma.Networking.ServerPeer.PendingClient<Barotrauma.Networking.LidgrenConnection>
function CS.Barotrauma.Networking.LidgrenServerPeer.ProcessAuthTicket(packet, pendingClient) end

---@private
---@nodiscard
---@param msg Barotrauma.Networking.IWriteMessage
---@param connection Barotrauma.Networking.NetworkConnection
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@return Lidgren.Network.NetSendResult
function CS.Barotrauma.Networking.LidgrenServerPeer.ForwardToLidgren(msg, connection, deliveryMethod) end

---@param ownKey Barotrauma.Option<System.Int32>
---@param settings Barotrauma.Networking.ServerSettings
---@param callbacks Barotrauma.Networking.ServerPeer.Callbacks
---@return Barotrauma.Networking.LidgrenServerPeer
function CS.Barotrauma.Networking.LidgrenServerPeer.__new(ownKey, settings, callbacks) end

---@class Barotrauma.Networking.P2PServerPeer: Barotrauma.Networking.ServerPeer<Barotrauma.Networking.P2PConnection>
---@field private started System.Boolean
---@field private ownerEndpoint Barotrauma.Networking.P2PEndpoint
---@overload fun(ownerEp: Barotrauma.Networking.P2PEndpoint, ownerKey: System.Int32, settings: Barotrauma.Networking.ServerSettings, callbacks: Barotrauma.Networking.ServerPeer.Callbacks): Barotrauma.Networking.P2PServerPeer
CS.Barotrauma.Networking.P2PServerPeer = {}

function CS.Barotrauma.Networking.P2PServerPeer.Start() end

function CS.Barotrauma.Networking.P2PServerPeer.Close() end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.P2PServerPeer.Update(deltaTime) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@return nil
---@return Barotrauma.Networking.P2PEndpoint # senderEndpoint
function CS.Barotrauma.Networking.P2PServerPeer.HandleDataMessage(inc) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param conn Barotrauma.Networking.NetworkConnection
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? System.Boolean
function CS.Barotrauma.Networking.P2PServerPeer.Send(msg, conn, deliveryMethod, compressPastThreshold) end

---@private
---@param endpoint Barotrauma.Networking.P2PEndpoint
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2PServerPeer.SendDisconnectMessage(endpoint, peerDisconnectPacket) end

---@param conn Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2PServerPeer.Disconnect(conn, peerDisconnectPacket) end

---@protected
---@param conn Barotrauma.Networking.P2PConnection
---@param headers Barotrauma.Networking.PeerPacketHeaders
---@param body Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.P2PServerPeer.SendMsgInternal(conn, headers, body) end

---@private
---@param connEndpoint Barotrauma.Networking.P2PEndpoint
---@param headers Barotrauma.Networking.PeerPacketHeaders
---@param body Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.P2PServerPeer.SendMsgInternal(connEndpoint, headers, body) end

---@private
---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.P2PServerPeer.ForwardToOwnerProcess(msg) end

---@protected
---@param packet Barotrauma.Networking.ClientAuthTicketAndVersionPacket
---@param pendingClient Barotrauma.Networking.ServerPeer.PendingClient<Barotrauma.Networking.P2PConnection>
function CS.Barotrauma.Networking.P2PServerPeer.ProcessAuthTicket(packet, pendingClient) end

---@param ownerEp Barotrauma.Networking.P2PEndpoint
---@param ownerKey System.Int32
---@param settings Barotrauma.Networking.ServerSettings
---@param callbacks Barotrauma.Networking.ServerPeer.Callbacks
---@return Barotrauma.Networking.P2PServerPeer
function CS.Barotrauma.Networking.P2PServerPeer.__new(ownerEp, ownerKey, settings, callbacks) end

---@class Barotrauma.Networking.ServerPeer: System.Object
---@field protected callbacks Barotrauma.Networking.ServerPeer.Callbacks
CS.Barotrauma.Networking.ServerPeer = {}

function CS.Barotrauma.Networking.ServerPeer.Start() end

function CS.Barotrauma.Networking.ServerPeer.Close() end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.ServerPeer.Update(deltaTime) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param conn Barotrauma.Networking.NetworkConnection
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? System.Boolean
function CS.Barotrauma.Networking.ServerPeer.Send(msg, conn, deliveryMethod, compressPastThreshold) end

---@param conn Barotrauma.Networking.NetworkConnection
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.ServerPeer.Disconnect(conn, peerDisconnectPacket) end

---@private
---@param conn Barotrauma.Networking.NetworkConnection
function CS.Barotrauma.Networking.ServerPeer.LogMalformedMessage(conn) end

---@protected
function CS.Barotrauma.Networking.ServerPeer.LogMalformedMessage() end

---@protected
---@nodiscard
---@param serverSettings Barotrauma.Networking.ServerSettings
---@param connection Barotrauma.Networking.NetworkConnection
---@return System.Boolean
function CS.Barotrauma.Networking.ServerPeer.ShouldAskForPassword(serverSettings, connection) end

---@class Barotrauma.Networking.RespawnManager: Barotrauma.Entity, Barotrauma.ISpatialEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field IsShuttleInsideLevel System.Boolean
---@field SkillLossPercentageOnDeath System.Single
---@field SkillLossPercentageOnImmediateRespawn System.Single
---@field UseDeathPrompt System.Boolean
---@field UsingShuttle System.Boolean
---@field RespawnShuttles System.Collections.Generic.IEnumerable<Barotrauma.Submarine>
---@field private shuttleEmptyTimer System.Single
---@field private networkMember Barotrauma.Networking.NetworkMember
---@field private shuttleSteering System.Collections.Generic.Dictionary<Barotrauma.CharacterTeamType, System.Collections.Generic.List<Barotrauma.Items.Components.Steering>>
---@field private shuttleDoors System.Collections.Generic.Dictionary<Barotrauma.CharacterTeamType, System.Collections.Generic.List<Barotrauma.Items.Components.Door>>
---@field private respawnContainers System.Collections.Generic.Dictionary<Barotrauma.CharacterTeamType, System.Collections.Generic.List<Barotrauma.Items.Components.ItemContainer>>
---@field private teamSpecificStates System.Collections.Generic.Dictionary<Barotrauma.CharacterTeamType, Barotrauma.Networking.RespawnManager.TeamSpecificState>
---@field private maxTransportTime System.Single
---@field private updateReturnTimer System.Single
---@field private respawnShuttles System.Collections.Generic.Dictionary<Barotrauma.CharacterTeamType, Barotrauma.Submarine>
---@overload fun(networkMember: Barotrauma.Networking.NetworkMember, shuttleInfo: Barotrauma.SubmarineInfo): Barotrauma.Networking.RespawnManager
CS.Barotrauma.Networking.RespawnManager = {}

---@private
---@nodiscard
---@param teamId Barotrauma.CharacterTeamType
---@return System.Collections.Generic.IEnumerable<Barotrauma.Networking.Client>
function CS.Barotrauma.Networking.RespawnManager.GetClientsToRespawn(teamId) end

---@private
---@nodiscard
---@param c Barotrauma.Networking.Client
---@return System.Boolean
function CS.Barotrauma.Networking.RespawnManager.IsRespawnDecisionPendingForClient(c) end

---@private
---@nodiscard
---@param c Barotrauma.Networking.Client
---@return System.Boolean
function CS.Barotrauma.Networking.RespawnManager.ClientHasChosenNewBotViaShuttle(c) end

---@private
---@nodiscard
---@param teamId Barotrauma.CharacterTeamType
---@return System.Collections.Generic.List<Barotrauma.CharacterInfo>
function CS.Barotrauma.Networking.RespawnManager.GetBotsToRespawn(teamId) end

---@private
---@nodiscard
---@param team Barotrauma.CharacterTeamType
---@return System.String
function CS.Barotrauma.Networking.RespawnManager.GetRespawnShuttleText(team) end

---@private
---@nodiscard
---@param team Barotrauma.CharacterTeamType
---@return System.String
function CS.Barotrauma.Networking.RespawnManager.GetTeamNameText(team) end

---@private
---@nodiscard
---@overload fun(characterToRespawnCount: System.Int32): System.Boolean
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
---@return System.Boolean
function CS.Barotrauma.Networking.RespawnManager.ShouldStartRespawnCountdown(teamSpecificState) end

---@private
---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.RespawnManager.GetMinCharactersToRespawn() end

---@private
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.DispatchShuttle(teamSpecificState) end

---@private
---@nodiscard
---@param deltaTime System.Single
---@return System.Boolean
function CS.Barotrauma.Networking.RespawnManager.CheckShuttleEmpty(deltaTime) end

---@private
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.RespawnCharacters(teamSpecificState) end

---@param characterInfo Barotrauma.CharacterInfo
---@param applyExtraSkillLoss? System.Boolean
function CS.Barotrauma.Networking.RespawnManager.ReduceCharacterSkillsOnDeath(characterInfo, applyExtraSkillLoss) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Networking.RespawnManager.ServerEventWrite(msg, c, extraData) end

---@nodiscard
---@param team Barotrauma.CharacterTeamType
---@return System.Boolean
function CS.Barotrauma.Networking.RespawnManager.CanRespawnAgain(team) end

---@private
---@nodiscard
---@param sender FarseerPhysics.Dynamics.Fixture
---@param other FarseerPhysics.Dynamics.Fixture
---@param contact FarseerPhysics.Dynamics.Contacts.Contact
---@return System.Boolean
function CS.Barotrauma.Networking.RespawnManager.OnShuttleCollision(sender, other, contact) end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.RespawnManager.Update(deltaTime) end

---@private
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.UpdateWaiting(teamSpecificState) end

---@private
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime System.Single
function CS.Barotrauma.Networking.RespawnManager.UpdateTransporting(teamSpecificState, deltaTime) end

---@private
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime System.Single
function CS.Barotrauma.Networking.RespawnManager.UpdateTransportingProjSpecific(teamSpecificState, deltaTime) end

function CS.Barotrauma.Networking.RespawnManager.ForceRespawn() end

---@private
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime System.Single
function CS.Barotrauma.Networking.RespawnManager.UpdateReturning(teamSpecificState, deltaTime) end

---@private
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
---@param deltaTime System.Single
function CS.Barotrauma.Networking.RespawnManager.UpdateReturningProjSpecific(teamSpecificState, deltaTime) end

---@private
---@nodiscard
---@param team Barotrauma.CharacterTeamType
---@return Barotrauma.Submarine
function CS.Barotrauma.Networking.RespawnManager.GetShuttle(team) end

---@private
---@param team Barotrauma.CharacterTeamType
---@param bodyType FarseerPhysics.BodyType
function CS.Barotrauma.Networking.RespawnManager.SetShuttleBodyType(team, bodyType) end

---@private
---@param teamSpecificState Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.ResetShuttle(teamSpecificState) end

---@nodiscard
---@param characterInfo Barotrauma.CharacterInfo
---@param skill Barotrauma.Skill
---@param skillLossPercentage System.Single
---@param currentSkillLevel? System.Single | nil
---@return System.Single
function CS.Barotrauma.Networking.RespawnManager.GetReducedSkill(characterInfo, skill, skillLossPercentage, currentSkillLevel) end

---@param shuttlePos Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Networking.RespawnManager.RespawnCharacters(shuttlePos) end

---@nodiscard
---@return Barotrauma.AfflictionPrefab
function CS.Barotrauma.Networking.RespawnManager.GetRespawnPenaltyAfflictionPrefab() end

---@nodiscard
---@return Barotrauma.Affliction
function CS.Barotrauma.Networking.RespawnManager.GetRespawnPenaltyAffliction() end

---@param character Barotrauma.Character
function CS.Barotrauma.Networking.RespawnManager.GiveRespawnPenaltyAffliction(character) end

---@nodiscard
---@param respawnShuttle Barotrauma.Submarine
---@param mainSub Barotrauma.Submarine
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Networking.RespawnManager.FindSpawnPos(respawnShuttle, mainSub) end

---@private
---@nodiscard
---@param respawnShuttle Barotrauma.Submarine
---@param minWidth System.Single
---@param minHeight System.Single
---@param minDistFromSubs System.Single
---@param minDistFromCharacters System.Single
---@return System.Collections.Generic.List<Barotrauma.Level.InterestingPosition>
function CS.Barotrauma.Networking.RespawnManager.FindValidSpawnPoints(respawnShuttle, minWidth, minHeight, minDistFromSubs, minDistFromCharacters) end

---@param networkMember Barotrauma.Networking.NetworkMember
---@param shuttleInfo Barotrauma.SubmarineInfo
---@return Barotrauma.Networking.RespawnManager
function CS.Barotrauma.Networking.RespawnManager.__new(networkMember, shuttleInfo) end

---@class Barotrauma.Networking.ServerSettings: System.Object, Barotrauma.ISerializableEntity
---@field Name System.String
---@field SerializableProperties System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.SerializableProperty>
---@field ServerName System.String
---@field ServerMessageText System.String
---@field MonsterEnabled System.Collections.Generic.Dictionary<Barotrauma.Identifier, System.Boolean>
---@field ExtraCargo System.Collections.Generic.Dictionary<Barotrauma.ItemPrefab, System.Int32>
---@field HiddenSubs System.Collections.Generic.HashSet<System.String>
---@field ClientPermissions System.Collections.Generic.List<Barotrauma.Networking.ServerSettings.SavedClientPermission>
---@field IsPublic System.Boolean
---@field TickRate System.Int32
---@field MaxLagCompensation System.Int32
---@field MaxLagCompensationSeconds System.Single
---@field RequireAuthentication System.Boolean
---@field RandomizeSeed System.Boolean
---@field UseRespawnShuttle System.Boolean
---@field RespawnInterval System.Single
---@field MaxTransportTime System.Single
---@field MinRespawnRatio System.Single
---@field SkillLossPercentageOnDeath System.Single
---@field SkillLossPercentageOnImmediateRespawn System.Single
---@field ReplaceCostPercentage System.Single
---@field AllowBotTakeoverOnPermadeath System.Boolean
---@field IronmanMode System.Boolean
---@field IronmanModeActive System.Boolean
---@field AutoRestartInterval System.Single
---@field StartWhenClientsReady System.Boolean
---@field PvpTeamSelectionMode Barotrauma.PvpTeamSelectionMode
---@field PvpAutoBalanceThreshold System.Int32
---@field StartWhenClientsReadyRatio System.Single
---@field PvPStunResist System.Single
---@field PvPSpawnMonsters System.Boolean
---@field PvPSpawnWrecks System.Boolean
---@field Biome Barotrauma.Identifier
---@field SelectedOutpostName Barotrauma.Identifier
---@field AllowSpectating System.Boolean
---@field AllowAFK System.Boolean
---@field SaveServerLogs System.Boolean
---@field AllowModDownloads System.Boolean
---@field AllowFileTransfers System.Boolean
---@field AllowRemoteCampaignInteractions System.Boolean
---@field VoiceChatEnabled System.Boolean
---@field PlayStyle Barotrauma.Networking.PlayStyle
---@field LosMode Barotrauma.LosMode
---@field ShowEnemyHealthBars Barotrauma.EnemyHealthBarMode
---@field LinesPerLogFile System.Int32
---@field AutoRestart System.Boolean
---@field HasPassword System.Boolean
---@field AllowVoteKick System.Boolean
---@field AllowEndVoting System.Boolean
---@field RespawnMode Barotrauma.Networking.RespawnMode
---@field BotCount System.Int32
---@field MaxBotCount System.Int32
---@field BotSpawnMode Barotrauma.Networking.BotSpawnMode
---@field DisableBotConversations System.Boolean
---@field SelectedLevelDifficulty System.Single
---@field AllowDisguises System.Boolean
---@field AllowRewiring System.Boolean
---@field AllowImmediateItemDelivery System.Boolean
---@field LockAllDefaultWires System.Boolean
---@field AllowLinkingWifiToChat System.Boolean
---@field AllowFriendlyFire System.Boolean
---@field AllowDragAndDropGive System.Boolean
---@field DestructibleOutposts System.Boolean
---@field KillableNPCs System.Boolean
---@field BanAfterWrongPassword System.Boolean
---@field MaxPasswordRetriesBeforeBan System.Int32
---@field EnableDoSProtection System.Boolean
---@field MaxPacketAmount System.Int32
---@field SelectedSubmarine System.String
---@field SelectedShuttle System.String
---@field TraitorProbability System.Single
---@field TraitorDangerLevel System.Int32
---@field TraitorsMinPlayerCount System.Int32
---@field MinPercentageOfPlayersForTraitorAccusation System.Single
---@field Language Barotrauma.LanguageIdentifier
---@field SubSelectionMode Barotrauma.Networking.SelectionMode
---@field ModeSelectionMode Barotrauma.Networking.SelectionMode
---@field BanList Barotrauma.Networking.BanList
---@field EndVoteRequiredRatio System.Single
---@field VoteRequiredRatio System.Single
---@field VoteTimeout System.Single
---@field KickVoteRequiredRatio System.Single
---@field DisallowKickVoteTime System.Single
---@field KillDisconnectedTime System.Single
---@field DespawnDisconnectedPermadeathTime System.Single
---@field KickAFKTime System.Single
---@field MinimumMidRoundSyncTimeout System.Single
---@field RoundStartSyncDuration System.Single
---@field EventRemovalTime System.Single
---@field OldReceivedEventKickTime System.Single
---@field OldEventKickTime System.Single
---@field TimeoutThresholdNotInGame System.Single
---@field TimeoutThresholdInGame System.Single
---@field KarmaEnabled System.Boolean
---@field KarmaPreset System.String
---@field GameModeIdentifier Barotrauma.Identifier
---@field MissionTypes System.String
---@field MaxPlayers System.Int32
---@field AllowedRandomMissionTypes System.Collections.Generic.List<Barotrauma.Identifier>
---@field AutoBanTime System.Single
---@field MaxAutoBanTime System.Single
---@field LootedMoneyDestination Barotrauma.Networking.LootedMoneyDestination
---@field MaximumMoneyTransferRequest System.Int32
---@field NewCampaignDefaultSalary System.Single
---@field TrackOpponentInPvP System.Boolean
---@field DisembarkPointAllowance System.Int32
---@field SelectedCoalitionPerks Barotrauma.Identifier[]
---@field WinScorePvP System.Int32
---@field SelectedSeparatistsPerks Barotrauma.Identifier[]
---@field CampaignSettings Barotrauma.CampaignSettings
---@field AllowSubVoting System.Boolean
---@field AllowModeVoting System.Boolean
---@field AllowedClientNameChars System.Collections.Generic.List<Barotrauma.Range<System.Int32>>
---@field LastUpdateIdForFlag System.Collections.Generic.Dictionary<Barotrauma.Networking.ServerSettings.NetFlags, System.UInt16>
---@field ServerDetailsChanged System.Boolean
---@field private netProperties System.Collections.Generic.Dictionary<System.UInt32, Barotrauma.Networking.ServerSettings.NetPropertyData>
---@field private serverName System.String
---@field private serverMessageText System.String
---@field Port System.Int32
---@field QueryPort System.Int32
---@field EnableUPnP System.Boolean
---@field ServerLog Barotrauma.Networking.ServerLog
---@field private selectedLevelDifficulty System.Single
---@field private password System.String
---@field AutoRestartTimer System.Single
---@field private autoRestart System.Boolean
---@field private maxPlayers System.Int32
---@field private tickRate System.Int32
---@field private maxLagCompensation System.Int32
---@field private allowSpectating System.Boolean
---@field private allowAFK System.Boolean
---@field private voiceChatEnabled System.Boolean
---@field private playstyleSelection Barotrauma.Networking.PlayStyle
---@field private respawnMode Barotrauma.Networking.RespawnMode
---@field private traitorProbability System.Single
---@field private traitorDangerLevel System.Int32
---@field private traitorsMinPlayerCount System.Int32
---@field private subSelectionMode Barotrauma.Networking.SelectionMode
---@field private modeSelectionMode Barotrauma.Networking.SelectionMode
---@field private karmaEnabled System.Boolean
---@field private karmaPreset System.String
---@field private allowSubVoting System.Boolean
---@field private allowModeVoting System.Boolean
---@field ClientPermissionsFile System.String
---@field SubmarineSeparatorChar System.Char
---@field PacketLimitMin System.Int32
---@field PacketLimitWarning System.Int32
---@field PacketLimitDefault System.Int32
---@field PacketLimitMax System.Int32
---@field SettingsFile System.String
---@field PermissionPresetFile System.String
---@field PermissionPresetFileCustom System.String
---@field MaxExtraCargoItemsOfType System.Int32
---@field MaxExtraCargoItemTypes System.Int32
---@field DefaultTickRate System.Int32
---@overload fun(networkMember: Barotrauma.Networking.NetworkMember, serverName: System.String, port: System.Int32, queryPort: System.Int32, maxPlayers: System.Int32, isPublic: System.Boolean, enableUPnP: System.Boolean): Barotrauma.Networking.ServerSettings
CS.Barotrauma.Networking.ServerSettings = {}

---@param flag Barotrauma.Networking.ServerSettings.NetFlags
function CS.Barotrauma.Networking.ServerSettings.UpdateFlag(flag) end

---@nodiscard
---@return Barotrauma.Networking.ServerSettings.NetFlags
function CS.Barotrauma.Networking.ServerSettings.UnsentFlags() end

---@private
---@nodiscard
---@param c Barotrauma.Networking.Client
---@param flag Barotrauma.Networking.ServerSettings.NetFlags
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.IsFlagRequired(c, flag) end

---@nodiscard
---@param c Barotrauma.Networking.Client
---@return Barotrauma.Networking.ServerSettings.NetFlags
function CS.Barotrauma.Networking.ServerSettings.GetRequiredFlags(c) end

function CS.Barotrauma.Networking.ServerSettings.ForcePropertyUpdate() end

---@private
---@param outMsg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerSettings.WriteNetProperties(outMsg, c) end

---@param outMsg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerSettings.ServerAdminWrite(outMsg, c) end

---@param outMsg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerSettings.ServerWrite(outMsg, c) end

---@nodiscard
---@overload fun(incMsg: Barotrauma.Networking.IReadMessage, c: Barotrauma.Networking.Client)
---@param msg Barotrauma.Networking.IReadMessage
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.ReadPerks(msg) end

---@param incMsg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ServerSettings.ServerRead(incMsg, c) end

function CS.Barotrauma.Networking.ServerSettings.SaveSettings() end

---@private
function CS.Barotrauma.Networking.ServerSettings.LoadSettings() end

---@nodiscard
---@param current? System.String
---@return System.String
function CS.Barotrauma.Networking.ServerSettings.SelectNonHiddenSubmarine(current) end

function CS.Barotrauma.Networking.ServerSettings.LoadClientPermissions() end

function CS.Barotrauma.Networking.ServerSettings.SaveClientPermissions() end

---@private
function CS.Barotrauma.Networking.ServerSettings.InitProjSpecific() end

---@param password System.String
function CS.Barotrauma.Networking.ServerSettings.SetPassword(password) end

---@nodiscard
---@param password System.Byte[]
---@param salt System.Int32
---@return System.Byte[]
function CS.Barotrauma.Networking.ServerSettings.SaltPassword(password, salt) end

---@nodiscard
---@param input System.Byte[]
---@param salt System.Int32
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.IsPasswordCorrect(input, salt) end

---@private
function CS.Barotrauma.Networking.ServerSettings.InitMonstersEnabled() end

---@private
---@nodiscard
---@param monsterEnabled System.Collections.Generic.IReadOnlyDictionary<Barotrauma.Identifier, System.Boolean>
---@return System.Collections.Generic.IReadOnlyList<Barotrauma.Identifier>
function CS.Barotrauma.Networking.ServerSettings.ExtractAndSortKeys(monsterEnabled) end

---@nodiscard
---@param inc Barotrauma.Networking.IReadMessage
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.ReadMonsterEnabled(inc) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param monsterEnabled? System.Collections.Generic.Dictionary<Barotrauma.Identifier, System.Boolean>
function CS.Barotrauma.Networking.ServerSettings.WriteMonsterEnabled(msg, monsterEnabled) end

---@nodiscard
---@param msg Barotrauma.Networking.IReadMessage
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.ReadExtraCargo(msg) end

---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.ServerSettings.WriteExtraCargo(msg) end

---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.ServerSettings.WritePerks(msg) end

---@param msg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.ReadHiddenSubs(msg) end

---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.ServerSettings.WriteHiddenSubs(msg) end

---@param setter fun(arg1: Barotrauma.Identifier, arg2: System.Object)
function CS.Barotrauma.Networking.ServerSettings.UpdateServerListInfo(setter) end

---@private
---@overload fun(availableMissionClasses: System.Collections.Generic.IEnumerable<System.Type>)
function CS.Barotrauma.Networking.ServerSettings.ValidateMissionTypes() end

---@param networkMember Barotrauma.Networking.NetworkMember
---@param serverName System.String
---@param port System.Int32
---@param queryPort System.Int32
---@param maxPlayers System.Int32
---@param isPublic System.Boolean
---@param enableUPnP System.Boolean
---@return Barotrauma.Networking.ServerSettings
function CS.Barotrauma.Networking.ServerSettings.__new(networkMember, serverName, port, queryPort, maxPlayers, isPublic, enableUPnP) end

---@class Barotrauma.Networking.VoipServer: System.Object
---@field private netServer Barotrauma.Networking.ServerPeer
---@field private queues System.Collections.Generic.List<Barotrauma.Networking.VoipQueue>
---@field private lastSendTime System.Collections.Generic.Dictionary<Barotrauma.Networking.VoipQueue, System.DateTime>
---@overload fun(server: Barotrauma.Networking.ServerPeer): Barotrauma.Networking.VoipServer
CS.Barotrauma.Networking.VoipServer = {}

---@param queue Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipServer.RegisterQueue(queue) end

---@param queue Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipServer.UnregisterQueue(queue) end

---@param clients System.Collections.Generic.List<Barotrauma.Networking.Client>
function CS.Barotrauma.Networking.VoipServer.SendToClients(clients) end

---@private
---@nodiscard
---@param sender Barotrauma.Networking.Client
---@param recipient Barotrauma.Networking.Client
---@return System.Boolean
---@return System.Single # distanceFactor
---@return System.Boolean # isRadio
function CS.Barotrauma.Networking.VoipServer.CanReceive(sender, recipient) end

---@param inc Barotrauma.Networking.IReadMessage
---@param connectedClient Barotrauma.Networking.Client
function CS.Barotrauma.Networking.VoipServer.Read(inc, connectedClient) end

---@param server Barotrauma.Networking.ServerPeer
---@return Barotrauma.Networking.VoipServer
function CS.Barotrauma.Networking.VoipServer.__new(server) end

---@enum Barotrauma.Networking.ChatMessageType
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

---@enum Barotrauma.Networking.PlayerConnectionChangeType
CS.Barotrauma.Networking.PlayerConnectionChangeType = {
    None = 0,
    Joined = 1,
    Kicked = 2,
    Disconnected = 3,
    Banned = 4,
}

---@class Barotrauma.Networking.TempClient: System.ValueType, Barotrauma.INetSerializableStruct
---@field Name System.String
---@field PreferredJob Barotrauma.Identifier
---@field TeamID Barotrauma.CharacterTeamType
---@field PreferredTeam Barotrauma.CharacterTeamType
---@field NameId System.UInt16
---@field AccountInfo Barotrauma.Networking.AccountInfo
---@field SessionId System.Byte
---@field CharacterId System.UInt16
---@field Karma System.Single
---@field Muted System.Boolean
---@field InGame System.Boolean
---@field HasPermissions System.Boolean
---@field IsOwner System.Boolean
---@field IsDownloading System.Boolean
CS.Barotrauma.Networking.TempClient = {}

---@enum Barotrauma.Networking.ClientPermissions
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

---@enum Barotrauma.Networking.FileTransferStatus
CS.Barotrauma.Networking.FileTransferStatus = {
    NotStarted = 0,
    Sending = 1,
    Receiving = 2,
    Finished = 3,
    Canceled = 4,
    Error = 5,
}

---@enum Barotrauma.Networking.FileTransferType
CS.Barotrauma.Networking.FileTransferType = {
    Submarine = 0,
    CampaignSave = 1,
    Mod = 2,
}

---@class Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.INetSerializable = {}

---@class Barotrauma.Networking.IClientSerializable: Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IClientSerializable = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.IClientSerializable.ServerEventRead(msg, c) end

---@class Barotrauma.Networking.IServerSerializable: Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IServerSerializable = {}

---@param msg Barotrauma.Networking.IWriteMessage
---@param c Barotrauma.Networking.Client
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Networking.IServerSerializable.ServerEventWrite(msg, c, extraData) end

---@class Barotrauma.Networking.IServerPositionSync: Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IServerPositionSync = {}

---@param tempBuffer Barotrauma.Networking.ReadWriteMessage
---@param c Barotrauma.Networking.Client
function CS.Barotrauma.Networking.IServerPositionSync.ServerWritePosition(tempBuffer, c) end

---@class Barotrauma.Networking.NetConfig: System.Object
---@field DefaultPort System.Int32
---@field DefaultQueryPort System.Int32
---@field MaxPlayers System.Int32
---@field ServerNameMaxLength System.Int32
---@field ServerMessageMaxLength System.Int32
---@field MaxPhysicsBodyVelocity System.Single
---@field MaxPhysicsBodyAngularVelocity System.Single
---@field MaxHealthUpdateInterval System.Single
---@field MaxHealthUpdateIntervalDead System.Single
---@field HighPrioCharacterPositionUpdateDistance System.Single
---@field LowPrioCharacterPositionUpdateDistance System.Single
---@field HighPrioCharacterPositionUpdateInterval System.Single
---@field LowPrioCharacterPositionUpdateInterval System.Single
---@field FreezeCharacterIfPositionDataMissingDelay System.Single
---@field DisableCharacterIfPositionDataMissingDelay System.Single
---@field DeleteDisconnectedTime System.Single
---@field ItemConditionUpdateInterval System.Single
---@field LevelObjectUpdateInterval System.Single
---@field HullUpdateInterval System.Single
---@field SparseHullUpdateInterval System.Single
---@field HullUpdateDistance System.Single
---@field MaxEventPacketsPerUpdate System.Int32
---@field UseLenientHandshake System.Boolean
CS.Barotrauma.Networking.NetConfig = {}

---@nodiscard
---@param simPositionError Microsoft.Xna.Framework.Vector2
---@param smoothingFactor? System.Single | nil
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Networking.NetConfig.InterpolateSimPositionError(simPositionError, smoothingFactor) end

---@nodiscard
---@param rotationError System.Single
---@return System.Single
function CS.Barotrauma.Networking.NetConfig.InterpolateRotationError(rotationError) end

---@nodiscard
---@param cursorPositionError Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Networking.NetConfig.InterpolateCursorPositionError(cursorPositionError) end

---@nodiscard
---@overload fun(value: System.Single, min: System.Single, max: System.Single, numberOfBits: System.Int32): System.Single
---@param value Microsoft.Xna.Framework.Vector2
---@param min System.Single
---@param max System.Single
---@param numberOfBits System.Int32
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Networking.NetConfig.Quantize(value, min, max, numberOfBits) end

---@class Barotrauma.Networking.NetEntityEvent: System.Object
---@field EntityID System.UInt16
---@field Data Barotrauma.Networking.NetEntityEvent.IData
---@field Entity Barotrauma.Entity
---@field ID System.UInt16
---@field PluginContentPackageHash Barotrauma.Option<System.UInt32>
---@field Sent System.Boolean
CS.Barotrauma.Networking.NetEntityEvent = {}

---@param data Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Networking.NetEntityEvent.SetData(data) end

---@nodiscard
---@param other Barotrauma.Networking.NetEntityEvent
---@return System.Boolean
function CS.Barotrauma.Networking.NetEntityEvent.IsDuplicate(other) end

---@class Barotrauma.Networking.EntityEventException: System.Exception
---@field Entity Barotrauma.Entity
---@overload fun(errorMessage: System.String, causingEntity: Barotrauma.Entity, innerException?: System.Exception): Barotrauma.Networking.EntityEventException
CS.Barotrauma.Networking.EntityEventException = {}

---@param errorMessage System.String
---@param causingEntity Barotrauma.Entity
---@param innerException? System.Exception
---@return Barotrauma.Networking.EntityEventException
function CS.Barotrauma.Networking.EntityEventException.__new(errorMessage, causingEntity, innerException) end

---@class Barotrauma.Networking.NetEntityEventManager: System.Object
---@field MaxEventBufferLength System.Int32
---@field VanillaEventHash System.Int32
CS.Barotrauma.Networking.NetEntityEventManager = {}

---@protected
---@param msg Barotrauma.Networking.IWriteMessage
---@param eventsToSync System.Collections.Generic.List<Barotrauma.Networking.NetEntityEvent>
---@param recipient? Barotrauma.Networking.Client
---@return nil
---@return System.Collections.Generic.List<Barotrauma.Networking.NetEntityEvent> # sentEvents
function CS.Barotrauma.Networking.NetEntityEventManager.Write(msg, eventsToSync, recipient) end

---@protected
---@nodiscard
---@param entity Barotrauma.Networking.INetSerializable
---@return System.Boolean
function CS.Barotrauma.Networking.NetEntityEventManager.ValidateEntity(entity) end

---@protected
---@param buffer Barotrauma.Networking.IWriteMessage
---@param entityEvent Barotrauma.Networking.NetEntityEvent
---@param recipient? Barotrauma.Networking.Client
function CS.Barotrauma.Networking.NetEntityEventManager.WriteEvent(buffer, entityEvent, recipient) end

---@enum Barotrauma.Networking.ClientPacketHeader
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

---@enum Barotrauma.Networking.ClientNetSegment
CS.Barotrauma.Networking.ClientNetSegment = {
    SyncIds = 0,
    ChatMessage = 1,
    Vote = 2,
    CharacterInput = 3,
    EntityState = 4,
    SpectatingPos = 5,
}

---@enum Barotrauma.Networking.ClientNetError
CS.Barotrauma.Networking.ClientNetError = {
    MISSING_EVENT = 0,
    MISSING_ENTITY = 1,
}

---@enum Barotrauma.Networking.ServerPacketHeader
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

---@enum Barotrauma.Networking.ServerNetSegment
CS.Barotrauma.Networking.ServerNetSegment = {
    SyncIds = 0,
    ChatMessage = 1,
    Vote = 2,
    ClientList = 3,
    EntityPosition = 4,
    EntityEvent = 5,
    EntityEventInitial = 6,
}

---@enum Barotrauma.Networking.VoteType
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

---@enum Barotrauma.Networking.DisconnectReason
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

---@class Barotrauma.Networking.AccountInfo: System.ValueType, Barotrauma.INetSerializableStruct
---@field IsNone System.Boolean
---@field AccountId Barotrauma.Option<Barotrauma.Networking.AccountId>
---@field OtherMatchingIds System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.AccountId>
---@field None Barotrauma.Networking.AccountInfo
---@overload fun(accountId: Barotrauma.Networking.AccountId, ...: Barotrauma.Networking.AccountId): Barotrauma.Networking.AccountInfo
---@overload fun(accountId: Barotrauma.Option<Barotrauma.Networking.AccountId>, ...: Barotrauma.Networking.AccountId): Barotrauma.Networking.AccountInfo
CS.Barotrauma.Networking.AccountInfo = {}

---@nodiscard
---@param accountId Barotrauma.Networking.AccountId
---@return System.Boolean
function CS.Barotrauma.Networking.AccountInfo.Matches(accountId) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.AccountInfo.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.AccountInfo.GetHashCode() end

---@overload fun(accountId: Barotrauma.Option<Barotrauma.Networking.AccountId>, ...: Barotrauma.Networking.AccountId): Barotrauma.Networking.AccountInfo
---@param accountId Barotrauma.Networking.AccountId
---@param ... Barotrauma.Networking.AccountId
---@return Barotrauma.Networking.AccountInfo
function CS.Barotrauma.Networking.AccountInfo.__new(accountId, ...) end

---@enum Barotrauma.Networking.AuthenticationTicketKind
CS.Barotrauma.Networking.AuthenticationTicketKind = {
    SteamAuthTicketForSteamHost = 0,
}

---@class Barotrauma.Networking.AuthenticationTicket: System.ValueType, Barotrauma.INetSerializableStruct
---@field Kind Barotrauma.Networking.AuthenticationTicketKind
---@field Data System.Collections.Immutable.ImmutableArray<System.Byte>
---@overload fun(Kind: Barotrauma.Networking.AuthenticationTicketKind, Data: System.Collections.Immutable.ImmutableArray<System.Byte>): Barotrauma.Networking.AuthenticationTicket
CS.Barotrauma.Networking.AuthenticationTicket = {}

---@nodiscard
---@param serverEndpoint Barotrauma.Networking.Endpoint
---@return Barotrauma.Option<Barotrauma.Networking.AuthenticationTicket>
function CS.Barotrauma.Networking.AuthenticationTicket.Create(serverEndpoint) end

---@param Kind Barotrauma.Networking.AuthenticationTicketKind
---@param Data System.Collections.Immutable.ImmutableArray<System.Byte>
---@return Barotrauma.Networking.AuthenticationTicket
function CS.Barotrauma.Networking.AuthenticationTicket.__new(Kind, Data) end

---@class Barotrauma.Networking.Authenticator: System.Object
CS.Barotrauma.Networking.Authenticator = {}

---@nodiscard
---@async
---@param ticket Barotrauma.Networking.AuthenticationTicket
---@return System.Threading.Tasks.Task<Barotrauma.Networking.AccountInfo>
function CS.Barotrauma.Networking.Authenticator.VerifyTicket(ticket) end

---@param accountId Barotrauma.Networking.AccountId
function CS.Barotrauma.Networking.Authenticator.EndAuthSession(accountId) end

---@nodiscard
---@param accountInfo Barotrauma.Networking.AccountInfo
---@return System.Boolean
function CS.Barotrauma.Networking.Authenticator.CheckContentPackageAppLicenseOwnership(accountInfo) end

---@nodiscard
---@param ownerEndpointOption Barotrauma.Option<Barotrauma.Networking.Endpoint>
---@return System.Collections.Immutable.ImmutableDictionary<Barotrauma.Networking.AuthenticationTicketKind, Barotrauma.Networking.Authenticator>
function CS.Barotrauma.Networking.Authenticator.GetAuthenticatorsForHost(ownerEndpointOption) end

---@class Barotrauma.Networking.Endpoint: System.Object
---@field StringRepresentation System.String
---@field ServerTypeString Barotrauma.LocalizedString
---@field Address Barotrauma.Networking.Address
---@overload fun(address: Barotrauma.Networking.Address): Barotrauma.Networking.Endpoint
CS.Barotrauma.Networking.Endpoint = {}

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.Endpoint.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.Endpoint.GetHashCode() end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.Endpoint.ToString() end

---@nodiscard
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.Endpoint>
function CS.Barotrauma.Networking.Endpoint.Parse(str) end

---@param address Barotrauma.Networking.Address
---@return Barotrauma.Networking.Endpoint
function CS.Barotrauma.Networking.Endpoint.__new(address) end

---@class Barotrauma.Networking.LidgrenEndpoint: Barotrauma.Networking.Endpoint
---@field Port System.Int32
---@field StringRepresentation System.String
---@field ServerTypeString Barotrauma.LocalizedString
---@field NetEndpoint System.Net.IPEndPoint
---@overload fun(netEndpoint: System.Net.IPEndPoint): Barotrauma.Networking.LidgrenEndpoint
---@overload fun(address: System.Net.IPAddress, port: System.Int32): Barotrauma.Networking.LidgrenEndpoint
CS.Barotrauma.Networking.LidgrenEndpoint = {}

---@nodiscard
---@param endpointStr System.String
---@return Barotrauma.Option<Barotrauma.Networking.LidgrenEndpoint>
function CS.Barotrauma.Networking.LidgrenEndpoint.Parse(endpointStr) end

---@nodiscard
---@param endpointStr System.String
---@param tryParseHostName System.Boolean
---@return Barotrauma.Option<Barotrauma.Networking.LidgrenEndpoint>
function CS.Barotrauma.Networking.LidgrenEndpoint.ParseFromWithHostNameCheck(endpointStr, tryParseHostName) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.LidgrenEndpoint.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.LidgrenEndpoint.GetHashCode() end

---@overload fun(address: System.Net.IPAddress, port: System.Int32): Barotrauma.Networking.LidgrenEndpoint
---@param netEndpoint System.Net.IPEndPoint
---@return Barotrauma.Networking.LidgrenEndpoint
function CS.Barotrauma.Networking.LidgrenEndpoint.__new(netEndpoint) end

---@class Barotrauma.Networking.P2PEndpoint: Barotrauma.Networking.Endpoint
CS.Barotrauma.Networking.P2PEndpoint = {}

---@nodiscard
---@return Barotrauma.Networking.P2PConnection
function CS.Barotrauma.Networking.P2PEndpoint.MakeConnectionFromEndpoint() end

---@nodiscard
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.P2PEndpoint>
function CS.Barotrauma.Networking.P2PEndpoint.Parse(str) end

---@class Barotrauma.Networking.SteamP2PEndpoint: Barotrauma.Networking.P2PEndpoint
---@field SteamId Barotrauma.Networking.SteamId
---@field StringRepresentation System.String
---@field ServerTypeString Barotrauma.LocalizedString
---@overload fun(steamId: Barotrauma.Networking.SteamId): Barotrauma.Networking.SteamP2PEndpoint
CS.Barotrauma.Networking.SteamP2PEndpoint = {}

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.SteamP2PEndpoint.GetHashCode() end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.SteamP2PEndpoint.Equals(obj) end

---@nodiscard
---@param endpointStr System.String
---@return Barotrauma.Option<Barotrauma.Networking.SteamP2PEndpoint>
function CS.Barotrauma.Networking.SteamP2PEndpoint.Parse(endpointStr) end

---@nodiscard
---@return Barotrauma.Networking.P2PConnection
function CS.Barotrauma.Networking.SteamP2PEndpoint.MakeConnectionFromEndpoint() end

---@param steamId Barotrauma.Networking.SteamId
---@return Barotrauma.Networking.SteamP2PEndpoint
function CS.Barotrauma.Networking.SteamP2PEndpoint.__new(steamId) end

---@class Barotrauma.Networking.MessageDefragmenter: System.Object
---@field private partialMessages System.Collections.Generic.Dictionary<System.UInt16, Barotrauma.Networking.MessageFragment[]>
---@overload fun(): Barotrauma.Networking.MessageDefragmenter
CS.Barotrauma.Networking.MessageDefragmenter = {}

---@nodiscard
---@param fragment Barotrauma.Networking.MessageFragment
---@return Barotrauma.Option<System.Collections.Immutable.ImmutableArray<System.Byte>>
function CS.Barotrauma.Networking.MessageDefragmenter.ProcessIncomingFragment(fragment) end

---@return Barotrauma.Networking.MessageDefragmenter
function CS.Barotrauma.Networking.MessageDefragmenter.__new() end

---@class Barotrauma.Networking.MessageFragment: System.ValueType, Barotrauma.INetSerializableStruct
---@field FragmentId Barotrauma.Networking.MessageFragment.Id
---@field Data System.Collections.Immutable.ImmutableArray<System.Byte>
---@field MaxSize System.Int32
---@overload fun(FragmentId: Barotrauma.Networking.MessageFragment.Id, Data: System.Collections.Immutable.ImmutableArray<System.Byte>): Barotrauma.Networking.MessageFragment
CS.Barotrauma.Networking.MessageFragment = {}

---@param FragmentId Barotrauma.Networking.MessageFragment.Id
---@param Data System.Collections.Immutable.ImmutableArray<System.Byte>
---@return Barotrauma.Networking.MessageFragment
function CS.Barotrauma.Networking.MessageFragment.__new(FragmentId, Data) end

---@class Barotrauma.Networking.MessageFragmenter: System.Object
---@field private nextFragmentedMessageId System.UInt16
---@field private fragments System.Collections.Generic.List<Barotrauma.Networking.MessageFragment>
---@overload fun(): Barotrauma.Networking.MessageFragmenter
CS.Barotrauma.Networking.MessageFragmenter = {}

---@nodiscard
---@param bytes System.ReadOnlySpan<System.Byte>
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.MessageFragment>
function CS.Barotrauma.Networking.MessageFragmenter.FragmentMessage(bytes) end

---@return Barotrauma.Networking.MessageFragmenter
function CS.Barotrauma.Networking.MessageFragmenter.__new() end

---@class Barotrauma.Networking.IReadMessage
---@field BitPosition System.Int32
---@field BytePosition System.Int32
---@field Buffer System.Byte[]
---@field LengthBits System.Int32
---@field LengthBytes System.Int32
---@field Sender Barotrauma.Networking.NetworkConnection
CS.Barotrauma.Networking.IReadMessage = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.IReadMessage.ReadBoolean() end

function CS.Barotrauma.Networking.IReadMessage.ReadPadBits() end

---@nodiscard
---@return System.Byte
function CS.Barotrauma.Networking.IReadMessage.ReadByte() end

---@nodiscard
---@return System.Byte
function CS.Barotrauma.Networking.IReadMessage.PeekByte() end

---@nodiscard
---@return System.UInt16
function CS.Barotrauma.Networking.IReadMessage.ReadUInt16() end

---@nodiscard
---@return System.Int16
function CS.Barotrauma.Networking.IReadMessage.ReadInt16() end

---@nodiscard
---@return System.UInt32
function CS.Barotrauma.Networking.IReadMessage.ReadUInt32() end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.IReadMessage.ReadInt32() end

---@nodiscard
---@return System.UInt64
function CS.Barotrauma.Networking.IReadMessage.ReadUInt64() end

---@nodiscard
---@return System.Int64
function CS.Barotrauma.Networking.IReadMessage.ReadInt64() end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Networking.IReadMessage.ReadSingle() end

---@nodiscard
---@return System.Double
function CS.Barotrauma.Networking.IReadMessage.ReadDouble() end

---@nodiscard
---@return System.UInt32
function CS.Barotrauma.Networking.IReadMessage.ReadVariableUInt32() end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.IReadMessage.ReadString() end

---@nodiscard
---@return Barotrauma.Identifier
function CS.Barotrauma.Networking.IReadMessage.ReadIdentifier() end

---@nodiscard
---@return Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.IReadMessage.ReadColorR8G8B8() end

---@nodiscard
---@return Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.IReadMessage.ReadColorR8G8B8A8() end

---@nodiscard
---@param min System.Int32
---@param max System.Int32
---@return System.Int32
function CS.Barotrauma.Networking.IReadMessage.ReadRangedInteger(min, max) end

---@nodiscard
---@param min System.Single
---@param max System.Single
---@param bitCount System.Int32
---@return System.Single
function CS.Barotrauma.Networking.IReadMessage.ReadRangedSingle(min, max, bitCount) end

---@nodiscard
---@param numberOfBytes System.Int32
---@return System.Byte[]
function CS.Barotrauma.Networking.IReadMessage.ReadBytes(numberOfBytes) end

---@class Barotrauma.Networking.IWriteMessage
---@field BitPosition System.Int32
---@field BytePosition System.Int32
---@field Buffer System.Byte[]
---@field LengthBits System.Int32
---@field LengthBytes System.Int32
CS.Barotrauma.Networking.IWriteMessage = {}

---@param val System.Boolean
function CS.Barotrauma.Networking.IWriteMessage.WriteBoolean(val) end

function CS.Barotrauma.Networking.IWriteMessage.WritePadBits() end

---@param val System.Byte
function CS.Barotrauma.Networking.IWriteMessage.WriteByte(val) end

---@param val System.Int16
function CS.Barotrauma.Networking.IWriteMessage.WriteInt16(val) end

---@param val System.UInt16
function CS.Barotrauma.Networking.IWriteMessage.WriteUInt16(val) end

---@param val System.Int32
function CS.Barotrauma.Networking.IWriteMessage.WriteInt32(val) end

---@param val System.UInt32
function CS.Barotrauma.Networking.IWriteMessage.WriteUInt32(val) end

---@param val System.Int64
function CS.Barotrauma.Networking.IWriteMessage.WriteInt64(val) end

---@param val System.UInt64
function CS.Barotrauma.Networking.IWriteMessage.WriteUInt64(val) end

---@param val System.Single
function CS.Barotrauma.Networking.IWriteMessage.WriteSingle(val) end

---@param val System.Double
function CS.Barotrauma.Networking.IWriteMessage.WriteDouble(val) end

---@param val Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.IWriteMessage.WriteColorR8G8B8(val) end

---@param val Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.IWriteMessage.WriteColorR8G8B8A8(val) end

---@param val System.UInt32
function CS.Barotrauma.Networking.IWriteMessage.WriteVariableUInt32(val) end

---@param val System.String
function CS.Barotrauma.Networking.IWriteMessage.WriteString(val) end

---@param val Barotrauma.Identifier
function CS.Barotrauma.Networking.IWriteMessage.WriteIdentifier(val) end

---@param val System.Int32
---@param min System.Int32
---@param max System.Int32
function CS.Barotrauma.Networking.IWriteMessage.WriteRangedInteger(val, min, max) end

---@param val System.Single
---@param min System.Single
---@param max System.Single
---@param bitCount System.Int32
function CS.Barotrauma.Networking.IWriteMessage.WriteRangedSingle(val, min, max, bitCount) end

---@param val System.Byte[]
---@param startIndex System.Int32
---@param length System.Int32
function CS.Barotrauma.Networking.IWriteMessage.WriteBytes(val, startIndex, length) end

---@nodiscard
---@param compressPastThreshold System.Boolean
---@return System.Byte[]
---@return System.Boolean # isCompressed
---@return System.Int32 # outLength
function CS.Barotrauma.Networking.IWriteMessage.PrepareForSending(compressPastThreshold) end

---@class Barotrauma.Networking.WriteOnlyMessage: System.Object, Barotrauma.Networking.IWriteMessage
---@field BitPosition System.Int32
---@field BytePosition System.Int32
---@field Buffer System.Byte[]
---@field LengthBits System.Int32
---@field LengthBytes System.Int32
---@field private buf System.Byte[]
---@field private seekPos System.Int32
---@field private lengthBits System.Int32
---@overload fun(): Barotrauma.Networking.WriteOnlyMessage
CS.Barotrauma.Networking.WriteOnlyMessage = {}

---@param val System.Boolean
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteBoolean(val) end

function CS.Barotrauma.Networking.WriteOnlyMessage.WritePadBits() end

---@param val System.Byte
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteByte(val) end

---@param val System.UInt16
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteUInt16(val) end

---@param val System.Int16
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteInt16(val) end

---@param val System.UInt32
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteUInt32(val) end

---@param val System.Int32
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteInt32(val) end

---@param val System.UInt64
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteUInt64(val) end

---@param val System.Int64
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteInt64(val) end

---@param val System.Single
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteSingle(val) end

---@param val System.Double
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteDouble(val) end

---@param val Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteColorR8G8B8(val) end

---@param val Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteColorR8G8B8A8(val) end

---@param val System.UInt32
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteVariableUInt32(val) end

---@param val System.String
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteString(val) end

---@param val Barotrauma.Identifier
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteIdentifier(val) end

---@param val System.Int32
---@param min System.Int32
---@param max System.Int32
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteRangedInteger(val, min, max) end

---@param val System.Single
---@param min System.Single
---@param max System.Single
---@param bitCount System.Int32
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteRangedSingle(val, min, max, bitCount) end

---@param val System.Byte[]
---@param startPos System.Int32
---@param length System.Int32
function CS.Barotrauma.Networking.WriteOnlyMessage.WriteBytes(val, startPos, length) end

---@nodiscard
---@param compressPastThreshold System.Boolean
---@return System.Byte[]
---@return System.Boolean # isCompressed
---@return System.Int32 # length
function CS.Barotrauma.Networking.WriteOnlyMessage.PrepareForSending(compressPastThreshold) end

---@return Barotrauma.Networking.WriteOnlyMessage
function CS.Barotrauma.Networking.WriteOnlyMessage.__new() end

---@class Barotrauma.Networking.ReadOnlyMessage: System.Object, Barotrauma.Networking.IReadMessage
---@field BitPosition System.Int32
---@field BytePosition System.Int32
---@field Buffer System.Byte[]
---@field LengthBits System.Int32
---@field LengthBytes System.Int32
---@field Sender Barotrauma.Networking.NetworkConnection
---@field DecompressionTime System.TimeSpan
---@field private seekPos System.Int32
---@field private lengthBits System.Int32
---@overload fun(inBuf: System.Byte[], isCompressed: System.Boolean, startPos: System.Int32, byteLength: System.Int32, sender: Barotrauma.Networking.NetworkConnection): Barotrauma.Networking.ReadOnlyMessage
CS.Barotrauma.Networking.ReadOnlyMessage = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadBoolean() end

function CS.Barotrauma.Networking.ReadOnlyMessage.ReadPadBits() end

---@nodiscard
---@return System.Byte
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadByte() end

---@nodiscard
---@return System.Byte
function CS.Barotrauma.Networking.ReadOnlyMessage.PeekByte() end

---@nodiscard
---@return System.UInt16
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadUInt16() end

---@nodiscard
---@return System.Int16
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadInt16() end

---@nodiscard
---@return System.UInt32
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadUInt32() end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadInt32() end

---@nodiscard
---@return System.UInt64
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadUInt64() end

---@nodiscard
---@return System.Int64
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadInt64() end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadSingle() end

---@nodiscard
---@return System.Double
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadDouble() end

---@nodiscard
---@return System.UInt32
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadVariableUInt32() end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadString() end

---@nodiscard
---@return Barotrauma.Identifier
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadIdentifier() end

---@nodiscard
---@return Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadColorR8G8B8() end

---@nodiscard
---@return Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadColorR8G8B8A8() end

---@nodiscard
---@param min System.Int32
---@param max System.Int32
---@return System.Int32
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadRangedInteger(min, max) end

---@nodiscard
---@param min System.Single
---@param max System.Single
---@param bitCount System.Int32
---@return System.Single
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadRangedSingle(min, max, bitCount) end

---@nodiscard
---@param numberOfBytes System.Int32
---@return System.Byte[]
function CS.Barotrauma.Networking.ReadOnlyMessage.ReadBytes(numberOfBytes) end

---@param inBuf System.Byte[]
---@param isCompressed System.Boolean
---@param startPos System.Int32
---@param byteLength System.Int32
---@param sender Barotrauma.Networking.NetworkConnection
---@return Barotrauma.Networking.ReadOnlyMessage
function CS.Barotrauma.Networking.ReadOnlyMessage.__new(inBuf, isCompressed, startPos, byteLength, sender) end

---@class Barotrauma.Networking.ReadWriteMessage: System.Object, Barotrauma.Networking.IWriteMessage, Barotrauma.Networking.IReadMessage
---@field BitPosition System.Int32
---@field BytePosition System.Int32
---@field Buffer System.Byte[]
---@field LengthBits System.Int32
---@field LengthBytes System.Int32
---@field Sender Barotrauma.Networking.NetworkConnection
---@field private buf System.Byte[]
---@field private seekPos System.Int32
---@field private lengthBits System.Int32
---@overload fun(): Barotrauma.Networking.ReadWriteMessage
---@overload fun(b: System.Byte[], bitPos: System.Int32, lBits: System.Int32, copyBuf: System.Boolean): Barotrauma.Networking.ReadWriteMessage
CS.Barotrauma.Networking.ReadWriteMessage = {}

---@param val System.Boolean
function CS.Barotrauma.Networking.ReadWriteMessage.WriteBoolean(val) end

function CS.Barotrauma.Networking.ReadWriteMessage.WritePadBits() end

---@param val System.Byte
function CS.Barotrauma.Networking.ReadWriteMessage.WriteByte(val) end

---@param val System.UInt16
function CS.Barotrauma.Networking.ReadWriteMessage.WriteUInt16(val) end

---@param val System.Int16
function CS.Barotrauma.Networking.ReadWriteMessage.WriteInt16(val) end

---@param val System.UInt32
function CS.Barotrauma.Networking.ReadWriteMessage.WriteUInt32(val) end

---@param val System.Int32
function CS.Barotrauma.Networking.ReadWriteMessage.WriteInt32(val) end

---@param val System.UInt64
function CS.Barotrauma.Networking.ReadWriteMessage.WriteUInt64(val) end

---@param val System.Int64
function CS.Barotrauma.Networking.ReadWriteMessage.WriteInt64(val) end

---@param val System.Single
function CS.Barotrauma.Networking.ReadWriteMessage.WriteSingle(val) end

---@param val System.Double
function CS.Barotrauma.Networking.ReadWriteMessage.WriteDouble(val) end

---@param val Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadWriteMessage.WriteColorR8G8B8(val) end

---@param val Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadWriteMessage.WriteColorR8G8B8A8(val) end

---@param val System.UInt32
function CS.Barotrauma.Networking.ReadWriteMessage.WriteVariableUInt32(val) end

---@param val System.String
function CS.Barotrauma.Networking.ReadWriteMessage.WriteString(val) end

---@param val Barotrauma.Identifier
function CS.Barotrauma.Networking.ReadWriteMessage.WriteIdentifier(val) end

---@param val System.Int32
---@param min System.Int32
---@param max System.Int32
function CS.Barotrauma.Networking.ReadWriteMessage.WriteRangedInteger(val, min, max) end

---@param val System.Single
---@param min System.Single
---@param max System.Single
---@param bitCount System.Int32
function CS.Barotrauma.Networking.ReadWriteMessage.WriteRangedSingle(val, min, max, bitCount) end

---@param val System.Byte[]
---@param startPos System.Int32
---@param length System.Int32
function CS.Barotrauma.Networking.ReadWriteMessage.WriteBytes(val, startPos, length) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.ReadWriteMessage.ReadBoolean() end

function CS.Barotrauma.Networking.ReadWriteMessage.ReadPadBits() end

---@nodiscard
---@return System.Byte
function CS.Barotrauma.Networking.ReadWriteMessage.ReadByte() end

---@nodiscard
---@return System.Byte
function CS.Barotrauma.Networking.ReadWriteMessage.PeekByte() end

---@nodiscard
---@return System.UInt16
function CS.Barotrauma.Networking.ReadWriteMessage.ReadUInt16() end

---@nodiscard
---@return System.Int16
function CS.Barotrauma.Networking.ReadWriteMessage.ReadInt16() end

---@nodiscard
---@return System.UInt32
function CS.Barotrauma.Networking.ReadWriteMessage.ReadUInt32() end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.ReadWriteMessage.ReadInt32() end

---@nodiscard
---@return System.UInt64
function CS.Barotrauma.Networking.ReadWriteMessage.ReadUInt64() end

---@nodiscard
---@return System.Int64
function CS.Barotrauma.Networking.ReadWriteMessage.ReadInt64() end

---@nodiscard
---@return System.Single
function CS.Barotrauma.Networking.ReadWriteMessage.ReadSingle() end

---@nodiscard
---@return System.Double
function CS.Barotrauma.Networking.ReadWriteMessage.ReadDouble() end

---@nodiscard
---@return System.UInt32
function CS.Barotrauma.Networking.ReadWriteMessage.ReadVariableUInt32() end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.ReadWriteMessage.ReadString() end

---@nodiscard
---@return Barotrauma.Identifier
function CS.Barotrauma.Networking.ReadWriteMessage.ReadIdentifier() end

---@nodiscard
---@return Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadWriteMessage.ReadColorR8G8B8() end

---@nodiscard
---@return Microsoft.Xna.Framework.Color
function CS.Barotrauma.Networking.ReadWriteMessage.ReadColorR8G8B8A8() end

---@nodiscard
---@param min System.Int32
---@param max System.Int32
---@return System.Int32
function CS.Barotrauma.Networking.ReadWriteMessage.ReadRangedInteger(min, max) end

---@nodiscard
---@param min System.Single
---@param max System.Single
---@param bitCount System.Int32
---@return System.Single
function CS.Barotrauma.Networking.ReadWriteMessage.ReadRangedSingle(min, max, bitCount) end

---@nodiscard
---@param numberOfBytes System.Int32
---@return System.Byte[]
function CS.Barotrauma.Networking.ReadWriteMessage.ReadBytes(numberOfBytes) end

---@nodiscard
---@param compressPastThreshold System.Boolean
---@return System.Byte[]
---@return System.Boolean # isCompressed
---@return System.Int32 # outLength
function CS.Barotrauma.Networking.ReadWriteMessage.PrepareForSending(compressPastThreshold) end

---@overload fun(b: System.Byte[], bitPos: System.Int32, lBits: System.Int32, copyBuf: System.Boolean): Barotrauma.Networking.ReadWriteMessage
---@return Barotrauma.Networking.ReadWriteMessage
function CS.Barotrauma.Networking.ReadWriteMessage.__new() end

---@class Barotrauma.Networking.LidgrenConnection: Barotrauma.Networking.NetworkConnection<Barotrauma.Networking.LidgrenEndpoint>
---@field NetConnection Lidgren.Network.NetConnection
---@overload fun(netConnection: Lidgren.Network.NetConnection): Barotrauma.Networking.LidgrenConnection
CS.Barotrauma.Networking.LidgrenConnection = {}

---@nodiscard
---@param other Barotrauma.Networking.NetworkConnection
---@return System.Boolean
function CS.Barotrauma.Networking.LidgrenConnection.AddressMatches(other) end

---@param netConnection Lidgren.Network.NetConnection
---@return Barotrauma.Networking.LidgrenConnection
function CS.Barotrauma.Networking.LidgrenConnection.__new(netConnection) end

---@enum Barotrauma.Networking.NetworkConnectionStatus
CS.Barotrauma.Networking.NetworkConnectionStatus = {
    Connected = 1,
    Disconnected = 2,
}

---@class Barotrauma.Networking.NetworkConnection: System.Object
---@field TimeoutThresholdNotInGame System.Double
---@field TimeoutThresholdInGame System.Double
---@field AccountInfo Barotrauma.Networking.AccountInfo
---@field Language Barotrauma.LanguageIdentifier
---@field Endpoint Barotrauma.Networking.Endpoint
---@field Status Barotrauma.Networking.NetworkConnectionStatus
CS.Barotrauma.Networking.NetworkConnection = {}

---@nodiscard
---@param endPoint Barotrauma.Networking.Endpoint
---@return System.Boolean
function CS.Barotrauma.Networking.NetworkConnection.EndpointMatches(endPoint) end

---@nodiscard
---@param other Barotrauma.Networking.NetworkConnection
---@return System.Boolean
function CS.Barotrauma.Networking.NetworkConnection.AddressMatches(other) end

---@param newInfo Barotrauma.Networking.AccountInfo
function CS.Barotrauma.Networking.NetworkConnection.SetAccountInfo(newInfo) end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.NetworkConnection.ToString() end

---@class Barotrauma.Networking.P2PConnection: Barotrauma.Networking.NetworkConnection<Barotrauma.Networking.P2PEndpoint>
---@field Timeout System.Double
CS.Barotrauma.Networking.P2PConnection = {}

---@param deltaTime System.Single
function CS.Barotrauma.Networking.P2PConnection.Decay(deltaTime) end

function CS.Barotrauma.Networking.P2PConnection.Heartbeat() end

---@class Barotrauma.Networking.PipeEndpoint: Barotrauma.Networking.Endpoint
---@field StringRepresentation System.String
---@field ServerTypeString Barotrauma.LocalizedString
---@overload fun(): Barotrauma.Networking.PipeEndpoint
CS.Barotrauma.Networking.PipeEndpoint = {}

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.PipeEndpoint.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.PipeEndpoint.GetHashCode() end

---@return Barotrauma.Networking.PipeEndpoint
function CS.Barotrauma.Networking.PipeEndpoint.__new() end

---@class Barotrauma.Networking.PipeConnection: Barotrauma.Networking.NetworkConnection<Barotrauma.Networking.PipeEndpoint>
---@overload fun(accountId: Barotrauma.Option<Barotrauma.Networking.AccountId>): Barotrauma.Networking.PipeConnection
CS.Barotrauma.Networking.PipeConnection = {}

---@nodiscard
---@param other Barotrauma.Networking.NetworkConnection
---@return System.Boolean
function CS.Barotrauma.Networking.PipeConnection.AddressMatches(other) end

---@param accountId Barotrauma.Option<Barotrauma.Networking.AccountId>
---@return Barotrauma.Networking.PipeConnection
function CS.Barotrauma.Networking.PipeConnection.__new(accountId) end

---@class Barotrauma.Networking.SteamP2PConnection: Barotrauma.Networking.P2PConnection<Barotrauma.Networking.SteamP2PEndpoint>
---@overload fun(steamId: Barotrauma.Networking.SteamId): Barotrauma.Networking.SteamP2PConnection
---@overload fun(endpoint: Barotrauma.Networking.SteamP2PEndpoint): Barotrauma.Networking.SteamP2PConnection
CS.Barotrauma.Networking.SteamP2PConnection = {}

---@nodiscard
---@param other Barotrauma.Networking.NetworkConnection
---@return System.Boolean
function CS.Barotrauma.Networking.SteamP2PConnection.AddressMatches(other) end

---@overload fun(endpoint: Barotrauma.Networking.SteamP2PEndpoint): Barotrauma.Networking.SteamP2PConnection
---@param steamId Barotrauma.Networking.SteamId
---@return Barotrauma.Networking.SteamP2PConnection
function CS.Barotrauma.Networking.SteamP2PConnection.__new(steamId) end

---@class Barotrauma.Networking.PeerPacketHeaders: System.ValueType, Barotrauma.INetSerializableStruct
---@field DeliveryMethod Barotrauma.Networking.DeliveryMethod
---@field PacketHeader Barotrauma.Networking.PacketHeader
---@field Initialization Barotrauma.Networking.ConnectionInitialization | nil
CS.Barotrauma.Networking.PeerPacketHeaders = {}

---@return nil
---@return Barotrauma.Networking.DeliveryMethod # deliveryMethod
---@return Barotrauma.Networking.PacketHeader # packetHeader
---@return Barotrauma.Networking.ConnectionInitialization | nil # initialization
function CS.Barotrauma.Networking.PeerPacketHeaders.Deconstruct() end

---@class Barotrauma.Networking.ClientAuthTicketAndVersionPacket: System.ValueType, Barotrauma.INetSerializableStruct
---@field Name System.String
---@field OwnerKey Barotrauma.Option<System.Int32>
---@field AccountId Barotrauma.Option<Barotrauma.Networking.AccountId>
---@field AuthTicket Barotrauma.Option<Barotrauma.Networking.AuthenticationTicket>
---@field GameVersion System.String
---@field Language Barotrauma.Identifier
CS.Barotrauma.Networking.ClientAuthTicketAndVersionPacket = {}

---@class Barotrauma.Networking.PeerPacketMessage: System.ValueType, Barotrauma.INetSerializableStruct
---@field Length System.Int32
---@field Buffer System.Byte[]
CS.Barotrauma.Networking.PeerPacketMessage = {}

---@nodiscard
---@return Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.PeerPacketMessage.GetReadMessageUncompressed() end

---@nodiscard
---@param isCompressed System.Boolean
---@param conn Barotrauma.Networking.NetworkConnection
---@return Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.PeerPacketMessage.GetReadMessage(isCompressed, conn) end

---@class Barotrauma.Networking.ClientPeerPasswordPacket: System.ValueType, Barotrauma.INetSerializableStruct
---@field Password System.Byte[]
CS.Barotrauma.Networking.ClientPeerPasswordPacket = {}

---@class Barotrauma.Networking.PeerDisconnectPacket: System.ValueType, Barotrauma.INetSerializableStruct
---@field private MsgWithReason Barotrauma.LocalizedString
---@field private ServerMessage Barotrauma.LocalizedString
---@field PopupMessage Barotrauma.LocalizedString
---@field ReconnectMessage Barotrauma.LocalizedString
---@field ConnectionChangeType Barotrauma.Networking.PlayerConnectionChangeType
---@field ShouldAttemptReconnect System.Boolean
---@field IsEventSyncError System.Boolean
---@field ShouldCreateAnalyticsEvent System.Boolean
---@field DisconnectReason Barotrauma.Networking.DisconnectReason
---@field AdditionalInformation System.String
CS.Barotrauma.Networking.PeerDisconnectPacket = {}

---@nodiscard
---@param name System.String
---@return Barotrauma.LocalizedString
function CS.Barotrauma.Networking.PeerDisconnectPacket.ChatMessage(name) end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.PeerDisconnectPacket.ToLidgrenStringRepresentation() end

---@nodiscard
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.PeerDisconnectPacket>
function CS.Barotrauma.Networking.PeerDisconnectPacket.FromLidgrenStringRepresentation(str) end

---@nodiscard
---@param customMessage System.String
---@return Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.Custom(customMessage) end

---@nodiscard
---@param disconnectReason Barotrauma.Networking.DisconnectReason
---@return Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.WithReason(disconnectReason) end

---@nodiscard
---@param msg System.String
---@return Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.Kicked(msg) end

---@nodiscard
---@param msg System.String
---@return Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.Banned(msg) end

---@nodiscard
---@return Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.InvalidVersion() end

---@nodiscard
---@param error Steamworks.P2PSessionError
---@return Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.SteamP2PError(error) end

---@nodiscard
---@overload fun(error: Steamworks.AuthResponse): Barotrauma.Networking.PeerDisconnectPacket
---@param error Steamworks.BeginAuthResult
---@return Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.PeerDisconnectPacket.SteamAuthError(error) end

---@class Barotrauma.Networking.ServerContentPackage: System.Object, Barotrauma.INetSerializableStruct
---@field Hash Barotrauma.Md5Hash
---@field InstallTime System.DateTime
---@field RegularPackage Barotrauma.RegularPackage
---@field CorePackage Barotrauma.CorePackage
---@field ContentPackage Barotrauma.ContentPackage
---@field Name System.String
---@field Version System.String
---@field HashBytes System.Byte[]
---@field UgcId System.String
---@field InstallTimeDiffInSeconds System.UInt32
---@field IsMandatory System.Boolean
---@field CanBeDownloaded System.Boolean
---@field SteamAppId System.String
---@field IsVanilla System.Boolean
---@field private cachedHash Barotrauma.Md5Hash
---@field private cachedDateTime System.DateTime | nil
---@overload fun(): Barotrauma.Networking.ServerContentPackage
---@overload fun(contentPackage: Barotrauma.ContentPackage, referenceTime: Barotrauma.SerializableDateTime): Barotrauma.Networking.ServerContentPackage
CS.Barotrauma.Networking.ServerContentPackage = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.ServerContentPackage.GetPackageStr() end

---@overload fun(contentPackage: Barotrauma.ContentPackage, referenceTime: Barotrauma.SerializableDateTime): Barotrauma.Networking.ServerContentPackage
---@return Barotrauma.Networking.ServerContentPackage
function CS.Barotrauma.Networking.ServerContentPackage.__new() end

---@class Barotrauma.Networking.ServerLog: System.Object
---@field LinesPerFile System.Int32
---@field private messageColor System.Collections.Generic.Dictionary<Barotrauma.Networking.ServerLog.MessageType, Microsoft.Xna.Framework.Color>
---@field private messageTypeName System.Collections.Generic.Dictionary<Barotrauma.Networking.ServerLog.MessageType, System.String>
---@field private linesPerFile System.Int32
---@field private lines System.Collections.Generic.Queue<Barotrauma.Networking.ServerLog.LogMessage>
---@field private unsavedLines System.Collections.Generic.Queue<Barotrauma.Networking.ServerLog.LogMessage>
---@field ServerName System.String
---@field SavePath System.String
---@overload fun(serverName: System.String): Barotrauma.Networking.ServerLog
CS.Barotrauma.Networking.ServerLog = {}

---@param line System.String
---@param messageType Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.Networking.ServerLog.WriteLine(line, messageType) end

function CS.Barotrauma.Networking.ServerLog.Save() end

---@param serverName System.String
---@return Barotrauma.Networking.ServerLog
function CS.Barotrauma.Networking.ServerLog.__new(serverName) end

---@enum Barotrauma.Networking.SelectionMode
CS.Barotrauma.Networking.SelectionMode = {
    Manual = 0,
    Random = 1,
    Vote = 2,
}

---@enum Barotrauma.Networking.BotSpawnMode
CS.Barotrauma.Networking.BotSpawnMode = {
    Normal = 0,
    Fill = 1,
}

---@enum Barotrauma.Networking.PlayStyle
CS.Barotrauma.Networking.PlayStyle = {
    Serious = 0,
    Casual = 1,
    Roleplay = 2,
    Rampage = 3,
    SomethingDifferent = 4,
}

---@enum Barotrauma.Networking.RespawnMode
CS.Barotrauma.Networking.RespawnMode = {
    None = 0,
    MidRound = 1,
    BetweenRounds = 2,
    Permadeath = 3,
}

---@enum Barotrauma.Networking.LootedMoneyDestination
CS.Barotrauma.Networking.LootedMoneyDestination = {
    Bank = 0,
    Wallet = 1,
}

---@class Barotrauma.Networking.VoipConfig: System.Object
---@field MAX_COMPRESSED_SIZE System.Int32
---@field SEND_INTERVAL System.TimeSpan
---@field FREQUENCY System.Int32
---@field BITRATE System.Int32
---@field BUFFER_SIZE System.Int32
CS.Barotrauma.Networking.VoipConfig = {}

---@nodiscard
---@return Concentus.Structs.OpusDecoder
function CS.Barotrauma.Networking.VoipConfig.CreateDecoder() end

---@class Barotrauma.Networking.VoipQueue: System.Object
---@field EnqueuedTotalLength System.Int32
---@field BufferToQueue System.Byte[]
---@field QueueID System.Byte
---@field LatestBufferID System.UInt16
---@field CanSend System.Boolean
---@field CanReceive System.Boolean
---@field ForceLocal System.Boolean
---@field LastReadTime System.DateTime
---@field protected bufferLengths System.Int32[]
---@field protected buffers System.Byte[][]
---@field protected newestBufferInd System.Int32
---@field protected firstRead System.Boolean
---@field BUFFER_COUNT System.Int32
---@overload fun(id: System.Byte, canSend: System.Boolean, canReceive: System.Boolean): Barotrauma.Networking.VoipQueue
CS.Barotrauma.Networking.VoipQueue = {}

---@param length System.Int32
function CS.Barotrauma.Networking.VoipQueue.EnqueueBuffer(length) end

---@param id System.Int32
---@return nil
---@return System.Int32 # outSize
---@return System.Byte[] # outBuf
function CS.Barotrauma.Networking.VoipQueue.RetrieveBuffer(id) end

---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.VoipQueue.Write(msg) end

---@nodiscard
---@param msg Barotrauma.Networking.IReadMessage
---@param discardData? System.Boolean
---@return System.Boolean
function CS.Barotrauma.Networking.VoipQueue.Read(msg, discardData) end

function CS.Barotrauma.Networking.VoipQueue.Dispose() end

---@param id System.Byte
---@param canSend System.Boolean
---@param canReceive System.Boolean
---@return Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipQueue.__new(id, canSend, canReceive) end

---@class Barotrauma.Networking.Segment<T>: System.ValueType, Barotrauma.INetSerializableStruct
---@field Identifier T
---@field Pointer System.Int32
---@overload fun(generic0: userdata, Identifier: T, Pointer: System.Int32): Barotrauma.Networking.Segment<T>
CS.Barotrauma.Networking.Segment = {}

---@generic T : System.ValueType
---@param generic0 userdata
---@param Identifier T
---@param Pointer System.Int32
---@return Barotrauma.Networking.Segment<T>
function CS.Barotrauma.Networking.Segment.__new(generic0, Identifier, Pointer) end

---@deprecated
---@class Barotrauma.Networking.SegmentTableWriter<T>: System.ValueType
---@field private message Barotrauma.Networking.IWriteMessage
---@field private segments System.Collections.Generic.List<Barotrauma.Networking.Segment<T>>
---@field PointerLocation System.Int32
CS.Barotrauma.Networking.SegmentTableWriter = {}

---@nodiscard
---@generic T : System.ValueType
---@param generic0 userdata
---@param msg Barotrauma.Networking.IWriteMessage
---@return Barotrauma.Networking.SegmentTableWriter<T>
function CS.Barotrauma.Networking.SegmentTableWriter.StartWriting(generic0, msg) end

---@private
---@generic T : System.ValueType
function CS.Barotrauma.Networking.SegmentTableWriter.ThrowOnInvalidState() end

---@generic T : System.ValueType
---@param value T
function CS.Barotrauma.Networking.SegmentTableWriter.StartNewSegment(value) end

---@generic T : System.ValueType
function CS.Barotrauma.Networking.SegmentTableWriter.Dispose() end

---@class Barotrauma.Networking.FileSender.FileTransferOut: System.Object
---@field FileName System.String
---@field FilePath System.String
---@field FileType Barotrauma.Networking.FileTransferType
---@field Progress System.Single
---@field WaitTimer System.Single
---@field PacketsPerUpdate System.Single
---@field Data System.Byte[]
---@field SentOffset System.Int32
---@field Connection Barotrauma.Networking.NetworkConnection
---@field StartingTime System.DateTime
---@field Status Barotrauma.Networking.FileTransferStatus
---@field private waitTimer System.Single
---@field Acknowledged System.Boolean
---@field KnownReceivedOffset System.Int32
---@field ID System.Int32
---@field MaxPacketsPerUpdate System.Int32
---@overload fun(recipient: Barotrauma.Networking.NetworkConnection, fileType: Barotrauma.Networking.FileTransferType, filePath: System.String): Barotrauma.Networking.FileSender.FileTransferOut
CS.Barotrauma.Networking.FileSender.FileTransferOut = {}

---@param recipient Barotrauma.Networking.NetworkConnection
---@param fileType Barotrauma.Networking.FileTransferType
---@param filePath System.String
---@return Barotrauma.Networking.FileSender.FileTransferOut
function CS.Barotrauma.Networking.FileSender.FileTransferOut.__new(recipient, fileType, filePath) end

---@enum Barotrauma.Networking.GameServer.TryStartGameResult
CS.Barotrauma.Networking.GameServer.TryStartGameResult = {
    Success = 0,
    GameAlreadyStarted = 1,
    PerksExceedAllowance = 2,
    SubmarineNotFound = 3,
    GameModeNotSelected = 4,
    CannotStartMultiplayerCampaign = 5,
}

---@class Barotrauma.Networking.ServerEntityEventManager.BufferedEvent: System.Object
---@field Sender Barotrauma.Networking.Client
---@field PluginContentPackageHash System.UInt32
---@field CharacterStateID System.UInt16
---@field Data Barotrauma.Networking.ReadWriteMessage
---@field Character Barotrauma.Character
---@field TargetEntity Barotrauma.Networking.IClientSerializable
---@field IsProcessed System.Boolean
---@field RequireCharacter System.Boolean
---@overload fun(pluginContentPackageHash: System.UInt32, sender: Barotrauma.Networking.Client, senderCharacter: Barotrauma.Character, characterStateID: System.UInt16, targetEntity: Barotrauma.Networking.IClientSerializable, data: Barotrauma.Networking.ReadWriteMessage): Barotrauma.Networking.ServerEntityEventManager.BufferedEvent
CS.Barotrauma.Networking.ServerEntityEventManager.BufferedEvent = {}

---@param pluginContentPackageHash System.UInt32
---@param sender Barotrauma.Networking.Client
---@param senderCharacter Barotrauma.Character
---@param characterStateID System.UInt16
---@param targetEntity Barotrauma.Networking.IClientSerializable
---@param data Barotrauma.Networking.ReadWriteMessage
---@return Barotrauma.Networking.ServerEntityEventManager.BufferedEvent
function CS.Barotrauma.Networking.ServerEntityEventManager.BufferedEvent.__new(pluginContentPackageHash, sender, senderCharacter, characterStateID, targetEntity, data) end

---@class Barotrauma.Networking.OrderChatMessage.OrderMessageInfo: System.ValueType
---@field OrderIdentifier Barotrauma.Identifier
---@field OrderPrefab Barotrauma.OrderPrefab
---@field OrderOption Barotrauma.Identifier
---@field OrderOptionIndex System.Int32 | nil
---@field TargetCharacter Barotrauma.Character
---@field TargetType Barotrauma.Order.OrderTargetType
---@field TargetEntity Barotrauma.Entity
---@field TargetPosition Barotrauma.OrderTarget
---@field WallSectionIndex System.Int32 | nil
---@field Priority System.Int32
---@field IsNewOrder System.Boolean
---@overload fun(orderIdentifier: Barotrauma.Identifier, orderOption: Barotrauma.Identifier, orderOptionIndex: System.Int32 | nil, targetCharacter: Barotrauma.Character, targetType: Barotrauma.Order.OrderTargetType, targetEntity: Barotrauma.Entity, targetPosition: Barotrauma.OrderTarget, wallSectionIndex: System.Int32 | nil, orderPriority: System.Int32, isNewOrder: System.Boolean): Barotrauma.Networking.OrderChatMessage.OrderMessageInfo
CS.Barotrauma.Networking.OrderChatMessage.OrderMessageInfo = {}

---@param orderIdentifier Barotrauma.Identifier
---@param orderOption Barotrauma.Identifier
---@param orderOptionIndex System.Int32 | nil
---@param targetCharacter Barotrauma.Character
---@param targetType Barotrauma.Order.OrderTargetType
---@param targetEntity Barotrauma.Entity
---@param targetPosition Barotrauma.OrderTarget
---@param wallSectionIndex System.Int32 | nil
---@param orderPriority System.Int32
---@param isNewOrder System.Boolean
---@return Barotrauma.Networking.OrderChatMessage.OrderMessageInfo
function CS.Barotrauma.Networking.OrderChatMessage.OrderMessageInfo.__new(orderIdentifier, orderOption, orderOptionIndex, targetCharacter, targetType, targetEntity, targetPosition, wallSectionIndex, orderPriority, isNewOrder) end

---@class Barotrauma.Networking.ServerPeer.PendingClient<TConnection>: System.Object
---@field AccountInfo Barotrauma.Networking.AccountInfo
---@field Name System.String
---@field OwnerKey Barotrauma.Option<System.Int32>
---@field Connection TConnection
---@field InitializationStep Barotrauma.Networking.ConnectionInitialization
---@field UpdateTime System.Double
---@field TimeOut System.Double
---@field PasswordRetries System.Int32
---@field PasswordSalt System.Int32 | nil
---@field AuthSessionStarted System.Boolean
---@overload fun(generic0: userdata, conn: TConnection): Barotrauma.Networking.ServerPeer.PendingClient<TConnection>
CS.Barotrauma.Networking.ServerPeer.PendingClient = {}

---@generic TConnection : Barotrauma.Networking.NetworkConnection
function CS.Barotrauma.Networking.ServerPeer.PendingClient.Heartbeat() end

---@generic TConnection : Barotrauma.Networking.NetworkConnection
---@param generic0 userdata
---@param conn TConnection
---@return Barotrauma.Networking.ServerPeer.PendingClient<TConnection>
function CS.Barotrauma.Networking.ServerPeer.PendingClient.__new(generic0, conn) end

---@class Barotrauma.Networking.ServerPeer.ClientConnectionData<TConnection>: System.Object
---@field Connection TConnection
---@field Fragmenter Barotrauma.Networking.MessageFragmenter
---@field Defragmenter Barotrauma.Networking.MessageDefragmenter
---@overload fun(generic0: userdata, connection: TConnection): Barotrauma.Networking.ServerPeer.ClientConnectionData<TConnection>
CS.Barotrauma.Networking.ServerPeer.ClientConnectionData = {}

---@nodiscard
---@generic TConnection : Barotrauma.Networking.NetworkConnection
---@return System.String
function CS.Barotrauma.Networking.ServerPeer.ClientConnectionData.TryGetClientName() end

---@generic TConnection : Barotrauma.Networking.NetworkConnection
---@param settings Barotrauma.Networking.ServerSettings
---@param banReason System.String
---@param duration System.TimeSpan | nil
function CS.Barotrauma.Networking.ServerPeer.ClientConnectionData.BanClient(settings, banReason, duration) end

---@generic TConnection : Barotrauma.Networking.NetworkConnection
---@param generic0 userdata
---@param connection TConnection
---@return Barotrauma.Networking.ServerPeer.ClientConnectionData<TConnection>
function CS.Barotrauma.Networking.ServerPeer.ClientConnectionData.__new(generic0, connection) end

---@class Barotrauma.Networking.ServerPeer.Callbacks: System.ValueType
---@field OnMessageReceived fun(connection: Barotrauma.Networking.NetworkConnection, message: Barotrauma.Networking.IReadMessage)
---@field OnDisconnect fun(connection: Barotrauma.Networking.NetworkConnection, peerDisconnectPacket: Barotrauma.Networking.PeerDisconnectPacket)
---@field OnInitializationComplete fun(connection: Barotrauma.Networking.NetworkConnection, clientName: System.String)
---@field OnShutdown fun()
---@field OnOwnerDetermined fun(connection: Barotrauma.Networking.NetworkConnection)
---@overload fun(OnMessageReceived: (fun(connection: Barotrauma.Networking.NetworkConnection, message: Barotrauma.Networking.IReadMessage)), OnDisconnect: (fun(connection: Barotrauma.Networking.NetworkConnection, peerDisconnectPacket: Barotrauma.Networking.PeerDisconnectPacket)), OnInitializationComplete: (fun(connection: Barotrauma.Networking.NetworkConnection, clientName: System.String)), OnShutdown: (fun()), OnOwnerDetermined: (fun(connection: Barotrauma.Networking.NetworkConnection))): Barotrauma.Networking.ServerPeer.Callbacks
CS.Barotrauma.Networking.ServerPeer.Callbacks = {}

---@param OnMessageReceived fun(connection: Barotrauma.Networking.NetworkConnection, message: Barotrauma.Networking.IReadMessage)
---@param OnDisconnect fun(connection: Barotrauma.Networking.NetworkConnection, peerDisconnectPacket: Barotrauma.Networking.PeerDisconnectPacket)
---@param OnInitializationComplete fun(connection: Barotrauma.Networking.NetworkConnection, clientName: System.String)
---@param OnShutdown fun()
---@param OnOwnerDetermined fun(connection: Barotrauma.Networking.NetworkConnection)
---@return Barotrauma.Networking.ServerPeer.Callbacks
function CS.Barotrauma.Networking.ServerPeer.Callbacks.__new(OnMessageReceived, OnDisconnect, OnInitializationComplete, OnShutdown, OnOwnerDetermined) end

---@enum Barotrauma.Networking.RespawnManager.State
CS.Barotrauma.Networking.RespawnManager.State = {
    Waiting = 0,
    Transporting = 1,
    Returning = 2,
}

---@class Barotrauma.Networking.RespawnManager.TeamSpecificState: System.Object
---@field TeamID Barotrauma.CharacterTeamType
---@field State Barotrauma.Networking.RespawnManager.State
---@field RespawnedCharacters System.Collections.Generic.List<Barotrauma.Character>
---@field RespawnTime System.DateTime
---@field ReturnTime System.DateTime
---@field DespawnTime System.DateTime
---@field RespawnCountdownStarted System.Boolean
---@field ReturnCountdownStarted System.Boolean
---@field PendingRespawnCount System.Int32
---@field RequiredRespawnCount System.Int32
---@field PrevPendingRespawnCount System.Int32
---@field PrevRequiredRespawnCount System.Int32
---@field CurrentState Barotrauma.Networking.RespawnManager.State
---@field RespawnItems System.Collections.Generic.List<Barotrauma.Item>
---@overload fun(teamID: Barotrauma.CharacterTeamType): Barotrauma.Networking.RespawnManager.TeamSpecificState
CS.Barotrauma.Networking.RespawnManager.TeamSpecificState = {}

---@param teamID Barotrauma.CharacterTeamType
---@return Barotrauma.Networking.RespawnManager.TeamSpecificState
function CS.Barotrauma.Networking.RespawnManager.TeamSpecificState.__new(teamID) end

---@class Barotrauma.Networking.ServerSettings.NetPropertyData: System.Object
---@field LastUpdateID System.UInt16
---@field Name Barotrauma.Identifier
---@field Value System.Object
---@field private lastSyncedValue System.Object
---@field private property Barotrauma.SerializableProperty
---@field private typeString System.String
---@field private parentObject System.Object
---@overload fun(parentObject: System.Object, property: Barotrauma.SerializableProperty, typeString: System.String): Barotrauma.Networking.ServerSettings.NetPropertyData
CS.Barotrauma.Networking.ServerSettings.NetPropertyData = {}

function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.SyncValue() end

function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.ForceUpdate() end

---@nodiscard
---@param a System.Object
---@param b System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.PropEquals(a, b) end

---@param msg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.Read(msg) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param overrideValue? System.Object
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.Write(msg, overrideValue) end

---@param parentObject System.Object
---@param property Barotrauma.SerializableProperty
---@param typeString System.String
---@return Barotrauma.Networking.ServerSettings.NetPropertyData
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.__new(parentObject, property, typeString) end

---@enum Barotrauma.Networking.ServerSettings.NetFlags
CS.Barotrauma.Networking.ServerSettings.NetFlags = {
    None = 0,
    Properties = 4,
    Misc = 8,
    LevelSeed = 16,
    HiddenSubs = 32,
}

---@class Barotrauma.Networking.ServerSettings.SavedClientPermission: System.Object
---@field AddressOrAccountId Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>
---@field Name System.String
---@field package PermittedCommands System.Collections.Immutable.ImmutableHashSet<Barotrauma.DebugConsole.Command>
---@field Permissions Barotrauma.Networking.ClientPermissions
CS.Barotrauma.Networking.ServerSettings.SavedClientPermission = {}

---@class Barotrauma.Networking.NetEntityEvent.IData
CS.Barotrauma.Networking.NetEntityEvent.IData = {}

---@class Barotrauma.Networking.MessageFragment.Id: System.ValueType, Barotrauma.INetSerializableStruct
---@field FragmentIndex System.UInt16
---@field FragmentCount System.UInt16
---@field MessageId System.UInt16
---@overload fun(FragmentIndex: System.UInt16, FragmentCount: System.UInt16, MessageId: System.UInt16): Barotrauma.Networking.MessageFragment.Id
CS.Barotrauma.Networking.MessageFragment.Id = {}

---@param FragmentIndex System.UInt16
---@param FragmentCount System.UInt16
---@param MessageId System.UInt16
---@return Barotrauma.Networking.MessageFragment.Id
function CS.Barotrauma.Networking.MessageFragment.Id.__new(FragmentIndex, FragmentCount, MessageId) end

---@class Barotrauma.Networking.ServerLog.LogMessage: System.ValueType
---@field Text Barotrauma.RichString
---@field Type Barotrauma.Networking.ServerLog.MessageType
---@overload fun(text: System.String, type: Barotrauma.Networking.ServerLog.MessageType): Barotrauma.Networking.ServerLog.LogMessage
CS.Barotrauma.Networking.ServerLog.LogMessage = {}

---@param text System.String
---@param type Barotrauma.Networking.ServerLog.MessageType
---@return Barotrauma.Networking.ServerLog.LogMessage
function CS.Barotrauma.Networking.ServerLog.LogMessage.__new(text, type) end

---@enum Barotrauma.Networking.ServerLog.MessageType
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

---@enum Barotrauma.Networking.SegmentTableReader.BreakSegmentReading
CS.Barotrauma.Networking.SegmentTableReader.BreakSegmentReading = {
    No = 0,
    Yes = 1,
}
