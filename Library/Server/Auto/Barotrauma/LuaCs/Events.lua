---@meta

--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Namespace: Barotrauma.LuaCs.Events

---@class CS.Barotrauma.LuaCs.Events.IEvent<T>
CS.Barotrauma.LuaCs.Events.IEvent = {}

---@class CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@field protected LuaFuncs table<string, fun(args: any[]): any>
CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase = {}

---@return boolean
function CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase.IsLuaRunner() end

---@class CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate>
CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate
function CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.GetLuaRunner(luaFunc) end

---@param affliction CS.Barotrauma.Affliction
---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.OnAfflictionUpdate(affliction, characterHealth, targetLimb, deltaTime) end

---@class CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper = {}

---@param affliction CS.Barotrauma.Affliction
---@param characterHealth CS.Barotrauma.CharacterHealth
---@param targetLimb CS.Barotrauma.Limb
---@param deltaTime number
function CS.Barotrauma.LuaCs.Events.IEventAfflictionUpdate.LuaWrapper.OnAfflictionUpdate(affliction, characterHealth, targetLimb, deltaTime) end

---@class CS.Barotrauma.LuaCs.Events.IEventAllPackageListChanged: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventAllPackageListChanged>
CS.Barotrauma.LuaCs.Events.IEventAllPackageListChanged = {}

---@param corePackages fun(): CS.Barotrauma.CorePackage
---@param regularPackages fun(): CS.Barotrauma.RegularPackage
function CS.Barotrauma.LuaCs.Events.IEventAllPackageListChanged.OnAllPackageListChanged(corePackages, regularPackages) end

---@class CS.Barotrauma.LuaCs.Events.IEventAssemblyContextCreated: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventAssemblyContextCreated>
CS.Barotrauma.LuaCs.Events.IEventAssemblyContextCreated = {}

---@param loaderService CS.Barotrauma.LuaCs.IAssemblyLoaderService
function CS.Barotrauma.LuaCs.Events.IEventAssemblyContextCreated.OnAssemblyCreated(loaderService) end

---@class CS.Barotrauma.LuaCs.Events.IEventAssemblyContextUnloading: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventAssemblyContextUnloading>
CS.Barotrauma.LuaCs.Events.IEventAssemblyContextUnloading = {}

---@param loaderService CS.System.WeakReference<CS.Barotrauma.LuaCs.IAssemblyLoaderService>
function CS.Barotrauma.LuaCs.Events.IEventAssemblyContextUnloading.OnAssemblyUnloading(loaderService) end

---@class CS.Barotrauma.LuaCs.Events.IEventAssemblyLoaded: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventAssemblyLoaded>
CS.Barotrauma.LuaCs.Events.IEventAssemblyLoaded = {}

---@param assembly CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.Events.IEventAssemblyLoaded.OnAssemblyLoaded(assembly) end

---@class CS.Barotrauma.LuaCs.Events.IEventAssemblyUnloading: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventAssemblyUnloading>
CS.Barotrauma.LuaCs.Events.IEventAssemblyUnloading = {}

---@param assembly CS.System.Reflection.Assembly
function CS.Barotrauma.LuaCs.Events.IEventAssemblyUnloading.OnAssemblyUnloading(assembly) end

---@class CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio>
CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio
function CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.GetLuaRunner(luaFunc) end

---@param sender CS.Barotrauma.Networking.Client
---@param recipient CS.Barotrauma.Networking.Client
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.OnCanUseVoiceRadio(sender, recipient) end

---@class CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper = {}

---@param sender CS.Barotrauma.Networking.Client
---@param recipient CS.Barotrauma.Networking.Client
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCanUseVoiceRadio.LuaWrapper.OnCanUseVoiceRadio(sender, recipient) end

---@class CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage>
CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage
function CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.GetLuaRunner(luaFunc) end

---@param impactDamage number
---@param character CS.Barotrauma.Character
---@param impactPos CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
---@return number | nil
function CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.OnChangeFallDamage(impactDamage, character, impactPos, velocity) end

---@class CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper = {}

