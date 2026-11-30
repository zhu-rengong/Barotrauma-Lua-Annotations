---@meta
--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Namespace: Barotrauma.LuaCs.Events

---@class Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEvent = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Events.IEvent.IsLuaRunner() end

---@class Barotrauma.LuaCs.Events.IEvent<T>
CS.Barotrauma.LuaCs.Events.IEvent = {}

---@nodiscard
---@generic T
---@param generic0 userdata
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return T
function CS.Barotrauma.LuaCs.Events.IEvent.GetLuaRunner(generic0, luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventScreenSelected: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventScreenSelected>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventScreenSelected = {}

---@param screen Barotrauma.Screen
function CS.Barotrauma.LuaCs.Events.IEventScreenSelected.OnScreenSelected(screen) end

---@class Barotrauma.LuaCs.Events.IEventAllPackageListChanged: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventAllPackageListChanged>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventAllPackageListChanged = {}

---@param corePackages System.Collections.Generic.IEnumerable<Barotrauma.CorePackage>
---@param regularPackages System.Collections.Generic.IEnumerable<Barotrauma.RegularPackage>
function CS.Barotrauma.LuaCs.Events.IEventAllPackageListChanged.OnAllPackageListChanged(corePackages, regularPackages) end

---@class Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged = {}

---@param package Barotrauma.CorePackage
---@param regularPackages System.Collections.Generic.IEnumerable<Barotrauma.RegularPackage>
function CS.Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged.OnEnabledPackageListChanged(package, regularPackages) end

---@class Barotrauma.LuaCs.Events.IEventReloadAllPackages: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventReloadAllPackages>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventReloadAllPackages = {}

function CS.Barotrauma.LuaCs.Events.IEventReloadAllPackages.OnReloadAllPackages() end

---@class Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime = {}

---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param generic0 userdata
---@param configInstance T
function CS.Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime.OnSettingInstanceCreated(generic0, configInstance) end

---@generic T : Barotrauma.LuaCs.Data.ISettingBase
---@param generic0 userdata
---@param configInstance T
function CS.Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime.OnSettingInstanceDisposed(generic0, configInstance) end

---@class Barotrauma.LuaCs.Events.IEventModifyChatMessage: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventModifyChatMessage>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage = {}

---@nodiscard
---@param message Barotrauma.Networking.ChatMessage
---@param senderRadio Barotrauma.Items.Components.WifiComponent
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.OnModifyMessagePredicate(message, senderRadio) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventModifyChatMessage
function CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventAfflictionUpdate: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventAfflictionUpdate>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate = {}

---@param affliction Barotrauma.Affliction
---@param characterHealth Barotrauma.CharacterHealth
---@param targetLimb Barotrauma.Limb
---@param deltaTime System.Single
function CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.OnAfflictionUpdate(affliction, characterHealth, targetLimb, deltaTime) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventAfflictionUpdate
function CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems = {}

---@param character Barotrauma.Character
---@param spawnPoint Barotrauma.WayPoint
---@param isPvPMode System.Boolean
function CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.OnGiveCharacterJobItems(character, spawnPoint, isPvPMode) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems
function CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventCharacterCreated: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterCreated>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventCharacterCreated = {}

---@param character Barotrauma.Character
function CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.OnCharacterCreated(character) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterCreated
function CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventHumanCPRSuccess: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventHumanCPRSuccess>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess = {}

---@param animController Barotrauma.HumanoidAnimController
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.OnCharacterCPRSuccess(animController) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventHumanCPRSuccess
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventHumanCPRFailed: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventHumanCPRFailed>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed = {}

---@param animController Barotrauma.HumanoidAnimController
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.OnCharacterCPRFailed(animController) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventHumanCPRFailed
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventClientControlHusk: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventClientControlHusk>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventClientControlHusk = {}

---@param client Barotrauma.Networking.Client
---@param husk Barotrauma.Character
function CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.OnClientControlHusk(client, husk) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventClientControlHusk
function CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact = {}

---@param meleeWeapon Barotrauma.Items.Components.MeleeWeapon
---@param target FarseerPhysics.Dynamics.Body
function CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.OnMeleeWeaponHandleImpact(meleeWeapon, target) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact
function CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventServerLog: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventServerLog>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventServerLog = {}

---@param line System.String
---@param messageType Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCs.Events.IEventServerLog.OnServerLog(line, messageType) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventServerLog
function CS.Barotrauma.LuaCs.Events.IEventServerLog.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventChatMessage: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventChatMessage>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventChatMessage = {}

---@nodiscard
---@param messageText System.String
---@param sender Barotrauma.Networking.Client
---@param type Barotrauma.Networking.ChatMessageType
---@param message Barotrauma.Networking.ChatMessage
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventChatMessage.OnChatMessage(messageText, sender, type, message) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventChatMessage
function CS.Barotrauma.LuaCs.Events.IEventChatMessage.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventTryClientChangeName: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventTryClientChangeName>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName = {}

---@nodiscard
---@param client Barotrauma.Networking.Client
---@param newName System.String
---@param newJob Barotrauma.Identifier
---@param newTeam Barotrauma.CharacterTeamType
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.OnTryClienChangeName(client, newName, newJob, newTeam) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventTryClientChangeName
function CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventChangeFallDamage: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventChangeFallDamage>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage = {}

---@nodiscard
---@param impactDamage System.Single
---@param character Barotrauma.Character
---@param impactPos Microsoft.Xna.Framework.Vector2
---@param velocity Microsoft.Xna.Framework.Vector2
---@return System.Single | nil
function CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.OnChangeFallDamage(impactDamage, character, impactPos, velocity) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventChangeFallDamage
function CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventGapOxygenUpdate: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventGapOxygenUpdate>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate = {}

---@nodiscard
---@param gap Barotrauma.Gap
---@param hull1 Barotrauma.Hull
---@param hull2 Barotrauma.Hull
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.OnGapOxygenUpdate(gap, hull1, hull2) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventGapOxygenUpdate
function CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventCharacterApplyDamage: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterApplyDamage>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage = {}

---@nodiscard
---@param characterHealth Barotrauma.CharacterHealth
---@param attackResult Barotrauma.AttackResult
---@param hitLimb Barotrauma.Limb
---@param allowStacking System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.OnCharacterApplyDamage(characterHealth, attackResult, hitLimb, allowStacking) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterApplyDamage
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction = {}

---@nodiscard
---@param characterHealth Barotrauma.CharacterHealth
---@param limbHealth Barotrauma.CharacterHealth.LimbHealth
---@param newAffliction Barotrauma.Affliction
---@param allowStacking System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.OnCharacterApplyAffliction(characterHealth, limbHealth, newAffliction, allowStacking) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventItemReadPropertyChange: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemReadPropertyChange>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange = {}

---@nodiscard
---@param item Barotrauma.Item
---@param property Barotrauma.SerializableProperty
---@param parentObject System.Object
---@param allowEditing System.Boolean
---@param sender Barotrauma.Networking.Client
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.OnItemReadPropertyChange(item, property, parentObject, allowEditing, sender) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemReadPropertyChange
function CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio = {}

---@nodiscard
---@param sender Barotrauma.Networking.Client
---@param recipient Barotrauma.Networking.Client
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.OnCanUseVoiceRadio(sender, recipient) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio
function CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange = {}

---@nodiscard
---@param sender Barotrauma.Networking.Client
---@param recipient Barotrauma.Networking.Client
---@return System.Single | nil
function CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.OnChangeLocalVoiceRange(sender, recipient) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange
function CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventItemDeconstructed: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemDeconstructed>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed = {}

---@nodiscard
---@param item Barotrauma.Item
---@param deconstructor Barotrauma.Items.Components.Deconstructor
---@param user Barotrauma.Character
---@param allowRemove System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.OnItemDeconstructed(item, deconstructor, user, allowRemove) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemDeconstructed
function CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted = {}

---@nodiscard
---@param wifiComponent Barotrauma.Items.Components.WifiComponent
---@param signal Barotrauma.Items.Components.Signal
---@param sentFromChat System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.OnWifiSignalTransmitted(wifiComponent, signal, sentFromChat) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted
function CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventCharacterDeath: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterDeath>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventCharacterDeath = {}

---@param character Barotrauma.Character
---@param causeOfDeathAffliction Barotrauma.Affliction
---@param causeOfDeathType Barotrauma.CauseOfDeathType
function CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.OnCharacterDeath(character, causeOfDeathAffliction, causeOfDeathType) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterDeath
function CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventKeyUpdate: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventKeyUpdate>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventKeyUpdate = {}

---@param deltaTime System.Double
function CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.OnKeyUpdate(deltaTime) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventKeyUpdate
function CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventRoundStarting: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventRoundStarting>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventRoundStarting = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundStarting.OnRoundStarting() end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventRoundStarting
function CS.Barotrauma.LuaCs.Events.IEventRoundStarting.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventRoundStarted: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventRoundStarted>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventRoundStarted = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundStarted.OnRoundStart() end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventRoundStarted
function CS.Barotrauma.LuaCs.Events.IEventRoundStarted.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventRoundEnded: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventRoundEnded>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventRoundEnded = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundEnded.OnRoundEnd() end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventRoundEnded
function CS.Barotrauma.LuaCs.Events.IEventRoundEnded.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventMissionsEnded: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventMissionsEnded>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventMissionsEnded = {}

---@param missions System.Collections.Generic.IReadOnlyList<Barotrauma.Mission>
function CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.OnMissionsEnded(missions) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventMissionsEnded
function CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventUpdate: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventUpdate>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventUpdate = {}

---@param fixedDeltaTime System.Double
function CS.Barotrauma.LuaCs.Events.IEventUpdate.OnUpdate(fixedDeltaTime) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventUpdate
function CS.Barotrauma.LuaCs.Events.IEventUpdate.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventDrawUpdate: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventDrawUpdate>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventDrawUpdate = {}

---@param deltaTime System.Double
function CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.OnDrawUpdate(deltaTime) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventDrawUpdate
function CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventSignalReceived: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventSignalReceived>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventSignalReceived = {}

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.LuaCs.Events.IEventSignalReceived.OnSignalReceived(signal, connection) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventSignalReceived
function CS.Barotrauma.LuaCs.Events.IEventSignalReceived.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventItemCreated: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemCreated>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventItemCreated = {}

---@param item Barotrauma.Item
function CS.Barotrauma.LuaCs.Events.IEventItemCreated.OnItemCreated(item) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemCreated
function CS.Barotrauma.LuaCs.Events.IEventItemCreated.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventItemRemoved: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemRemoved>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventItemRemoved = {}

---@param item Barotrauma.Item
function CS.Barotrauma.LuaCs.Events.IEventItemRemoved.OnItemRemoved(item) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemRemoved
function CS.Barotrauma.LuaCs.Events.IEventItemRemoved.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventItemUse: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemUse>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventItemUse = {}

---@nodiscard
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@param targetLimb Barotrauma.Limb
---@param useTarget Barotrauma.Entity
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemUse.OnItemUsed(item, user, targetLimb, useTarget) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemUse
function CS.Barotrauma.LuaCs.Events.IEventItemUse.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventItemSecondaryUse: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemSecondaryUse>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse = {}

---@nodiscard
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.OnItemSecondaryUsed(item, user) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemSecondaryUse
function CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventCharacterDamageLimb: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterDamageLimb>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb = {}

---@nodiscard
---@param character Barotrauma.Character
---@param worldPosition Microsoft.Xna.Framework.Vector2
---@param hitLimb Barotrauma.Limb
---@param afflictions System.Collections.Generic.IEnumerable<Barotrauma.Affliction>
---@param stun System.Single
---@param playSound System.Boolean
---@param attackImpulse Microsoft.Xna.Framework.Vector2
---@param attacker? Barotrauma.Character
---@param damageMultiplier? System.Single
---@param allowStacking? System.Boolean
---@param penetration? System.Single
---@param shouldImplode? System.Boolean
---@return Barotrauma.AttackResult | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.OnCharacterDamageLimb(character, worldPosition, hitLimb, afflictions, stun, playSound, attackImpulse, attacker, damageMultiplier, allowStacking, penetration, shouldImplode) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterDamageLimb
function CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventInventoryPutItem: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventInventoryPutItem>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem = {}

---@nodiscard
---@param inventory Barotrauma.Inventory
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@param i System.Int32
---@param removeItem System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.OnInventoryPutItem(inventory, item, user, i, removeItem) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventInventoryPutItem
function CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventInventoryItemSwap: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventInventoryItemSwap>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap = {}

---@nodiscard
---@param inventory Barotrauma.Inventory
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@param i System.Int32
---@param swapWholeStack System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.OnInventoryItemSwap(inventory, item, user, i, swapWholeStack) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventInventoryItemSwap
function CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived = {}

---@nodiscard
---@param netMessage Barotrauma.Networking.IReadMessage
---@param clientPacketHeader Barotrauma.Networking.ClientPacketHeader
---@param sender Barotrauma.Networking.NetworkConnection
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.OnReceivedClientNetMessage(netMessage, clientPacketHeader, sender) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived
function CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventClientConnected: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventClientConnected>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventClientConnected = {}

---@param client Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventClientConnected.OnClientConnected(client) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventClientConnected
function CS.Barotrauma.LuaCs.Events.IEventClientConnected.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventClientDisconnected: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventClientDisconnected>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventClientDisconnected = {}

---@param client Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.OnClientDisconnected(client) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventClientDisconnected
function CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventJobsAssigned: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventJobsAssigned>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventJobsAssigned = {}

---@param unassignedClients System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.Client>
function CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.OnJobsAssigned(unassignedClients) end

---@private
---@nodiscard
---@param luaFunc System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventJobsAssigned
function CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.GetLuaRunner(luaFunc) end

---@class Barotrauma.LuaCs.Events.IEventPluginInitialize: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginInitialize>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventPluginInitialize = {}

function CS.Barotrauma.LuaCs.Events.IEventPluginInitialize.Initialize() end

---@class Barotrauma.LuaCs.Events.IEventPluginLoadCompleted: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginLoadCompleted>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventPluginLoadCompleted = {}

function CS.Barotrauma.LuaCs.Events.IEventPluginLoadCompleted.OnLoadCompleted() end

---@class Barotrauma.LuaCs.Events.IEventPluginPreInitialize: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventPluginPreInitialize>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventPluginPreInitialize = {}

function CS.Barotrauma.LuaCs.Events.IEventPluginPreInitialize.PreInitPatching() end

---@class Barotrauma.LuaCs.Events.IEventAssemblyLoaded: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventAssemblyLoaded>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventAssemblyLoaded = {}

---@param assembly System.Reflection.Assembly
function CS.Barotrauma.LuaCs.Events.IEventAssemblyLoaded.OnAssemblyLoaded(assembly) end

---@class Barotrauma.LuaCs.Events.IEventAssemblyContextCreated: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventAssemblyContextCreated>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventAssemblyContextCreated = {}

---@param loaderService Barotrauma.LuaCs.IAssemblyLoaderService
function CS.Barotrauma.LuaCs.Events.IEventAssemblyContextCreated.OnAssemblyCreated(loaderService) end

---@class Barotrauma.LuaCs.Events.IEventAssemblyContextUnloading: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventAssemblyContextUnloading>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventAssemblyContextUnloading = {}

---@param loaderService System.WeakReference<Barotrauma.LuaCs.IAssemblyLoaderService>
function CS.Barotrauma.LuaCs.Events.IEventAssemblyContextUnloading.OnAssemblyUnloading(loaderService) end

---@class Barotrauma.LuaCs.Events.IEventAssemblyUnloading: Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventAssemblyUnloading>, Barotrauma.LuaCs.Events.IEvent
CS.Barotrauma.LuaCs.Events.IEventAssemblyUnloading = {}

---@param assembly System.Reflection.Assembly
function CS.Barotrauma.LuaCs.Events.IEventAssemblyUnloading.OnAssemblyUnloading(assembly) end

---@class Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase: System.Object, Barotrauma.LuaCs.Events.IEvent
---@field protected LuaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase.IsLuaRunner() end

---@class Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventModifyChatMessage, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventModifyChatMessage>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper = {}

---@nodiscard
---@param message Barotrauma.Networking.ChatMessage
---@param senderRadio Barotrauma.Items.Components.WifiComponent
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper.OnModifyMessagePredicate(message, senderRadio) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventAfflictionUpdate, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventAfflictionUpdate>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper = {}

---@param affliction Barotrauma.Affliction
---@param characterHealth Barotrauma.CharacterHealth
---@param targetLimb Barotrauma.Limb
---@param deltaTime System.Single
function CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper.OnAfflictionUpdate(affliction, characterHealth, targetLimb, deltaTime) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper = {}

---@param character Barotrauma.Character
---@param spawnPoint Barotrauma.WayPoint
---@param isPvPMode System.Boolean
function CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper.OnGiveCharacterJobItems(character, spawnPoint, isPvPMode) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventCharacterCreated, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterCreated>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper = {}

---@param character Barotrauma.Character
function CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper.OnCharacterCreated(character) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventHumanCPRSuccess, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventHumanCPRSuccess>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper = {}

---@param animController Barotrauma.HumanoidAnimController
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper.OnCharacterCPRSuccess(animController) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventHumanCPRFailed, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventHumanCPRFailed>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper = {}

---@param animController Barotrauma.HumanoidAnimController
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper.OnCharacterCPRFailed(animController) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventClientControlHusk, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventClientControlHusk>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper = {}

---@param client Barotrauma.Networking.Client
---@param husk Barotrauma.Character
function CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper.OnClientControlHusk(client, husk) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper = {}

---@param meleeWeapon Barotrauma.Items.Components.MeleeWeapon
---@param target FarseerPhysics.Dynamics.Body
function CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper.OnMeleeWeaponHandleImpact(meleeWeapon, target) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventServerLog, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventServerLog>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper = {}

---@param line System.String
---@param messageType Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper.OnServerLog(line, messageType) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventChatMessage, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventChatMessage>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper = {}

---@nodiscard
---@param messageText System.String
---@param sender Barotrauma.Networking.Client
---@param type Barotrauma.Networking.ChatMessageType
---@param message Barotrauma.Networking.ChatMessage
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper.OnChatMessage(messageText, sender, type, message) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventTryClientChangeName, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventTryClientChangeName>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper = {}

---@nodiscard
---@param client Barotrauma.Networking.Client
---@param newName System.String
---@param newJob Barotrauma.Identifier
---@param newTeam Barotrauma.CharacterTeamType
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper.OnTryClienChangeName(client, newName, newJob, newTeam) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventChangeFallDamage, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventChangeFallDamage>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper = {}

---@nodiscard
---@param impactDamage System.Single
---@param character Barotrauma.Character
---@param impactPos Microsoft.Xna.Framework.Vector2
---@param velocity Microsoft.Xna.Framework.Vector2
---@return System.Single | nil
function CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper.OnChangeFallDamage(impactDamage, character, impactPos, velocity) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventGapOxygenUpdate, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventGapOxygenUpdate>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper = {}

---@nodiscard
---@param gap Barotrauma.Gap
---@param hull1 Barotrauma.Hull
---@param hull2 Barotrauma.Hull
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper.OnGapOxygenUpdate(gap, hull1, hull2) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventCharacterApplyDamage, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterApplyDamage>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper = {}

---@nodiscard
---@param characterHealth Barotrauma.CharacterHealth
---@param attackResult Barotrauma.AttackResult
---@param hitLimb Barotrauma.Limb
---@param allowStacking System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper.OnCharacterApplyDamage(characterHealth, attackResult, hitLimb, allowStacking) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper = {}

---@nodiscard
---@param characterHealth Barotrauma.CharacterHealth
---@param limbHealth Barotrauma.CharacterHealth.LimbHealth
---@param newAffliction Barotrauma.Affliction
---@param allowStacking System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper.OnCharacterApplyAffliction(characterHealth, limbHealth, newAffliction, allowStacking) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventItemReadPropertyChange, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemReadPropertyChange>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper = {}

---@nodiscard
---@param item Barotrauma.Item
---@param property Barotrauma.SerializableProperty
---@param parentObject System.Object
---@param allowEditing System.Boolean
---@param sender Barotrauma.Networking.Client
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper.OnItemReadPropertyChange(item, property, parentObject, allowEditing, sender) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper = {}

---@nodiscard
---@param sender Barotrauma.Networking.Client
---@param recipient Barotrauma.Networking.Client
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper.OnCanUseVoiceRadio(sender, recipient) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper = {}

---@nodiscard
---@param sender Barotrauma.Networking.Client
---@param recipient Barotrauma.Networking.Client
---@return System.Single | nil
function CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper.OnChangeLocalVoiceRange(sender, recipient) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventItemDeconstructed, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemDeconstructed>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper = {}

---@nodiscard
---@param item Barotrauma.Item
---@param deconstructor Barotrauma.Items.Components.Deconstructor
---@param user Barotrauma.Character
---@param allowRemove System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper.OnItemDeconstructed(item, deconstructor, user, allowRemove) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper = {}

---@nodiscard
---@param wifiComponent Barotrauma.Items.Components.WifiComponent
---@param signal Barotrauma.Items.Components.Signal
---@param sentFromChat System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper.OnWifiSignalTransmitted(wifiComponent, signal, sentFromChat) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventCharacterDeath, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterDeath>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper = {}

---@param character Barotrauma.Character
---@param causeOfDeathAffliction Barotrauma.Affliction
---@param causeOfDeathType Barotrauma.CauseOfDeathType
function CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper.OnCharacterDeath(character, causeOfDeathAffliction, causeOfDeathType) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventKeyUpdate, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventKeyUpdate>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper = {}

---@param deltaTime System.Double
function CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper.OnKeyUpdate(deltaTime) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventRoundStarting, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventRoundStarting>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper.OnRoundStarting() end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventRoundStarted, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventRoundStarted>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper.OnRoundStart() end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventRoundEnded, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventRoundEnded>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper.OnRoundEnd() end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventMissionsEnded, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventMissionsEnded>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper = {}

---@param missions System.Collections.Generic.IReadOnlyList<Barotrauma.Mission>
function CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper.OnMissionsEnded(missions) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventUpdate, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventUpdate>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper = {}

---@param deltaTime System.Double
function CS.Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper.OnUpdate(deltaTime) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventDrawUpdate, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventDrawUpdate>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper = {}

---@param deltaTime System.Double
function CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper.OnDrawUpdate(deltaTime) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventSignalReceived, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventSignalReceived>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper = {}

---@param signal Barotrauma.Items.Components.Signal
---@param connection Barotrauma.Items.Components.Connection
function CS.Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper.OnSignalReceived(signal, connection) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventItemCreated, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemCreated>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper = {}

---@param item Barotrauma.Item
function CS.Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper.OnItemCreated(item) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventItemRemoved, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemRemoved>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper = {}

---@param item Barotrauma.Item
function CS.Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper.OnItemRemoved(item) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventItemUse, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemUse>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper = {}

---@nodiscard
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@param targetLimb Barotrauma.Limb
---@param useTarget Barotrauma.Entity
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper.OnItemUsed(item, user, targetLimb, useTarget) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventItemSecondaryUse, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventItemSecondaryUse>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper = {}

---@nodiscard
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper.OnItemSecondaryUsed(item, user) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventCharacterDamageLimb, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventCharacterDamageLimb>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper = {}

---@nodiscard
---@param character Barotrauma.Character
---@param worldPosition Microsoft.Xna.Framework.Vector2
---@param hitLimb Barotrauma.Limb
---@param afflictions System.Collections.Generic.IEnumerable<Barotrauma.Affliction>
---@param stun System.Single
---@param playSound System.Boolean
---@param attackImpulse Microsoft.Xna.Framework.Vector2
---@param attacker? Barotrauma.Character
---@param damageMultiplier? System.Single
---@param allowStacking? System.Boolean
---@param penetration? System.Single
---@param shouldImplode? System.Boolean
---@return Barotrauma.AttackResult | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper.OnCharacterDamageLimb(character, worldPosition, hitLimb, afflictions, stun, playSound, attackImpulse, attacker, damageMultiplier, allowStacking, penetration, shouldImplode) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventInventoryPutItem, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventInventoryPutItem>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper = {}

---@nodiscard
---@param inventory Barotrauma.Inventory
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@param i System.Int32
---@param removeItem System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper.OnInventoryPutItem(inventory, item, user, i, removeItem) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventInventoryItemSwap, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventInventoryItemSwap>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper = {}

---@nodiscard
---@param inventory Barotrauma.Inventory
---@param item Barotrauma.Item
---@param user Barotrauma.Character
---@param i System.Int32
---@param swapWholeStack System.Boolean
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper.OnInventoryItemSwap(inventory, item, user, i, swapWholeStack) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper = {}

---@nodiscard
---@param netMessage Barotrauma.Networking.IReadMessage
---@param clientPacketHeader Barotrauma.Networking.ClientPacketHeader
---@param sender Barotrauma.Networking.NetworkConnection
---@return System.Boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper.OnReceivedClientNetMessage(netMessage, clientPacketHeader, sender) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventClientConnected, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventClientConnected>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper = {}

---@param client Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper.OnClientConnected(client) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventClientDisconnected, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventClientDisconnected>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper = {}

---@param client Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper.OnClientDisconnected(client) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper.__new(luaFuncs) end

---@class Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper: Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase, Barotrauma.LuaCs.Events.IEvent, Barotrauma.LuaCs.Events.IEventJobsAssigned, Barotrauma.LuaCs.Events.IEvent<Barotrauma.LuaCs.Events.IEventJobsAssigned>
---@overload fun(luaFuncs: System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>): Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper = {}

---@param unassignedClients System.Collections.Generic.IReadOnlyList<Barotrauma.Networking.Client>
function CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper.OnJobsAssigned(unassignedClients) end

---@param luaFuncs System.Collections.Generic.IDictionary<System.String, fun(...: System.Object): System.Object>
---@return Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper
function CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper.__new(luaFuncs) end
