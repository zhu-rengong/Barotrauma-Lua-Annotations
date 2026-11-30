---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Networking

---@class Barotrauma.Networking.BannedPlayer: System.Object
---@field Name System.String
---@field AddressOrAccountId Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>
---@field Reason System.String
---@field ExpirationTime Barotrauma.Option<Barotrauma.SerializableDateTime>
---@field UniqueIdentifier System.UInt32
---@overload fun(uniqueIdentifier: System.UInt32, name: System.String, addressOrAccountId: Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>, reason: System.String, expiration: Barotrauma.Option<Barotrauma.SerializableDateTime>): Barotrauma.Networking.BannedPlayer
CS.Barotrauma.Networking.BannedPlayer = {}

---@nodiscard
---@param client Barotrauma.Networking.Client
---@return System.Boolean
function CS.Barotrauma.Networking.BannedPlayer.MatchesClient(client) end

---@param uniqueIdentifier System.UInt32
---@param name System.String
---@param addressOrAccountId Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>
---@param reason System.String
---@param expiration Barotrauma.Option<Barotrauma.SerializableDateTime>
---@return Barotrauma.Networking.BannedPlayer
function CS.Barotrauma.Networking.BannedPlayer.__new(uniqueIdentifier, name, addressOrAccountId, reason, expiration) end

---@class Barotrauma.Networking.BanList: System.Object
---@field BanFrame Barotrauma.GUIComponent
---@field BannedPlayers System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.BannedPlayer>
---@field BannedNames System.Collections.Generic.IEnumerable<System.String>
---@field BannedAddresses System.Collections.Generic.IEnumerable<Barotrauma.Either<Barotrauma.Networking.Address, Barotrauma.Networking.AccountId>>
---@field localRemovedBans System.Collections.Generic.List<System.UInt32>
---@field private bannedPlayers System.Collections.Generic.List<Barotrauma.Networking.BannedPlayer>
---@overload fun(): Barotrauma.Networking.BanList
CS.Barotrauma.Networking.BanList = {}

---@private
function CS.Barotrauma.Networking.BanList.RecreateBanFrame() end

---@nodiscard
---@param parent Barotrauma.GUIComponent
---@return Barotrauma.GUIComponent
function CS.Barotrauma.Networking.BanList.CreateBanFrame(parent) end

---@private
---@nodiscard
---@param button Barotrauma.GUIButton
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.BanList.RemoveBan(button, obj) end

---@param incMsg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.BanList.ClientAdminRead(incMsg) end

---@param outMsg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.BanList.ClientAdminWrite(outMsg) end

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

---@param segmentTableWriter Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ClientNetSegment>
---@param msg Barotrauma.Networking.IWriteMessage
---@return nil
---@return Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ClientNetSegment> # segmentTableWriter
function CS.Barotrauma.Networking.ChatMessage.ClientWrite(segmentTableWriter, msg) end

---@param msg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ChatMessage.ClientRead(msg) end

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
---@field VoipSound Barotrauma.Sounds.VoipSound
---@field VoiceVolume System.Single
---@field RadioNoise System.Single
---@field MutedLocally System.Boolean
---@field AllowKicking System.Boolean
---@field AccountId Barotrauma.Option<Barotrauma.Networking.AccountId>
---@field TeamID Barotrauma.CharacterTeamType
---@field Character Barotrauma.Character
---@field SpectatePos Microsoft.Xna.Framework.Vector2 | nil
---@field Spectating System.Boolean
---@field Muted System.Boolean
---@field HasPermissions System.Boolean
---@field VoipQueue Barotrauma.Networking.VoipQueue
---@field InGame System.Boolean
---@field private voiceVolume System.Single
---@field private radioNoiseChannel Barotrauma.Sounds.SoundChannel
---@field private radioNoise System.Single
---@field private mutedLocally System.Boolean
---@field IsOwner System.Boolean
---@field IsDownloading System.Boolean
---@field Karma System.Single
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
---@field MaxVoiceChatBoost System.Single
---@field MaxNameLength System.Int32
---@overload fun(name: System.String, sessionId: System.Byte): Barotrauma.Networking.Client
CS.Barotrauma.Networking.Client = {}

function CS.Barotrauma.Networking.Client.UpdateVoipSound() end

---@param permissions Barotrauma.Networking.ClientPermissions
---@param permittedConsoleCommands System.Collections.Generic.IEnumerable<Barotrauma.Identifier>
function CS.Barotrauma.Networking.Client.SetPermissions(permissions, permittedConsoleCommands) end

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

function CS.Barotrauma.Networking.Client.ResetVotes() end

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

---@class Barotrauma.Networking.ConnectCommand: System.ValueType
---@field NameAndP2PEndpointsOption Barotrauma.Option<Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints>
---@field NameAndLidgrenEndpointOption Barotrauma.Option<Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint>
---@field SteamLobbyIdOption Barotrauma.Option<Barotrauma.Networking.ConnectCommand.SteamLobbyId>
---@overload fun(lobbyId: Barotrauma.Networking.ConnectCommand.SteamLobbyId): Barotrauma.Networking.ConnectCommand
---@overload fun(serverName: System.String, endpoint: Barotrauma.Networking.Endpoint): Barotrauma.Networking.ConnectCommand
---@overload fun(serverName: System.String, endpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>): Barotrauma.Networking.ConnectCommand
---@overload fun(serverName: System.String, endpoint: Barotrauma.Networking.LidgrenEndpoint): Barotrauma.Networking.ConnectCommand
---@overload fun(NameAndP2PEndpointsOption: Barotrauma.Option<Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints>, NameAndLidgrenEndpointOption: Barotrauma.Option<Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint>, SteamLobbyIdOption: Barotrauma.Option<Barotrauma.Networking.ConnectCommand.SteamLobbyId>): Barotrauma.Networking.ConnectCommand
CS.Barotrauma.Networking.ConnectCommand = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.ConnectCommand.IsClientConnectedToEndpoint() end

---@nodiscard
---@overload fun(args: System.Collections.Generic.IReadOnlyList<System.String>): Barotrauma.Option<Barotrauma.Networking.ConnectCommand>
---@param str System.String
---@return Barotrauma.Option<Barotrauma.Networking.ConnectCommand>
function CS.Barotrauma.Networking.ConnectCommand.Parse(str) end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.ConnectCommand.ToString() end

---@overload fun(serverName: System.String, endpoint: Barotrauma.Networking.Endpoint): Barotrauma.Networking.ConnectCommand
---@overload fun(serverName: System.String, endpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>): Barotrauma.Networking.ConnectCommand
---@overload fun(serverName: System.String, endpoint: Barotrauma.Networking.LidgrenEndpoint): Barotrauma.Networking.ConnectCommand
---@overload fun(NameAndP2PEndpointsOption: Barotrauma.Option<Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints>, NameAndLidgrenEndpointOption: Barotrauma.Option<Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint>, SteamLobbyIdOption: Barotrauma.Option<Barotrauma.Networking.ConnectCommand.SteamLobbyId>): Barotrauma.Networking.ConnectCommand
---@param lobbyId Barotrauma.Networking.ConnectCommand.SteamLobbyId
---@return Barotrauma.Networking.ConnectCommand
function CS.Barotrauma.Networking.ConnectCommand.__new(lobbyId) end

---@class Barotrauma.Networking.FileReceiver: System.Object
---@field ActiveTransfers System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.FileReceiver.FileTransferIn>
---@field HasActiveTransfers System.Boolean
---@field OnFinished fun(fileStreamReceiver: Barotrauma.Networking.FileReceiver.FileTransferIn)
---@field OnTransferFailed fun(fileStreamReceiver: Barotrauma.Networking.FileReceiver.FileTransferIn)
---@field private activeTransfers System.Collections.Generic.List<Barotrauma.Networking.FileReceiver.FileTransferIn>
---@field private finishedTransfers System.Collections.Generic.List<System.ValueTuple<System.Int32, System.Double>>
---@field private downloadFolders System.Collections.Immutable.ImmutableDictionary<Barotrauma.Networking.FileTransferType, System.String>
---@overload fun(): Barotrauma.Networking.FileReceiver
CS.Barotrauma.Networking.FileReceiver = {}

---@private
---@nodiscard
---@param fileTransferType Barotrauma.Networking.FileTransferType
---@return System.Int32
function CS.Barotrauma.Networking.FileReceiver.GetMaxFileSizeInBytes(fileTransferType) end

---@param inc Barotrauma.Networking.IReadMessage
---@param client Barotrauma.Networking.GameClient
function CS.Barotrauma.Networking.FileReceiver.ReadMessage(inc, client) end

---@private
---@nodiscard
---@param type System.Byte
---@param fileName System.String
---@param fileSize System.Int32
---@return System.Boolean
---@return System.String # errorMessage
function CS.Barotrauma.Networking.FileReceiver.ValidateInitialData(type, fileName, fileSize) end

---@private
---@nodiscard
---@param fileTransfer Barotrauma.Networking.FileReceiver.FileTransferIn
---@return System.Boolean
---@return System.String # ErrorMessage
function CS.Barotrauma.Networking.FileReceiver.ValidateReceivedData(fileTransfer) end

---@param transfer Barotrauma.Networking.FileReceiver.FileTransferIn
---@param deleteFile? System.Boolean
function CS.Barotrauma.Networking.FileReceiver.StopTransfer(transfer, deleteFile) end

---@return Barotrauma.Networking.FileReceiver
function CS.Barotrauma.Networking.FileReceiver.__new() end