---@param impactDamage number
---@param character CS.Barotrauma.Character
---@param impactPos CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
---@return number | nil
function CS.Barotrauma.LuaCs.Events.IEventChangeFallDamage.LuaWrapper.OnChangeFallDamage(impactDamage, character, impactPos, velocity) end

---@class CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange>
CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange
function CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.GetLuaRunner(luaFunc) end

---@param sender CS.Barotrauma.Networking.Client
---@param recipient CS.Barotrauma.Networking.Client
---@return number | nil
function CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.OnChangeLocalVoiceRange(sender, recipient) end

---@class CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper = {}

---@param sender CS.Barotrauma.Networking.Client
---@param recipient CS.Barotrauma.Networking.Client
---@return number | nil
function CS.Barotrauma.LuaCs.Events.IEventChangeLocalVoiceRange.LuaWrapper.OnChangeLocalVoiceRange(sender, recipient) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction>
CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.GetLuaRunner(luaFunc) end

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param limbHealth CS.Barotrauma.CharacterHealth.LimbHealth
---@param newAffliction CS.Barotrauma.Affliction
---@param allowStacking boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.OnCharacterApplyAffliction(characterHealth, limbHealth, newAffliction, allowStacking) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper = {}

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param limbHealth CS.Barotrauma.CharacterHealth.LimbHealth
---@param newAffliction CS.Barotrauma.Affliction
---@param allowStacking boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyAffliction.LuaWrapper.OnCharacterApplyAffliction(characterHealth, limbHealth, newAffliction, allowStacking) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage>
CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.GetLuaRunner(luaFunc) end

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param attackResult CS.Barotrauma.AttackResult
---@param hitLimb CS.Barotrauma.Limb
---@param allowStacking boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.OnCharacterApplyDamage(characterHealth, attackResult, hitLimb, allowStacking) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper = {}

---@param characterHealth CS.Barotrauma.CharacterHealth
---@param attackResult CS.Barotrauma.AttackResult
---@param hitLimb CS.Barotrauma.Limb
---@param allowStacking boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterApplyDamage.LuaWrapper.OnCharacterApplyDamage(characterHealth, attackResult, hitLimb, allowStacking) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterCreated: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventCharacterCreated>
CS.Barotrauma.LuaCs.Events.IEventCharacterCreated = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventCharacterCreated
function CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.GetLuaRunner(luaFunc) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.OnCharacterCreated(character) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper = {}

---@param character CS.Barotrauma.Character
function CS.Barotrauma.LuaCs.Events.IEventCharacterCreated.LuaWrapper.OnCharacterCreated(character) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb>
CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb
function CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.GetLuaRunner(luaFunc) end

---@param character CS.Barotrauma.Character
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param hitLimb CS.Barotrauma.Limb
---@param afflictions fun(): CS.Barotrauma.Affliction
---@param stun number
---@param playSound boolean
---@param attackImpulse CS.Microsoft.Xna.Framework.Vector2
---@param attacker CS.Barotrauma.Character
---@param damageMultiplier? number
---@param allowStacking? boolean
---@param penetration? number
---@param shouldImplode? boolean
---@return CS.Barotrauma.AttackResult | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.OnCharacterDamageLimb(character, worldPosition, hitLimb, afflictions, stun, playSound, attackImpulse, attacker, damageMultiplier, allowStacking, penetration, shouldImplode) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper = {}

---@param character CS.Barotrauma.Character
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param hitLimb CS.Barotrauma.Limb
---@param afflictions fun(): CS.Barotrauma.Affliction
---@param stun number
---@param playSound boolean
---@param attackImpulse CS.Microsoft.Xna.Framework.Vector2
---@param attacker CS.Barotrauma.Character
---@param damageMultiplier? number
---@param allowStacking? boolean
---@param penetration? number
---@param shouldImplode? boolean
---@return CS.Barotrauma.AttackResult | nil
function CS.Barotrauma.LuaCs.Events.IEventCharacterDamageLimb.LuaWrapper.OnCharacterDamageLimb(character, worldPosition, hitLimb, afflictions, stun, playSound, attackImpulse, attacker, damageMultiplier, allowStacking, penetration, shouldImplode) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterDeath: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventCharacterDeath>
CS.Barotrauma.LuaCs.Events.IEventCharacterDeath = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventCharacterDeath
function CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.GetLuaRunner(luaFunc) end