---@class Barotrauma.Networking.GameClient: Barotrauma.Networking.NetworkMember
---@field IsClient System.Boolean
---@field IsServer System.Boolean
---@field Voting Barotrauma.Voting
---@field Name System.String
---@field package ClientPeer Barotrauma.Networking.ClientPeer
---@field FollowSubTickBox Barotrauma.GUITickBox
---@field IsFollowSubTickBoxVisible System.Boolean
---@field RoundStarting System.Boolean
---@field ServerName System.String
---@field IsBlockedBySpamFilter System.Boolean
---@field EndRoundTimeRemaining System.Single
---@field SessionId System.Byte
---@field package VoipClient Barotrauma.Networking.VoipClient
---@field ConnectedClients System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.Client>
---@field MyClient Barotrauma.Networking.Client
---@field Ping Barotrauma.Option<System.Int32>
---@field PreviouslyConnectedClients System.Collections.Generic.IEnumerable<Barotrauma.Networking.Client>
---@field MidRoundSyncing System.Boolean
---@field WaitForNextRoundRespawn System.Boolean | nil
---@field IsServerOwner System.Boolean
---@field CharacterInfo Barotrauma.CharacterInfo
---@field Character Barotrauma.Character
---@field InGameHUD Barotrauma.GUIFrame
---@field ChatBox Barotrauma.ChatBox
---@field package VotingInterface Barotrauma.VotingInterface
---@field SpoofEntityManagerReceivedId System.Boolean
---@field private nameId System.UInt16
---@field PendingName System.String
---@field private reconnectBox Barotrauma.GUIMessageBox
---@field private waitInServerQueueBox Barotrauma.GUIMessageBox
---@field endRoundVoteText Barotrauma.LocalizedString
---@field EndVoteTickBox Barotrauma.GUITickBox
---@field private buttonContainer Barotrauma.GUIComponent
---@field package NetStats Barotrauma.Networking.NetStats
---@field protected cameraFollowsSub Barotrauma.GUITickBox
---@field EndCinematic Barotrauma.CameraTransition
---@field LateCampaignJoin System.Boolean
---@field private permissions Barotrauma.Networking.ClientPermissions
---@field private permittedConsoleCommands System.Collections.Generic.List<Barotrauma.Identifier>
---@field private connected System.Boolean
---@field private debugStartGameCampaignSaveID System.UInt16 | nil
---@field private roundInitStatus Barotrauma.Networking.GameClient.RoundInitStatus
---@field private otherClients System.Collections.Generic.List<Barotrauma.Networking.Client>
---@field ServerSubmarines System.Collections.Generic.List<Barotrauma.SubmarineInfo>
---@field private canStart System.Boolean
---@field private lastSentChatMsgID System.UInt16
---@field private lastQueueChatMsgID System.UInt16
---@field private chatMsgQueue System.Collections.Generic.List<Barotrauma.Networking.ChatMessage>
---@field BlockedBySpamFilterTimer System.Single
---@field LastSentEntityEventID System.UInt16
---@field HasSpawned System.Boolean
---@field HasRequestedPluginSettings System.Boolean
---@field TraitorFirstObjective Barotrauma.LocalizedString
---@field TraitorMission Barotrauma.TraitorEventPrefab
---@field private previouslyConnectedClients System.Collections.Generic.List<Barotrauma.Networking.Client>
---@field package FileReceiver Barotrauma.Networking.FileReceiver
---@field package EntityEventManager Barotrauma.Networking.ClientEntityEventManager
---@field private serverEndpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.Endpoint>
---@field private ownerKey Barotrauma.Option<System.Int32>
---@field OnPermissionChanged Barotrauma.NamedEvent<Barotrauma.Networking.GameClient.PermissionChangedEvent>
---@field private connectCancelled System.Boolean
---@field private pendingIncomingMessages System.Collections.Generic.List<Barotrauma.Networking.IReadMessage>
---@field private incomingMessagesToProcess System.Collections.Generic.List<Barotrauma.Networking.IReadMessage>
---@field private startGameCoroutine Barotrauma.CoroutineHandle
---@field private requestNewRoundStart System.Boolean
---@field private initialUpdateReceived System.Boolean
---@field private debugEntityList System.Collections.Generic.List<Barotrauma.Networking.IServerSerializable>
---@field private LastMissingCampaignSubRequestTime System.Double
---@field protected characterInfo Barotrauma.CharacterInfo
---@field protected myCharacter Barotrauma.Character
---@field protected inGameHUD Barotrauma.GUIFrame
---@field protected chatBox Barotrauma.ChatBox
---@field ShowLogButton Barotrauma.GUIButton
---@field private hasPermissionToUseLogButton System.Boolean
---@field private votingInterface Barotrauma.VotingInterface
---@field private eventErrorWritten System.Boolean
---@field CampaignSaveTransferTimeOut System.TimeSpan
---@field LevelTransitionTimeOut System.TimeSpan
---@field private MissingCampaignSubRequestInterval System.Double
---@overload fun(newName: System.String, endpoint: Barotrauma.Networking.Endpoint, serverName: System.String, ownerKey: Barotrauma.Option<System.Int32>): Barotrauma.Networking.GameClient
---@overload fun(newName: System.String, endpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.Endpoint>, serverName: System.String, ownerKey: Barotrauma.Option<System.Int32>): Barotrauma.Networking.GameClient
CS.Barotrauma.Networking.GameClient = {}

---@param value System.String
function CS.Barotrauma.Networking.GameClient.SetName(value) end

function CS.Barotrauma.Networking.GameClient.ForceNameJobTeamUpdate() end

---@nodiscard
---@return Barotrauma.Networking.ServerInfo
function CS.Barotrauma.Networking.GameClient.CreateServerInfoFromSettings() end

---@private
function CS.Barotrauma.Networking.GameClient.InitiateServerJoin() end

---@param isPublic System.Boolean
function CS.Barotrauma.Networking.GameClient.SetLobbyPublic(isPublic) end

---@private
---@nodiscard
---@return Barotrauma.Networking.ClientPeer
function CS.Barotrauma.Networking.GameClient.CreateNetPeer() end

function CS.Barotrauma.Networking.GameClient.CreateServerCrashMessage() end

---@private
---@nodiscard
---@param button Barotrauma.GUIButton
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.ReturnToPreviousMenu(button, obj) end