---@param character CS.Barotrauma.Character
---@param causeOfDeathAffliction CS.Barotrauma.Affliction
---@param causeOfDeathType CS.Barotrauma.CauseOfDeathType
function CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.OnCharacterDeath(character, causeOfDeathAffliction, causeOfDeathType) end

---@class CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper = {}

---@param character CS.Barotrauma.Character
---@param causeOfDeathAffliction CS.Barotrauma.Affliction
---@param causeOfDeathType CS.Barotrauma.CauseOfDeathType
function CS.Barotrauma.LuaCs.Events.IEventCharacterDeath.LuaWrapper.OnCharacterDeath(character, causeOfDeathAffliction, causeOfDeathType) end

---@class CS.Barotrauma.LuaCs.Events.IEventChatMessage: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventChatMessage>
CS.Barotrauma.LuaCs.Events.IEventChatMessage = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventChatMessage
function CS.Barotrauma.LuaCs.Events.IEventChatMessage.GetLuaRunner(luaFunc) end

---@param messageText string
---@param sender CS.Barotrauma.Networking.Client
---@param type CS.Barotrauma.Networking.ChatMessageType
---@param message CS.Barotrauma.Networking.ChatMessage
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventChatMessage.OnChatMessage(messageText, sender, type, message) end

---@class CS.Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper = {}

---@param messageText string
---@param sender CS.Barotrauma.Networking.Client
---@param type CS.Barotrauma.Networking.ChatMessageType
---@param message CS.Barotrauma.Networking.ChatMessage
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventChatMessage.LuaWrapper.OnChatMessage(messageText, sender, type, message) end

---@class CS.Barotrauma.LuaCs.Events.IEventClientConnected: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventClientConnected>
CS.Barotrauma.LuaCs.Events.IEventClientConnected = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventClientConnected
function CS.Barotrauma.LuaCs.Events.IEventClientConnected.GetLuaRunner(luaFunc) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventClientConnected.OnClientConnected(client) end

---@class CS.Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper = {}

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventClientConnected.LuaWrapper.OnClientConnected(client) end

---@class CS.Barotrauma.LuaCs.Events.IEventClientControlHusk: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventClientControlHusk>
CS.Barotrauma.LuaCs.Events.IEventClientControlHusk = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventClientControlHusk
function CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.GetLuaRunner(luaFunc) end

---@param client CS.Barotrauma.Networking.Client
---@param husk CS.Barotrauma.Character
function CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.OnClientControlHusk(client, husk) end

---@class CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper = {}

---@param client CS.Barotrauma.Networking.Client
---@param husk CS.Barotrauma.Character
function CS.Barotrauma.LuaCs.Events.IEventClientControlHusk.LuaWrapper.OnClientControlHusk(client, husk) end

---@class CS.Barotrauma.LuaCs.Events.IEventClientDisconnected: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventClientDisconnected>
CS.Barotrauma.LuaCs.Events.IEventClientDisconnected = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventClientDisconnected
function CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.GetLuaRunner(luaFunc) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.OnClientDisconnected(client) end

---@class CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper = {}

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventClientDisconnected.LuaWrapper.OnClientDisconnected(client) end

---@class CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived>
CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived
function CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.GetLuaRunner(luaFunc) end

---@param netMessage CS.Barotrauma.Networking.IReadMessage
---@param clientPacketHeader CS.Barotrauma.Networking.ClientPacketHeader
---@param sender CS.Barotrauma.Networking.NetworkConnection
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.OnReceivedClientNetMessage(netMessage, clientPacketHeader, sender) end

---@class CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper = {}

---@param netMessage CS.Barotrauma.Networking.IReadMessage
---@param clientPacketHeader CS.Barotrauma.Networking.ClientPacketHeader
---@param sender CS.Barotrauma.Networking.NetworkConnection
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventClientRawNetMessageReceived.LuaWrapper.OnReceivedClientNetMessage(netMessage, clientPacketHeader, sender) end

---@class CS.Barotrauma.LuaCs.Events.IEventDrawUpdate: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventDrawUpdate>
CS.Barotrauma.LuaCs.Events.IEventDrawUpdate = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventDrawUpdate
function CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.GetLuaRunner(luaFunc) end