---@private
function CS.Barotrauma.Networking.GameClient.CancelConnect() end

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Networking.GameClient.WaitForStartingInfo() end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.GameClient.Update(deltaTime) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadDataMessage(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadStartGameFinalize(inc) end

---@private
function CS.Barotrauma.Networking.GameClient.ApplyDisembarkPerk() end

---@private
---@param disconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.GameClient.OnClientPeerDisconnect(disconnectPacket) end

---@private
---@param headerText Barotrauma.LocalizedString
---@param bodyText Barotrauma.LocalizedString
function CS.Barotrauma.Networking.GameClient.CreateReconnectBox(headerText, bodyText) end

---@private
function CS.Barotrauma.Networking.GameClient.CloseReconnectBox() end

---@private
function CS.Barotrauma.Networking.GameClient.AskToWaitInQueue() end

---@private
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.GameClient.AttemptReconnect(peerDisconnectPacket) end

---@private
---@param connectCommand System.String
function CS.Barotrauma.Networking.GameClient.UpdatePresence(connectCommand) end

---@private
function CS.Barotrauma.Networking.GameClient.OnConnectionInitializationComplete() end

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Networking.GameClient.WaitInServerQueue() end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadAchievement(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadAchievementStat(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadCircuitBoxMessage(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadDebugValues(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadPermissions(inc) end

---@private
---@param newPermissions Barotrauma.Networking.ClientPermissions
---@param permittedConsoleCommands System.Collections.Generic.IEnumerable<Barotrauma.Identifier>
function CS.Barotrauma.Networking.GameClient.SetMyPermissions(newPermissions, permittedConsoleCommands) end

---@private
---@nodiscard
---@param inc Barotrauma.Networking.IReadMessage
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Networking.GameClient.StartGame(inc) end

---@nodiscard
---@param endMessage System.String
---@param transitionType? Barotrauma.CampaignMode.TransitionType
---@param traitorResults? Barotrauma.TraitorManager.TraitorResults | nil
---@param forceWorldStepCount? System.Int32 | nil
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Networking.GameClient.EndGame(endMessage, transitionType, traitorResults, forceWorldStepCount) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadInitialUpdate(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadClientList(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadLobbyUpdate(inc) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.GameClient.ReadIngameUpdate(inc) end

---@private
function CS.Barotrauma.Networking.GameClient.SendLobbyUpdate() end

---@private
function CS.Barotrauma.Networking.GameClient.SendIngameUpdate() end

---@overload fun(message: System.String, type?: Barotrauma.Networking.ChatMessageType)
---@param msg Barotrauma.Networking.ChatMessage
function CS.Barotrauma.Networking.GameClient.SendChatMessage(msg) end

---@param waitForNextRoundRespawn System.Boolean
function CS.Barotrauma.Networking.GameClient.SendRespawnPromptResponse(waitForNextRoundRespawn) end

---@param bot Barotrauma.CharacterInfo
function CS.Barotrauma.Networking.GameClient.SendTakeOverBotRequest(bot) end

---@param bot Barotrauma.CharacterInfo
---@param pendingHire? System.Boolean
function CS.Barotrauma.Networking.GameClient.ToggleReserveBench(bot, pendingHire) end

function CS.Barotrauma.Networking.GameClient.TryRequestMissingCampaignSubs() end

---@param fileType Barotrauma.Networking.FileTransferType
---@param file System.String
---@param fileHash System.String
function CS.Barotrauma.Networking.GameClient.RequestFile(fileType, file, fileHash) end

---@package
---@param transfer Barotrauma.Networking.FileReceiver.FileTransferIn
function CS.Barotrauma.Networking.GameClient.CancelFileTransfer(transfer) end

---@package
---@param transfer Barotrauma.Networking.FileReceiver.FileTransferIn
---@param expecting System.Int32
---@param lastSeen System.Int32
---@param reliable? System.Boolean
function CS.Barotrauma.Networking.GameClient.UpdateFileTransfer(transfer, expecting, lastSeen, reliable) end

---@param id System.Int32
function CS.Barotrauma.Networking.GameClient.CancelFileTransfer(id) end

---@private
---@param transfer Barotrauma.Networking.FileReceiver.FileTransferIn
function CS.Barotrauma.Networking.GameClient.OnFileReceived(transfer) end

---@private
---@param transfer Barotrauma.Networking.FileReceiver.FileTransferIn
function CS.Barotrauma.Networking.GameClient.OnTransferFailed(transfer) end

---@package
---@param entity Barotrauma.Networking.INetSerializable
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
---@param pluginContentPackageHash? Barotrauma.Option<System.UInt32>
function CS.Barotrauma.Networking.GameClient.CreateEntityEvent(entity, extraData, pluginContentPackageHash) end

---@param entity Barotrauma.Networking.INetSerializable
---@param extraData Barotrauma.Networking.NetEntityEvent.IData
---@param requireControlledCharacter System.Boolean
---@param pluginContentPackageHash? Barotrauma.Option<System.UInt32>
function CS.Barotrauma.Networking.GameClient.CreateEntityEvent(entity, extraData, requireControlledCharacter, pluginContentPackageHash) end

---@nodiscard
---@param permission Barotrauma.Networking.ClientPermissions
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.HasPermission(permission) end

---@nodiscard
---@param commandName Barotrauma.Identifier
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.HasConsoleCommandPermission(commandName) end

function CS.Barotrauma.Networking.GameClient.Quit() end

---@param newName? System.String
function CS.Barotrauma.Networking.GameClient.SendCharacterInfo(newName) end

function CS.Barotrauma.Networking.GameClient.SendSpectateStatus() end

---@param msg Barotrauma.Networking.IWriteMessage
---@param newName? System.String
---@param includeFullCharacterInfo? System.Boolean
function CS.Barotrauma.Networking.GameClient.WriteCharacterInfo(msg, newName, includeFullCharacterInfo) end

---@param voteType Barotrauma.Networking.VoteType
---@param data System.Object
function CS.Barotrauma.Networking.GameClient.Vote(voteType, data) end

---@param votedClient Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameClient.VoteForKick(votedClient) end

---@param sub Barotrauma.SubmarineInfo
---@param transferItems System.Boolean
---@param voteType Barotrauma.Networking.VoteType
function CS.Barotrauma.Networking.GameClient.InitiateSubmarineChange(sub, transferItems, voteType) end

---@param starter Barotrauma.Networking.Client
---@param info Barotrauma.SubmarineInfo
---@param type Barotrauma.Networking.VoteType
---@param transferItems System.Boolean
---@param timeOut System.Single
function CS.Barotrauma.Networking.GameClient.ShowSubmarineChangeVoteInterface(starter, info, type, transferItems, timeOut) end

---@param starter Barotrauma.Networking.Client
---@param from Barotrauma.Networking.Client
---@param amount System.Int32
---@param to Barotrauma.Networking.Client
---@param timeOut System.Single
function CS.Barotrauma.Networking.GameClient.ShowMoneyTransferVoteInterface(starter, from, amount, to, timeOut) end

---@param message Barotrauma.Networking.ChatMessage
function CS.Barotrauma.Networking.GameClient.AddChatMessage(message) end

---@param kickedName System.String
---@param reason System.String
function CS.Barotrauma.Networking.GameClient.KickPlayer(kickedName, reason) end

---@param kickedName System.String
---@param reason System.String
---@param duration? System.TimeSpan | nil
function CS.Barotrauma.Networking.GameClient.BanPlayer(kickedName, reason, duration) end

---@overload fun(endpoint: Barotrauma.Networking.Endpoint)
---@param playerName System.String
function CS.Barotrauma.Networking.GameClient.UnbanPlayer(playerName) end

---@param targetClient Barotrauma.Networking.Client
function CS.Barotrauma.Networking.GameClient.UpdateClientPermissions(targetClient) end

function CS.Barotrauma.Networking.GameClient.SendCampaignState() end

---@param command System.String
function CS.Barotrauma.Networking.GameClient.SendConsoleCommand(command) end

---@param continueCampaign? System.Boolean
function CS.Barotrauma.Networking.GameClient.RequestStartRound(continueCampaign) end

---@param sub Barotrauma.SubmarineInfo
---@param type Barotrauma.SelectedSubType
function CS.Barotrauma.Networking.GameClient.RequestSelectSub(sub, type) end

---@param modeIndex System.Int32
function CS.Barotrauma.Networking.GameClient.RequestSelectMode(modeIndex) end

---@param sub Barotrauma.SubmarineInfo
---@param saveName System.String
---@param mapSeed System.String
---@param settings Barotrauma.CampaignSettings
function CS.Barotrauma.Networking.GameClient.SetupNewCampaign(sub, saveName, mapSeed, settings) end

---@param filePath System.String
---@param backupIndex Barotrauma.Option<System.UInt32>
function CS.Barotrauma.Networking.GameClient.SetupLoadCampaign(filePath, backupIndex) end

---@param save System.Boolean
---@param quitCampaign? System.Boolean
function CS.Barotrauma.Networking.GameClient.RequestEndRound(save, quitCampaign) end

function CS.Barotrauma.Networking.GameClient.EndRoundForSelf() end

---@nodiscard
---@param joinButton Barotrauma.GUIButton
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.SendJoinOngoingRequest(joinButton) end

---@private
---@param readyToStart System.Boolean
function CS.Barotrauma.Networking.GameClient.SendStartGameResponse(readyToStart) end

---@nodiscard
---@param tickBox Barotrauma.GUITickBox
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.SetReadyToStart(tickBox) end

---@nodiscard
---@param tickBox Barotrauma.GUITickBox
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.ToggleEndRoundVote(tickBox) end

function CS.Barotrauma.Networking.GameClient.UpdateLogButtonPermissions() end

---@private
function CS.Barotrauma.Networking.GameClient.UpdateLogButtonVisibility() end

---@nodiscard
---@param textBox Barotrauma.GUITextBox
---@param text System.String
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.TypingChatMessage(textBox, text) end

---@nodiscard
---@param textBox Barotrauma.GUITextBox
---@param message System.String
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.EnterChatMessage(textBox, message) end

function CS.Barotrauma.Networking.GameClient.AddToGUIUpdateList() end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.GameClient.UpdateHUD(deltaTime) end

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Networking.GameClient.Draw(spriteBatch) end

---@nodiscard
---@param character Barotrauma.Character
---@param frame Barotrauma.GUIComponent
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.SelectCrewCharacter(character, frame) end

---@nodiscard
---@param client Barotrauma.Networking.Client
---@param frame Barotrauma.GUIComponent
---@return System.Boolean
function CS.Barotrauma.Networking.GameClient.SelectCrewClient(client, frame) end

---@private
---@param client Barotrauma.Networking.Client
---@param frame Barotrauma.GUIComponent
function CS.Barotrauma.Networking.GameClient.CreateSelectionRelatedButtons(client, frame) end

---@param clientName System.String
---@param ban System.Boolean
function CS.Barotrauma.Networking.GameClient.CreateKickReasonPrompt(clientName, ban) end

---@package
---@param error Barotrauma.Networking.ClientNetError
---@param expectedId? System.UInt16
---@param eventId? System.UInt16
---@param entityId? System.UInt16
function CS.Barotrauma.Networking.GameClient.ReportError(error, expectedId, eventId, entityId) end

---@private
---@param error Barotrauma.Networking.ClientNetError
---@param expectedID System.UInt16
---@param eventID System.UInt16
---@param entityID System.UInt16
function CS.Barotrauma.Networking.GameClient.WriteEventErrorData(error, expectedID, eventID, entityID) end

---@private
---@param errorMsg System.String
---@param e System.Exception
---@return nil
---@return System.String # errorMsg
---@return Barotrauma.Entity # causingEntity
function CS.Barotrauma.Networking.GameClient.AppendExceptionInfo(errorMsg, e) end

---@private
---@nodiscard
---@param e System.Exception
---@return Barotrauma.Entity
function CS.Barotrauma.Networking.GameClient.GetCausingEntity(e) end

---@overload fun(newName: System.String, endpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.Endpoint>, serverName: System.String, ownerKey: Barotrauma.Option<System.Int32>): Barotrauma.Networking.GameClient
---@param newName System.String
---@param endpoint Barotrauma.Networking.Endpoint
---@param serverName System.String
---@param ownerKey Barotrauma.Option<System.Int32>
---@return Barotrauma.Networking.GameClient
function CS.Barotrauma.Networking.GameClient.__new(newName, endpoint, serverName, ownerKey) end

---@class Barotrauma.Networking.ClientEntityEventManager: Barotrauma.Networking.NetEntityEventManager
---@field LastReceivedID System.UInt16
---@field MidRoundSyncing System.Boolean
---@field MidRoundSyncingDone System.Boolean
---@field private events System.Collections.Generic.List<Barotrauma.Networking.ClientEntityEvent>
---@field private ID System.UInt16
---@field private thisClient Barotrauma.Networking.GameClient
---@field eventLastSent System.Collections.Generic.Dictionary<System.UInt16, System.Single>
---@field private lastReceivedID System.UInt16
---@field private firstNewID System.UInt16 | nil
---@field private tempEntityList System.Collections.Generic.List<Barotrauma.Networking.IServerSerializable>
---@overload fun(client: Barotrauma.Networking.GameClient): Barotrauma.Networking.ClientEntityEventManager
CS.Barotrauma.Networking.ClientEntityEventManager = {}

---@param entity Barotrauma.Networking.IClientSerializable
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
---@param requireControlledCharacter? System.Boolean
---@param pluginContentPackageHash? Barotrauma.Option<System.UInt32>
function CS.Barotrauma.Networking.ClientEntityEventManager.CreateEvent(entity, extraData, requireControlledCharacter, pluginContentPackageHash) end

---@param segmentTable Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ClientNetSegment>
---@param msg Barotrauma.Networking.IWriteMessage
---@param serverConnection Barotrauma.Networking.NetworkConnection
---@return nil
---@return Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ClientNetSegment> # segmentTable
function CS.Barotrauma.Networking.ClientEntityEventManager.Write(segmentTable, msg, serverConnection) end

---@nodiscard
---@param type Barotrauma.Networking.ServerNetSegment
---@param msg Barotrauma.Networking.IReadMessage
---@param sendingTime System.Single
---@return System.Boolean
function CS.Barotrauma.Networking.ClientEntityEventManager.Read(type, msg, sendingTime) end

---@protected
---@param buffer Barotrauma.Networking.IWriteMessage
---@param entityEvent Barotrauma.Networking.NetEntityEvent
---@param recipient? Barotrauma.Networking.Client
function CS.Barotrauma.Networking.ClientEntityEventManager.WriteEvent(buffer, entityEvent, recipient) end

---@protected
---@param buffer Barotrauma.Networking.IReadMessage
---@param entity Barotrauma.Networking.IServerSerializable
---@param sendingTime System.Single
function CS.Barotrauma.Networking.ClientEntityEventManager.ReadEvent(buffer, entity, sendingTime) end

function CS.Barotrauma.Networking.ClientEntityEventManager.Clear() end

function CS.Barotrauma.Networking.ClientEntityEventManager.ClearSelf() end

---@param client Barotrauma.Networking.GameClient
---@return Barotrauma.Networking.ClientEntityEventManager
function CS.Barotrauma.Networking.ClientEntityEventManager.__new(client) end

---@class Barotrauma.Networking.ClientEntityEvent: Barotrauma.Networking.NetEntityEvent
---@field Serializable Barotrauma.Networking.IClientSerializable
---@field CharacterStateID System.UInt16
---@overload fun(entity: Barotrauma.Networking.IClientSerializable, eventId: System.UInt16, characterStateId: System.UInt16, pluginContentPackageHash: Barotrauma.Option<System.UInt32>): Barotrauma.Networking.ClientEntityEvent
CS.Barotrauma.Networking.ClientEntityEvent = {}

---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.ClientEntityEvent.Write(msg) end

---@param entity Barotrauma.Networking.IClientSerializable
---@param eventId System.UInt16
---@param characterStateId System.UInt16
---@param pluginContentPackageHash Barotrauma.Option<System.UInt32>
---@return Barotrauma.Networking.ClientEntityEvent
function CS.Barotrauma.Networking.ClientEntityEvent.__new(entity, eventId, characterStateId, pluginContentPackageHash) end

---@class Barotrauma.Networking.NetStats: System.Object
---@field private graphs Barotrauma.Graph[]
---@field private totalValue System.Single[]
---@field private lastValue System.Single[]
---@field private updateTimer System.Single
---@field private largestSentPacketSize System.Int32
---@field private largestSentPacketCompressedSize System.Int32
---@field private largestSentPacketHeader Barotrauma.Networking.ClientPacketHeader
---@field private largestReceivedPacketSize System.Int32
---@field private largestReceivedPacketHeader Barotrauma.Networking.ServerPacketHeader
---@field private UpdateInterval System.Single
---@overload fun(): Barotrauma.Networking.NetStats
CS.Barotrauma.Networking.NetStats = {}

---@param statType Barotrauma.Networking.NetStats.NetStatType
---@param value System.Single
function CS.Barotrauma.Networking.NetStats.AddValue(statType, value) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param sentBytes System.Int32
function CS.Barotrauma.Networking.NetStats.RegisterSentPacket(msg, sentBytes) end

---@param msg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.NetStats.RegisterReceivedPacket(msg) end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.NetStats.Update(deltaTime) end

---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Networking.NetStats.Draw(spriteBatch, rect) end

---@return Barotrauma.Networking.NetStats
function CS.Barotrauma.Networking.NetStats.__new() end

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

---@param segmentTableWriter Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ClientNetSegment>
---@param msg Barotrauma.Networking.IWriteMessage
---@return nil
---@return Barotrauma.Networking.SegmentTableWriter<Barotrauma.Networking.ClientNetSegment> # segmentTableWriter
function CS.Barotrauma.Networking.OrderChatMessage.ClientWrite(segmentTableWriter, msg) end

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

---@class Barotrauma.Networking.P2PSocket: System.Object
---@field dosProtection Barotrauma.P2POwnerDoSProtection
---@field Type Barotrauma.Networking.P2PSocket.OwnerOrClient
---@field protected callbacks Barotrauma.Networking.P2PSocket.Callbacks
CS.Barotrauma.Networking.P2PSocket = {}

function CS.Barotrauma.Networking.P2PSocket.ProcessIncomingMessages() end

---@nodiscard
---@param endpoint Barotrauma.Networking.P2PEndpoint
---@param outMsg Barotrauma.Networking.IWriteMessage
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@return System.Boolean
function CS.Barotrauma.Networking.P2PSocket.SendMessage(endpoint, outMsg, deliveryMethod) end

---@param endpoint Barotrauma.Networking.P2PEndpoint
function CS.Barotrauma.Networking.P2PSocket.CloseConnection(endpoint) end

function CS.Barotrauma.Networking.P2PSocket.Dispose() end

---@class Barotrauma.Networking.ClientPeer<TEndpoint>
---@field ServerEndpoint TEndpoint
CS.Barotrauma.Networking.ClientPeer = {}

---@class Barotrauma.Networking.ClientPeer: System.Object
---@field ServerContentPackages System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.ServerContentPackage>
---@field AllowModDownloads System.Boolean
---@field ServerConnection Barotrauma.Networking.NetworkConnection
---@field protected IsOwner System.Boolean
---@field IsActive System.Boolean
---@field ContentPackageOrderReceived System.Boolean
---@field WaitingForPassword System.Boolean
---@field AutomaticallyAttemptedPassword System.String
---@field protected callbacks Barotrauma.Networking.ClientPeer.Callbacks
---@field AllServerEndpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.Endpoint>
---@field protected ownerKey Barotrauma.Option<System.Int32>
---@field protected isActive System.Boolean
---@field protected initializationStep Barotrauma.Networking.ConnectionInitialization
---@field protected passwordSalt System.Int32
---@field protected authTicket Barotrauma.Option<Barotrauma.Networking.AuthenticationTicket>
---@field private passwordMsgBox Barotrauma.GUIMessageBox
CS.Barotrauma.Networking.ClientPeer = {}

function CS.Barotrauma.Networking.ClientPeer.Start() end

---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.ClientPeer.Close(peerDisconnectPacket) end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.ClientPeer.Update(deltaTime) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? System.Boolean
function CS.Barotrauma.Networking.ClientPeer.Send(msg, deliveryMethod, compressPastThreshold) end

---@param password System.String
function CS.Barotrauma.Networking.ClientPeer.SendPassword(password) end

---@protected
---@param headers Barotrauma.Networking.PeerPacketHeaders
---@param body Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.ClientPeer.SendMsgInternal(headers, body) end

---@protected
---@nodiscard
---@return Barotrauma.Option<Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.ClientPeer.GetAccountId() end

---@protected
function CS.Barotrauma.Networking.ClientPeer.OnInitializationComplete() end

---@protected
---@param inc Barotrauma.Networking.ClientPeer.IncomingInitializationMessage
function CS.Barotrauma.Networking.ClientPeer.ReadConnectionInitializationStep(inc) end

---@class Barotrauma.Networking.LidgrenClientPeer: Barotrauma.Networking.ClientPeer<Barotrauma.Networking.LidgrenEndpoint>
---@field private netClient Lidgren.Network.NetClient
---@field private netPeerConfiguration Lidgren.Network.NetPeerConfiguration
---@field private incomingLidgrenMessages System.Collections.Generic.List<Lidgren.Network.NetIncomingMessage>
---@overload fun(endpoint: Barotrauma.Networking.LidgrenEndpoint, callbacks: Barotrauma.Networking.ClientPeer.Callbacks, ownerKey: Barotrauma.Option<System.Int32>): Barotrauma.Networking.LidgrenClientPeer
CS.Barotrauma.Networking.LidgrenClientPeer = {}

function CS.Barotrauma.Networking.LidgrenClientPeer.Start() end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.LidgrenClientPeer.Update(deltaTime) end

---@private
---@param lidgrenMsg Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenClientPeer.HandleDataMessage(lidgrenMsg) end

---@private
---@param inc Lidgren.Network.NetIncomingMessage
function CS.Barotrauma.Networking.LidgrenClientPeer.HandleStatusChanged(inc) end

---@param password System.String
function CS.Barotrauma.Networking.LidgrenClientPeer.SendPassword(password) end

---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.LidgrenClientPeer.Close(peerDisconnectPacket) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? System.Boolean
function CS.Barotrauma.Networking.LidgrenClientPeer.Send(msg, deliveryMethod, compressPastThreshold) end

---@protected
---@param headers Barotrauma.Networking.PeerPacketHeaders
---@param body Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.LidgrenClientPeer.SendMsgInternal(headers, body) end

---@private
---@nodiscard
---@param msg Barotrauma.Networking.IWriteMessage
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@return Lidgren.Network.NetSendResult
function CS.Barotrauma.Networking.LidgrenClientPeer.ForwardToLidgren(msg, deliveryMethod) end

---@protected
---@nodiscard
---@return Barotrauma.Option<Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.LidgrenClientPeer.GetAccountId() end

---@param endpoint Barotrauma.Networking.LidgrenEndpoint
---@param callbacks Barotrauma.Networking.ClientPeer.Callbacks
---@param ownerKey Barotrauma.Option<System.Int32>
---@return Barotrauma.Networking.LidgrenClientPeer
function CS.Barotrauma.Networking.LidgrenClientPeer.__new(endpoint, callbacks, ownerKey) end

---@class Barotrauma.Networking.P2PClientPeer: Barotrauma.Networking.ClientPeer<Barotrauma.Networking.P2PEndpoint>
---@field private timeout System.Double
---@field private heartbeatTimer System.Double
---@field private sentBytes System.Int64
---@field private receivedBytes System.Int64
---@field private incomingInitializationMessages System.Collections.Generic.List<Barotrauma.Networking.ClientPeer.IncomingInitializationMessage>
---@field private incomingDataMessages System.Collections.Generic.List<Barotrauma.Networking.IReadMessage>
---@field private fragmenter Barotrauma.Networking.MessageFragmenter
---@field private defragmenter Barotrauma.Networking.MessageDefragmenter
---@field private socket Barotrauma.Networking.P2PSocket
---@overload fun(allEndpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>, callbacks: Barotrauma.Networking.ClientPeer.Callbacks): Barotrauma.Networking.P2PClientPeer
CS.Barotrauma.Networking.P2PClientPeer = {}

---@private
---@nodiscard
---@param allEndpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>
---@return Barotrauma.Networking.P2PEndpoint
function CS.Barotrauma.Networking.P2PClientPeer.GetPrimaryEndpoint(allEndpoints) end

function CS.Barotrauma.Networking.P2PClientPeer.Start() end

---@private
---@param endpoint Barotrauma.Networking.P2PEndpoint
---@param shouldBan System.Boolean
function CS.Barotrauma.Networking.P2PClientPeer.OnExcessivePackets(endpoint, shouldBan) end

---@private
---@nodiscard
---@param remoteEndpoint Barotrauma.Networking.P2PEndpoint
---@return System.Boolean
function CS.Barotrauma.Networking.P2PClientPeer.OnIncomingConnection(remoteEndpoint) end

---@private
---@param remoteEndpoint Barotrauma.Networking.P2PEndpoint
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2PClientPeer.OnConnectionClosed(remoteEndpoint, peerDisconnectPacket) end

---@private
---@param senderEndpoint Barotrauma.Networking.P2PEndpoint
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2PClientPeer.OnP2PData(senderEndpoint, inc) end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.P2PClientPeer.Update(deltaTime) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? System.Boolean
function CS.Barotrauma.Networking.P2PClientPeer.Send(msg, deliveryMethod, compressPastThreshold) end

---@param password System.String
function CS.Barotrauma.Networking.P2PClientPeer.SendPassword(password) end

---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2PClientPeer.Close(peerDisconnectPacket) end

---@protected
---@param headers Barotrauma.Networking.PeerPacketHeaders
---@param body Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.P2PClientPeer.SendMsgInternal(headers, body) end

---@private
---@param msg Barotrauma.Networking.IWriteMessage
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.Networking.P2PClientPeer.ForwardToRemotePeer(msg, deliveryMethod) end

---@protected
---@nodiscard
---@return Barotrauma.Option<Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.P2PClientPeer.GetAccountId() end

---@param allEndpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>
---@param callbacks Barotrauma.Networking.ClientPeer.Callbacks
---@return Barotrauma.Networking.P2PClientPeer
function CS.Barotrauma.Networking.P2PClientPeer.__new(allEndpoints, callbacks) end

---@class Barotrauma.Networking.P2POwnerPeer: Barotrauma.Networking.ClientPeer<Barotrauma.Networking.PipeEndpoint>
---@field private socket Barotrauma.Networking.P2PSocket
---@field private authenticators System.Collections.Immutable.ImmutableDictionary<Barotrauma.Networking.AuthenticationTicketKind, Barotrauma.Networking.Authenticator>
---@field private selfPrimaryEndpoint Barotrauma.Networking.P2PEndpoint
---@field private selfAccountInfo Barotrauma.Networking.AccountInfo
---@field private sentBytes System.Int64
---@field private receivedBytes System.Int64
---@field private remotePeers System.Collections.Generic.List<Barotrauma.Networking.P2POwnerPeer.RemotePeer>
---@overload fun(callbacks: Barotrauma.Networking.ClientPeer.Callbacks, ownerKey: System.Int32, allEndpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>): Barotrauma.Networking.P2POwnerPeer
CS.Barotrauma.Networking.P2POwnerPeer = {}

function CS.Barotrauma.Networking.P2POwnerPeer.Start() end

---@private
---@nodiscard
---@param remoteEndpoint Barotrauma.Networking.P2PEndpoint
---@return System.Boolean
function CS.Barotrauma.Networking.P2POwnerPeer.OnIncomingConnection(remoteEndpoint) end

---@private
---@param remoteEndpoint Barotrauma.Networking.P2PEndpoint
---@param disconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2POwnerPeer.OnConnectionClosed(remoteEndpoint, disconnectPacket) end

---@private
---@param senderEndpoint Barotrauma.Networking.P2PEndpoint
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2POwnerPeer.OnP2PData(senderEndpoint, inc) end

---@private
---@param endpoint Barotrauma.Networking.P2PEndpoint
---@param shouldBan System.Boolean
function CS.Barotrauma.Networking.P2POwnerPeer.OnExcessivePackets(endpoint, shouldBan) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
---@param remotePeer Barotrauma.Networking.P2POwnerPeer.RemotePeer
function CS.Barotrauma.Networking.P2POwnerPeer.StartAuthTask(inc, remotePeer) end

---@param deltaTime System.Single
function CS.Barotrauma.Networking.P2POwnerPeer.Update(deltaTime) end

---@private
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2POwnerPeer.HandleServerMessage(inc) end

---@private
---@nodiscard
---@param msg Barotrauma.Networking.IReadMessage
---@return System.Byte[]
function CS.Barotrauma.Networking.P2POwnerPeer.GetRemainingBytes(msg) end

---@private
---@param peerPacketHeaders Barotrauma.Networking.PeerPacketHeaders
---@param recipientEndpoint Barotrauma.Networking.P2PEndpoint
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2POwnerPeer.HandleMessageForRemotePeer(peerPacketHeaders, recipientEndpoint, inc) end

---@private
---@param peerPacketHeaders Barotrauma.Networking.PeerPacketHeaders
---@param inc Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.P2POwnerPeer.HandleMessageForOwner(peerPacketHeaders, inc) end

---@private
---@param peer Barotrauma.Networking.P2POwnerPeer.RemotePeer
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2POwnerPeer.CommunicateDisconnectToRemotePeer(peer, peerDisconnectPacket) end

---@private
---@param peer Barotrauma.Networking.P2POwnerPeer.RemotePeer
---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2POwnerPeer.CommunicatePeerDisconnectToServerProcess(peer, peerDisconnectPacket) end

---@param password System.String
function CS.Barotrauma.Networking.P2POwnerPeer.SendPassword(password) end

---@param peerDisconnectPacket Barotrauma.Networking.PeerDisconnectPacket
function CS.Barotrauma.Networking.P2POwnerPeer.Close(peerDisconnectPacket) end

---@param msg Barotrauma.Networking.IWriteMessage
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@param compressPastThreshold? System.Boolean
function CS.Barotrauma.Networking.P2POwnerPeer.Send(msg, deliveryMethod, compressPastThreshold) end

---@protected
---@param headers Barotrauma.Networking.PeerPacketHeaders
---@param body Barotrauma.INetSerializableStruct
function CS.Barotrauma.Networking.P2POwnerPeer.SendMsgInternal(headers, body) end

---@private
---@param msg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.P2POwnerPeer.ForwardToServerProcess(msg) end

---@private
---@param deliveryMethod Barotrauma.Networking.DeliveryMethod
---@param recipient Barotrauma.Networking.P2PEndpoint
---@param outMsg Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Networking.P2POwnerPeer.ForwardToRemotePeer(deliveryMethod, recipient, outMsg) end

---@protected
---@nodiscard
---@return Barotrauma.Option<Barotrauma.Networking.AccountId>
function CS.Barotrauma.Networking.P2POwnerPeer.GetAccountId() end

---@param callbacks Barotrauma.Networking.ClientPeer.Callbacks
---@param ownerKey System.Int32
---@param allEndpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>
---@return Barotrauma.Networking.P2POwnerPeer
function CS.Barotrauma.Networking.P2POwnerPeer.__new(callbacks, ownerKey, allEndpoints) end

---@class Barotrauma.Networking.RespawnManager: Barotrauma.Entity, Barotrauma.ISpatialEntity, Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
---@field PendingRespawnCount System.Int32
---@field RequiredRespawnCount System.Int32
---@field ForceSpawnInMainSub System.Boolean
---@field ReturnTime System.DateTime
---@field RespawnTime System.DateTime
---@field CurrentState Barotrauma.Networking.RespawnManager.State
---@field ReturnCountdownStarted System.Boolean
---@field RespawnCountdownStarted System.Boolean
---@field SkillLossPercentageOnDeath System.Single
---@field SkillLossPercentageOnImmediateRespawn System.Single
---@field UseDeathPrompt System.Boolean
---@field UsingShuttle System.Boolean
---@field RespawnShuttles System.Collections.Generic.IEnumerable<Barotrauma.Submarine>
---@field private lastShuttleLeavingWarningTime System.DateTime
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

---@param delay? System.Single
function CS.Barotrauma.Networking.RespawnManager.ShowDeathPromptIfNeeded(delay) end

---@param msg Barotrauma.Networking.IReadMessage
---@param sendingTime System.Single
function CS.Barotrauma.Networking.RespawnManager.ClientEventRead(msg, sendingTime) end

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

---@class Barotrauma.Networking.ServerInfo: System.Object, Barotrauma.ISerializableEntity
---@field Endpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.Endpoint>
---@field ServerName System.String
---@field ServerMessage System.String
---@field NormalizedServerName System.String
---@field NormalizedServerMessage System.String
---@field NormalizedGameMode System.String
---@field PlayerCount System.Int32
---@field MaxPlayers System.Int32
---@field GameStarted System.Boolean
---@field HasPassword System.Boolean
---@field GameMode Barotrauma.Identifier
---@field ModeSelectionMode Barotrauma.Networking.SelectionMode
---@field SubSelectionMode Barotrauma.Networking.SelectionMode
---@field AllowSpectating System.Boolean
---@field VoipEnabled System.Boolean
---@field KarmaEnabled System.Boolean
---@field FriendlyFireEnabled System.Boolean
---@field AllowRespawn System.Boolean
---@field TraitorProbability System.Single
---@field PlayStyle Barotrauma.Networking.PlayStyle
---@field Language Barotrauma.LanguageIdentifier
---@field SelectedSub System.String
---@field GameVersion System.Version
---@field IsModded System.Boolean
---@field private ["Barotrauma.ISerializableEntity.Name"] System.String
---@field SerializableProperties System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.SerializableProperty>
---@field MetadataSource Barotrauma.Option<Barotrauma.Networking.ServerInfo.DataSource>
---@field private cachedNormalizedName System.String
---@field private cachedNormalizedMessage System.String
---@field private cachedNormalizedGameMode System.String
---@field private serverName System.String
---@field private serverMessage System.String
---@field private gameMode Barotrauma.Identifier
---@field Ping Barotrauma.Option<System.Int32>
---@field Checked System.Boolean
---@field ContentPackages System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.ServerListContentPackageInfo>
---@field ContentPackageCount System.Int32
---@overload fun(...: Barotrauma.Networking.Endpoint): Barotrauma.Networking.ServerInfo
---@overload fun(endpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.Endpoint>): Barotrauma.Networking.ServerInfo
CS.Barotrauma.Networking.ServerInfo = {}

---@nodiscard
---@param endpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.Endpoint>
---@param serverSettings Barotrauma.Networking.ServerSettings
---@return Barotrauma.Networking.ServerInfo
function CS.Barotrauma.Networking.ServerInfo.FromServerEndpoints(endpoints, serverSettings) end

---@param frame Barotrauma.GUIFrame
function CS.Barotrauma.Networking.ServerInfo.CreatePreviewWindow(frame) end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.Identifier>
function CS.Barotrauma.Networking.ServerInfo.GetPlayStyleTags() end

---@param valueGetter fun(arg: System.String): System.String
function CS.Barotrauma.Networking.ServerInfo.UpdateInfo(valueGetter) end

---@private
---@nodiscard
---@param valueGetter fun(arg: System.String): System.String
---@return System.String
function CS.Barotrauma.Networking.ServerInfo.ExtractServerMessage(valueGetter) end

---@private
---@nodiscard
---@param serverName System.String
---@param valueGetter fun(arg: System.String): System.String
---@return Barotrauma.Networking.ServerListContentPackageInfo[]
function CS.Barotrauma.Networking.ServerInfo.ExtractContentPackageInfo(serverName, valueGetter) end

---@nodiscard
---@param element System.Xml.Linq.XElement
---@return Barotrauma.Option<Barotrauma.Networking.ServerInfo>
function CS.Barotrauma.Networking.ServerInfo.FromXElement(element) end

---@nodiscard
---@return System.Xml.Linq.XElement
function CS.Barotrauma.Networking.ServerInfo.ToXElement() end

---@nodiscard
---@overload fun(other: Barotrauma.Networking.ServerInfo): System.Boolean
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.ServerInfo.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Networking.ServerInfo.GetHashCode() end

---@overload fun(endpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.Endpoint>): Barotrauma.Networking.ServerInfo
---@param ... Barotrauma.Networking.Endpoint
---@return Barotrauma.Networking.ServerInfo
function CS.Barotrauma.Networking.ServerInfo.__new(...) end

---@class Barotrauma.Networking.ServerLog: System.Object
---@field LinesPerFile System.Int32
---@field LogFrame Barotrauma.GUIButton
---@field private listBox Barotrauma.GUIListBox
---@field private reverseButton Barotrauma.GUIButton
---@field private msgFilter System.String
---@field private reverseOrder System.Boolean
---@field private msgTypeHidden System.Boolean[]
---@field private messageColor System.Collections.Generic.Dictionary<Barotrauma.Networking.ServerLog.MessageType, Microsoft.Xna.Framework.Color>
---@field private messageTypeName System.Collections.Generic.Dictionary<Barotrauma.Networking.ServerLog.MessageType, System.String>
---@field private linesPerFile System.Int32
---@field private lines System.Collections.Generic.Queue<Barotrauma.Networking.ServerLog.LogMessage>
---@field private unsavedLines System.Collections.Generic.Queue<Barotrauma.Networking.ServerLog.LogMessage>
---@field ServerName System.String
---@field private MaxLines System.Int32
---@field SavePath System.String
---@overload fun(serverName: System.String): Barotrauma.Networking.ServerLog
CS.Barotrauma.Networking.ServerLog = {}

---@private
---@nodiscard
---@param btn Barotrauma.GUIButton
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.ServerLog.OnReverseClicked(btn, obj) end

function CS.Barotrauma.Networking.ServerLog.CreateLogFrame() end

---@param inReverseButton Barotrauma.GUIButton
---@param inListBox Barotrauma.GUIListBox
---@param tickBoxContainer Barotrauma.GUIComponent
---@param searchBox Barotrauma.GUITextBox
function CS.Barotrauma.Networking.ServerLog.AssignLogFrame(inReverseButton, inListBox, tickBoxContainer, searchBox) end

---@private
---@param line Barotrauma.Networking.ServerLog.LogMessage
function CS.Barotrauma.Networking.ServerLog.AddLine(line) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.ServerLog.FilterMessages() end

---@private
---@nodiscard
---@param message Barotrauma.Networking.ServerLog.LogMessage
---@return System.Boolean
function CS.Barotrauma.Networking.ServerLog.ShouldFilterMessage(message) end

---@private
---@param reverse System.Boolean
function CS.Barotrauma.Networking.ServerLog.SetMessageReversal(reverse) end

---@nodiscard
---@param button Barotrauma.GUIComponent
---@param _ System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.ServerLog.ClearFilter(button, _) end

---@param line System.String
---@param messageType Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.Networking.ServerLog.WriteLine(line, messageType) end

function CS.Barotrauma.Networking.ServerLog.Save() end

---@param serverName System.String
---@return Barotrauma.Networking.ServerLog
function CS.Barotrauma.Networking.ServerLog.__new(serverName) end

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
---@field private tempMonsterEnabled System.Collections.Generic.Dictionary<Barotrauma.Identifier, System.Boolean>
---@field private settingsFrame Barotrauma.GUIFrame
---@field private settingsTabs System.Collections.Generic.Dictionary<Barotrauma.Networking.ServerSettings.SettingsTab, Barotrauma.GUIComponent>
---@field private tabButtons System.Collections.Generic.Dictionary<Barotrauma.Networking.ServerSettings.SettingsTab, Barotrauma.GUIButton>
---@field private selectedTab Barotrauma.Networking.ServerSettings.SettingsTab
---@field private karmaElements System.Collections.Generic.List<Barotrauma.GUIComponent>
---@field private karmaPresetDD Barotrauma.GUIDropDown
---@field private karmaSettingsList Barotrauma.GUIListBox
---@field private extraCargoPanel Barotrauma.GUIComponent
---@field private monstersEnabledPanel Barotrauma.GUIComponent
---@field private extraCargoButton Barotrauma.GUIButton
---@field private monstersEnabledButton Barotrauma.GUIButton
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
---@field private packetAmountTooltip Barotrauma.LocalizedString
---@field private packetAmountTooltipWarning Barotrauma.RichString
---@field SuppressNetworkMessages System.Boolean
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

---@param incMsg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.ClientAdminRead(incMsg) end

---@param incMsg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.ServerSettings.ClientRead(incMsg) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.HasPermissionToChangePerks() end

function CS.Barotrauma.Networking.ServerSettings.ClientAdminWritePerks() end

---@param dataToSend Barotrauma.Networking.ServerSettings.NetFlags
---@param addedMissionType? Barotrauma.Identifier
---@param removedMissionType? Barotrauma.Identifier
---@param traitorDangerLevel? System.Int32
function CS.Barotrauma.Networking.ServerSettings.ClientAdminWrite(dataToSend, addedMissionType, removedMissionType, traitorDangerLevel) end

---@private
---@nodiscard
---@param name System.String
---@return Barotrauma.Networking.ServerSettings.NetPropertyData
function CS.Barotrauma.Networking.ServerSettings.GetPropertyData(name) end

---@param propertyName System.String
---@param component Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.AssignGUIComponent(propertyName, component) end

function CS.Barotrauma.Networking.ServerSettings.AddToGUIUpdateList() end

---@private
function CS.Barotrauma.Networking.ServerSettings.CreateSettingsFrame() end

---@private
---@param parent Barotrauma.GUIComponent
---@param interactable System.Boolean
function CS.Barotrauma.Networking.ServerSettings.SetElementInteractability(parent, interactable) end

---@private
---@param parent Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateServerIdentityTab(parent) end

---@private
function CS.Barotrauma.Networking.ServerSettings.CreateChangePasswordPrompt() end

---@private
---@param parent Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateGeneralTab(parent) end

---@private
---@nodiscard
---@return Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateMonstersEnabledPanel() end

---@private
---@nodiscard
---@return Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateExtraCargoPanel() end

---@private
---@param parent Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateAntigriefingTab(parent) end

---@private
---@param parent Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.CreateBanlistTab(parent) end

---@private
---@nodiscard
---@param button Barotrauma.GUIButton
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.SelectSettingsTab(button, obj) end

function CS.Barotrauma.Networking.ServerSettings.Close() end

---@nodiscard
---@param button Barotrauma.GUIButton
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.ToggleSettingsFrame(button, obj) end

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

---@nodiscard
---@param msg Barotrauma.Networking.IReadMessage
---@return System.Boolean
function CS.Barotrauma.Networking.ServerSettings.ReadPerks(msg) end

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

---@class Barotrauma.Networking.VoipCapture: Barotrauma.Networking.VoipQueue
---@field Instance Barotrauma.Networking.VoipCapture
---@field LastdB System.Double
---@field LastAmplitude System.Double
---@field Gain System.Single
---@field QueueID System.Byte
---@field Disconnected System.Boolean
---@field private captureDevice System.IntPtr
---@field private captureThread System.Threading.Thread
---@field private capturing System.Boolean
---@field private encoder Concentus.Structs.OpusEncoder
---@field LastEnqueueAudio System.DateTime
---@field CanDetectDisconnect System.Boolean
---@field private nativeBuffer System.IntPtr
---@field private uncompressedBuffer System.Int16[]
---@field private prevUncompressedBuffer System.Int16[]
---@field private prevCaptured System.Boolean
---@field private captureTimer System.Int32
---@field private overrideSound Barotrauma.Sounds.Sound
---@field private overridePos System.Int32
---@field private overrideBuf System.Int16[]
CS.Barotrauma.Networking.VoipCapture = {}

---@param deviceName System.String
---@param storedBufferID? System.UInt16 | nil
function CS.Barotrauma.Networking.VoipCapture.Create(deviceName, storedBufferID) end

---@param deviceName System.String
function CS.Barotrauma.Networking.VoipCapture.ChangeCaptureDevice(deviceName) end

---@nodiscard
---@return System.Collections.Generic.IReadOnlyList<System.String>
function CS.Barotrauma.Networking.VoipCapture.GetCaptureDeviceNames() end

---@private
function CS.Barotrauma.Networking.VoipCapture.UpdateCapture() end

---@private
function CS.Barotrauma.Networking.VoipCapture.FillBuffer() end

---@param fileName System.String
function CS.Barotrauma.Networking.VoipCapture.SetOverrideSound(fileName) end

function CS.Barotrauma.Networking.VoipCapture.Dispose() end

function CS.Barotrauma.Networking.VoipCapture.TryRefreshDevice() end

---@class Barotrauma.Networking.VoipClient: System.Object
---@field private gameClient Barotrauma.Networking.GameClient
---@field private netClient Barotrauma.Networking.ClientPeer
---@field private lastSendTime System.DateTime
---@field private queues System.Collections.Generic.List<Barotrauma.Networking.VoipQueue>
---@field private storedBufferID System.UInt16
---@field private RangeNear System.Single
---@field private voiceIconSheetRects Microsoft.Xna.Framework.Rectangle[]
---@overload fun(gClient: Barotrauma.Networking.GameClient, nClient: Barotrauma.Networking.ClientPeer): Barotrauma.Networking.VoipClient
CS.Barotrauma.Networking.VoipClient = {}

---@param queue Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipClient.RegisterQueue(queue) end

---@param queue Barotrauma.Networking.VoipQueue
function CS.Barotrauma.Networking.VoipClient.UnregisterQueue(queue) end

function CS.Barotrauma.Networking.VoipClient.SendToServer() end

---@param msg Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Networking.VoipClient.Read(msg) end

---@param soundIcon Barotrauma.GUIImage
---@param voipAmplitude System.Single
---@param deltaTime System.Single
function CS.Barotrauma.Networking.VoipClient.UpdateVoiceIndicator(soundIcon, voipAmplitude, deltaTime) end

function CS.Barotrauma.Networking.VoipClient.Dispose() end

---@param gClient Barotrauma.Networking.GameClient
---@param nClient Barotrauma.Networking.ClientPeer
---@return Barotrauma.Networking.VoipClient
function CS.Barotrauma.Networking.VoipClient.__new(gClient, nClient) end

---@class Barotrauma.Networking.VoipConfig: System.Object
---@field MAX_COMPRESSED_SIZE System.Int32
---@field SEND_INTERVAL System.TimeSpan
---@field FREQUENCY System.Int32
---@field BITRATE System.Int32
---@field BUFFER_SIZE System.Int32
CS.Barotrauma.Networking.VoipConfig = {}

---@nodiscard
---@return Concentus.Structs.OpusEncoder
function CS.Barotrauma.Networking.VoipConfig.CreateEncoder() end

---@nodiscard
---@return Concentus.Structs.OpusDecoder
function CS.Barotrauma.Networking.VoipConfig.CreateDecoder() end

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

---@param msg Barotrauma.Networking.IWriteMessage
---@param extraData? Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Networking.IClientSerializable.ClientEventWrite(msg, extraData) end

---@class Barotrauma.Networking.IServerSerializable: Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IServerSerializable = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param sendingTime System.Single
function CS.Barotrauma.Networking.IServerSerializable.ClientEventRead(msg, sendingTime) end

---@class Barotrauma.Networking.IServerPositionSync: Barotrauma.Networking.IServerSerializable, Barotrauma.Networking.INetSerializable
CS.Barotrauma.Networking.IServerPositionSync = {}

---@param msg Barotrauma.Networking.IReadMessage
---@param sendingTime System.Single
function CS.Barotrauma.Networking.IServerPositionSync.ClientReadPosition(msg, sendingTime) end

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

---@class Barotrauma.Networking.NetworkMember: System.Object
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

---@class Barotrauma.Networking.ServerListContentPackageInfo: System.ValueType
---@field Name System.String
---@field Hash System.String
---@field Id Barotrauma.Option<Barotrauma.ContentPackageId>
---@overload fun(pkg: Barotrauma.ContentPackage): Barotrauma.Networking.ServerListContentPackageInfo
---@overload fun(Name: System.String, Hash: System.String, Id: Barotrauma.Option<Barotrauma.ContentPackageId>): Barotrauma.Networking.ServerListContentPackageInfo
CS.Barotrauma.Networking.ServerListContentPackageInfo = {}

---@nodiscard
---@param singleEntry System.String
---@return Barotrauma.Option<Barotrauma.Networking.ServerListContentPackageInfo>
function CS.Barotrauma.Networking.ServerListContentPackageInfo.ParseSingleEntry(singleEntry) end

---@nodiscard
---@return System.String
function CS.Barotrauma.Networking.ServerListContentPackageInfo.ToString() end

---@overload fun(Name: System.String, Hash: System.String, Id: Barotrauma.Option<Barotrauma.ContentPackageId>): Barotrauma.Networking.ServerListContentPackageInfo
---@param pkg Barotrauma.ContentPackage
---@return Barotrauma.Networking.ServerListContentPackageInfo
function CS.Barotrauma.Networking.ServerListContentPackageInfo.__new(pkg) end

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

---@class Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints: System.ValueType
---@field ServerName System.String
---@field Endpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>
---@overload fun(ServerName: System.String, Endpoints: System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>): Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints
CS.Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints = {}

---@param ServerName System.String
---@param Endpoints System.Collections.Immutable.ImmutableArray<Barotrauma.Networking.P2PEndpoint>
---@return Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints
function CS.Barotrauma.Networking.ConnectCommand.NameAndP2PEndpoints.__new(ServerName, Endpoints) end

---@class Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint: System.ValueType
---@field ServerName System.String
---@field Endpoint Barotrauma.Networking.LidgrenEndpoint
---@overload fun(ServerName: System.String, Endpoint: Barotrauma.Networking.LidgrenEndpoint): Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint
CS.Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint = {}

---@param ServerName System.String
---@param Endpoint Barotrauma.Networking.LidgrenEndpoint
---@return Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint
function CS.Barotrauma.Networking.ConnectCommand.NameAndLidgrenEndpoint.__new(ServerName, Endpoint) end

---@class Barotrauma.Networking.ConnectCommand.SteamLobbyId: System.ValueType
---@field Value System.UInt64
---@overload fun(Value: System.UInt64): Barotrauma.Networking.ConnectCommand.SteamLobbyId
CS.Barotrauma.Networking.ConnectCommand.SteamLobbyId = {}

---@param Value System.UInt64
---@return Barotrauma.Networking.ConnectCommand.SteamLobbyId
function CS.Barotrauma.Networking.ConnectCommand.SteamLobbyId.__new(Value) end

---@class Barotrauma.Networking.FileReceiver.FileTransferIn: System.Object
---@field FileName System.String
---@field FilePath System.String
---@field FileSize System.Int32
---@field Received System.Int32
---@field LastSeen System.Int32
---@field FileType Barotrauma.Networking.FileTransferType
---@field Status Barotrauma.Networking.FileTransferStatus
---@field LastOffsetAckTime System.DateTime
---@field BytesPerSecond System.Single
---@field Progress System.Single
---@field WriteStream Barotrauma.IO.FileStream
---@field TimeStarted System.Int32
---@field Connection Barotrauma.Networking.NetworkConnection
---@field ID System.Int32
---@field DataBuffer System.Collections.Generic.Dictionary<System.Int32, System.Byte[]>
---@field private disposed System.Boolean
---@field DataBufferSize System.Int32
---@overload fun(connection: Barotrauma.Networking.NetworkConnection, filePath: System.String, fileType: Barotrauma.Networking.FileTransferType): Barotrauma.Networking.FileReceiver.FileTransferIn
CS.Barotrauma.Networking.FileReceiver.FileTransferIn = {}

function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.RecordOffsetAckTime() end

function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.OpenStream() end

---@overload fun(inc: Barotrauma.Networking.IReadMessage, bytesToRead: System.Int32)
---@param data System.Byte[]
function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.ReadBytes(data) end

function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.Dispose() end

---@param connection Barotrauma.Networking.NetworkConnection
---@param filePath System.String
---@param fileType Barotrauma.Networking.FileTransferType
---@return Barotrauma.Networking.FileReceiver.FileTransferIn
function CS.Barotrauma.Networking.FileReceiver.FileTransferIn.__new(connection, filePath, fileType) end

---@enum Barotrauma.Networking.GameClient.RoundInitStatus
CS.Barotrauma.Networking.GameClient.RoundInitStatus = {
    NotStarted = 0,
    Starting = 1,
    WaitingForStartGameFinalize = 2,
    Started = 3,
    Error = 4,
    Interrupted = 5,
}

---@class Barotrauma.Networking.GameClient.PermissionChangedEvent: System.ValueType
---@field NewPermissions Barotrauma.Networking.ClientPermissions
---@field NewPermittedConsoleCommands System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@overload fun(newPermissions: Barotrauma.Networking.ClientPermissions, newPermittedConsoleCommands: System.Collections.Generic.IReadOnlyList<Barotrauma.Identifier>): Barotrauma.Networking.GameClient.PermissionChangedEvent
CS.Barotrauma.Networking.GameClient.PermissionChangedEvent = {}

---@param newPermissions Barotrauma.Networking.ClientPermissions
---@param newPermittedConsoleCommands System.Collections.Generic.IReadOnlyList<Barotrauma.Identifier>
---@return Barotrauma.Networking.GameClient.PermissionChangedEvent
function CS.Barotrauma.Networking.GameClient.PermissionChangedEvent.__new(newPermissions, newPermittedConsoleCommands) end

---@enum Barotrauma.Networking.NetStats.NetStatType
CS.Barotrauma.Networking.NetStats.NetStatType = {
    SentBytes = 0,
    ReceivedBytes = 1,
    ResentMessages = 2,
}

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

---@enum Barotrauma.Networking.P2PSocket.OwnerOrClient
CS.Barotrauma.Networking.P2PSocket.OwnerOrClient = {
    Client = 0,
    Owner = 1,
}

---@class Barotrauma.Networking.P2PSocket.Callbacks: System.ValueType
---@field OnIncomingConnection fun(obj: Barotrauma.Networking.P2PEndpoint): System.Boolean
---@field OnConnectionClosed fun(arg1: Barotrauma.Networking.P2PEndpoint, arg2: Barotrauma.Networking.PeerDisconnectPacket)
---@field OnExcessivePackets fun(endpoint: Barotrauma.Networking.P2PEndpoint, shouldBan: System.Boolean)
---@field OnData fun(arg1: Barotrauma.Networking.P2PEndpoint, arg2: Barotrauma.Networking.IReadMessage)
---@overload fun(OnIncomingConnection: (fun(obj: Barotrauma.Networking.P2PEndpoint): System.Boolean), OnConnectionClosed: (fun(arg1: Barotrauma.Networking.P2PEndpoint, arg2: Barotrauma.Networking.PeerDisconnectPacket)), OnExcessivePackets: (fun(endpoint: Barotrauma.Networking.P2PEndpoint, shouldBan: System.Boolean)), OnData: (fun(arg1: Barotrauma.Networking.P2PEndpoint, arg2: Barotrauma.Networking.IReadMessage))): Barotrauma.Networking.P2PSocket.Callbacks
CS.Barotrauma.Networking.P2PSocket.Callbacks = {}

---@param OnIncomingConnection fun(obj: Barotrauma.Networking.P2PEndpoint): System.Boolean
---@param OnConnectionClosed fun(arg1: Barotrauma.Networking.P2PEndpoint, arg2: Barotrauma.Networking.PeerDisconnectPacket)
---@param OnExcessivePackets fun(endpoint: Barotrauma.Networking.P2PEndpoint, shouldBan: System.Boolean)
---@param OnData fun(arg1: Barotrauma.Networking.P2PEndpoint, arg2: Barotrauma.Networking.IReadMessage)
---@return Barotrauma.Networking.P2PSocket.Callbacks
function CS.Barotrauma.Networking.P2PSocket.Callbacks.__new(OnIncomingConnection, OnConnectionClosed, OnExcessivePackets, OnData) end

---@class Barotrauma.Networking.ClientPeer.Callbacks: System.ValueType
---@field OnMessageReceived fun(message: Barotrauma.Networking.IReadMessage)
---@field OnDisconnect fun(disconnectPacket: Barotrauma.Networking.PeerDisconnectPacket)
---@field OnInitializationComplete fun()
---@overload fun(OnMessageReceived: (fun(message: Barotrauma.Networking.IReadMessage)), OnDisconnect: (fun(disconnectPacket: Barotrauma.Networking.PeerDisconnectPacket)), OnInitializationComplete: (fun())): Barotrauma.Networking.ClientPeer.Callbacks
CS.Barotrauma.Networking.ClientPeer.Callbacks = {}

---@param OnMessageReceived fun(message: Barotrauma.Networking.IReadMessage)
---@param OnDisconnect fun(disconnectPacket: Barotrauma.Networking.PeerDisconnectPacket)
---@param OnInitializationComplete fun()
---@return Barotrauma.Networking.ClientPeer.Callbacks
function CS.Barotrauma.Networking.ClientPeer.Callbacks.__new(OnMessageReceived, OnDisconnect, OnInitializationComplete) end

---@class Barotrauma.Networking.ClientPeer.IncomingInitializationMessage: System.ValueType
---@field InitializationStep Barotrauma.Networking.ConnectionInitialization
---@field Message Barotrauma.Networking.IReadMessage
CS.Barotrauma.Networking.ClientPeer.IncomingInitializationMessage = {}

---@class Barotrauma.Networking.P2POwnerPeer.RemotePeer: System.Object
---@field Endpoint Barotrauma.Networking.P2PEndpoint
---@field AccountInfo Barotrauma.Networking.AccountInfo
---@field PendingDisconnect Barotrauma.Option<Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo>
---@field AuthStatus Barotrauma.Networking.P2POwnerPeer.RemotePeer.AuthenticationStatus
---@field UnauthedMessages System.Collections.Generic.List<Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage>
---@overload fun(endpoint: Barotrauma.Networking.P2PEndpoint): Barotrauma.Networking.P2POwnerPeer.RemotePeer
CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer = {}

---@param endpoint Barotrauma.Networking.P2PEndpoint
---@return Barotrauma.Networking.P2POwnerPeer.RemotePeer
function CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.__new(endpoint) end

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

---@class Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler: System.ValueType
---@field private action fun(obj: Steamworks.Data.Lobby)
---@overload fun(action: (fun(obj: Steamworks.Data.Lobby))): Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler
CS.Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler = {}

function CS.Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler.Dispose() end

---@param action fun(obj: Steamworks.Data.Lobby)
---@return Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler
function CS.Barotrauma.Networking.PingUtils.LobbyDataChangedEventHandler.__new(action) end

---@class Barotrauma.Networking.ServerInfo.DataSource: System.Object
CS.Barotrauma.Networking.ServerInfo.DataSource = {}

---@nodiscard
---@param element System.Xml.Linq.XElement
---@return Barotrauma.Option<Barotrauma.Networking.ServerInfo.DataSource>
function CS.Barotrauma.Networking.ServerInfo.DataSource.Parse(element) end

---@param element System.Xml.Linq.XElement
function CS.Barotrauma.Networking.ServerInfo.DataSource.Write(element) end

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

---@class Barotrauma.Networking.ServerSettings.NetPropertyData: System.Object
---@field GUIComponentValue System.Object
---@field ChangedLocally System.Boolean
---@field Name Barotrauma.Identifier
---@field Value System.Object
---@field GUIComponent Barotrauma.GUIComponent
---@field TempValue System.Object
---@field private property Barotrauma.SerializableProperty
---@field private typeString System.String
---@field private parentObject System.Object
---@overload fun(parentObject: System.Object, property: Barotrauma.SerializableProperty, typeString: System.String): Barotrauma.Networking.ServerSettings.NetPropertyData
CS.Barotrauma.Networking.ServerSettings.NetPropertyData = {}

---@param component Barotrauma.GUIComponent
function CS.Barotrauma.Networking.ServerSettings.NetPropertyData.AssignGUIComponent(component) end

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

---@enum Barotrauma.Networking.ServerSettings.SettingsTab
CS.Barotrauma.Networking.ServerSettings.SettingsTab = {
    ServerIdentity = 0,
    General = 1,
    Antigriefing = 2,
    Banlist = 3,
}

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

---@enum Barotrauma.Networking.SegmentTableReader.BreakSegmentReading
CS.Barotrauma.Networking.SegmentTableReader.BreakSegmentReading = {
    No = 0,
    Yes = 1,
}

---@alias Barotrauma.Networking.ClientPeer.Callbacks.MessageCallback fun(message: Barotrauma.Networking.IReadMessage)

---@alias Barotrauma.Networking.ClientPeer.Callbacks.DisconnectCallback fun(disconnectPacket: Barotrauma.Networking.PeerDisconnectPacket)

---@alias Barotrauma.Networking.ClientPeer.Callbacks.InitializationCompleteCallback fun()

---@enum Barotrauma.Networking.P2POwnerPeer.RemotePeer.AuthenticationStatus
CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.AuthenticationStatus = {
    NotAuthenticated = 0,
    AuthenticationPending = 1,
    SuccessfullyAuthenticated = 2,
}

---@class Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo: System.ValueType
---@field TimeToGiveUp System.Double
---@field Packet Barotrauma.Networking.PeerDisconnectPacket
---@overload fun(TimeToGiveUp: System.Double, Packet: Barotrauma.Networking.PeerDisconnectPacket): Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo
CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo = {}

---@param TimeToGiveUp System.Double
---@param Packet Barotrauma.Networking.PeerDisconnectPacket
---@return Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo
function CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.DisconnectInfo.__new(TimeToGiveUp, Packet) end

---@class Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage: System.ValueType
---@field Bytes System.Byte[]
---@field LengthBytes System.Int32
---@overload fun(Bytes: System.Byte[], LengthBytes: System.Int32): Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage
CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage = {}

---@param Bytes System.Byte[]
---@param LengthBytes System.Int32
---@return Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage
function CS.Barotrauma.Networking.P2POwnerPeer.RemotePeer.UnauthedMessage.__new(Bytes, LengthBytes) end