---@param deltaTime number
function CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.OnDrawUpdate(deltaTime) end

---@class CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper = {}

---@param deltaTime number
function CS.Barotrauma.LuaCs.Events.IEventDrawUpdate.LuaWrapper.OnDrawUpdate(deltaTime) end

---@class CS.Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged>
CS.Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged = {}

---@param package CS.Barotrauma.CorePackage
---@param regularPackages fun(): CS.Barotrauma.RegularPackage
function CS.Barotrauma.LuaCs.Events.IEventEnabledPackageListChanged.OnEnabledPackageListChanged(package, regularPackages) end

---@class CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate>
CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate
function CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.GetLuaRunner(luaFunc) end

---@param gap CS.Barotrauma.Gap
---@param hull1 CS.Barotrauma.Hull
---@param hull2 CS.Barotrauma.Hull
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.OnGapOxygenUpdate(gap, hull1, hull2) end

---@class CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper = {}

---@param gap CS.Barotrauma.Gap
---@param hull1 CS.Barotrauma.Hull
---@param hull2 CS.Barotrauma.Hull
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventGapOxygenUpdate.LuaWrapper.OnGapOxygenUpdate(gap, hull1, hull2) end

---@class CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems>
CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems
function CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.GetLuaRunner(luaFunc) end

---@param character CS.Barotrauma.Character
---@param spawnPoint CS.Barotrauma.WayPoint
---@param isPvPMode boolean
function CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.OnGiveCharacterJobItems(character, spawnPoint, isPvPMode) end

---@class CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper = {}

---@param character CS.Barotrauma.Character
---@param spawnPoint CS.Barotrauma.WayPoint
---@param isPvPMode boolean
function CS.Barotrauma.LuaCs.Events.IEventGiveCharacterJobItems.LuaWrapper.OnGiveCharacterJobItems(character, spawnPoint, isPvPMode) end

---@class CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed>
CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.GetLuaRunner(luaFunc) end

---@param animController CS.Barotrauma.HumanoidAnimController
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.OnCharacterCPRFailed(animController) end

---@class CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper = {}

---@param animController CS.Barotrauma.HumanoidAnimController
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRFailed.LuaWrapper.OnCharacterCPRFailed(animController) end

---@class CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess>
CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.GetLuaRunner(luaFunc) end

---@param animController CS.Barotrauma.HumanoidAnimController
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.OnCharacterCPRSuccess(animController) end

---@class CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper = {}

---@param animController CS.Barotrauma.HumanoidAnimController
function CS.Barotrauma.LuaCs.Events.IEventHumanCPRSuccess.LuaWrapper.OnCharacterCPRSuccess(animController) end

---@class CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap>
CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap
function CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.GetLuaRunner(luaFunc) end

---@param inventory CS.Barotrauma.Inventory
---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param i integer
---@param swapWholeStack boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.OnInventoryItemSwap(inventory, item, user, i, swapWholeStack) end

---@class CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper = {}

---@param inventory CS.Barotrauma.Inventory
---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param i integer
---@param swapWholeStack boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventInventoryItemSwap.LuaWrapper.OnInventoryItemSwap(inventory, item, user, i, swapWholeStack) end

---@class CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem>
CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem
function CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.GetLuaRunner(luaFunc) end

---@param inventory CS.Barotrauma.Inventory
---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param i integer
---@param removeItem boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.OnInventoryPutItem(inventory, item, user, i, removeItem) end

---@class CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper = {}

---@param inventory CS.Barotrauma.Inventory
---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param i integer
---@param removeItem boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventInventoryPutItem.LuaWrapper.OnInventoryPutItem(inventory, item, user, i, removeItem) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemCreated: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventItemCreated>
CS.Barotrauma.LuaCs.Events.IEventItemCreated = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventItemCreated
function CS.Barotrauma.LuaCs.Events.IEventItemCreated.GetLuaRunner(luaFunc) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.Events.IEventItemCreated.OnItemCreated(item) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper = {}

---@param item CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.Events.IEventItemCreated.LuaWrapper.OnItemCreated(item) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed>
CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed
function CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.GetLuaRunner(luaFunc) end

---@param item CS.Barotrauma.Item
---@param deconstructor CS.Barotrauma.Items.Components.Deconstructor
---@param user CS.Barotrauma.Character
---@param allowRemove boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.OnItemDeconstructed(item, deconstructor, user, allowRemove) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper = {}

---@param item CS.Barotrauma.Item
---@param deconstructor CS.Barotrauma.Items.Components.Deconstructor
---@param user CS.Barotrauma.Character
---@param allowRemove boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemDeconstructed.LuaWrapper.OnItemDeconstructed(item, deconstructor, user, allowRemove) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange>
CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange
function CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.GetLuaRunner(luaFunc) end

---@param item CS.Barotrauma.Item
---@param property CS.Barotrauma.SerializableProperty
---@param parentObject any
---@param allowEditing boolean
---@param sender CS.Barotrauma.Networking.Client
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.OnItemReadPropertyChange(item, property, parentObject, allowEditing, sender) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper = {}

---@param item CS.Barotrauma.Item
---@param property CS.Barotrauma.SerializableProperty
---@param parentObject any
---@param allowEditing boolean
---@param sender CS.Barotrauma.Networking.Client
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemReadPropertyChange.LuaWrapper.OnItemReadPropertyChange(item, property, parentObject, allowEditing, sender) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemRemoved: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventItemRemoved>
CS.Barotrauma.LuaCs.Events.IEventItemRemoved = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventItemRemoved
function CS.Barotrauma.LuaCs.Events.IEventItemRemoved.GetLuaRunner(luaFunc) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.Events.IEventItemRemoved.OnItemRemoved(item) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper = {}

---@param item CS.Barotrauma.Item
function CS.Barotrauma.LuaCs.Events.IEventItemRemoved.LuaWrapper.OnItemRemoved(item) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse>
CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse
function CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.GetLuaRunner(luaFunc) end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.OnItemSecondaryUsed(item, user) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper = {}

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemSecondaryUse.LuaWrapper.OnItemSecondaryUsed(item, user) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemUse: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventItemUse>
CS.Barotrauma.LuaCs.Events.IEventItemUse = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventItemUse
function CS.Barotrauma.LuaCs.Events.IEventItemUse.GetLuaRunner(luaFunc) end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.Entity
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemUse.OnItemUsed(item, user, targetLimb, useTarget) end

---@class CS.Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper = {}

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.Entity
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventItemUse.LuaWrapper.OnItemUsed(item, user, targetLimb, useTarget) end

---@class CS.Barotrauma.LuaCs.Events.IEventJobsAssigned: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventJobsAssigned>
CS.Barotrauma.LuaCs.Events.IEventJobsAssigned = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventJobsAssigned
function CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.GetLuaRunner(luaFunc) end

---@param unassignedClients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.OnJobsAssigned(unassignedClients) end

---@class CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper = {}

---@param unassignedClients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Events.IEventJobsAssigned.LuaWrapper.OnJobsAssigned(unassignedClients) end

---@class CS.Barotrauma.LuaCs.Events.IEventKeyUpdate: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventKeyUpdate>
CS.Barotrauma.LuaCs.Events.IEventKeyUpdate = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventKeyUpdate
function CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.GetLuaRunner(luaFunc) end

---@param deltaTime number
function CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.OnKeyUpdate(deltaTime) end

---@class CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper = {}

---@param deltaTime number
function CS.Barotrauma.LuaCs.Events.IEventKeyUpdate.LuaWrapper.OnKeyUpdate(deltaTime) end

---@class CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact>
CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact
function CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.GetLuaRunner(luaFunc) end

---@param meleeWeapon CS.Barotrauma.Items.Components.MeleeWeapon
---@param target CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.OnMeleeWeaponHandleImpact(meleeWeapon, target) end

---@class CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper = {}

---@param meleeWeapon CS.Barotrauma.Items.Components.MeleeWeapon
---@param target CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.LuaCs.Events.IEventMeleeWeaponHandleImpact.LuaWrapper.OnMeleeWeaponHandleImpact(meleeWeapon, target) end

---@class CS.Barotrauma.LuaCs.Events.IEventMissionsEnded: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventMissionsEnded>
CS.Barotrauma.LuaCs.Events.IEventMissionsEnded = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventMissionsEnded
function CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.GetLuaRunner(luaFunc) end

---@param missions fun(): CS.Barotrauma.Mission
function CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.OnMissionsEnded(missions) end

---@class CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper = {}

---@param missions fun(): CS.Barotrauma.Mission
function CS.Barotrauma.LuaCs.Events.IEventMissionsEnded.LuaWrapper.OnMissionsEnded(missions) end

---@class CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage>
CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage
function CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.GetLuaRunner(luaFunc) end

---@param message CS.Barotrauma.Networking.ChatMessage
---@param senderRadio CS.Barotrauma.Items.Components.WifiComponent
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.OnModifyMessagePredicate(message, senderRadio) end

---@class CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper = {}

---@param message CS.Barotrauma.Networking.ChatMessage
---@param senderRadio CS.Barotrauma.Items.Components.WifiComponent
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventModifyChatMessage.LuaWrapper.OnModifyMessagePredicate(message, senderRadio) end

---@class CS.Barotrauma.LuaCs.Events.IEventPluginInitialize: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventPluginInitialize>
CS.Barotrauma.LuaCs.Events.IEventPluginInitialize = {}

function CS.Barotrauma.LuaCs.Events.IEventPluginInitialize.Initialize() end

---@class CS.Barotrauma.LuaCs.Events.IEventPluginLoadCompleted: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventPluginLoadCompleted>
CS.Barotrauma.LuaCs.Events.IEventPluginLoadCompleted = {}

function CS.Barotrauma.LuaCs.Events.IEventPluginLoadCompleted.OnLoadCompleted() end

---@class CS.Barotrauma.LuaCs.Events.IEventPluginPreInitialize: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventPluginPreInitialize>
CS.Barotrauma.LuaCs.Events.IEventPluginPreInitialize = {}

function CS.Barotrauma.LuaCs.Events.IEventPluginPreInitialize.PreInitPatching() end

---@class CS.Barotrauma.LuaCs.Events.IEventReloadAllPackages: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventReloadAllPackages>
CS.Barotrauma.LuaCs.Events.IEventReloadAllPackages = {}

function CS.Barotrauma.LuaCs.Events.IEventReloadAllPackages.OnReloadAllPackages() end

---@class CS.Barotrauma.LuaCs.Events.IEventRoundEnded: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventRoundEnded>
CS.Barotrauma.LuaCs.Events.IEventRoundEnded = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventRoundEnded
function CS.Barotrauma.LuaCs.Events.IEventRoundEnded.GetLuaRunner(luaFunc) end

function CS.Barotrauma.LuaCs.Events.IEventRoundEnded.OnRoundEnd() end

---@class CS.Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundEnded.LuaWrapper.OnRoundEnd() end

---@class CS.Barotrauma.LuaCs.Events.IEventRoundStarted: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventRoundStarted>
CS.Barotrauma.LuaCs.Events.IEventRoundStarted = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventRoundStarted
function CS.Barotrauma.LuaCs.Events.IEventRoundStarted.GetLuaRunner(luaFunc) end

function CS.Barotrauma.LuaCs.Events.IEventRoundStarted.OnRoundStart() end

---@class CS.Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundStarted.LuaWrapper.OnRoundStart() end

---@class CS.Barotrauma.LuaCs.Events.IEventRoundStarting: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventRoundStarting>
CS.Barotrauma.LuaCs.Events.IEventRoundStarting = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventRoundStarting
function CS.Barotrauma.LuaCs.Events.IEventRoundStarting.GetLuaRunner(luaFunc) end

function CS.Barotrauma.LuaCs.Events.IEventRoundStarting.OnRoundStarting() end

---@class CS.Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper = {}

function CS.Barotrauma.LuaCs.Events.IEventRoundStarting.LuaWrapper.OnRoundStarting() end

---@class CS.Barotrauma.LuaCs.Events.IEventScreenSelected: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventScreenSelected>
CS.Barotrauma.LuaCs.Events.IEventScreenSelected = {}

---@param screen CS.Barotrauma.Screen
function CS.Barotrauma.LuaCs.Events.IEventScreenSelected.OnScreenSelected(screen) end

---@class CS.Barotrauma.LuaCs.Events.IEventServerLog: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventServerLog>
CS.Barotrauma.LuaCs.Events.IEventServerLog = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventServerLog
function CS.Barotrauma.LuaCs.Events.IEventServerLog.GetLuaRunner(luaFunc) end

---@param line string
---@param messageType CS.Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCs.Events.IEventServerLog.OnServerLog(line, messageType) end

---@class CS.Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper = {}

---@param line string
---@param messageType CS.Barotrauma.Networking.ServerLog.MessageType
function CS.Barotrauma.LuaCs.Events.IEventServerLog.LuaWrapper.OnServerLog(line, messageType) end

---@class CS.Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime>
CS.Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime = {}

---@generic T
---@param generic0 userdata
---@param configInstance T
function CS.Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime.OnSettingInstanceCreated(generic0, configInstance) end

---@generic T
---@param generic0 userdata
---@param configInstance T
function CS.Barotrauma.LuaCs.Events.IEventSettingInstanceLifetime.OnSettingInstanceDisposed(generic0, configInstance) end

---@class CS.Barotrauma.LuaCs.Events.IEventSignalReceived: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventSignalReceived>
CS.Barotrauma.LuaCs.Events.IEventSignalReceived = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventSignalReceived
function CS.Barotrauma.LuaCs.Events.IEventSignalReceived.GetLuaRunner(luaFunc) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.LuaCs.Events.IEventSignalReceived.OnSignalReceived(signal, connection) end

---@class CS.Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.LuaCs.Events.IEventSignalReceived.LuaWrapper.OnSignalReceived(signal, connection) end

---@class CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName>
CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName
function CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.GetLuaRunner(luaFunc) end

---@param client CS.Barotrauma.Networking.Client
---@param newName string
---@param newJob CS.Barotrauma.Identifier
---@param newTeam CS.Barotrauma.CharacterTeamType
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.OnTryClienChangeName(client, newName, newJob, newTeam) end

---@class CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper = {}

---@param client CS.Barotrauma.Networking.Client
---@param newName string
---@param newJob CS.Barotrauma.Identifier
---@param newTeam CS.Barotrauma.CharacterTeamType
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventTryClientChangeName.LuaWrapper.OnTryClienChangeName(client, newName, newJob, newTeam) end

---@class CS.Barotrauma.LuaCs.Events.IEventUpdate: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventUpdate>
CS.Barotrauma.LuaCs.Events.IEventUpdate = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventUpdate
function CS.Barotrauma.LuaCs.Events.IEventUpdate.GetLuaRunner(luaFunc) end

---@param fixedDeltaTime number
function CS.Barotrauma.LuaCs.Events.IEventUpdate.OnUpdate(fixedDeltaTime) end

---@class CS.Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper = {}

---@param deltaTime number
function CS.Barotrauma.LuaCs.Events.IEventUpdate.LuaWrapper.OnUpdate(deltaTime) end

---@class CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted: CS.Barotrauma.LuaCs.Events.IEvent<CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted>
CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted = {}

---@private
---@param luaFunc table<string, fun(args: any[]): any>
---@return CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted
function CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.GetLuaRunner(luaFunc) end

---@param wifiComponent CS.Barotrauma.Items.Components.WifiComponent
---@param signal CS.Barotrauma.Items.Components.Signal
---@param sentFromChat boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.OnWifiSignalTransmitted(wifiComponent, signal, sentFromChat) end

---@class CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper: CS.Barotrauma.LuaCs.Events.IEvent.LuaWrapperBase
---@overload fun(luaFuncs: table<string, fun(args: any[]): any>): CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper
CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper = {}

---@param wifiComponent CS.Barotrauma.Items.Components.WifiComponent
---@param signal CS.Barotrauma.Items.Components.Signal
---@param sentFromChat boolean
---@return boolean | nil
function CS.Barotrauma.LuaCs.Events.IEventWifiSignalTransmitted.LuaWrapper.OnWifiSignalTransmitted(wifiComponent, signal, sentFromChat) end
