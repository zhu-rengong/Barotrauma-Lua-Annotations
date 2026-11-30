---@meta

--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.Items.Components

---@class CS.Barotrauma.Items.Components.AbilityDeconstructedItem: CS.Barotrauma.Abilities.AbilityObject
---@field Character CS.Barotrauma.Character
---@field Item CS.Barotrauma.Item
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character): CS.Barotrauma.Items.Components.AbilityDeconstructedItem
CS.Barotrauma.Items.Components.AbilityDeconstructedItem = {}

---@class CS.Barotrauma.Items.Components.AbilityItemContainer: CS.Barotrauma.Abilities.AbilityObject
---@field Item CS.Barotrauma.Item
---@overload fun(item: CS.Barotrauma.Item): CS.Barotrauma.Items.Components.AbilityItemContainer
CS.Barotrauma.Items.Components.AbilityItemContainer = {}

---@class CS.Barotrauma.Items.Components.AbilityItemCreationMultiplier: CS.Barotrauma.Abilities.AbilityObject
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field Value number
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, itemAmountMultiplier: number): CS.Barotrauma.Items.Components.AbilityItemCreationMultiplier
CS.Barotrauma.Items.Components.AbilityItemCreationMultiplier = {}

---@class CS.Barotrauma.Items.Components.AbilityItemDeconstructedInventory: CS.Barotrauma.Abilities.AbilityObject
---@field Item CS.Barotrauma.Item
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, item: CS.Barotrauma.Item): CS.Barotrauma.Items.Components.AbilityItemDeconstructedInventory
CS.Barotrauma.Items.Components.AbilityItemDeconstructedInventory = {}

---@class CS.Barotrauma.Items.Components.AbilityItemPickingTime: CS.Barotrauma.Abilities.AbilityObject
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field Value number
---@overload fun(pickingTime: number, itemPrefab: CS.Barotrauma.ItemPrefab): CS.Barotrauma.Items.Components.AbilityItemPickingTime
CS.Barotrauma.Items.Components.AbilityItemPickingTime = {}

---@class CS.Barotrauma.Items.Components.AbilityRangedWeapon: CS.Barotrauma.Abilities.AbilityObject
---@field Item CS.Barotrauma.Item
---@overload fun(item: CS.Barotrauma.Item): CS.Barotrauma.Items.Components.AbilityRangedWeapon
CS.Barotrauma.Items.Components.AbilityRangedWeapon = {}

---@class CS.Barotrauma.Items.Components.AbilityRepairable: CS.Barotrauma.Abilities.AbilityObject
---@field Item CS.Barotrauma.Item
---@overload fun(item: CS.Barotrauma.Item): CS.Barotrauma.Items.Components.AbilityRepairable
CS.Barotrauma.Items.Components.AbilityRepairable = {}

---@class CS.Barotrauma.Items.Components.AdderComponent: CS.Barotrauma.Items.Components.ArithmeticComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.AdderComponent
CS.Barotrauma.Items.Components.AdderComponent = {}

---@protected
---@param signal1 number
---@param signal2 number
---@return number
function CS.Barotrauma.Items.Components.AdderComponent.Calculate(signal1, signal2) end

---@class CS.Barotrauma.Items.Components.AndComponent: CS.Barotrauma.Items.Components.BooleanOperatorComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.AndComponent
CS.Barotrauma.Items.Components.AndComponent = {}

---@protected
---@param numTrueInputs integer
---@return boolean
function CS.Barotrauma.Items.Components.AndComponent.GetOutput(numTrueInputs) end

---@class CS.Barotrauma.Items.Components.ArithmeticComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field ClampMax number
---@field ClampMin number
---@field TimeFrame number
---@field protected receivedSignal number[]
---@field protected signalSender CS.Barotrauma.Character[]
---@field protected timeFrame number
---@field protected timeSinceReceived number[]
CS.Barotrauma.Items.Components.ArithmeticComponent = {}

---@protected
---@param signal1 number
---@param signal2 number
---@return number
function CS.Barotrauma.Items.Components.ArithmeticComponent.Calculate(signal1, signal2) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ArithmeticComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ArithmeticComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.BooleanOperatorComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field FalseOutput string
---@field MaxOutputLength integer
---@field Output string
---@field TimeFrame number
---@field protected falseOutput string
---@field private maxOutputLength integer
---@field protected output string
---@field protected signalSender CS.Barotrauma.Character[]
---@field protected timeFrame number
---@field protected timeSinceReceived number[]
CS.Barotrauma.Items.Components.BooleanOperatorComponent = {}

---@protected
---@param numTrueInputs integer
---@return boolean
function CS.Barotrauma.Items.Components.BooleanOperatorComponent.GetOutput(numTrueInputs) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.BooleanOperatorComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.BooleanOperatorComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.ButtonTerminal: CS.Barotrauma.Items.Components.ItemComponent
---@field private ActivatingItemPrefabs fun(): CS.Barotrauma.ItemPrefab
---@field ActivatingItems string
---@field private Container CS.Barotrauma.Items.Components.ItemContainer
---@field private IsActivated boolean
---@field Signals string[]
---@field private buttonSignalDefinitions fun(): string
---@field private requiredSignalCount integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ButtonTerminal
CS.Barotrauma.Items.Components.ButtonTerminal = {}

---@private
function CS.Barotrauma.Items.Components.ButtonTerminal.LoadActivatingItems() end

---@private
function CS.Barotrauma.Items.Components.ButtonTerminal.LoadSignals() end

function CS.Barotrauma.Items.Components.ButtonTerminal.OnItemLoaded() end

function CS.Barotrauma.Items.Components.ButtonTerminal.Reset() end

---@private
---@param signalIndex integer
---@param sender CS.Barotrauma.Character
---@param ignoreState? boolean
---@param overrideSignal string
---@return boolean
function CS.Barotrauma.Items.Components.ButtonTerminal.SendSignal(signalIndex, sender, ignoreState, overrideSignal) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.ButtonTerminal.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ButtonTerminal.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ButtonTerminal.Update(deltaTime, cam) end

---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return boolean
function CS.Barotrauma.Items.Components.ButtonTerminal.ValidateEventData(data) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ButtonTerminal.Write(msg, extraData) end

---@class CS.Barotrauma.Items.Components.ButtonTerminal.EventData
---@field SignalIndex integer
---@overload fun(signalIndex: integer): CS.Barotrauma.Items.Components.ButtonTerminal.EventData
CS.Barotrauma.Items.Components.ButtonTerminal.EventData = {}

---@class CS.Barotrauma.Items.Components.CircuitBox: CS.Barotrauma.Items.Components.ItemComponent
---@field ComponentContainer CS.Barotrauma.Items.Components.ItemContainer
---@field DisallowSellingItemsFromContainer boolean
---@field DontTransferInventoryBetweenSubs boolean
---@field IsActive boolean
---@field IsFull boolean
---@field Locked boolean
---@field WireContainer CS.Barotrauma.Items.Components.ItemContainer
---@field Components CS.Barotrauma.CircuitBoxComponent[]
---@field InputOutputNodes CS.Barotrauma.CircuitBoxInputOutputNode[]
---@field Inputs CS.Barotrauma.CircuitBoxInputConnection[]
---@field Labels CS.Barotrauma.CircuitBoxLabelNode[]
---@field Outputs CS.Barotrauma.CircuitBoxOutputConnection[]
--- Works the same way as the Locked property, but isn't persistent.
---@field TemporarilyLocked boolean
---@field Wires CS.Barotrauma.CircuitBoxWire[]
---@field containers CS.Barotrauma.Items.Components.ItemContainer[]
--- We want to load the components after the map has loaded since we need to link up the components to their items and pretty much all items have higher ID than the circuit box.
---@field private delayedElementToLoad CS.Barotrauma.Option<CS.Barotrauma.ContentXElement>
--- If the server needs to initialize the circuit box to the clients instead of the clients loading it from the save file.
---@field private needsServerInitialization boolean
---@field private ComponentContainerIndex integer
---@field UnrealiableOpcodes fun(): CS.Barotrauma.CircuitBoxOpcode
---@field private WireContainerIndex integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.CircuitBox
CS.Barotrauma.Items.Components.CircuitBox = {}

---@private
---@param id integer
---@param prefab CS.Barotrauma.ItemPrefab
---@param usedResource CS.Barotrauma.ItemPrefab
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param user CS.Barotrauma.Character
---@param onItemSpawned fun(obj: CS.Barotrauma.Item)
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.AddComponentInternal(id, prefab, usedResource, pos, user, onItemSpawned) end

---@private
---@param id integer
---@param backingItem CS.Barotrauma.Item
---@param usedResource CS.Barotrauma.ItemPrefab
---@param pos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.AddComponentInternalUnsafe(id, backingItem, usedResource, pos) end

---@private
---@param id integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param header CS.Barotrauma.NetLimitedString
---@param body CS.Barotrauma.NetLimitedString
function CS.Barotrauma.Items.Components.CircuitBox.AddLabelInternal(id, color, pos, header, body) end

---@private
---@param id integer
---@param prefab CS.Barotrauma.ItemPrefab
---@param backingItem CS.Barotrauma.Option<CS.Barotrauma.Item>
---@param one CS.Barotrauma.CircuitBoxConnection
---@param two CS.Barotrauma.CircuitBoxConnection
function CS.Barotrauma.Items.Components.CircuitBox.AddWireDirect(id, prefab, backingItem, one, two) end

---@private
function CS.Barotrauma.Items.Components.CircuitBox.BroadcastSelectionStatus() end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.CanItemBeAccessed(item) end

---@private
---@param characterId integer
function CS.Barotrauma.Items.Components.CircuitBox.ClearAllSelectionsInternal(characterId) end

---@private
---@param characterId integer
---@param nodes fun(): CS.Barotrauma.CircuitBoxSelectable
function CS.Barotrauma.Items.Components.CircuitBox.ClearSelectionFor(characterId, nodes) end

---@param original CS.Barotrauma.Items.Components.CircuitBox
---@param clonedContainedItems table<integer, CS.Barotrauma.Item>
function CS.Barotrauma.Items.Components.CircuitBox.CloneFrom(original, clonedContainedItems) end

---@param one CS.Barotrauma.CircuitBoxConnection
---@param two CS.Barotrauma.CircuitBoxConnection
---@param onCreated fun(obj: CS.Barotrauma.Items.Components.CircuitBox.CreatedWire)
---@param selectedWirePrefab CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.Connect(one, two, onCreated, selectedWirePrefab) end

--- Creates an event that overrides the state of the circuit box for all clients. This is only required if the circuit box is loaded from the players inventory in multiplayer.
function CS.Barotrauma.Items.Components.CircuitBox.CreateInitializationEvent() end

---@param ids fun(): integer
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.CircuitBox.CreateRefundItemsForUsedResources(ids, character) end

---@param data CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Items.Components.CircuitBox.CreateServerEvent(data) end

---@private
---@param one CS.Barotrauma.CircuitBoxConnection
---@param two CS.Barotrauma.CircuitBoxConnection
---@param wireId integer
---@param it CS.Barotrauma.Item
---@overload fun(one: CS.Barotrauma.CircuitBoxConnection, two: CS.Barotrauma.CircuitBoxConnection, prefab: CS.Barotrauma.ItemPrefab, wireId: integer, onItemSpawned: (fun(obj: CS.Barotrauma.Item)))
function CS.Barotrauma.Items.Components.CircuitBox.CreateWireWithItem(one, two, wireId, it) end

---@private
---@param one CS.Barotrauma.CircuitBoxConnection
---@param two CS.Barotrauma.CircuitBoxConnection
---@param id integer
---@param prefab CS.Barotrauma.ItemPrefab
function CS.Barotrauma.Items.Components.CircuitBox.CreateWireWithoutItem(one, two, id, prefab) end

---@param itemId integer
---@param componentIndex integer
---@return CS.Barotrauma.Option<CS.Barotrauma.Items.Components.CircuitBox>
function CS.Barotrauma.Items.Components.CircuitBox.FindCircuitBox(itemId, componentIndex) end

---@param connectionName CS.Barotrauma.Identifier
---@return CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxConnection>
---@overload fun(connection: CS.Barotrauma.Items.Components.Connection): CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxConnection>
function CS.Barotrauma.Items.Components.CircuitBox.FindInputOutputConnection(connectionName) end

---@param prefab CS.Barotrauma.ItemPrefab
---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.Option<CS.Barotrauma.Item>
---@overload fun(prefab: CS.Barotrauma.ItemPrefab, playerItems: CS.Barotrauma.Item[]): CS.Barotrauma.Option<CS.Barotrauma.Item>
function CS.Barotrauma.Items.Components.CircuitBox.GetApplicableResourcePlayerHas(prefab, character) end

---@private
---@param index integer
---@return CS.Barotrauma.Items.Components.ItemContainer
function CS.Barotrauma.Items.Components.CircuitBox.GetContainerOrNull(index) end

---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.Items.Components.CircuitBox.GetSortedCircuitBoxItemsFromPlayer(character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsCircuitBoxSelected(character) end

---@private
---@param conn CS.Barotrauma.CircuitBoxConnection
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsExternalConnection(conn) end

---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsInGame() end

---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsLocked() end

---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.IsRoundRunning() end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.CircuitBox.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param loadElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.CircuitBox.LoadFromXML(loadElement) end

--- When in multiplayer and the circuit box are loaded from the player inventory, We only load the components from XML on the server side since only the server has access to CharacterCampaignData and then send a network event syncing the loaded properties. But circuit box properties are too complex to sync using the existing syncing logic, so we instead send the state using CircuitBoxInitializeStateFromServerEvent.
function CS.Barotrauma.Items.Components.CircuitBox.MarkServerRequiredInitialization() end

---@private
---@param ids fun(): integer
---@param ios fun(): CS.Barotrauma.CircuitBoxInputOutputNode.Type
---@param labels fun(): integer
---@param moveAmount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.MoveNodesInternal(ids, ios, labels, moveAmount) end

---@param c CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.CircuitBox.OnDeselected(c) end

function CS.Barotrauma.Items.Components.CircuitBox.OnInventoryChanged() end

function CS.Barotrauma.Items.Components.CircuitBox.OnMapLoaded() end

function CS.Barotrauma.Items.Components.CircuitBox.OnViewUpdateProjSpecific() end

---@private
---@param opcode CS.Barotrauma.CircuitBoxOpcode
---@param data CS.Barotrauma.INetSerializableStruct
---@return CS.System.ValueTuple<CS.Barotrauma.Networking.IWriteMessage, CS.Barotrauma.Networking.DeliveryMethod>
function CS.Barotrauma.Items.Components.CircuitBox.PrepareToSend(opcode, data) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.CircuitBox.ReceiveSignal(signal, connection) end

---@private
---@param data CS.Barotrauma.NetCircuitBoxCursorInfo
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.RelayCursorState(data, sender) end

---@private
---@param ids fun(): integer
function CS.Barotrauma.Items.Components.CircuitBox.RemoveComponentInternal(ids) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.CircuitBox.RemoveItem(item) end

---@private
---@param ids fun(): integer
function CS.Barotrauma.Items.Components.CircuitBox.RemoveLabelInternal(ids) end

---@param wireItem CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.CircuitBox.RemoveWire(wireItem) end

---@private
---@param wire CS.Barotrauma.CircuitBoxWire
function CS.Barotrauma.Items.Components.CircuitBox.RemoveWireCollectionUnsafe(wire) end

---@private
---@param ids fun(): integer
function CS.Barotrauma.Items.Components.CircuitBox.RemoveWireInternal(ids) end

---@private
---@param type CS.Barotrauma.CircuitBoxInputOutputNode.Type
---@param overrides table<string, string>
function CS.Barotrauma.Items.Components.CircuitBox.RenameConnectionLabelsInternal(type, overrides) end

---@private
---@param id integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param header CS.Barotrauma.NetLimitedString
---@param body CS.Barotrauma.NetLimitedString
function CS.Barotrauma.Items.Components.CircuitBox.RenameLabelInternal(id, color, header, body) end

---@private
---@param id integer
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.ResizeLabelInternal(id, pos, size) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.CircuitBox.Save(parentElement) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.Select(character) end

---@private
---@param ids fun(): integer
---@param characterId integer
---@param overwrite boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectComponentsInternal(ids, characterId, overwrite) end

---@private
---@param io fun(): CS.Barotrauma.CircuitBoxInputOutputNode.Type
---@param characterId integer
---@param overwrite boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectInputOutputInternal(io, characterId, overwrite) end

---@private
---@param ids fun(): integer
---@param characterId integer
---@param overwrite boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectLabelsInternal(ids, characterId, overwrite) end

---@private
---@param ids fun(): integer
---@param characterId integer
---@param overwrite boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectWiresInternal(ids, characterId, overwrite) end

---@param opcode CS.Barotrauma.CircuitBoxOpcode
---@param data CS.Barotrauma.INetSerializableStruct
---@param predicate fun(arg: CS.Barotrauma.Networking.Client): boolean
function CS.Barotrauma.Items.Components.CircuitBox.SendToAll(opcode, data, predicate) end

---@param opcode CS.Barotrauma.CircuitBoxOpcode
---@param data CS.Barotrauma.INetSerializableStruct
---@param targetClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.SendToClient(opcode, data, targetClient) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.CircuitBox.ServerEventWrite(msg, c, extraData) end

---@param data CS.Barotrauma.INetSerializableStruct
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.ServerRead(data, c) end

---@param prefab CS.Barotrauma.ItemPrefab
---@param user CS.Barotrauma.Character
---@param container CS.Barotrauma.Items.Components.ItemContainer
---@param onSpawned fun(obj: CS.Barotrauma.Item)
function CS.Barotrauma.Items.Components.CircuitBox.SpawnItem(prefab, user, container, onSpawned) end

---@private
---@param message string
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CircuitBox.ThrowError(message, c) end

---@private
function CS.Barotrauma.Items.Components.CircuitBox.TryInitializeNodes() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.CircuitBox.Update(deltaTime, cam) end

---@private
---@param nodeIds table<integer, CS.Barotrauma.Option<integer>>
---@param wireIds table<integer, CS.Barotrauma.Option<integer>>
---@param inputOutputs table<CS.Barotrauma.CircuitBoxInputOutputNode.Type, CS.Barotrauma.Option<integer>>
---@param labels table<integer, CS.Barotrauma.Option<integer>>
function CS.Barotrauma.Items.Components.CircuitBox.UpdateSelections(nodeIds, wireIds, inputOutputs, labels) end

---@private
---@param one CS.Barotrauma.CircuitBoxConnection
---@param two CS.Barotrauma.CircuitBoxConnection
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.VerifyConnection(one, two) end

---@class CS.Barotrauma.Items.Components.CircuitBox.CreatedWire
---@field End CS.Barotrauma.CircuitBoxConnectorIdentifier
---@field ID integer
---@field Item CS.Barotrauma.Option<CS.Barotrauma.Item>
---@field Start CS.Barotrauma.CircuitBoxConnectorIdentifier
---@overload fun(Start: CS.Barotrauma.CircuitBoxConnectorIdentifier, End: CS.Barotrauma.CircuitBoxConnectorIdentifier, Item: CS.Barotrauma.Option<CS.Barotrauma.Item>, ID: integer): CS.Barotrauma.Items.Components.CircuitBox.CreatedWire
CS.Barotrauma.Items.Components.CircuitBox.CreatedWire = {}

---@class CS.Barotrauma.Items.Components.ColorComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field UseHSV boolean
---@field private output string
---@field protected receivedSignal number[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ColorComponent
CS.Barotrauma.Items.Components.ColorComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ColorComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ColorComponent.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.ColorComponent.UpdateOutput() end

---@class CS.Barotrauma.Items.Components.ConcatComponent: CS.Barotrauma.Items.Components.StringComponent
---@field MaxOutputLength integer
---@field Separator string
---@field private maxOutputLength integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ConcatComponent
CS.Barotrauma.Items.Components.ConcatComponent = {}

---@protected
---@param signal1 string
---@param signal2 string
---@return string
function CS.Barotrauma.Items.Components.ConcatComponent.Calculate(signal1, signal2) end

---@class CS.Barotrauma.Items.Components.Connection
---@field ConnectionPanel CS.Barotrauma.Items.Components.ConnectionPanel
--- Display name ignoring DisplayNameOverride
---@field DefaultDisplayName CS.Barotrauma.LocalizedString
---@field DisplayName CS.Barotrauma.LocalizedString
---@field IsPower boolean
---@field Item CS.Barotrauma.Item
---@field LastReceivedSignal CS.Barotrauma.Items.Components.Signal
---@field LastSentSignal CS.Barotrauma.Items.Components.Signal
---@field Recipients CS.Barotrauma.Items.Components.Connection[]
---@field Wires fun(): CS.Barotrauma.Items.Components.Wire
--- Circuit box input and output connections that are linked to this connection.
---@field CircuitBoxConnections CS.Barotrauma.CircuitBoxConnection[]
---@field DisplayNameOverride CS.Barotrauma.LocalizedString
---@field DisplayOrder integer
---@field Effects CS.Barotrauma.StatusEffect[]
---@field Grid CS.Barotrauma.Items.Components.GridInfo
---@field IsOutput boolean
---@field LoadedWires CS.System.ValueTuple<integer, integer | nil>[]
---@field MaxPlayerConnectableWires integer
---@field MaxWires integer
---@field Name string
---@field Priority CS.Barotrauma.Items.Components.PowerPriority
---@field private _displayName CS.Barotrauma.LocalizedString
---@field private enumeratingWires boolean
---@field private item CS.Barotrauma.Item
---@field private recipients CS.Barotrauma.Items.Components.Connection[]
---@field private recipientsDirty boolean
---@field private removedWires fun(): CS.Barotrauma.Items.Components.Wire
---@field private wires fun(): CS.Barotrauma.Items.Components.Wire
---@field private DefaultMaxWires integer
---@overload fun(element: CS.Barotrauma.ContentXElement, connectionIndex: integer, connectionPanel: CS.Barotrauma.Items.Components.ConnectionPanel, idRemap: CS.Barotrauma.IdRemap, isItemSwap: boolean): CS.Barotrauma.Items.Components.Connection
CS.Barotrauma.Items.Components.Connection = {}

function CS.Barotrauma.Items.Components.Connection.ClearConnections() end

---@param wire CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.ConnectWire(wire) end

---@param wire CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.DisconnectWire(wire) end

---@param it CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.FindWireByItem(it) end

function CS.Barotrauma.Items.Components.Connection.InitializeFromLoaded() end

--- Checks if the the connection is connected to a wire or a circuit box connection
---@return boolean
function CS.Barotrauma.Items.Components.Connection.IsConnectedToSomething() end

---@private
function CS.Barotrauma.Items.Components.Connection.RefreshRecipients() end

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Connection.Save(parentElement) end

---@param signal CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.Items.Components.Connection.SendSignal(signal) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param conn CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Connection.SendSignalIntoConnection(signal, conn) end

function CS.Barotrauma.Items.Components.Connection.SetRecipientsDirty() end

---@return string
function CS.Barotrauma.Items.Components.Connection.ToString() end

---@param wire CS.Barotrauma.Items.Components.Wire
---@return boolean
function CS.Barotrauma.Items.Components.Connection.TryAddLink(wire) end

---@return boolean
function CS.Barotrauma.Items.Components.Connection.WireSlotsAvailable() end

---@class CS.Barotrauma.Items.Components.ConnectionPanel: CS.Barotrauma.Items.Components.ItemComponent
--- Allows rewiring the connection panel despite rewiring being disabled on a server
---@field AlwaysAllowRewiring boolean
---@field IsActive boolean
---@field Locked boolean
--- Non-persistent way to lock connection panels just for the current round (the changes won't be saved in the the submarine/outpost file).
---@field TemporarilyLocked boolean
---@field User CS.Barotrauma.Character
---@field Connections CS.Barotrauma.Items.Components.Connection[]
--- Wires that have been disconnected from the panel, but not removed completely (visible at the bottom of the connection panel).
---@field DisconnectedWires fun(): CS.Barotrauma.Items.Components.Wire
--- Used to lock connection panels in outposts. Affects the value returned by TemporarilyLocked
---@field TemporarilyLockedInNonPlayerOutpost boolean
---@field private disconnectedWireIds integer[]
---@field private linksInitialized boolean
---@field private temporarilyLocked boolean
---@field private user CS.Barotrauma.Character
---@field private MaxConnectionCount integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ConnectionPanel
CS.Barotrauma.Items.Components.ConnectionPanel = {}

---@return boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.CanRewire() end

--- Check if the character manages to succesfully rewire the panel, and if not, apply OnFailure effects
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.CheckCharacterSuccess(character) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ConnectionPanel.ClientEventWrite(msg, extraData) end

--- Returns all wires connected to this connection panel, and also the wires that have been disconnected but not removed completely (visible at the bottom of the connection panel).
---@return fun(): CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.ConnectionPanel.GetAllWires() end

function CS.Barotrauma.Items.Components.ConnectionPanel.InitializeLinks() end

---@param element CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.Load(element, usePrefabValues, idRemap, isItemSwap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.ConnectionPanel.MoveConnectedWires(amount) end

function CS.Barotrauma.Items.Components.ConnectionPanel.OnItemLoaded() end

function CS.Barotrauma.Items.Components.ConnectionPanel.OnMapLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ConnectionPanel.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.ConnectionPanel.RemoveComponentSpecific() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.ConnectionPanel.Save(parentElement) end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.Select(picker) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.ConnectionPanel.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ConnectionPanel.ServerEventWrite(msg, c, extraData) end

---@protected
function CS.Barotrauma.Items.Components.ConnectionPanel.ShallowRemoveComponentSpecific() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ConnectionPanel.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ConnectionPanel.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.Use(deltaTime, character) end

--- Base class for signal components that can select between input/output connections (e.g. multiplexer and demultiplexer components)
---@class CS.Barotrauma.Items.Components.ConnectionSelectorComponent: CS.Barotrauma.Items.Components.ItemComponent
--- Name of the input connection that moves the selected connection.
---@field protected InputNameMoveInput string
--- Name of the input connection that sets the selected connection.
---@field protected InputNameSetConnection string
---@field SelectedConnection integer
---@field SkipEmptyConnections boolean
---@field WrapAround boolean
---@field private connectionCount integer
---@field private lastSentConnectionIndex integer
---@field protected selectedConnectionIndex integer
---@field protected selectedConnectionIndexStr string
---@field protected selectedConnectionName string
---@field private sendStateCoroutine CS.Barotrauma.CoroutineHandle
---@field private sendStateTimer number
CS.Barotrauma.Items.Components.ConnectionSelectorComponent = {}

---@protected
---@param connectionIndex integer
---@return string
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.GetConnectionName(connectionIndex) end

---@protected
---@return fun(): CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.GetConnections() end

function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.OnItemLoaded() end

---@private
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.OnStateChanged() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.ReceiveSignal(signal, connection) end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.SendStateAfterDelay() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.ServerEventWrite(msg, c, extraData) end

---@class CS.Barotrauma.Items.Components.Controller: CS.Barotrauma.Items.Components.ItemComponent
---@field AllowAiming boolean
---@field AllowPuttingInOtherCharacters boolean
---@field AllowSelectingWhenSelectedByBot boolean
---@field AllowSelectingWhenSelectedByOther boolean
---@field CanBeSelectedByCharacters boolean
---@field ControlCharacterPose boolean
---@field Direction CS.Barotrauma.Direction
---@field DrawUserBehind boolean
---@field FalseOutput string
---@field ForceUserToStayAttached boolean
---@field HideAllItemComponentHUDs boolean
---@field HideHUD boolean
---@field IsSecondaryItem boolean
---@field IsToggle boolean
---@field KickOutCharacterMsg string
---@field LimbPositions fun(): CS.Barotrauma.Items.Components.LimbPos
---@field NonInteractableWhenFlippedX boolean
---@field NonInteractableWhenFlippedY boolean
---@field Output string
--- Permanent id that can be used to identify the controller between save and loads.
---@field PermanentSaveId integer
---@field PutOtherCharacterMsg string
---@field RequirePower boolean
---@field SelectingKicksCharacterOut boolean
---@field SpawnItemOnSelected CS.Barotrauma.Identifier
---@field State boolean
---@field UsableIn CS.Barotrauma.Items.Components.Controller.UseEnvironment
---@field User CS.Barotrauma.Character
---@field UserInCorrectPosition boolean
---@field UserPos CS.Microsoft.Xna.Framework.Vector2
---@field private cam CS.Barotrauma.Camera
---@field private containerToSpawnOnSelectedItem CS.Barotrauma.Items.Components.ItemContainer
---@field private dir CS.Barotrauma.Direction
---@field private falseOutput string
---@field private focusTarget CS.Barotrauma.Item
--- Hack for allowing characters to interact with a loader to get inside a boarding pod. Doing that simply by autointeracting with the contained pod is difficult, because interacting with the loader selects it _after_ the Select method of the pod is called by the autointeract logic, and the character only goes inside the pod if it's the selected item.
---@field private forceSelectNextFrame boolean
---@field private lastUsed number
---@field private limbPositions CS.Barotrauma.Items.Components.LimbPos[]
---@field private output string
---@field private spawnItemOnSelectedPrefab CS.Barotrauma.ItemPrefab
--- Item spawned by spawnItemOnSelectedPrefab
---@field private spawnedItemOnSelected CS.Barotrauma.Item
---@field private state boolean
---@field private targetRotation number
---@field private teleportStartPosition CS.Microsoft.Xna.Framework.Vector2
---@field private teleportTransition number
---@field private user CS.Barotrauma.Character
---@field private userCanInteractCheckTimer number
---@field private userPos CS.Microsoft.Xna.Framework.Vector2
--- Used to determine how fast the character is teleported to the item when they first select the controller. Only relevant for ForceUserToStayAttached
---@field private TeleportTransitionSpeed number
---@field private UserCanInteractCheckInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Controller
CS.Barotrauma.Items.Components.Controller = {}

--- Can another character put the selected character inside this one?
---@private
---@param character CS.Barotrauma.Character
---@param showMessage? boolean
---@return boolean
function CS.Barotrauma.Items.Components.Controller.CanPutSelectedCharacterInside(character, showMessage) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Controller.CancelUsing(character) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Controller.CheckSpawnItem() end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Controller.CheckUserCanInteract() end

---@private
function CS.Barotrauma.Items.Components.Controller.FlipLimbPositions() end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Controller.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Controller.FlipY(relativeToSub) end

---@return CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Controller.GetFocusTarget() end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Controller.HasAccess(character) end

---@param character CS.Barotrauma.Character
---@param addMessage boolean
---@param msg CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.Items.Components.Controller.HasRequiredItems(character, addMessage, msg) end

--- "Attached user" sticks to this item. Can be used for things such as clown crates and boarding pods.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Controller.IsAttachedUser(character) end

---@return boolean
function CS.Barotrauma.Items.Components.Controller.IsOutOfPower() end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Controller.IsSpawnContainerFull() end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Controller.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Controller.LoadLimbPositions(element) end

function CS.Barotrauma.Items.Components.Controller.OnItemLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Controller.Pick(picker) end

function CS.Barotrauma.Items.Components.Controller.Reset() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Controller.Save(parentElement) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Controller.SaveLimbPositions(element) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Controller.SecondaryUse(deltaTime, character) end

---@param activator CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Controller.Select(activator) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Controller.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Controller.Update(deltaTime, cam) end

---@param deltaTime number
---@param activator CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Controller.Use(deltaTime, activator) end

---@enum CS.Barotrauma.Items.Components.Controller.UseEnvironment
CS.Barotrauma.Items.Components.Controller.UseEnvironment = {
    Air = 0,
    Water = 1,
    Both = 2,
}

---@class CS.Barotrauma.Items.Components.CustomInterface: CS.Barotrauma.Items.Components.ItemComponent
---@field ElementStates string
---@field GetKeyBinds fun(): CS.Barotrauma.InputType
---@field IsEnabled boolean
---@field Labels string
---@field ShowInsufficientPowerWarning boolean
---@field Signals string
---@field private customInterfaceElementList CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement[]
---@field private elementStates boolean[]
---@field private labels string[]
---@field private signals string[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.CustomInterface
CS.Barotrauma.Items.Components.CustomInterface = {}

---@private
---@param btnElement CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param user CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.CustomInterface.ButtonClicked(btnElement, user) end

function CS.Barotrauma.Items.Components.CustomInterface.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.CustomInterface.ReceiveSignal(signal, connection) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.CustomInterface.Save(parentElement) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.CustomInterface.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.CustomInterface.ServerEventWrite(msg, c, extraData) end

---@private
---@param element CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
function CS.Barotrauma.Items.Components.CustomInterface.SetPropertyValueToSignal(element) end

---@private
---@param element CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
function CS.Barotrauma.Items.Components.CustomInterface.SetSignalToPropertyValue(element) end

---@private
---@param textElement CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param text string
function CS.Barotrauma.Items.Components.CustomInterface.TextChanged(textElement, text) end

---@private
---@param tickBoxElement CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param state boolean
function CS.Barotrauma.Items.Components.CustomInterface.TickBoxToggled(tickBoxElement, state) end

---@private
---@param s string
---@return boolean
---@return number
function CS.Barotrauma.Items.Components.CustomInterface.TryParseFloatInvariantCulture(s) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.CustomInterface.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.CustomInterface.UpdateBroken(deltaTime, cam) end

---@private
---@param newLabels string[]
function CS.Barotrauma.Items.Components.CustomInterface.UpdateLabels(newLabels) end

---@private
---@param newSignals string[]
function CS.Barotrauma.Items.Components.CustomInterface.UpdateSignals(newSignals) end

---@private
---@param numberInputElement CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param value integer
---@overload fun(numberInputElement: CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement, value: number)
function CS.Barotrauma.Items.Components.CustomInterface.ValueChanged(numberInputElement, value) end

---@class CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@field GetValueInterval number
---@field HasPropertyName boolean
---@field InputType CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption
---@field KeyBind CS.Barotrauma.InputType | nil
---@field Label string
---@field MaxTextLength integer
---@field Name string
---@field NumberInputDecimalPlaces integer
---@field NumberInputMax string
---@field NumberInputMin string
---@field NumberInputStep string
---@field NumberType CS.Barotrauma.NumberType | nil
---@field PropertyName CS.Barotrauma.Identifier
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field ShouldSetProperty boolean
---@field Signal string
---@field TargetItemComponent CS.Barotrauma.Identifier
---@field TargetOnlyParentProperty boolean
---@field Connection CS.Barotrauma.Items.Components.Connection
---@field ConnectionName string
---@field ContinuousSignal boolean
---@field GetValueTimer number
---@field State boolean
---@field StatusEffects CS.Barotrauma.StatusEffect[]
---@field DefaultNumberInputDecimalPlaces integer
---@field DefaultNumberInputMax string
---@field DefaultNumberInputMin string
---@field DefaultNumberInputStep string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement, parent: CS.Barotrauma.Items.Components.CustomInterface, inputType: CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption): CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement = {}

---@enum CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption
CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement.InputTypeOption = {
    Number = 0,
    Text = 1,
    Button = 2,
    TickBox = 3,
}

---@class CS.Barotrauma.Items.Components.CustomInterface.EventData
---@field BtnElement CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@field User CS.Barotrauma.Character
---@overload fun(btnElement: CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement, user: CS.Barotrauma.Character): CS.Barotrauma.Items.Components.CustomInterface.EventData
CS.Barotrauma.Items.Components.CustomInterface.EventData = {}

---@class CS.Barotrauma.Items.Components.Deconstructor: CS.Barotrauma.Items.Components.Powered
---@field DeconstructItemsSimultaneously boolean
---@field DeconstructionSpeed number
---@field InputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field OutputContainer CS.Barotrauma.Items.Components.ItemContainer
--- Desconstructor rely on setting LastActiveTime to make the item deteriorate during deconstructing.
---@field ShouldCauseDeterioration boolean
--- Should the output items left in the deconstructor be automatically moved to the main sub at the end of the round if the deconstructor is not in the main sub?
---@field RelocateOutputToMainSub boolean
---@field private inputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private outputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private progressState number
---@field private progressTimer number
---@field private user CS.Barotrauma.Character
---@field private userDeconstructorSpeedMultiplier number
---@field private TinkeringSpeedIncrease number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Deconstructor
CS.Barotrauma.Items.Components.Deconstructor = {}

---@private
---@param targetItem CS.Barotrauma.Item
---@param type CS.Barotrauma.ActionType
---@param deltaTime number
function CS.Barotrauma.Items.Components.Deconstructor.ApplyDeconstructionStatusEffects(targetItem, type, deltaTime) end

---@private
---@param checkRequiredOtherItems? boolean
---@return fun(): CS.System.ValueTuple<CS.Barotrauma.Item, CS.Barotrauma.DeconstructItem>
function CS.Barotrauma.Items.Components.Deconstructor.GetAvailableOutputs(checkRequiredOtherItems) end

--- Move items towards the last slot in the inventory if there's free slots
---@private
function CS.Barotrauma.Items.Components.Deconstructor.MoveInputQueue() end

function CS.Barotrauma.Items.Components.Deconstructor.OnItemLoaded() end

---@private
---@param targetItem CS.Barotrauma.Item
---@param inputItems fun(): CS.Barotrauma.Item
---@param validDeconstructItems CS.Barotrauma.DeconstructItem[]
---@param allowRemove? boolean
function CS.Barotrauma.Items.Components.Deconstructor.ProcessItem(targetItem, inputItems, validDeconstructItems, allowRemove) end

---@private
function CS.Barotrauma.Items.Components.Deconstructor.PutItemsToLinkedContainer() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Deconstructor.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Deconstructor.ServerEventWrite(msg, c, extraData) end

---@param active boolean
---@param user CS.Barotrauma.Character
---@param createNetworkEvent? boolean
function CS.Barotrauma.Items.Components.Deconstructor.SetActive(active, user, createNetworkEvent) end

---@private
---@param spawnedItem CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Deconstructor.TryMoveItemToOutputContainers(spawnedItem) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Deconstructor.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.DelayComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field Delay number
---@field ResetWhenDifferentSignalReceived boolean
---@field ResetWhenSignalReceived boolean
---@field private delay number
---@field private delayTicks integer
---@field private prevQueuedSignal CS.Barotrauma.Items.Components.DelayComponent.DelayedSignal
---@field private signalQueue fun(): CS.Barotrauma.Items.Components.DelayComponent.DelayedSignal
---@field private signalQueueSize integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.DelayComponent
CS.Barotrauma.Items.Components.DelayComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.DelayComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.DelayComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.DelayComponent.DelayedSignal
---@field SendDuration integer
---@field SendTimer integer
---@field Signal CS.Barotrauma.Items.Components.Signal
---@overload fun(signal: CS.Barotrauma.Items.Components.Signal, sendTimer: integer): CS.Barotrauma.Items.Components.DelayComponent.DelayedSignal
CS.Barotrauma.Items.Components.DelayComponent.DelayedSignal = {}

--- A component with one input and multiple outputs. Can be used to choose which output the signal should be passed to.
---@class CS.Barotrauma.Items.Components.DemultiplexerComponent: CS.Barotrauma.Items.Components.ConnectionSelectorComponent
---@field protected InputNameMoveInput string
---@field protected InputNameSetConnection string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.DemultiplexerComponent
CS.Barotrauma.Items.Components.DemultiplexerComponent = {}

---@protected
---@param connectionIndex integer
---@return string
function CS.Barotrauma.Items.Components.DemultiplexerComponent.GetConnectionName(connectionIndex) end

---@protected
---@return fun(): CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.DemultiplexerComponent.GetConnections() end

function CS.Barotrauma.Items.Components.DemultiplexerComponent.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.DemultiplexerComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.DemultiplexerComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.DivideComponent: CS.Barotrauma.Items.Components.ArithmeticComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.DivideComponent
CS.Barotrauma.Items.Components.DivideComponent = {}

---@protected
---@param signal1 number
---@param signal2 number
---@return number
function CS.Barotrauma.Items.Components.DivideComponent.Calculate(signal1, signal2) end

---@class CS.Barotrauma.Items.Components.DockingPort: CS.Barotrauma.Items.Components.ItemComponent
---@field AnotherPortInProximity boolean
---@field ApplyEffectsOnDocking boolean
---@field AtEndExit boolean
--- Can be used by status effects
---@field AtStartExit boolean
---@field DistanceTolerance CS.Microsoft.Xna.Framework.Vector2
---@field Docked boolean
---@field DockedDistance number
---@field DockingDir integer
---@field DockingTarget CS.Barotrauma.Items.Components.DockingPort
---@field Door CS.Barotrauma.Items.Components.Door
---@field ForceDockingDirection CS.Barotrauma.Items.Components.DockingPort.DirectionType
---@field IsHorizontal boolean
---@field IsLocked boolean
---@field List fun(): CS.Barotrauma.Items.Components.DockingPort
---@field MainDockingPort boolean
---@field WasDocked boolean
---@field private allowOutpostAutoDocking CS.Barotrauma.Items.Components.DockingPort.AllowOutpostAutoDocking
---@field private bodies CS.FarseerPhysics.Dynamics.Body[]
---@field private docked boolean
---@field private dockingCooldown number
---@field private dockingState number
---@field private doorBody CS.FarseerPhysics.Dynamics.Body
---@field private forceLockTimer number
---@field private gap CS.Barotrauma.Gap
---@field private hulls CS.Barotrauma.Hull[]
---@field private initialized boolean
---@field private joint CS.FarseerPhysics.Dynamics.Joints.Joint
---@field private obstructedWayPointsDisabled boolean
---@field private outpostAutoDockingPromptShown boolean
---@field private outsideBlocker CS.FarseerPhysics.Dynamics.Fixture
---@field private overlaySprite CS.Barotrauma.Sprite
---@field private ForceLockDelay number
---@field private list CS.Barotrauma.Items.Components.DockingPort[]
--- Automatically cleared after docking -> no need to unregister
---@field OnDocked CS.EventFacade<fun()>
--- Automatically cleared after undocking -> no need to unregister
---@field OnUnDocked CS.EventFacade<fun()>
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.DockingPort
CS.Barotrauma.Items.Components.DockingPort = {}

---@private
function CS.Barotrauma.Items.Components.DockingPort.AttemptDock() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.ConnectWireBetweenPorts() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.CreateDoorBody() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.CreateHulls() end

---@private
---@param useWeldJoint boolean
function CS.Barotrauma.Items.Components.DockingPort.CreateJoint(useWeldJoint) end

---@param target CS.Barotrauma.Items.Components.DockingPort
function CS.Barotrauma.Items.Components.DockingPort.Dock(target) end

---@private
---@return CS.Barotrauma.Items.Components.DockingPort
function CS.Barotrauma.Items.Components.DockingPort.FindAdjacentPort() end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.DockingPort.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.DockingPort.FlipY(relativeToSub) end

---@param dockingTarget CS.Barotrauma.Items.Components.DockingPort
---@return integer
function CS.Barotrauma.Items.Components.DockingPort.GetDir(dockingTarget) end

--- Offset from this port to the port it's docked to when fully docked. The ports aren't at the same position when docked, but kept DockedDistance (scaled) apart by the joint between the subs.
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.DockingPort.GetDockedOffset() end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.DockingPort.GetDockedOffsetFromThisPort() end

---@private
---@return integer
function CS.Barotrauma.Items.Components.DockingPort.GetForcedDockingDir() end

--- The world position subPort's submarine needs to be at to be docked to targetPort from below, with the ports kept DockedDistance apart. Works before docking, unlike Submarine).
---@param subPort CS.Barotrauma.Items.Components.DockingPort
---@param targetPort CS.Barotrauma.Items.Components.DockingPort
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.DockingPort.GetSubPositionForDockingFromBelow(subPort, targetPort) end

---@private
function CS.Barotrauma.Items.Components.DockingPort.InitializeLinks() end

---@private
function CS.Barotrauma.Items.Components.DockingPort.LinkHullsToGaps() end

---@param isNetworkMessage boolean
---@param applyEffects? boolean
---@param moveSubs? boolean
function CS.Barotrauma.Items.Components.DockingPort.Lock(isNetworkMessage, applyEffects, moveSubs) end

function CS.Barotrauma.Items.Components.DockingPort.OnMapLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.DockingPort.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.DockingPort.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.DockingPort.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.DockingPort.ServerEventWrite(msg, c, extraData) end

---@param applyEffects? boolean
function CS.Barotrauma.Items.Components.DockingPort.Undock(applyEffects) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.DockingPort.Update(deltaTime, cam) end

---@enum CS.Barotrauma.Items.Components.DockingPort.AllowOutpostAutoDocking
CS.Barotrauma.Items.Components.DockingPort.AllowOutpostAutoDocking = {
    Ask = 0,
    Yes = 1,
    No = 2,
}

---@enum CS.Barotrauma.Items.Components.DockingPort.DirectionType
CS.Barotrauma.Items.Components.DockingPort.DirectionType = {
    None = 0,
    Top = 1,
    Bottom = 2,
    Left = 3,
    Right = 4,
}

---@class CS.Barotrauma.Items.Components.Door: CS.Barotrauma.Items.Components.Pickable
---@field Body CS.Barotrauma.PhysicsBody
---@field BotsShouldKeepOpen boolean
---@field CanBeTraversed boolean
---@field ClosingSpeed number
---@field DoorList fun(): CS.Barotrauma.Items.Components.Door
---@field HasIntegratedButtons boolean
---@field HasWindow boolean
---@field Impassable boolean
---@field IsBroken boolean
---@field IsClosed boolean
---@field IsConvexHullHorizontal boolean
---@field IsFullyClosed boolean
---@field IsFullyOpen boolean
---@field IsHorizontal boolean
---@field IsJammed boolean
---@field IsOpen boolean
---@field IsStuck boolean
---@field LinkedGap CS.Barotrauma.Gap
---@field OpenState number
---@field OpeningSpeed number
---@field PredictedState boolean | nil
---@field private RepairThreshold number
--- Can be used by status effects to tell the door to open (setting IsOpen directly would make it immediately fully open)
---@field ShouldBeOpen boolean
---@field Stuck number
---@field ToggleCoolDown number
---@field ToggleWhenClicked boolean
---@field UseBetweenOutpostModules boolean
---@field Window CS.Microsoft.Xna.Framework.Rectangle
---@field CanBeWelded boolean
---@field OutsideSubmarineFixture CS.FarseerPhysics.Dynamics.Fixture
---@field private accessDeniedTxt CS.Barotrauma.LocalizedString
---@field private autoOrientGap boolean
---@field private brokenSprite CS.Barotrauma.Sprite
---@field private cannotOpenText CS.Barotrauma.LocalizedString
---@field private characterPosErrorShown fun(): CS.Barotrauma.Character
---@field private damageSoundCooldown number
---@field private doorRect CS.Microsoft.Xna.Framework.Rectangle
---@field private doorSprite CS.Barotrauma.Sprite
---@field private fadeBrokenSprite boolean
---@field private isBroken boolean
---@field private isJammed boolean
---@field private isOpen boolean
---@field private isStuck boolean
---@field private itemPosErrorShown boolean
---@field private lastBrokenTime number
---@field private lastOpenState number
---@field private lastUser CS.Barotrauma.Character
---@field private linkedGap CS.Barotrauma.Gap
---@field private openState number
---@field private resetPredictionTimer number
---@field private scaleBrokenSprite boolean
---@field private stuck number
---@field private toggleCooldownTimer number
---@field private weldedSprite CS.Barotrauma.Sprite
---@field private StuckReductionOnOpen number
---@field private doorList fun(): CS.Barotrauma.Items.Components.Door
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Door
CS.Barotrauma.Items.Components.Door = {}

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Door.CheckSubmarinesInDoorWay() end

---@private
function CS.Barotrauma.Items.Components.Door.DisableBody() end

---@private
function CS.Barotrauma.Items.Components.Door.EnableBody() end

---@private
function CS.Barotrauma.Items.Components.Door.GetLinkedGap() end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Door.HasAccess(character) end

---@param character CS.Barotrauma.Character
---@param addMessage boolean
---@param msg CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.Items.Components.Door.HasRequiredItems(character, addMessage, msg) end

--- Is the given position inside the vertical bounds of the window, and roughly on the door horizontally? Or the other way around if the door opens horizontally.
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param maxPerpendicularDistance? number
---@return boolean
function CS.Barotrauma.Items.Components.Door.IsPositionOnWindow(position, maxPerpendicularDistance) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.Door.Move(amount, ignoreContacts) end

---@param repairTool CS.Barotrauma.Items.Components.RepairTool
---@param user CS.Barotrauma.Character
---@param hitPosition CS.Microsoft.Xna.Framework.Vector2
---@param damage number
---@param deltaTime number
---@param degreeOfSuccess number
---@param targetBody CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Items.Components.Door.OnDamageRepairTool(repairTool, user, hitPosition, damage, deltaTime, degreeOfSuccess, targetBody) end

function CS.Barotrauma.Items.Components.Door.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Door.OnMapLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Door.OnPicked(picker) end

function CS.Barotrauma.Items.Components.Door.OnScaleChanged() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Door.Pick(picker) end

---@private
---@param c CS.Barotrauma.Character
---@param body CS.Barotrauma.PhysicsBody
---@param dir integer
---@param doorRectSimPos CS.Microsoft.Xna.Framework.Vector2
---@param doorRectSimSize CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Door.PushBodyOutOfDoorway(c, body, dir, doorRectSimPos, doorRectSimSize) end

---@private
function CS.Barotrauma.Items.Components.Door.PushCharactersAway() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Door.ReceiveSignal(signal, connection) end

function CS.Barotrauma.Items.Components.Door.RefreshLinkedGap() end

---@protected
function CS.Barotrauma.Items.Components.Door.RemoveComponentSpecific() end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Door.Select(character) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Door.ServerEventWrite(msg, c, extraData) end

---@param isDisabled boolean
function CS.Barotrauma.Items.Components.Door.SetDisabled(isDisabled) end

---@private
---@param open boolean
---@param isNetworkMessage boolean
---@param sendNetworkMessage boolean
---@param forcedOpen boolean
function CS.Barotrauma.Items.Components.Door.SetState(open, isNetworkMessage, sendNetworkMessage, forcedOpen) end

---@private
---@param actionType CS.Barotrauma.ActionType
---@param user CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Door.ToggleState(actionType, user) end

---@param open boolean
---@param isNetworkMessage boolean
---@param sendNetworkMessage? boolean
function CS.Barotrauma.Items.Components.Door.TrySetState(open, isNetworkMessage, sendNetworkMessage) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Door.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Door.UpdateBroken(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.Door.EventData
---@field ForcedOpen boolean
---@overload fun(forcedOpen: boolean): CS.Barotrauma.Items.Components.Door.EventData
CS.Barotrauma.Items.Components.Door.EventData = {}

---@class CS.Barotrauma.Items.Components.ElectricalDischarger: CS.Barotrauma.Items.Components.Powered
---@field Attack CS.Barotrauma.Attack
---@field ChildArcVariance number
---@field ChildArcVarianceAcrossStructures number
---@field private CurrentChildArcVariance number
---@field private CurrentDischargeDuration number
---@field private CurrentMainArcVariance number
---@field private CurrentRange number
---@field private CurrentRangeMultiplierInWalls number
---@field private CurrentRaycastRange number
---@field DischargeDuration number
---@field IgnoreUser boolean
---@field IsActive boolean
---@field List fun(): CS.Barotrauma.Items.Components.ElectricalDischarger
---@field MainArcVariance number
---@field Nodes fun(): CS.Barotrauma.Items.Components.ElectricalDischarger.Node
---@field OutdoorsOnly boolean
---@field Range number
---@field RangeMultiplierInWalls number
---@field RaycastRange number
---@field Reload number
---@field private charactersInRange CS.System.ValueTuple<CS.Barotrauma.Character, CS.Barotrauma.Items.Components.ElectricalDischarger.Node>[]
---@field private charging boolean
--- Ammo of the turret this discharger belongs to, captured when the discharge is triggered by the turret's shot. Can modify the discharge.
---@field private dischargeAmmo CS.Barotrauma.Items.Components.TurretAmmo
---@field private nodes CS.Barotrauma.Items.Components.ElectricalDischarger.Node[]
---@field private originalAttack CS.Barotrauma.Attack
---@field private reloadTimer number
---@field private timer number
---@field private user CS.Barotrauma.Character
---@field private MaxNodeDistance number
---@field private MaxNodes integer
---@field private list CS.Barotrauma.Items.Components.ElectricalDischarger[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ElectricalDischarger
CS.Barotrauma.Items.Components.ElectricalDischarger = {}

---@private
---@param currPos CS.Microsoft.Xna.Framework.Vector2
---@param targetPos CS.Microsoft.Xna.Framework.Vector2
---@param variance number
---@param parentNodeIndex integer
---@return nil
---@return integer
function CS.Barotrauma.Items.Components.ElectricalDischarger.AddNodesBetweenPoints(currPos, targetPos, variance, parentNodeIndex) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.ElectricalDischarger.CheckPower() end

---@private
function CS.Barotrauma.Items.Components.ElectricalDischarger.Discharge() end

---@private
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return integer
---@return number
function CS.Barotrauma.Items.Components.ElectricalDischarger.FindClosestNode(worldPosition) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param range number
---@overload fun(entitiesInRange: CS.Barotrauma.Entity[], currPos: CS.Microsoft.Xna.Framework.Vector2, parentNodeIndex: integer, currentRange: number)
function CS.Barotrauma.Items.Components.ElectricalDischarger.FindNodes(worldPosition, range) end

--- Discharge coil doesn't consume grid power, directly takes from the batteries on its grid instead.
---@param conn CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.ElectricalDischarger.GetCurrentPowerConsumption(conn) end

--- The ammo of the turret's latest shot, if the discharger is part of a turret.
---@private
---@return CS.Barotrauma.Items.Components.TurretAmmo
function CS.Barotrauma.Items.Components.ElectricalDischarger.GetTurretAmmo() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ElectricalDischarger.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.ElectricalDischarger.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ElectricalDischarger.ServerEventWrite(msg, c, extraData) end

---@private
function CS.Barotrauma.Items.Components.ElectricalDischarger.TakePower() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ElectricalDischarger.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ElectricalDischarger.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ElectricalDischarger.Use(deltaTime, character) end

---@class CS.Barotrauma.Items.Components.ElectricalDischarger.Node
---@field Angle number
---@field Length number
---@field ParentIndex integer
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@overload fun(worldPosition: CS.Microsoft.Xna.Framework.Vector2, parentIndex: integer, length?: number, angle?: number): CS.Barotrauma.Items.Components.ElectricalDischarger.Node
CS.Barotrauma.Items.Components.ElectricalDischarger.Node = {}

---@class CS.Barotrauma.Items.Components.Engine: CS.Barotrauma.Items.Components.Powered
---@field AllowBackwardsThrust boolean
---@field CurrentBrokenVolume number
---@field CurrentStress number
---@field CurrentVolume number
---@field DisablePropellerDamage boolean
---@field DisablePropellerParticles boolean
---@field Force number
--- Is the engine currently operating (i.e. active, functional and applying a force on the sub)
---@field IsOperating boolean
---@field MaxForce number
---@field private MinThrust number
---@field PropellerPos CS.Microsoft.Xna.Framework.Vector2
---@field private Rotation number
---@field RotationAffectsThrustDirection boolean
--- Engines deteriorate when running
---@field ShouldCauseDeterioration boolean
---@field User CS.Barotrauma.Character
---@field private controlLockTimer number
---@field private damageTimer number
---@field private force number
---@field private hasPower boolean
--- Latest signal the set_force connection received, used to set targetForce in the Update method. We use a separate variable, because otherwise specific item update orders and sending multiple signals to set_force would lead to bugs: targetForce could be set to 0, then a power grid might update as if the engine was off and mark the voltage of the grid as 1, then another item could set the targetForce to 100 and make it run without power.
---@field private lastReceivedTargetForce number | nil
---@field private maxForce number
---@field private prevVoltage number
---@field private propellerDamage CS.Barotrauma.Attack
--- The amount of force the engine is aiming for (the actual force may be less than this, depending on the amount of power, the condition of the engine or boosts from talents)
---@field private targetForce number
---@field private turret CS.Barotrauma.Items.Components.Turret
--- Power demand of a marine engine is proportional with the cube of the square root of the thrusting force. In practice meaning lower thrust is more effective at conserving power than it would be if the relationship between thrust and power consumption was linear. Reverse exponent defined for use with overvoltage calculation: Supplying 2x power will result in 59% more force, 26% more speed, therefore 2x power.
---@field private ForceToPowerExponent number
---@field private MaxThrust number
---@field private PowerToForceExponent number
---@field private TinkeringForceIncrease number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Engine
CS.Barotrauma.Items.Components.Engine = {}

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Engine.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Engine.FlipY(relativeToSub) end

--- Power consumption of the engine. Only consume power when active and adjust consumption based on condition and target force.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Engine.GetCurrentPowerConsumption(connection) end

--- Rotates the specified vector (e.g. propeller position, engine force) according to the rotation of the engine.
---@private
---@param vector CS.Microsoft.Xna.Framework.Vector2
---@param onlyIfRotationAffectsThrustDirection? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Engine.GetRotatedVector(vector, onlyIfRotationAffectsThrustDirection) end

--- When grid is resolved update the previous voltage
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Engine.GridResolved(connection) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Engine.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Engine.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Engine.ReceiveSignal(signal, connection) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Engine.Save(parentElement) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Engine.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Engine.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Engine.Update(deltaTime, cam) end

---@private
---@param noise number
function CS.Barotrauma.Items.Components.Engine.UpdateAITargets(noise) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Engine.UpdateBroken(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Engine.UpdatePropellerDamage(deltaTime) end

---@class CS.Barotrauma.Items.Components.EntitySpawnerComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field AffectedByPvPSpawnMonstersSetting boolean
---@field CanSpawn boolean
---@field CrewAreaBounds CS.Microsoft.Xna.Framework.Vector2
---@field CrewAreaOffset CS.Microsoft.Xna.Framework.Vector2
---@field CrewAreaRadius number
---@field CrewAreaShape CS.Barotrauma.Items.Components.EntitySpawnerComponent.AreaShape
--- Implemented as a property and checked on the fly instead of disabling the component, because the signals sent by the component might be necessary even if it can't spawn anything.
---@field private DisabledByByPvPSpawnMonstersSetting boolean
---@field ItemIdentifier string
---@field MaximumAmount integer
---@field MaximumAmountInArea integer
---@field MaximumAmountRangePadding number
---@field OnlySpawnWhenCrewInRange boolean
---@field PreloadCharacter boolean
---@field SpawnAmountRange CS.Microsoft.Xna.Framework.Vector2
---@field SpawnAreaBounds CS.Microsoft.Xna.Framework.Vector2
---@field SpawnAreaOffset CS.Microsoft.Xna.Framework.Vector2
---@field SpawnAreaRadius number
---@field SpawnAreaShape CS.Barotrauma.Items.Components.EntitySpawnerComponent.AreaShape
---@field SpawnTimerRange CS.Microsoft.Xna.Framework.Vector2
---@field SpeciesName string
---@field private preloadInitiated boolean
---@field private preloadedCharacter CS.Barotrauma.Character
---@field private spawnTimer number
---@field private spawnTimerGoal number | nil
---@field private spawnedAmount integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.EntitySpawnerComponent
CS.Barotrauma.Items.Components.EntitySpawnerComponent = {}

---@private
---@return boolean
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.CanSpawnMore() end

---@private
---@param size CS.Microsoft.Xna.Framework.Vector2
---@param offset CS.Microsoft.Xna.Framework.Vector2
---@param draw boolean
---@return CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.GetAreaRectangle(size, offset, draw) end

---@private
---@param worldPos CS.Microsoft.Xna.Framework.Vector2
---@param crewArea? boolean
---@param rangePad? boolean
---@return boolean
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.IsInRange(worldPos, crewArea, rangePad) end

function CS.Barotrauma.Items.Components.EntitySpawnerComponent.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.ReceiveSignal(signal, connection) end

function CS.Barotrauma.Items.Components.EntitySpawnerComponent.Spawn() end

---@private
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param onSpawn fun(obj: CS.Barotrauma.Character)
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.SpawnCharacter(pos, onSpawn) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.Update(deltaTime, cam) end

---@enum CS.Barotrauma.Items.Components.EntitySpawnerComponent.AreaShape
CS.Barotrauma.Items.Components.EntitySpawnerComponent.AreaShape = {
    Rectangle = 0,
    Circle = 1,
}

---@class CS.Barotrauma.Items.Components.EqualsComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field FalseOutput string
---@field MaxOutputLength integer
---@field Output string
---@field TimeFrame number
---@field Value1 string
---@field Value2 string
---@field protected falseOutput string
---@field private maxOutputLength integer
---@field protected output string
---@field protected receivedSignal string[]
---@field private signalSender CS.Barotrauma.Character[]
---@field protected timeFrame number
---@field protected timeSinceReceived number[]
---@field private value1 string
---@field private value2 string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.EqualsComponent
CS.Barotrauma.Items.Components.EqualsComponent = {}

--- Called when Value1 or Value2 is set. Can be overridden to validate or cache the value.
---@protected
---@param index integer
---@param value string
---@return string
function CS.Barotrauma.Items.Components.EqualsComponent.OnFixedValueChanged(index, value) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.EqualsComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.EqualsComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.ExponentiationComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field Exponent number
---@field private exponent number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ExponentiationComponent
CS.Barotrauma.Items.Components.ExponentiationComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ExponentiationComponent.ReceiveSignal(signal, connection) end

---@class CS.Barotrauma.Items.Components.Fabricator: CS.Barotrauma.Items.Components.Powered
---@field AmountToFabricate integer
---@field FabricationSpeed number
---@field InputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field OutputContainer CS.Barotrauma.Items.Components.ItemContainer
--- Fabricators rely on setting LastActiveTime to make the item deteriorate during fabrication.
---@field ShouldCauseDeterioration boolean
---@field SkillRequirementMultiplier number
---@field private State CS.Barotrauma.Items.Components.Fabricator.FabricatorState
---@field OnItemFabricated fun(arg1: CS.Barotrauma.Item, arg2: CS.Barotrauma.Character)
---@field private amountRemaining integer
---@field private amountToFabricate integer
---@field private availableIngredients table<CS.Barotrauma.Identifier, CS.Barotrauma.Item[]>
---@field private chosenIngredients CS.Barotrauma.Item[]
---@field private fabricatedItem CS.Barotrauma.FabricationRecipe
---@field private fabricationLimits table<integer, integer>
---@field private fabricationRecipes table<integer, CS.Barotrauma.FabricationRecipe>
---@field private hasPower boolean
---@field private ingredientFlexibilityCache table<CS.Barotrauma.ItemPrefab, integer>
---@field private inputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private linkedInventories fun(): CS.Barotrauma.Inventory
---@field private outputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private progressState number
---@field private refreshIngredientsTimer number
---@field private requiredTime number
---@field private savedFabricatedItem string
---@field private savedRequiredTime number
---@field private savedTimeUntilReady number
---@field private serverEventId string
---@field private state CS.Barotrauma.Items.Components.Fabricator.FabricatorState
---@field private timeUntilReady number
---@field private usedIngredients fun(): CS.Barotrauma.Item
---@field private user CS.Barotrauma.Character
---@field private MaxAmountToFabricate integer
---@field PlusOneLerp number
---@field PlusOneQualityBonusThreshold integer
---@field PlusOneTarget integer
---@field PlusTwoLerp number
---@field PlusTwoQualityBonusThreshold integer
---@field PlusTwoTarget integer
---@field private RefreshIngredientsInterval number
---@field private TinkeringSpeedIncrease number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Fabricator
CS.Barotrauma.Items.Components.Fabricator = {}

---@private
---@param user CS.Barotrauma.Character
---@param item CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.AnyOneHasRecipeForItem(user, item) end

---@param skillLevel number
---@param target number
---@return number
function CS.Barotrauma.Items.Components.Fabricator.CalculateBonusRollPercentage(skillLevel, target) end

---@private
---@param fabricableItem CS.Barotrauma.FabricationRecipe
---@param availableIngredients fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, CS.Barotrauma.Item[]>
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.CanBeFabricated(fabricableItem, availableIngredients, character) end

---@private
---@param user CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Fabricator.CancelFabricating(user) end

---@private
function CS.Barotrauma.Items.Components.Fabricator.Fabricate() end

---@param character CS.Barotrauma.Character
---@param skills CS.Barotrauma.Skill[]
---@return number
function CS.Barotrauma.Items.Components.Fabricator.FabricationDegreeOfSuccess(character, skills) end

--- Power consumption of the fabricator. Only consume power when active and adjust consumption based on condition.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Fabricator.GetCurrentPowerConsumption(connection) end

---@private
---@param fabricatedItem CS.Barotrauma.FabricationRecipe
---@param user CS.Barotrauma.Character
---@return CS.Barotrauma.Items.Components.Fabricator.QualityResult
function CS.Barotrauma.Items.Components.Fabricator.GetFabricatedItemQuality(fabricatedItem, user) end

---@private
---@param fabricableItem CS.Barotrauma.FabricationRecipe
---@param user CS.Barotrauma.Character
---@return number
function CS.Barotrauma.Items.Components.Fabricator.GetRequiredTime(fabricableItem, user) end

---@return number
function CS.Barotrauma.Items.Components.Fabricator.GetSkillMultiplier() end

---@private
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Fabricator.GetSortedSuitableIngredients() end

---@private
---@return CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Fabricator.GetUsingClient() end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Fabricator.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param fabricableItem CS.Barotrauma.FabricationRecipe
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.MissingRequiredRecipe(fabricableItem, character) end

--- Move the items required for fabrication into the input container. The method assumes that all the required ingredients are available either in the input container or linked containers.
---@private
---@param targetItem CS.Barotrauma.FabricationRecipe
function CS.Barotrauma.Items.Components.Fabricator.MoveIngredientsToInputContainer(targetItem) end

function CS.Barotrauma.Items.Components.Fabricator.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Fabricator.OnMapLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.Pick(picker) end

---@private
function CS.Barotrauma.Items.Components.Fabricator.RefreshAvailableIngredients() end

---@protected
function CS.Barotrauma.Items.Components.Fabricator.RemoveComponentSpecific() end

---@param allowedIdentifiers fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.Items.Components.Fabricator.RemoveFabricationRecipes(allowedIdentifiers) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Fabricator.Save(parentElement) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.Select(character) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Fabricator.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Fabricator.ServerEventWrite(msg, c, extraData) end

---@return CS.Barotrauma.Items.Components.ItemComponent.IEventData
function CS.Barotrauma.Items.Components.Fabricator.ServerGetEventData() end

---@private
---@param items fun(): CS.Barotrauma.Item
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Fabricator.SortIngredients(items) end

---@private
---@param selectedItem CS.Barotrauma.FabricationRecipe
---@param user CS.Barotrauma.Character
---@param addToServerLog? boolean
function CS.Barotrauma.Items.Components.Fabricator.StartFabricating(selectedItem, user, addToServerLog) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Fabricator.Update(deltaTime, cam) end

---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.ValidateEventData(data) end

---@class CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemAmount: CS.Barotrauma.Abilities.AbilityObject
---@field ItemPrefab CS.Barotrauma.ItemPrefab
---@field Value number
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, itemAmount: number): CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemAmount
CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemAmount = {}

---@class CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemIngredients: CS.Barotrauma.Abilities.AbilityObject
---@field Items CS.Barotrauma.Item[]
---@overload fun(items: CS.Barotrauma.Item[]): CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemIngredients
CS.Barotrauma.Items.Components.Fabricator.AbilityFabricationItemIngredients = {}

---@class CS.Barotrauma.Items.Components.Fabricator.AbilityFabricatorSkillGain: CS.Barotrauma.Abilities.AbilityObject
---@field SkillIdentifier CS.Barotrauma.Identifier
---@field Value number
---@overload fun(skillIdentifier: CS.Barotrauma.Identifier, skillAmount: number): CS.Barotrauma.Items.Components.Fabricator.AbilityFabricatorSkillGain
CS.Barotrauma.Items.Components.Fabricator.AbilityFabricatorSkillGain = {}

---@class CS.Barotrauma.Items.Components.Fabricator.EventData
---@field ServerEventId string
---@field State CS.Barotrauma.Items.Components.Fabricator.FabricatorState
---@overload fun(serverEventId: string, state: CS.Barotrauma.Items.Components.Fabricator.FabricatorState): CS.Barotrauma.Items.Components.Fabricator.EventData
CS.Barotrauma.Items.Components.Fabricator.EventData = {}

---@enum CS.Barotrauma.Items.Components.Fabricator.FabricatorState
CS.Barotrauma.Items.Components.Fabricator.FabricatorState = {
    Stopped = 0,
    Active = 1,
    Paused = 2,
}

---@class CS.Barotrauma.Items.Components.Fabricator.QualityResult
---@field HasRandomQuality boolean
---@field HasRandomQualityRollChance boolean
---@field PlusOnePercentage number
---@field PlusTwoPercentage number
---@field Quality integer
---@field TotalPlusOnePercentage number
---@field TotalPlusTwoPercentage number
---@field Empty CS.Barotrauma.Items.Components.Fabricator.QualityResult
---@overload fun(Quality: integer, HasRandomQuality: boolean, PlusOnePercentage: number, PlusTwoPercentage: number): CS.Barotrauma.Items.Components.Fabricator.QualityResult
CS.Barotrauma.Items.Components.Fabricator.QualityResult = {}

---@return integer
function CS.Barotrauma.Items.Components.Fabricator.QualityResult.RollQuality() end

---@class CS.Barotrauma.Items.Components.FoliageConfig
---@field Rotation number
---@field Scale number
---@field Variant integer
---@field RotationRad number
---@field EmptyConfig CS.Barotrauma.Items.Components.FoliageConfig
---@overload fun(Variant: integer, Rotation: number, Scale: number): CS.Barotrauma.Items.Components.FoliageConfig
CS.Barotrauma.Items.Components.FoliageConfig = {}

---@param maxVariants integer
---@param minScale number
---@param maxScale number
---@param random CS.System.Random
---@param minRotation? number
---@param maxRotation? number
---@return CS.Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.FoliageConfig.CreateRandomConfig(maxVariants, minScale, maxScale, random, minRotation, maxRotation) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.FoliageConfig.FromXML(element) end

---@param rotationMin number
---@param rotationMax number
---@param msg CS.Barotrauma.Networking.IReadMessage
---@return CS.Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.FoliageConfig.ReadFoliageConfig(rotationMin, rotationMax, msg) end

---@param name string
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.FoliageConfig.ToXML(name) end

---@param rotationMin number
---@param rotationMax number
---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Items.Components.FoliageConfig.WriteFoliageConfig(rotationMin, rotationMax, msg) end

---@class CS.Barotrauma.Items.Components.FunctionComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field Function CS.Barotrauma.Items.Components.FunctionComponent.FunctionType
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.FunctionComponent
CS.Barotrauma.Items.Components.FunctionComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.FunctionComponent.ReceiveSignal(signal, connection) end

---@enum CS.Barotrauma.Items.Components.FunctionComponent.FunctionType
CS.Barotrauma.Items.Components.FunctionComponent.FunctionType = {
    Round = 0,
    Ceil = 1,
    Floor = 2,
    Factorial = 3,
    AbsoluteValue = 4,
    SquareRoot = 5,
}

---@class CS.Barotrauma.Items.Components.GeneticMaterial: CS.Barotrauma.Items.Components.ItemComponent
---@field private AllMaterialTypes fun(): CS.Barotrauma.ItemPrefab
---@field CanBeUntainted boolean
---@field ConditionIncreaseOnCombineMax number
---@field ConditionIncreaseOnCombineMin number
---@field ConditionIncreaseOnHighQualityCombine number
---@field ConditionIncreaseOnLowQualityCombine number
---@field Effect string
---@field private IsCombined boolean
---@field private NestedMaterial CS.Barotrauma.Items.Components.GeneticMaterial
---@field SelectedTaintedEffect CS.Barotrauma.Identifier
---@field SetTaintedOnDeath boolean
---@field Tainted boolean
---@field TaintedEffect CS.Barotrauma.Identifier
---@field private materialName CS.Barotrauma.LocalizedString
---@field private selectedEffect CS.Barotrauma.AfflictionPrefab
---@field private selectedTaintedEffect CS.Barotrauma.AfflictionPrefab
---@field private tainted boolean
---@field private targetCharacter CS.Barotrauma.Character
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.GeneticMaterial
CS.Barotrauma.Items.Components.GeneticMaterial = {}

---@param otherGeneticMaterial CS.Barotrauma.Items.Components.GeneticMaterial
---@return boolean
function CS.Barotrauma.Items.Components.GeneticMaterial.CanBeCombinedWith(otherGeneticMaterial) end

---@param otherGeneticMaterial CS.Barotrauma.Items.Components.GeneticMaterial
---@param user CS.Barotrauma.Character
---@return CS.Barotrauma.Items.Components.GeneticMaterial.CombineResult
---@return CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.GeneticMaterial.Combine(otherGeneticMaterial, user) end

---@private
function CS.Barotrauma.Items.Components.GeneticMaterial.Deactivate() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.GeneticMaterial.Equip(character) end

---@private
---@param otherGeneticMaterial CS.Barotrauma.Items.Components.GeneticMaterial
---@return CS.Barotrauma.Items.Components.GeneticMaterial.CombineResult
function CS.Barotrauma.Items.Components.GeneticMaterial.GetCombineRefineResult(otherGeneticMaterial) end

---@private
---@return number
function CS.Barotrauma.Items.Components.GeneticMaterial.GetCombinedEffectStrength() end

---@private
---@return number
function CS.Barotrauma.Items.Components.GeneticMaterial.GetCombinedTaintedEffectStrength() end

---@private
---@param otherGeneticMaterial CS.Barotrauma.Items.Components.GeneticMaterial
---@return CS.Barotrauma.ItemPrefab
function CS.Barotrauma.Items.Components.GeneticMaterial.GetSharedTypeOrDefault(otherGeneticMaterial) end

---@private
---@param user CS.Barotrauma.Character
---@return number
function CS.Barotrauma.Items.Components.GeneticMaterial.GetTaintedProbabilityOnCombine(user) end

---@private
---@param otherGeneticMaterial CS.Barotrauma.Items.Components.GeneticMaterial
---@param user CS.Barotrauma.Character
---@return number
function CS.Barotrauma.Items.Components.GeneticMaterial.GetTaintedProbabilityOnRefine(otherGeneticMaterial, user) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.GeneticMaterial.OnLoadCharacterInventory(character) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.GeneticMaterial.ServerEventWrite(msg, c, extraData) end

---@param newValue boolean
---@param affectsNestedGene? boolean
function CS.Barotrauma.Items.Components.GeneticMaterial.SetTainted(newValue, affectsNestedGene) end

---@private
---@param otherGeneticMaterial CS.Barotrauma.Items.Components.GeneticMaterial
---@return boolean
function CS.Barotrauma.Items.Components.GeneticMaterial.SharesTypeWith(otherGeneticMaterial) end

---@param prefab CS.Barotrauma.ItemPrefab
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.GeneticMaterial.TryCreateName(prefab, element) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.GeneticMaterial.Update(deltaTime, cam) end

---@enum CS.Barotrauma.Items.Components.GeneticMaterial.CombineResult
CS.Barotrauma.Items.Components.GeneticMaterial.CombineResult = {
    None = 0,
    Refined = 1,
    Combined = 2,
}

---@class CS.Barotrauma.Items.Components.GreaterComponent: CS.Barotrauma.Items.Components.EqualsComponent
---@field private fixedValue1 number
---@field private fixedValue2 number
---@field private receivedValue1 number
---@field private receivedValue2 number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.GreaterComponent
CS.Barotrauma.Items.Components.GreaterComponent = {}

---@protected
---@param index integer
---@param value string
---@return string
function CS.Barotrauma.Items.Components.GreaterComponent.OnFixedValueChanged(index, value) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.GreaterComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.GreaterComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.GridInfo
---@field Connections CS.Barotrauma.Items.Components.Connection[]
---@field ID integer
---@field Load number
---@field Power number
---@field PowerSourceGroups table<CS.Barotrauma.Items.Components.PowerPriority, CS.Barotrauma.Items.Components.PowerSourceGroup>
---@field Voltage number
---@overload fun(id: integer): CS.Barotrauma.Items.Components.GridInfo
CS.Barotrauma.Items.Components.GridInfo = {}

---@param c CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.GridInfo.AddConnection(c) end

---@param c CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.GridInfo.AddSrc(c) end

---@param c CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.GridInfo.RemoveConnection(c) end

---@class CS.Barotrauma.Items.Components.Growable: CS.Barotrauma.Items.Components.ItemComponent
---@field BaseFlowerScale number
---@field BaseLeafScale number
---@field DeadTint CS.Microsoft.Xna.Framework.Color
---@field Decayed boolean
---@field DrawOffset CS.Microsoft.Xna.Framework.Vector2
---@field DrynessDamage number
---@field FertilizerUsedPerVine number
---@field FireVulnerability number
---@field FlowerQuantity integer
---@field FlowerTint CS.Microsoft.Xna.Framework.Color
---@field FullyGrown boolean
--- Name of the plant that grows from this item, used in UIs and NPC dialog.
---@field GrownPlantName CS.Barotrauma.LocalizedString
---@field GrowthInterval number
---@field GrowthIntervalModified number
---@field GrowthProgress number
---@field GrowthWeights CS.Microsoft.Xna.Framework.Vector4
---@field Health number
---@field HealthPerVine number
---@field LeafProbability number
---@field LeafTint CS.Microsoft.Xna.Framework.Color
---@field LinearProductAndSeedMultiplierBeforeFullyGrown CS.Microsoft.Xna.Framework.Vector2
---@field MaxFlowerRotation number
---@field MaxFlowerScale number
--- Health value for when the plant is considered to be as healthy as it can be, calculated based on HealthPerVine and the current number of vines.
---@field MaxHealth number
---@field MaxLeafRotation number
---@field MaxLeafScale number
---@field MaximumVines integer
---@field MinFlowerRotation number
---@field MinFlowerScale number
---@field MinLeafRotation number
---@field MinLeafScale number
---@field MinimumPlanterSize integer
---@field MutationProbability number
---@field NotEnoughLightDamage number
---@field NotEnoughLightThreshold number
---@field OptimalHealthRecovery number
---@field OverfertilizedColor CS.Microsoft.Xna.Framework.Color
---@field OverfertilizedDamage number
---@field OverfertilizedThreshold number
---@field OverwaterDamage number
---@field OverwaterThreshold number
---@field OverwateredColor CS.Microsoft.Xna.Framework.Color
---@field OxygenPerVine number
---@field ProductInterval number
---@field ProductIntervalModified number
---@field ProductSpawnChance number
---@field RequiredVinePercentageForProducts number
---@field SalinityEffect number
---@field SaltAbsorption number
---@field SeedSpawnChance number
---@field TooDryColor CS.Microsoft.Xna.Framework.Color
---@field TooDryThreshold number
---@field TooMuchLightDamage number
---@field TooMuchLightThreshold number
---@field UnderfertilizedColor CS.Microsoft.Xna.Framework.Color
---@field UnderfertilizedDamage number
---@field UnderfertilizedThreshold number
---@field VineScale number
---@field VineTileSize integer
---@field VineTint CS.Microsoft.Xna.Framework.Color
---@field WaterUsedPerVine number
---@field FailedRectangles fun(): CS.Microsoft.Xna.Framework.Rectangle
---@field ProducedItems CS.Barotrauma.Items.Components.ProducedItem[]
---@field private ProducedSeed CS.Barotrauma.Items.Components.ProducedItem
---@field Vines CS.Barotrauma.Items.Components.VineTile[]
---@field private fireCheckCooldown number
---@field private flowerTiles integer[]
---@field private flowerVariants integer
---@field private health number
---@field private leafVariants integer
---@field private secondsSinceGrowth number
---@field private secondsSinceProduct number
---@field private serverUpdateTimer number
---@field private ServerUpdateDelay number
---@field private VineChunkSize integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Growable
CS.Barotrauma.Items.Components.Growable = {}

---@param growthProgress number | nil
---@return boolean
function CS.Barotrauma.Items.Components.Growable.CanGenerateProducts(growthProgress) end

---@return boolean
function CS.Barotrauma.Items.Components.Growable.CanGenerateVines() end

---@return boolean
function CS.Barotrauma.Items.Components.Growable.CanGrowMore() end

--- Updates plant's state to fully grown or dead depending on its conditions.
---@private
---@return boolean
function CS.Barotrauma.Items.Components.Growable.CheckPlantState() end

---@private
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param planter CS.Barotrauma.Items.Components.Planter
---@param slot CS.Barotrauma.Items.Components.PlantSlot
---@return boolean
function CS.Barotrauma.Items.Components.Growable.CollidesWithWorld(rect, planter, slot) end

---@param planter CS.Barotrauma.Items.Components.Planter
---@return number
function CS.Barotrauma.Items.Components.Growable.CurrentSalinityEffect(planter) end

---@private
---@param random CS.System.Random
function CS.Barotrauma.Items.Components.Growable.GenerateFlowerTiles(random) end

function CS.Barotrauma.Items.Components.Growable.GenerateStem() end

---@return CS.Barotrauma.Items.Components.Planter
function CS.Barotrauma.Items.Components.Growable.GetPlanter() end

---@param growthProgress number | nil
---@return number
function CS.Barotrauma.Items.Components.Growable.GetProductSpawnChanceMultiplier(growthProgress) end

---@private
---@param planter CS.Barotrauma.Items.Components.Planter
---@param slot CS.Barotrauma.Items.Components.PlantSlot
---@param steps integer
---@param growImmediately? boolean
function CS.Barotrauma.Items.Components.Growable.GrowVines(planter, slot, steps, growImmediately) end

--- Makes the given number of full vine growth steps at once, ignoring growth interval or the current growing conditions. Useful for setting the growth directly to a particular pre-determined state.
---@param growthAttempts integer
function CS.Barotrauma.Items.Components.Growable.GrowVinesImmediately(growthAttempts) end

---@param planter CS.Barotrauma.Items.Components.Planter
---@return boolean
---@overload fun(growable: CS.Barotrauma.Items.Components.Growable, planter: CS.Barotrauma.Items.Components.Planter): boolean
function CS.Barotrauma.Items.Components.Growable.HasOptimalConditions(planter) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Growable.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Growable.LoadBackwardsCompatibilityValues(element) end

---@private
---@param componentElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Growable.LoadVineTiles(componentElement) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Growable.LoadVines(element) end

---@param planter CS.Barotrauma.Items.Components.Planter
---@param slot CS.Barotrauma.Items.Components.PlantSlot
---@param tickDuration number
function CS.Barotrauma.Items.Components.Growable.OnGrowthTick(planter, slot, tickDuration) end

function CS.Barotrauma.Items.Components.Growable.OnItemLoaded() end

---@param min number
---@param max number
---@param random CS.System.Random
---@return number
function CS.Barotrauma.Items.Components.Growable.RandomDouble(min, max, random) end

---@param min integer
---@param max integer
---@param random CS.System.Random
---@return integer
function CS.Barotrauma.Items.Components.Growable.RandomInt(min, max, random) end

--- Recalculates MaxHealth and sets the plant to full health.
function CS.Barotrauma.Items.Components.Growable.RestoreFullHealth() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Growable.Save(parentElement) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Growable.ServerEventWrite(msg, c, extraData) end

---@private
---@param planter CS.Barotrauma.Items.Components.Planter
---@param slot CS.Barotrauma.Items.Components.PlantSlot
---@param tickDuration number
function CS.Barotrauma.Items.Components.Growable.TickVineGrowth(planter, slot, tickDuration) end

---@param planter CS.Barotrauma.Items.Components.Planter
---@param slot CS.Barotrauma.Items.Components.PlantSlot
---@param random CS.System.Random
---@param flowerRandom CS.System.Random
function CS.Barotrauma.Items.Components.Growable.TryGenerateBranches(planter, slot, random, flowerRandom) end

---@private
---@param planter CS.Barotrauma.Items.Components.Planter
---@param slot CS.Barotrauma.Items.Components.PlantSlot
---@param tickDuration number
function CS.Barotrauma.Items.Components.Growable.TryGenerateProduct(planter, slot, tickDuration) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Growable.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Growable.UpdateBroken(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Growable.UpdateFires(deltaTime) end

--- Recalculates MaxHealth based on the current number of vines. Needs to be called whenever the number of vines changes, and before setting Health, because the setter clamps that value to MaxHealth.
---@private
function CS.Barotrauma.Items.Components.Growable.UpdateMaxHealth() end

---@private
function CS.Barotrauma.Items.Components.Growable.UpdateVineHealthVisuals() end

---@class CS.Barotrauma.Items.Components.Growable.EventData
---@field GrowImmediately boolean
---@field Offset integer
---@overload fun(offset: integer, growImmediately?: boolean): CS.Barotrauma.Items.Components.Growable.EventData
CS.Barotrauma.Items.Components.Growable.EventData = {}

---@class CS.Barotrauma.Items.Components.GrowthSideExtension
CS.Barotrauma.Items.Components.GrowthSideExtension = {}

---@param side CS.Barotrauma.Items.Components.TileSide
---@return integer
function CS.Barotrauma.Items.Components.GrowthSideExtension.Count(side) end

---@param side CS.Barotrauma.Items.Components.TileSide
---@return CS.Barotrauma.Items.Components.TileSide
function CS.Barotrauma.Items.Components.GrowthSideExtension.GetOppositeSide(side) end

---@class CS.Barotrauma.Items.Components.Holdable: CS.Barotrauma.Items.Components.Pickable
---@field AimAngle number
---@field AimPos CS.Microsoft.Xna.Framework.Vector2
---@field Aimable boolean
---@field AllowAttachInsideDoors boolean
---@field AllowAttachingInOtherTeamsSubs boolean
---@field AllowInGameFlipping boolean
---@field AllowInGameSpriteDepthEditing boolean
---@field AttachAsIdentifier CS.Barotrauma.Identifier
---@field AttachTags string
--- Which structure is the item is currently attached to (if any)?
---@field AttachTargetStructure CS.Barotrauma.Structure
---@field Attachable boolean
---@field Attached boolean
---@field AttachedByDefault boolean
---@field AttachesToFloor boolean
---@field Body CS.Barotrauma.PhysicsBody
---@field CameraAimOffset number
---@field CanBeUnheld boolean
---@field CanPush boolean
---@field ControlPose boolean
--- Has the item been deattached at some point during the round?
---@field DeattachedDuringRound boolean
---@field DefaultSpriteDepth number
--- Sets AlwaysContainedItemsSpawned to true when using AttachAsIdentifier, to prevent always contained items from spawning.
---@field DisableContainerAlwaysSpawnedItems boolean
---@field DisableHeadRotation boolean
---@field DisableWhenRangedWeaponEquipped boolean
---@field DisallowAttachingOverSize CS.Microsoft.Xna.Framework.Point
---@field DisallowAttachingOverTags string
---@field EquipRotationDegrees number
---@field EquipRotationDuration number
--- For setting the handle positions using status effects
---@field Handle1 CS.Microsoft.Xna.Framework.Vector2
--- For setting the handle positions using status effects
---@field Handle2 CS.Microsoft.Xna.Framework.Vector2
---@field HoldAngle number
---@field HoldPos CS.Microsoft.Xna.Framework.Vector2
---@field IsAttached boolean
---@field LimitedAttachable boolean
---@field MaxAttachedPerHull integer
---@field MaxAttachedPerOutpost integer
---@field MaxAttachedPerOutpostModule integer
---@field MaxAttachedPerSub integer
---@field MaxSpriteDepth number
---@field MinSpriteDepth number
---@field MsgWhenDropped string
---@field Pusher CS.Barotrauma.PhysicsBody
---@field Reattachable boolean
---@field SpriteDepthWhenDropped number
---@field SwingAmount CS.Microsoft.Xna.Framework.Vector2
---@field SwingSpeed number
---@field SwingWhenAiming boolean
---@field SwingWhenHolding boolean
---@field SwingWhenUsing boolean
--- Temporarily disallows this holdable from being detached, doesn't save between rounds.
---@field TemporarilyDisableDetaching boolean
---@field UseHandRotationForHoldAngle boolean
---@field HoldableStatValues table<CS.Barotrauma.StatTypes, number>
---@field OnAttached fun()
---@field OnDeattached fun()
---@field protected aimAngle number
---@field protected aimPos CS.Microsoft.Xna.Framework.Vector2
---@field private attachTargetCell CS.Voronoi2.VoronoiCell
---@field private attachable boolean
---@field private attached boolean
---@field private attachedByDefault boolean
--- Used to represent the current horizontal flip state set by the player. Only relevant when using AllowInGameFlipping.
---@field private currentHorizontalFlipState boolean
---@field private decreaseSpriteDepthKeyHeldTimer number
---@field private disallowAttachingOverTags fun(): CS.Barotrauma.Identifier
---@field private equipRotationRad number
---@field protected equipRotationTimer number
---@field protected handlePos CS.Microsoft.Xna.Framework.Vector2[]
---@field protected holdAngle number
---@field protected holdPos CS.Microsoft.Xna.Framework.Vector2
---@field private increaseSpriteDepthKeyHeldTimer number
---@field private loadedFromInstance boolean
--- The item's original physics body (if one exists). When the item is attached to a wall, it's body gets set to null, and we use this field to keep track of the original body.
---@field private originalBody CS.Barotrauma.PhysicsBody
---@field private prevEquipper CS.Barotrauma.Character
---@field private prevMsg CS.Barotrauma.LocalizedString
---@field private prevPickKey CS.Barotrauma.InputType
---@field private prevRequiredItems table<CS.Barotrauma.RelatedItem.RelationType, CS.Barotrauma.RelatedItem[]>
---@field private scaledHandlePos CS.Microsoft.Xna.Framework.Vector2[]
---@field private secondHandlePosDefined boolean
---@field private swingAmount CS.Microsoft.Xna.Framework.Vector2
---@field private swingState number
--- How far down from the aimed position floor-attached items look for a floor
---@field private FloorAttachRaycastLength number
---@field private MaxAttachDistance number
---@field MaxDefaultSpriteDepthEdit number
---@field MinDefaultSpriteDepthEdit number
---@field private SpriteDepthEditHoldDelay number
---@field private SpriteDepthEditHoldSpeed number
---@field private SpriteDepthEditStep number
---@field private tempOverlappingItems CS.Barotrauma.Item[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Holdable
CS.Barotrauma.Items.Components.Holdable = {}

---@private
---@param attachItem CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Holdable.ApplyAttachInGameProperties(attachItem) end

--- Attaches the item to a wall. Returns the item that actually ended up attached, which is usually this one, except when using AttachAsIdentifier (eg. catalog blueprints).
---@return CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Holdable.AttachToWall() end

---@param user CS.Barotrauma.Character
---@param showMessage? boolean
---@return boolean
---@overload fun(user: CS.Barotrauma.Character, showMessage?: boolean): boolean, fun(): CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Holdable.CanBeAttached(user, showMessage) end

---@return boolean
function CS.Barotrauma.Items.Components.Holdable.CanBeDeattached() end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.CanBeFlippedInGame() end

---@private
---@param itemToAttach CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Holdable.CheckAttachTargets(itemToAttach) end

function CS.Barotrauma.Items.Components.Holdable.DeattachFromWall() end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
---@overload fun(dropConnectedWires: boolean, dropper: CS.Barotrauma.Character, setTransform?: boolean)
function CS.Barotrauma.Items.Components.Holdable.Drop(dropper, setTransform) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Holdable.Equip(character) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.Holdable.FlipX(relativeToSub) end

---@private
---@param user CS.Barotrauma.Character
---@param useWorldCoordinates? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Holdable.GetAttachPosition(user, useWorldCoordinates) end

---@private
---@param maxDist number
---@return CS.Voronoi2.VoronoiCell
function CS.Barotrauma.Items.Components.Holdable.GetAttachTargetCell(maxDist) end

--- Get the rotational offset for the purposes of the "equip animation" which rotates the item to it's normal orientation when equipping.
---@protected
---@return number
function CS.Barotrauma.Items.Components.Holdable.GetEquipRotationOffset() end

---@return CS.Barotrauma.Items.Components.Rope
function CS.Barotrauma.Items.Components.Holdable.GetRope() end

--- Could Boolean) have produced an attach position this far from the user?
---@private
---@param offset CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.IsWithinAttachReach(offset) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.Holdable.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.Holdable.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Holdable.OnMapLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.OnPicked(picker) end

---@private
---@param sender CS.FarseerPhysics.Dynamics.Fixture
---@param other CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.OnPusherCollision(sender, other, contact) end

function CS.Barotrauma.Items.Components.Holdable.ParseMsg() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.Pick(picker) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Holdable.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.Holdable.RemoveComponentSpecific() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Holdable.Save(parentElement) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.SecondaryUse(deltaTime, character) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Holdable.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Holdable.ServerEventWrite(msg, c, extraData) end

--- Should the attach position be snapped to the grid? Holding InputType.ShowInteractionLabels (by default, alt) allows placing the item freely.
---@private
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.ShouldSnapToGrid(user) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Holdable.Unequip(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Holdable.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Holdable.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Holdable.UpdateSwingPos(deltaTime) end

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.UsageDisabledByRangedWeapon(character) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.Use(deltaTime, character) end

---@class CS.Barotrauma.Items.Components.Holdable.AttachEventData
---@field AttachPos CS.Microsoft.Xna.Framework.Vector2
---@field Attacher CS.Barotrauma.Character
---@overload fun(attachPos: CS.Microsoft.Xna.Framework.Vector2, attacher: CS.Barotrauma.Character): CS.Barotrauma.Items.Components.Holdable.AttachEventData
CS.Barotrauma.Items.Components.Holdable.AttachEventData = {}

---@class CS.Barotrauma.Items.Components.IDeteriorateUnderStress
---@field CurrentStress number
CS.Barotrauma.Items.Components.IDeteriorateUnderStress = {}

---@class CS.Barotrauma.Items.Components.IDrawableComponent
CS.Barotrauma.Items.Components.IDrawableComponent = {}

---@class CS.Barotrauma.Items.Components.IRepairToolDamageable
CS.Barotrauma.Items.Components.IRepairToolDamageable = {}

---@param repairTool CS.Barotrauma.Items.Components.RepairTool
---@param user CS.Barotrauma.Character
---@param hitPosition CS.Microsoft.Xna.Framework.Vector2
---@param damage number
---@param deltaTime number
---@param degreeOfSuccess number
---@param targetBody CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Items.Components.IRepairToolDamageable.OnDamageRepairTool(repairTool, user, hitPosition, damage, deltaTime, degreeOfSuccess, targetBody) end

---@class CS.Barotrauma.Items.Components.IdCard: CS.Barotrauma.Items.Components.Pickable
---@field Description string
---@field OwnerBeardIndex integer
---@field OwnerFaceAttachmentIndex integer
---@field OwnerFacialHairColor CS.Microsoft.Xna.Framework.Color
---@field OwnerHairColor CS.Microsoft.Xna.Framework.Color
---@field OwnerHairIndex integer
---@field OwnerJob CS.Barotrauma.JobPrefab
---@field OwnerJobId CS.Barotrauma.Identifier
---@field OwnerMoustacheIndex integer
---@field OwnerName string
---@field OwnerNameLocalized string
---@field OwnerSheetIndex CS.Microsoft.Xna.Framework.Vector2
---@field OwnerSkinColor CS.Microsoft.Xna.Framework.Color
---@field OwnerTagSet fun(): CS.Barotrauma.Identifier
---@field OwnerTags string
--- If true, a non-zero SubmarineSpecificID prevents the card from working in other subs (the default behavior). If false, the SubmarineSpecificID grants access to the specific sub (see RequireSubmarineSpecificIdCards), and the card otherwise works like a normal id card.
---@field RestrictToSpecificSubmarine boolean
---@field SubmarineSpecificID integer
---@field TeamID CS.Barotrauma.CharacterTeamType
---@field private ownerNameLocalized string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.IdCard
CS.Barotrauma.Items.Components.IdCard = {}

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.IdCard.Equip(character) end

---@param spawnPoint CS.Barotrauma.WayPoint
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.IdCard.Initialize(spawnPoint, character) end

function CS.Barotrauma.Items.Components.IdCard.OnItemLoaded() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.IdCard.Unequip(character) end

--- Makes the item inherit the condition from a linked wall or multiple - or in other words, makes it essentially treat the health of the wall as its own health. The wall section with the most damage determines the condition (i.e. the item will be fully broken if there's at least one fully broken wall section).
---@class CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall: CS.Barotrauma.Items.Components.ItemComponent
---@field private linkedWalls CS.Barotrauma.Structure[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall
CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall = {}

function CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall.OnMapLoaded() end

---@private
function CS.Barotrauma.Items.Components.InheritConditionFromLinkedWall.UpdateCondition() end

--- The base class for components holding the different functionalities of the item
---@class CS.Barotrauma.Items.Components.ItemComponent
--- Can the AI operation continue even when the character is outside any submarine?
---@field AIOperateAllowedOutside boolean
--- Can AI characters operate the component remotely, or do they need to go near it and select it first?
---@field AIOperateRemotely boolean
---@field AllowInGameEditing boolean
---@field AutoActivateOnUse boolean
---@field CanBeCombined boolean
---@field CanBePicked boolean
---@field CanBeSelected boolean
---@field CharacterUsable boolean
---@field CombatPriority number
---@field DeleteOnUse boolean
--- If enabled, the items inside any of the item containers on this item cannot be sold at an outpost. Use in similar cases as DontTransferInventoryBetweenSubs.
---@field DisallowSellingItemsFromContainer boolean
---@field DisplayMsg CS.Barotrauma.LocalizedString
--- If enabled, the contents of the item are not transferred when the player transfers items between subs. Use this if this component uses item containers in a way where removing the item from the container via external means would cause problems.
---@field DontTransferInventoryBetweenSubs boolean
---@field DrawHudWhenEquipped boolean
--- Item components that are rendered in the light map (and will appear emissive)
---@field DrawInLightMap fun(): CS.Barotrauma.Items.Components.IDrawableComponent
---@field Drawable boolean
---@field GuiFrameOffset CS.Microsoft.Xna.Framework.Point
---@field HasAnyStatusEffects boolean
---@field Identifier CS.Barotrauma.Identifier
---@field IgnoreSignals boolean
---@field InheritParentIsActive boolean
---@field IsActive boolean
---@field IsActiveConditionalComparison CS.Barotrauma.PropertyConditional.LogicalOperatorType
---@field Item CS.Barotrauma.Item
---@field LockGuiFramePosition boolean
--- Which sound should be played when manual sound selection type is selected? Not [Editable] because we don't want this visible in the editor for every component.
---@field ManuallySelectedSound integer
---@field Msg string
---@field Name string
--- The amount of camera offset when the item is selected, i.e. how far the camera can be moved from the item. A multiplier applied on the item's default OffsetOnSelectedMultiplier
---@field OffsetOnSelectedMultiplier number
---@field Parent CS.Barotrauma.Items.Components.ItemComponent
---@field PickKey CS.Barotrauma.InputType
---@field PickingMsg string
---@field PickingTime number
---@field RemoveOnCombined boolean
---@field SelectKey CS.Barotrauma.InputType
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
--- Is this component currently in a state where it should cause the item to deteriorate over time (e.g. currently being actively used)? See ShouldDeteriorate. Another way for components to cause deterioration is to set LastActiveTime manually as needed.
---@field ShouldCauseDeterioration boolean
--- Can be used by status effects or conditionals to the speed of the item
---@field Speed number
---@field UpdateWhenBroken boolean
---@field UpdateWhenInactive boolean
---@field DisabledRequiredItems CS.Barotrauma.RelatedItem[]
---@field InheritStatusEffects boolean
---@field IsActiveConditionals CS.Barotrauma.PropertyConditional[]
---@field OnActiveStateChanged fun(obj: boolean)
---@field OnUsed CS.Barotrauma.NamedEvent<CS.Barotrauma.Items.Components.ItemComponent.ItemUseInfo>
---@field RequiredItems table<CS.Barotrauma.RelatedItem.RelationType, CS.Barotrauma.RelatedItem[]>
---@field RequiredSkills CS.Barotrauma.Skill[]
---@field WasSecondaryUsed boolean
---@field WasUsed boolean
---@field protected aiUpdateTimer number
---@field protected canBeCombined boolean
---@field protected canBePicked boolean
---@field protected canBeSelected boolean
---@field protected characterUsable boolean
---@field protected delayedCorrectionCoroutine CS.Barotrauma.CoroutineHandle
---@field private drawable boolean
---@field private isActive boolean
---@field protected item CS.Barotrauma.Item
---@field protected name string
---@field originalElement CS.Barotrauma.ContentXElement
---@field private parent CS.Barotrauma.Items.Components.ItemComponent
---@field protected removeOnCombined boolean
---@field private statusEffectLists table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field protected AIUpdateInterval number
--- The default delay for delayed client-side corrections (see StartDelayedCorrection.
---@field protected CorrectionDelay number
---@field protected _drawInLightMap fun(): CS.Barotrauma.Items.Components.IDrawableComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ItemComponent
CS.Barotrauma.Items.Components.ItemComponent = {}

---@param type CS.Barotrauma.ActionType
---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
---@param useTarget CS.Barotrauma.Entity
---@param user CS.Barotrauma.Character
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@param attackMultiplier? number
function CS.Barotrauma.Items.Components.ItemComponent.ApplyStatusEffects(type, deltaTime, character, targetLimb, useTarget, user, worldPosition, attackMultiplier) end

--- If the item somehow prevents things from being placed in the hand slots at the moment, attempt to free the hands. Note that "normally" putting the item in the hand slots doesn't need to be accounted for there, that can be handled by the inventory. This is relevant for e.g. swappable prosthetics which may force an item into the hand slots.
---@param itemToEquip CS.Barotrauma.Item
---@param force? boolean
function CS.Barotrauma.Items.Components.ItemComponent.AttemptToFreeHands(itemToEquip, force) end

--- Called only when the item is equipped, return true to allow the character to interact with a NonInteractable item anyway
---@param character CS.Barotrauma.Character
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.BypassNonInteractableItem(character, item) end

--- Presumes that matching is already checked.
---@private
---@param relatedItem CS.Barotrauma.RelatedItem
---@param idCard CS.Barotrauma.Items.Components.IdCard
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.CheckIdCardAccess(relatedItem, idCard) end

--- Implement in a base class if the instances of the component contain some sort of data that isn't serialized using the normal serializable properties (i.e. some data that changes per-item and isn't loaded from the prefab, but that isn't a property marked with [Serialize] either), but that must be copied when cloning the item.
---@param original CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.ItemComponent.Clone(original) end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.Combine(item, user) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.CrewAIOperate(deltaTime, character, objective) end

--- Returns 0.0f-1.0f based on how well the Character can use the itemcomponent
---@param character CS.Barotrauma.Character
---@return number
---@overload fun(character: CS.Barotrauma.Character, requiredSkills: CS.Barotrauma.Skill[]): number
function CS.Barotrauma.Items.Components.ItemComponent.DegreeOfSuccess(character) end

--- a Character has dropped the item
---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.ItemComponent.Drop(dropper, setTransform) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemComponent.Equip(character) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.ItemComponent.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.ItemComponent.FlipY(relativeToSub) end

--- Returns all active status effects of all types, taking the potential overrides into account.
---@return fun(): CS.Barotrauma.StatusEffect
function CS.Barotrauma.Items.Components.ItemComponent.GetAllStatusEffects() end

--- Returns the status effect lists without taking the potential overrides into account. In most cases you'd want to use GetAllStatusEffects or ActionType) instead.
---@return table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
function CS.Barotrauma.Items.Components.ItemComponent.GetRawStatusEffectLists() end

---@return number
function CS.Barotrauma.Items.Components.ItemComponent.GetSkillMultiplier() end

--- Returns status effects of a specific type, taking the potential overrides into account. Zero memory allocation.
---@param type CS.Barotrauma.ActionType
---@return fun(): CS.Barotrauma.StatusEffect
function CS.Barotrauma.Items.Components.ItemComponent.GetStatusEffectsOfType(type) end

---@protected
---@param subElement CS.Barotrauma.ContentXElement
---@return string
function CS.Barotrauma.Items.Components.ItemComponent.GetTextureDirectory(subElement) end

--- Only checks if any of the Picked requirements are matched (used for checking id card(s)). Much simpler and a bit different than HasRequiredItems.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasAccess(character) end

---@param user CS.Barotrauma.Character
---@param addMessage boolean
---@param msg CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasRequiredContainedItems(user, addMessage, msg) end

---@param character CS.Barotrauma.Character
---@param addMessage boolean
---@param msg CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasRequiredItems(character, addMessage, msg) end

---@param character CS.Barotrauma.Character
---@return boolean
---@overload fun(character: CS.Barotrauma.Character): boolean, CS.Barotrauma.Skill
function CS.Barotrauma.Items.Components.ItemComponent.HasRequiredSkills(character) end

---@param type CS.Barotrauma.ActionType
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.HasStatusEffectsOfType(type) end

--- Returns true if the item is lacking required contained items, or if there's nothing with a non-zero condition inside.
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.IsEmpty(user) end

---@param element CS.Barotrauma.ContentXElement
---@param item CS.Barotrauma.Item
---@param errorMessages? boolean
---@return CS.Barotrauma.Items.Components.ItemComponent
---@overload fun(componentElement: CS.Barotrauma.ContentXElement, usePrefabValues: boolean, idRemap: CS.Barotrauma.IdRemap, isItemSwap: boolean)
function CS.Barotrauma.Items.Components.ItemComponent.Load(element, item, errorMessages) end

---@private
---@param subElement CS.Barotrauma.ContentXElement
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.LoadElemProjSpecific(subElement) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.ItemComponent.Move(amount, ignoreContacts) end

--- Called when the item has an ItemContainer and the contents inside of it changed.
function CS.Barotrauma.Items.Components.ItemComponent.OnInventoryChanged() end

--- Called when the condition of the item drops to 0, before the OnBroken status effects are applied.
function CS.Barotrauma.Items.Components.ItemComponent.OnItemBroken() end

--- Called when all the components of the item have been loaded. Use to initialize connections between components and such.
function CS.Barotrauma.Items.Components.ItemComponent.OnItemLoaded() end

--- Called when the item component is loaded from a character inventory.
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemComponent.OnLoadCharacterInventory(character) end

--- Called when all items have been loaded. Use to initialize connections between items.
function CS.Barotrauma.Items.Components.ItemComponent.OnMapLoaded() end

function CS.Barotrauma.Items.Components.ItemComponent.OnScaleChanged() end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ItemComponent.OverrideRequiredItems(element) end

function CS.Barotrauma.Items.Components.ItemComponent.ParseMsg() end

--- a Character has picked the item
---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.Pick(picker) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ItemComponent.ReceiveSignal(signal, connection) end

function CS.Barotrauma.Items.Components.ItemComponent.Remove() end

---@protected
function CS.Barotrauma.Items.Components.ItemComponent.RemoveComponentSpecific() end

function CS.Barotrauma.Items.Components.ItemComponent.Reset() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.ItemComponent.Save(parentElement) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.SecondaryUse(deltaTime, character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.Select(character) end

---@return CS.Barotrauma.Items.Components.ItemComponent.IEventData
function CS.Barotrauma.Items.Components.ItemComponent.ServerGetEventData() end

---@private
---@param isActive boolean
function CS.Barotrauma.Items.Components.ItemComponent.SetActiveState(isActive) end

---@param isDisabled boolean
function CS.Barotrauma.Items.Components.ItemComponent.SetDisabled(isDisabled) end

---@param element CS.Barotrauma.ContentXElement
---@param allowEmpty? boolean
function CS.Barotrauma.Items.Components.ItemComponent.SetRequiredItems(element, allowEmpty) end

--- Remove the component so that it doesn't appear to exist in the game world (stop sounds, remove bodies etc) but don't reset anything that's required for cloning the item
function CS.Barotrauma.Items.Components.ItemComponent.ShallowRemove() end

---@protected
function CS.Barotrauma.Items.Components.ItemComponent.ShallowRemoveComponentSpecific() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemComponent.Unequip(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemComponent.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemComponent.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.Use(deltaTime, character) end

---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.ValidateEventData(data) end

---@protected
---@generic T
---@param generic0 userdata
---@param container CS.Barotrauma.Items.Components.ItemContainer
---@param character CS.Barotrauma.Character
---@param currentObjective CS.Barotrauma.AIObjective
---@param itemCount integer
---@param equip boolean
---@param removeEmpty boolean
---@param spawnItemIfNotFound? boolean
---@param dropItemOnDeselected? boolean
---@return CS.Barotrauma.AIObjectiveContainItem
function CS.Barotrauma.Items.Components.ItemComponent.AIContainItems(generic0, container, character, currentObjective, itemCount, equip, removeEmpty, spawnItemIfNotFound, dropItemOnDeselected) end

---@protected
---@generic T
---@param generic0 userdata
---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return T
function CS.Barotrauma.Items.Components.ItemComponent.ExtractEventData(generic0, data) end

---@protected
---@generic T
---@param generic0 userdata
---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return boolean
---@return T
function CS.Barotrauma.Items.Components.ItemComponent.TryExtractEventData(generic0, data) end

---@class CS.Barotrauma.Items.Components.ItemComponent.IEventData
CS.Barotrauma.Items.Components.ItemComponent.IEventData = {}

---@class CS.Barotrauma.Items.Components.ItemComponent.ItemUseInfo
---@field Item CS.Barotrauma.Item
---@field User CS.Barotrauma.Character
---@overload fun(Item: CS.Barotrauma.Item, User: CS.Barotrauma.Character): CS.Barotrauma.Items.Components.ItemComponent.ItemUseInfo
CS.Barotrauma.Items.Components.ItemComponent.ItemUseInfo = {}

---@class CS.Barotrauma.Items.Components.ItemContainer: CS.Barotrauma.Items.Components.ItemComponent
---@field AccessOnlyWhenBroken boolean
---@field AllSubContainableItems CS.Barotrauma.RelatedItem[]
---@field AllowAccess boolean
---@field AllowAccessWhenDropped boolean
---@field AllowDragAndDrop boolean
---@field AllowSwappingContainedItems boolean
---@field AlwaysContainedItemsSpawned boolean
---@field AutoFill boolean
---@field AutoInject boolean
---@field AutoInjectThreshold number
---@field AutoInteractWithContained boolean
---@field AutoInteractWithContainedTags string
---@field Capacity integer
---@field ContainableItemIdentifiers fun(): CS.Barotrauma.Identifier
---@field ContainableItems CS.Barotrauma.RelatedItem[]
---@field ContainableRestrictions string
--- Can be used by status effects
---@field ContainedItemCount integer
--- Can be used by status effects
---@field ContainedNonBrokenItemCount integer
---@field DrawInventory boolean
---@field ExtraStackSize integer
---@field HideItems boolean
--- Can be used by status effects to check whether the inventory is full.
---@field IsFull boolean
---@field ItemInterval CS.Microsoft.Xna.Framework.Vector2
---@field ItemPos CS.Microsoft.Xna.Framework.Vector2
---@field ItemRotation number
---@field ItemsPerRow integer
---@field ItemsUseInventoryPlacement boolean
--- Can be used by status effects to lock the inventory
---@field Locked boolean
--- The capacity of the main container without taking the sub containers into account. Only differs when there's a sub container defined for the component.
---@field MainContainerCapacity integer
---@field MaxStackSize integer
---@field QuickUseMovesItemsInside boolean
---@field RemoveContainedItemsOnDeconstruct boolean
---@field ShowContainerType boolean
---@field ShowMergeButton boolean
---@field ShowSortButton boolean
---@field SlotsPerRow integer
---@field SpawnWithId string
---@field SpawnWithIdOnce boolean
---@field SpawnWithIdWhenBroken boolean
---@field HasSubContainers boolean
---@field Inventory CS.Barotrauma.ItemInventory
---@field OnContainedItemsChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Items.Components.ItemContainer>
---@field private activeContainedItems CS.Barotrauma.Items.Components.ItemContainer.ActiveContainedItem[]
---@field private autoInjectCooldown number
---@field private autoInteractWithContainedTags fun(): CS.Barotrauma.Identifier
---@field private capacity integer
---@field private containableItemIdentifiers fun(): CS.Barotrauma.Identifier
---@field private containableRestrictions fun(): CS.Barotrauma.Identifier
---@field private containedItems CS.Barotrauma.Items.Components.ItemContainer.ContainedItem[]
---@field hasSignalConnections boolean
---@field private hideItems boolean
---@field private initializingLoadedItems boolean
---@field private itemIds integer[][]
---@field private itemRotation number
---@field private maxStackSize integer
---@field private prevContainedItemRefreshPosition CS.Microsoft.Xna.Framework.Vector2
---@field private prevContainedItemRefreshRotation number
---@field private prevTotalConditionPercentage number
---@field private prevTotalConditionValue number
---@field private prevTotalItems integer
---@field private slotRestrictions CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions[]
---@field private subContainersCanAutoInject boolean
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@field private totalConditionPercentageString string
---@field private totalConditionValueString string
---@field private totalItemsString string
---@field private AutoInjectInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ItemContainer
CS.Barotrauma.Items.Components.ItemContainer = {}

---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.BlameEquipperForDeath() end

---@private
---@param containedItem CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.CanAutoInteractWithContained(containedItem) end

---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab): boolean
---@overload fun(item: CS.Barotrauma.Item, index: integer): boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, index: integer): boolean
function CS.Barotrauma.Items.Components.ItemContainer.CanBeContained(item) end

---@param item CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.Combine(item, user) end

---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.ContainsItemsWithSameIdentifier(item) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.ItemContainer.Drop(dropper, setTransform) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemContainer.Equip(character) end

---@private
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.RelatedItem
function CS.Barotrauma.Items.Components.ItemContainer.FindContainableItem(item) end

--- Returns the index of the first slot whose restrictions match the specified tag or identifier
---@param itemTagOrIdentifier CS.Barotrauma.Identifier
---@return integer | nil
function CS.Barotrauma.Items.Components.ItemContainer.FindSuitableSubContainerIndex(itemTagOrIdentifier) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.ItemContainer.FlipX(relativeToSub) end

---@private
---@param drawPosition boolean
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.GetContainedPosition(drawPosition) end

---@param slotIndex integer
---@return integer
function CS.Barotrauma.Items.Components.ItemContainer.GetMaxStackSize(slotIndex) end

---@param character CS.Barotrauma.Character
---@param addMessage boolean
---@param msg CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.HasRequiredItems(character, addMessage, msg) end

--- Is the container currently accessible. Use this method for checking the accessibility logic, instead of using custom logic on the properties. Use LocalizedString) instead to do a transitive check, where the items of the character are also checked.
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.IsAccessible() end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.ItemContainer.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.ItemContainer.Move(amount, ignoreContacts) end

---@param containedItem CS.Barotrauma.Item
---@param triggerOnInsertedEffects? boolean
function CS.Barotrauma.Items.Components.ItemContainer.OnItemContained(containedItem, triggerOnInsertedEffects) end

function CS.Barotrauma.Items.Components.ItemContainer.OnItemLoaded() end

---@param containedItem CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.ItemContainer.OnItemRemoved(containedItem) end

function CS.Barotrauma.Items.Components.ItemContainer.OnMapLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.Pick(picker) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ItemContainer.ReceiveSignal(signal, connection) end

---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ItemContainer.ReloadContainableRestrictions(element) end

---@protected
function CS.Barotrauma.Items.Components.ItemContainer.RemoveComponentSpecific() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.ItemContainer.Save(parentElement) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.Select(character) end

---@private
---@param active boolean
function CS.Barotrauma.Items.Components.ItemContainer.SetContainedActive(active) end

function CS.Barotrauma.Items.Components.ItemContainer.SetContainedItemPositions() end

--- Set the positions of the contained items if this item has moved/rotated enough
---@private
function CS.Barotrauma.Items.Components.ItemContainer.SetContainedItemPositionsIfNeeded() end

---@protected
function CS.Barotrauma.Items.Components.ItemContainer.ShallowRemoveComponentSpecific() end

---@private
---@param activeContainedItem CS.Barotrauma.Items.Components.ItemContainer.ActiveContainedItem
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.ShouldApplyEffects(activeContainedItem) end

---@param identifiersOrTags string[]
---@return boolean
---@return boolean
---@overload fun(item: CS.Barotrauma.Item): boolean, boolean
function CS.Barotrauma.Items.Components.ItemContainer.ShouldBeContained(identifiersOrTags) end

---@private
function CS.Barotrauma.Items.Components.ItemContainer.TrySpawnAlwaysContainedItems() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemContainer.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemContainer.UpdateBroken(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.ItemContainer.ActiveContainedItem
---@field BlameEquipperForDeath boolean
---@field ExcludeBroken boolean
---@field ExcludeFullCondition boolean
---@field Item CS.Barotrauma.Item
---@field StatusEffect CS.Barotrauma.StatusEffect
---@overload fun(Item: CS.Barotrauma.Item, StatusEffect: CS.Barotrauma.StatusEffect, ExcludeBroken: boolean, ExcludeFullCondition: boolean, BlameEquipperForDeath: boolean): CS.Barotrauma.Items.Components.ItemContainer.ActiveContainedItem
CS.Barotrauma.Items.Components.ItemContainer.ActiveContainedItem = {}

---@class CS.Barotrauma.Items.Components.ItemContainer.ContainedItem
---@field Hide boolean
---@field Item CS.Barotrauma.Item
---@field ItemPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field Rotation number
---@overload fun(Item: CS.Barotrauma.Item, Hide: boolean, ItemPos: (CS.Microsoft.Xna.Framework.Vector2 | nil), Rotation: number): CS.Barotrauma.Items.Components.ItemContainer.ContainedItem
CS.Barotrauma.Items.Components.ItemContainer.ContainedItem = {}

---@class CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions
---@field AutoInject boolean
---@field ContainableItems CS.Barotrauma.RelatedItem[]
---@field MaxStackSize integer
---@overload fun(maxStackSize: integer, containableItems: CS.Barotrauma.RelatedItem[], autoInject: boolean): CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions
CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions = {}

---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab): boolean
---@overload fun(identifierOrTag: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions.MatchesItem(item) end

---@class CS.Barotrauma.Items.Components.ItemLabel: CS.Barotrauma.Items.Components.ItemComponent
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field IgnoreLocalization boolean
---@field Padding CS.Microsoft.Xna.Framework.Vector4
---@field Text string
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field TextScale number
---@field private lastSentText string
---@field private prevColorSignal string
---@field private sendStateCoroutine CS.Barotrauma.CoroutineHandle
---@field private sendStateTimer number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ItemLabel
CS.Barotrauma.Items.Components.ItemLabel = {}

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.ItemLabel.Move(amount, ignoreContacts) end

---@private
function CS.Barotrauma.Items.Components.ItemLabel.OnStateChanged() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ItemLabel.ReceiveSignal(signal, connection) end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Items.Components.ItemLabel.SendStateAfterDelay() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ItemLabel.ServerEventWrite(msg, c, extraData) end

---@class CS.Barotrauma.Items.Components.Ladder: CS.Barotrauma.Items.Components.ItemComponent
---@field List CS.Barotrauma.Items.Components.Ladder[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Ladder
CS.Barotrauma.Items.Components.Ladder = {}

---@protected
function CS.Barotrauma.Items.Components.Ladder.RemoveComponentSpecific() end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Ladder.Select(character) end

---@class CS.Barotrauma.Items.Components.LegacyFoliageConfig
---@field Rotation number
---@field Scale number
---@field Variant integer
---@field EmptyConfig CS.Barotrauma.Items.Components.LegacyFoliageConfig
---@field EmptyConfigValue integer
---@overload fun(): CS.Barotrauma.Items.Components.LegacyFoliageConfig
CS.Barotrauma.Items.Components.LegacyFoliageConfig = {}

---@param value integer
---@return CS.Barotrauma.Items.Components.LegacyFoliageConfig
function CS.Barotrauma.Items.Components.LegacyFoliageConfig.Deserialize(value) end

---@return integer
function CS.Barotrauma.Items.Components.LegacyFoliageConfig.Serialize() end

---@return CS.Barotrauma.Items.Components.FoliageConfig
function CS.Barotrauma.Items.Components.LegacyFoliageConfig.ToNewFormat() end

---@class CS.Barotrauma.Items.Components.LevelResource: CS.Barotrauma.Items.Components.ItemComponent
---@field Attached boolean
---@field DeattachDuration number
---@field DeattachTimer number
---@field RandomOffsetFromWall number
---@field private deattachTimer number
---@field private holdable CS.Barotrauma.Items.Components.Holdable
---@field private lastSentDeattachTimer number
---@field private trigger CS.Barotrauma.PhysicsBody
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.LevelResource
CS.Barotrauma.Items.Components.LevelResource = {}

---@private
function CS.Barotrauma.Items.Components.LevelResource.CreateTriggerBody() end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.LevelResource.Move(amount, ignoreContacts) end

function CS.Barotrauma.Items.Components.LevelResource.OnItemLoaded() end

---@protected
function CS.Barotrauma.Items.Components.LevelResource.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.LevelResource.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.LevelResource.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.LightComponent: CS.Barotrauma.Items.Components.Powered
---@field AlphaBlend boolean
---@field BlinkFrequency number
---@field CastShadows boolean
---@field DrawBehindSubs boolean
---@field Flicker number
---@field FlickerSpeed number
---@field IgnoreContinuousToggle boolean
---@field IsActive boolean
--- Returns true if the blue component of the light is twice as bright as the red and green. Can be used by StatusEffects.
---@field IsBlue boolean
--- Returns true if this light is currently emitting plant light (brightness of normal light checked only because it implicitly checks voltage etc).
---@field IsEmittingPlantLight boolean
--- Returns true if the green component of the light is twice as bright as the red and blue. Can be used by StatusEffects.
---@field IsGreen boolean
---@field IsOn boolean
--- Returns true if the red component of the light is twice as bright as the blue and green. Can be used by StatusEffects.
---@field IsRed boolean
---@field LightColor CS.Microsoft.Xna.Framework.Color
---@field LightOffset CS.Microsoft.Xna.Framework.Vector2
--- Returns the world position of the light source, accounting for LightOffset.
---@field LightWorldPosition CS.Microsoft.Xna.Framework.Vector2
--- How much "plant light" this light emits for growing plants. When set to a value > 0, the light will be registered as a plant light source and planters will check line of sight to determine if they receive this light.
---@field PlantLight number
---@field PulseAmount number
---@field PulseFrequency number
---@field Range number
---@field Rotation number
---@field ShouldCauseDeterioration boolean
---@field ZapSoundTag string
---@field ParentBody CS.Barotrauma.PhysicsBody
---@field TemporaryFlickerTimer number
---@field private blinkFrequency number
---@field private castShadows boolean
---@field private drawBehindSubs boolean
---@field private flicker number
---@field private flickerSpeed number
---@field private isOn boolean
---@field private lastSentState boolean
---@field private lastToggleSignalTime number
--- The current brightness of the light source, affected by powerconsumption/voltage
---@field private lightBrightness number
---@field private lightColor CS.Microsoft.Xna.Framework.Color
---@field private plantLight number
---@field private prevColorSignal string
---@field private pulseAmount number
---@field private pulseFrequency number
---@field private range number
---@field private rotation number
---@field private sendStateCoroutine CS.Barotrauma.CoroutineHandle
---@field private sendStateTimer number
---@field private turret CS.Barotrauma.Items.Components.Turret
--- All light sources that emit plant light (PlantLight > 0 and currently on). Used for raycast-based plant light calculations.
---@field ActivePlantLightSources fun(): CS.Barotrauma.Items.Components.LightComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.LightComponent
CS.Barotrauma.Items.Components.LightComponent = {}

function CS.Barotrauma.Items.Components.LightComponent.CheckIfNeedsUpdate() end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.LightComponent.Drop(dropper, setTransform) end

--- Is the item currently in an inventory, and visible in that inventory? E.g. held by a character or on a shelf that shows the contained items.
---@private
---@return boolean
function CS.Barotrauma.Items.Components.LightComponent.IsVisibleInInventory() end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.LightComponent.Move(amount, ignoreContacts) end

function CS.Barotrauma.Items.Components.LightComponent.OnItemLoaded() end

function CS.Barotrauma.Items.Components.LightComponent.OnMapLoaded() end

---@private
function CS.Barotrauma.Items.Components.LightComponent.OnStateChanged() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.LightComponent.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.LightComponent.RemoveComponentSpecific() end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Items.Components.LightComponent.SendStateAfterDelay() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.LightComponent.ServerEventWrite(msg, c, extraData) end

function CS.Barotrauma.Items.Components.LightComponent.SetLightSourceTransform() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.LightComponent.Update(deltaTime, cam) end

---@private
---@param target CS.Barotrauma.AITarget
function CS.Barotrauma.Items.Components.LightComponent.UpdateAITarget(target) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.LightComponent.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.LightComponent.Use(deltaTime, character) end

---@class CS.Barotrauma.Items.Components.LimbPos
---@field LimbType CS.Barotrauma.LimbType
---@field Name string
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field AllowUsingLimb boolean
---@overload fun(limbType: CS.Barotrauma.LimbType, position: CS.Microsoft.Xna.Framework.Vector2, allowUsingLimb: boolean): CS.Barotrauma.Items.Components.LimbPos
CS.Barotrauma.Items.Components.LimbPos = {}

--- Item component used by SpawnItemOnSelected for keeping a reference to the character that is currently selecting the controller. Also provides functionality for changing the inventory sprite of the item based on the linked character.
---@class CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field Character CS.Barotrauma.Character
---@field DeconstructTimeMultiplier number
---@field DoesBleed boolean
---@field MaxDeconstructTimeMultiplier number
---@field RemoveItemIfCharacterNull boolean
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent
CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.UpdateLinkedCharacter(character) end

---@class CS.Barotrauma.Items.Components.MeleeWeapon: CS.Barotrauma.Items.Components.Holdable
---@field AllowHitMultiple boolean
---@field Attack CS.Barotrauma.Attack
---@field HitOnlyCharacters boolean
---@field Hitting boolean
---@field Range number
---@field Reload number
---@field Swing boolean
---@field SwingForce CS.Microsoft.Xna.Framework.Vector2
---@field SwingPos CS.Microsoft.Xna.Framework.Vector2
---@field User CS.Barotrauma.Character
--- Defines items that boost the weapon functionality, like battery cell for stun batons.
---@field PreferredContainedItems fun(): CS.Barotrauma.Identifier
---@field private hitPos number
---@field private hitTargets fun(): CS.Barotrauma.Entity
---@field private hitting boolean
---@field private impactQueue fun(): CS.FarseerPhysics.Dynamics.Fixture
---@field private originalAttack CS.Barotrauma.Attack
---@field private range number
---@field private reload number
---@field private reloadTimer number
---@field private serverLogger CS.System.Text.StringBuilder
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.MeleeWeapon
CS.Barotrauma.Items.Components.MeleeWeapon = {}

--- Activate sleeping ragdolls that are close enough to hit with the weapon (otherwise the collision will not be registered)
---@private
function CS.Barotrauma.Items.Components.MeleeWeapon.ActivateNearbySleepingCharacters() end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.MeleeWeapon.Drop(dropper, setTransform) end

---@private
function CS.Barotrauma.Items.Components.MeleeWeapon.EndHit() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.MeleeWeapon.Equip(character) end

---@private
---@param targetFixture CS.FarseerPhysics.Dynamics.Fixture
function CS.Barotrauma.Items.Components.MeleeWeapon.HandleImpact(targetFixture) end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Items.Components.MeleeWeapon.OnCollision(f1, f2, contact) end

---@private
function CS.Barotrauma.Items.Components.MeleeWeapon.RestoreCollision() end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.MeleeWeapon.SecondaryUse(deltaTime, character) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.MeleeWeapon.SetUser(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MeleeWeapon.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MeleeWeapon.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.MeleeWeapon.Use(deltaTime, character) end

---@class CS.Barotrauma.Items.Components.MemoryComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field MaxValueLength integer
---@field Value string
---@field Writeable boolean
---@field private lastSentValue string
---@field private maxValueLength integer
---@field private sendStateCoroutine CS.Barotrauma.CoroutineHandle
---@field private sendStateTimer number
---@field private value string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.MemoryComponent
CS.Barotrauma.Items.Components.MemoryComponent = {}

---@private
function CS.Barotrauma.Items.Components.MemoryComponent.OnStateChanged() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.MemoryComponent.ReceiveSignal(signal, connection) end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Items.Components.MemoryComponent.SendStateAfterDelay() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.MemoryComponent.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MemoryComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.MiniMap: CS.Barotrauma.Items.Components.Powered
---@field EnableElectricalView boolean
---@field EnableHullStatus boolean
---@field EnableItemFinder boolean
---@field RequireOxygenDetectors boolean
---@field RequireWaterDetectors boolean
---@field ShowHullIntegrity boolean
---@field private hasPower boolean
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.MiniMap
CS.Barotrauma.Items.Components.MiniMap = {}

--- Power consumption of the MiniMap. Only consume power when active and adjust consumption based on condition.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.MiniMap.GetCurrentPowerConsumption(connection) end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.MiniMap.Pick(picker) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MiniMap.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.MiniMap.HullData
---@field Cards fun(): CS.Barotrauma.Items.Components.IdCard
---@field Distort boolean
---@field DistortionTimer number
---@field HullOxygenAmount number | nil
---@field HullWaterAmount number | nil
---@field LastOxygenDataTime number
---@field LastWaterDataTime number
---@field LinkedHulls CS.Barotrauma.Hull[]
---@field ReceivedOxygenAmount number | nil
---@field ReceivedWaterAmount number | nil
---@overload fun(): CS.Barotrauma.Items.Components.MiniMap.HullData
CS.Barotrauma.Items.Components.MiniMap.HullData = {}

---@class CS.Barotrauma.Items.Components.ModuloComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field Modulus number
---@field private modulus number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ModuloComponent
CS.Barotrauma.Items.Components.ModuloComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ModuloComponent.ReceiveSignal(signal, connection) end

---@class CS.Barotrauma.Items.Components.MotionSensor: CS.Barotrauma.Items.Components.ItemComponent
---@field DetectOffset CS.Microsoft.Xna.Framework.Vector2
---@field DetectOwnMotion boolean
---@field FalseOutput string
---@field IgnoreDead boolean
---@field MaxOutputLength integer
---@field MinimumVelocity number
---@field MotionDetected boolean
---@field Output string
---@field RangeX number
---@field RangeY number
---@field Target CS.Barotrauma.Items.Components.MotionSensor.TargetType
---@field TargetCharacters string
---@field TransformedDetectOffset CS.Microsoft.Xna.Framework.Vector2
---@field UpdateInterval number
---@field private _target CS.Barotrauma.Items.Components.MotionSensor.TargetType
---@field private detectOffset CS.Microsoft.Xna.Framework.Vector2
---@field private falseOutput string
---@field private maxOutputLength integer
---@field private output string
---@field private rangeX number
---@field private rangeY number
---@field private targetCharacters fun(): CS.Barotrauma.Identifier
---@field private triggerFromHumans boolean
---@field private triggerFromMonsters boolean
---@field private triggerFromOutposts boolean
---@field private triggerFromPets boolean
---@field private triggerFromSubs boolean
---@field private triggerFromWalls boolean
---@field private updateTimer number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.MotionSensor
CS.Barotrauma.Items.Components.MotionSensor = {}

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.MotionSensor.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.MotionSensor.Save(parentElement) end

---@param character CS.Barotrauma.Character
---@return boolean
---@overload fun(character: CS.Barotrauma.Character, triggerFromHumans: boolean, triggerFromPets: boolean, triggerFromMonsters: boolean): boolean
function CS.Barotrauma.Items.Components.MotionSensor.TriggersOn(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MotionSensor.Update(deltaTime, cam) end

---@enum CS.Barotrauma.Items.Components.MotionSensor.TargetType
CS.Barotrauma.Items.Components.MotionSensor.TargetType = {
    Human = 1,
    Monster = 2,
    Wall = 4,
    Pet = 8,
    Any = 15,
    Submarine = 16,
    Outpost = 32,
}

--- A component with multiple inputs and one output. Can be used to choose which input the component passes signals to the output from.
---@class CS.Barotrauma.Items.Components.MultiplexerComponent: CS.Barotrauma.Items.Components.ConnectionSelectorComponent
---@field protected InputNameMoveInput string
---@field protected InputNameSetConnection string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.MultiplexerComponent
CS.Barotrauma.Items.Components.MultiplexerComponent = {}

---@protected
---@param connectionIndex integer
---@return string
function CS.Barotrauma.Items.Components.MultiplexerComponent.GetConnectionName(connectionIndex) end

---@protected
---@return fun(): CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.MultiplexerComponent.GetConnections() end

function CS.Barotrauma.Items.Components.MultiplexerComponent.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.MultiplexerComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MultiplexerComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.MultiplyComponent: CS.Barotrauma.Items.Components.ArithmeticComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.MultiplyComponent
CS.Barotrauma.Items.Components.MultiplyComponent = {}

---@protected
---@param signal1 number
---@param signal2 number
---@return number
function CS.Barotrauma.Items.Components.MultiplyComponent.Calculate(signal1, signal2) end

---@class CS.Barotrauma.Items.Components.NameTag: CS.Barotrauma.Items.Components.ItemComponent
---@field WrittenName string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.NameTag
CS.Barotrauma.Items.Components.NameTag = {}

---@class CS.Barotrauma.Items.Components.NotComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field ContinuousOutput boolean
---@field private continuousOutput boolean
---@field private signalReceived boolean
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.NotComponent
CS.Barotrauma.Items.Components.NotComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.NotComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.NotComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.OrComponent: CS.Barotrauma.Items.Components.BooleanOperatorComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.OrComponent
CS.Barotrauma.Items.Components.OrComponent = {}

---@protected
---@param numTrueInputs integer
---@return boolean
function CS.Barotrauma.Items.Components.OrComponent.GetOutput(numTrueInputs) end

---@class CS.Barotrauma.Items.Components.OscillatorComponent: CS.Barotrauma.Items.Components.ItemComponent
---@field Frequency number
---@field OutputType CS.Barotrauma.Items.Components.OscillatorComponent.WaveType
---@field private frequency number
---@field private phase number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.OscillatorComponent
CS.Barotrauma.Items.Components.OscillatorComponent = {}

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.OscillatorComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.OscillatorComponent.Update(deltaTime, cam) end

---@enum CS.Barotrauma.Items.Components.OscillatorComponent.WaveType
CS.Barotrauma.Items.Components.OscillatorComponent.WaveType = {
    Pulse = 0,
    Sawtooth = 1,
    Sine = 2,
    Square = 3,
    Triangle = 4,
}

---@class CS.Barotrauma.Items.Components.OutpostTerminal: CS.Barotrauma.Items.Components.ItemComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.OutpostTerminal
CS.Barotrauma.Items.Components.OutpostTerminal = {}

---@class CS.Barotrauma.Items.Components.OxygenDetector: CS.Barotrauma.Items.Components.ItemComponent
---@field OxygenSignal string
---@field private prevSentOxygenValue integer
---@field LowOxygenPercentage integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.OxygenDetector
CS.Barotrauma.Items.Components.OxygenDetector = {}

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenDetector.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.OxygenGenerator: CS.Barotrauma.Items.Components.Powered
---@field CurrFlow number
---@field GeneratedAmount number
--- Deteriorate when generating oxygen
---@field ShouldCauseDeterioration boolean
---@field private generatedAmount number
---@field private totalHullVolume number
---@field private ventList CS.System.ValueTuple<CS.Barotrauma.Items.Components.Vent, number>[]
---@field private ventUpdateTimer number
---@field private VentUpdateInterval number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.OxygenGenerator
CS.Barotrauma.Items.Components.OxygenGenerator = {}

--- Power consumption of the Oxygen Generator. Only consume power when active and adjust consumption based on condition.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.OxygenGenerator.GetCurrentPowerConsumption(connection) end

---@param targetVent CS.Barotrauma.Items.Components.Vent
---@return number
function CS.Barotrauma.Items.Components.OxygenGenerator.GetVentOxygenFlow(targetVent) end

--- Finds all the linked vents and calculates how much oxygen should be distributed to each of them based on the hull volumes.
function CS.Barotrauma.Items.Components.OxygenGenerator.GetVents() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenGenerator.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.OxygenGenerator.UpdateBroken(deltaTime, cam) end

---@private
---@param deltaOxygen number
---@param deltaTime number
function CS.Barotrauma.Items.Components.OxygenGenerator.UpdateVents(deltaOxygen, deltaTime) end

---@class CS.Barotrauma.Items.Components.Pickable: CS.Barotrauma.Items.Components.ItemComponent
--- Which slots the item can be placed in when this component is used to pick it up. Each entry is one combination of slots, ie. several entries mean any one of them will do, while several flags within a single entry mean the item needs all of them at once (eg. "RightHand,LeftHand" = either hand, "bothhands" = both hands simultaneously). Read-only, because AllowedSlots caches these from all of that item's components. Use InvSlotType}) to change them during runtime.
---@field AllowedSlots fun(): CS.Barotrauma.InvSlotType
--- Which type of slot the item is allowed to go to by default if not defined in the XML.
---@field protected DefaultAllowedSlot CS.Barotrauma.InvSlotType
---@field IsAttached boolean
--- True while a timed pick is currently underway. Only possible when PickingTime > 0.
---@field protected IsPickInProgress boolean
---@field Picker CS.Barotrauma.Character
--- True once the pick timer has reached the item's PickingTime, or PickingTime is 0.
---@field PickingDone boolean
---@field private activePicker CS.Barotrauma.Character
---@field protected allowedSlots CS.Barotrauma.InvSlotType[]
---@field private pickTimer number
---@field protected picker CS.Barotrauma.Character
---@field private pickingCoroutine CS.Barotrauma.CoroutineHandle
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Pickable
CS.Barotrauma.Items.Components.Pickable = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Pickable.ClientEventRead(msg, sendingTime) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Pickable.Drop(dropper, setTransform) end

---@protected
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Pickable.DropConnectedWires(character) end

---@param picker CS.Barotrauma.Character
---@return boolean
---@overload fun(picker: CS.Barotrauma.Character, pickDroppedStack: boolean, playSound?: boolean): boolean
function CS.Barotrauma.Items.Components.Pickable.OnPicked(picker) end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Pickable.Pick(picker) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Pickable.ServerEventWrite(msg, c, extraData) end

---@param slots fun(): CS.Barotrauma.InvSlotType
function CS.Barotrauma.Items.Components.Pickable.SetAllowedSlots(slots) end

---@protected
---@param picker CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Pickable.StopPicking(picker) end

---@private
---@param picker CS.Barotrauma.Character
---@param requiredTime number
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Items.Components.Pickable.WaitForPick(picker, requiredTime) end

---@enum CS.Barotrauma.Items.Components.PickerAction
CS.Barotrauma.Items.Components.PickerAction = {
    UprootOrPlant = 0,
    EmptyPlanter = 1,
}

---@enum CS.Barotrauma.Items.Components.PlantItemType
CS.Barotrauma.Items.Components.PlantItemType = {
    Seed = 0,
    Fertilizer = 1,
}

---@class CS.Barotrauma.Items.Components.PlantSlot
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field Size integer
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.PlantSlot
---@overload fun(offset: CS.Microsoft.Xna.Framework.Vector2, size: integer): CS.Barotrauma.Items.Components.PlantSlot
CS.Barotrauma.Items.Components.PlantSlot = {}

---@class CS.Barotrauma.Items.Components.Planter: CS.Barotrauma.Items.Components.Pickable
---@field CurrentWater number
--- Workaround to the Planter component being Pickable despite all of the vanilla planter items also having a Holdable component. That means that even if we'd make the Holdable only go to the hand slots, it would still go to the "Any" slots too because of this Planter component that would by default allow the item go to "Any". We could also make Planter not be a subclass of Pickable, but it could cause backwards compatibility issues, and the "picking" action is used for uprooting.
---@field protected DefaultAllowedSlot CS.Barotrauma.InvSlotType
---@field DontTransferInventoryBetweenSubs boolean
---@field Fertilizer number
---@field FertilizerCapacity number
---@field HasBeenPlaced boolean
--- Whether the planter has sufficient input voltage to operate (wire output, interfacing with planter goggles, indicator light). For backwards compatibility, falls back to true if the planter has no "Powered" component.
---@field HasPower boolean
---@field MaxWater number
---@field private NeedsUpdate boolean
--- Current fertilizer level as a normalized value (0-1).
---@field NormalizedFertilizerLevel number
--- Current water level as a normalized value (0-1).
---@field NormalizedWaterLevel number
--- Amount of plant light available for this planter's growables. Uses raycast-based line-of-sight checks from average growable position to sources of plant light. Clamped to get a 0-100% value for simplicity, though actually the light amounts are absolute and arbitrary.
---@field PlantLightAmount number
---@field private PlantLightRecalculationInterval number
---@field Salinity number
---@field SaltAbsorptionRate number
---@field ShowTargetWaterLevel boolean
---@field TargetWaterLevel number
---@field WaterAboveTarget boolean
---@field WateringWhenFlooded number
---@field GrowableSeeds CS.Barotrauma.Items.Components.Growable[]
---@field PlantSlots table<integer, CS.Barotrauma.Items.Components.PlantSlot>
---@field private SuitableSeeds CS.Barotrauma.RelatedItem[]
---@field private cachedPlantLightAmount number
---@field private container CS.Barotrauma.Items.Components.ItemContainer
---@field private dragDroppedItem CS.Barotrauma.Item
---@field private fertilizer number
---@field private fertilizerPercentSignal string
--- Cached average midpoint of all vines across all growables in this planter, as a local offset from the planter's position. Updated when vines are added.
---@field private growablesAverageMidpoint CS.Microsoft.Xna.Framework.Vector2
---@field private growthTickTimer number
---@field private hasConnectionPanel boolean
---@field private healthPercentSignal string
---@field private lastKnownHull CS.Barotrauma.Hull
---@field private lastSentFertilizer number
---@field private lastSentSalinity number
---@field private lastSentTargetWaterLevel number
---@field private lastSentWater number
---@field private lightSignal string
---@field private pendingAction CS.Barotrauma.Items.Components.PickerAction
---@field private plantLightRecalculationTimer number
---@field private poweredComponent CS.Barotrauma.Items.Components.Powered
---@field private prevSentFertilizerPercent integer
---@field private prevSentHealthPercent integer
---@field private prevSentLight integer
---@field private prevSentSalinityFixed integer
---@field private prevSentWaterPercent integer
---@field private salinity number
---@field private salinitySignal string
---@field private serverUpdateTimer number
---@field private targetWaterLevel number
---@field private water number
---@field private waterPercentSignal string
---@field DebugGrowthMultiplier number | nil
---@field GrowthTickDelay number
---@field private MsgEmptying string
---@field private MsgInspectPlant string
---@field private MsgPlanterTooSmall string
---@field private MsgPlanting string
---@field private MsgUprooting string
---@field private NullItem CS.Barotrauma.Items.Components.SuitablePlantItem
---@field NullSlot CS.Barotrauma.Items.Components.PlantSlot
---@field SeawaterSalinity number
---@field private ServerUpdateDelay number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Planter
CS.Barotrauma.Items.Components.Planter = {}

---@param fertilizerAmount number
---@param user CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.Items.Components.Planter.AddFertilizer(fertilizerAmount, user, deltaTime) end

---@param waterAmount number
---@param user CS.Barotrauma.Character
---@param deltaTime number
function CS.Barotrauma.Items.Components.Planter.AddWater(waterAmount, user, deltaTime) end

--- Calculates the total plant light reaching this planter using LoS raycast checks.
---@private
---@return number
function CS.Barotrauma.Items.Components.Planter.CalculatePlantLight() end

---@param potentialGrowable CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.CanPlantItem(potentialGrowable, user) end

--- Empties the planter by removing all growables (destroying them, not harvesting) and resetting water, fertilizer, and salinity to the prefab values.
---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.EmptyPlanter(character) end

---@private
---@param character CS.Barotrauma.Character
---@param overridingItem CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.SuitablePlantItem
function CS.Barotrauma.Items.Components.Planter.GetSuitableItem(character, overridingItem) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Planter.HasAnyFinishedGrowing() end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Planter.HasAnythingToEmpty() end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Planter.HasGrowables() end

---@param character CS.Barotrauma.Character
---@param addMessage boolean
---@param msg CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.Items.Components.Planter.HasRequiredItems(character, addMessage, msg) end

function CS.Barotrauma.Items.Components.Planter.OnItemLoaded() end

function CS.Barotrauma.Items.Components.Planter.OnMapLoaded() end

--- OnPicked (the picking action) is implemented as either uprooting the plant or planting a seed, depending on whether the character has a seed in hand.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.OnPicked(character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.Pick(character) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Planter.ReceiveSignal(signal, connection) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Planter.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Planter.ServerEventWrite(msg, c, extraData) end

---@private
function CS.Barotrauma.Items.Components.Planter.ServerUpdateNow() end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.StartEmptying(character) end

---@private
---@param character CS.Barotrauma.Character
---@param knownSuitableSeed CS.Barotrauma.Items.Components.SuitablePlantItem | nil
---@return boolean
function CS.Barotrauma.Items.Components.Planter.StartUprootingOrPlanting(character, knownSuitableSeed) end

--- Attempts to plant a seed dragged and dropped into the planter. Validates that the seed matches the planter's conditions, so we can show correct feedback in the UI.
---@param potentialGrowable CS.Barotrauma.Item
---@param user CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.TryPlantItem(potentialGrowable, user) end

--- Attempts to remove a plant from the planter.
---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Planter.TryUpRoot(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Planter.Update(deltaTime, cam) end

--- Recalculates the average midpoint of all vines across all growables, to get the approximate midpoint of what's actually growing in the planter.
function CS.Barotrauma.Items.Components.Planter.UpdatePlantMidpoint() end

---@class CS.Barotrauma.Items.Components.Planter.EventData
---@field PlantedSeed CS.Barotrauma.Item
---@field SyncEvent CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent
---@overload fun(SyncEvent: CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent, PlantedSeed: CS.Barotrauma.Item): CS.Barotrauma.Items.Components.Planter.EventData
CS.Barotrauma.Items.Components.Planter.EventData = {}

---@enum CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent
CS.Barotrauma.Items.Components.Planter.PlanterSyncEvent = {
    Uproot = 0,
    Plant = 1,
    Settings = 2,
    Empty = 3,
}

---@class CS.Barotrauma.Items.Components.PowerContainer: CS.Barotrauma.Items.Components.Powered
---@field Capacity number
---@field Charge number
---@field ChargePercentage number
---@field CurrPowerOutput number
---@field Efficiency number
---@field ExponentialRechargeSpeed boolean
---@field FlipIndicator boolean
---@field HasBeenTuned boolean
---@field IndicatorPosition CS.Microsoft.Xna.Framework.Vector2
---@field IndicatorSize CS.Microsoft.Xna.Framework.Vector2
---@field IsHorizontal boolean
---@field MaxOutPut number
---@field MaxRechargeSpeed number
---@field OutputDisabled boolean
---@field protected Priority CS.Barotrauma.Items.Components.PowerPriority
---@field RechargeRatio number
---@field RechargeSpeed number
--- Batteries deteriorate when charging/discharging
---@field ShouldCauseDeterioration boolean
---@field private adjustedCapacity number
---@field private capacity number
---@field private charge number
---@field private currPowerOutput number
---@field private efficiency number
---@field private flipIndicator boolean
---@field protected indicatorPosition CS.Microsoft.Xna.Framework.Vector2
---@field protected indicatorSize CS.Microsoft.Xna.Framework.Vector2
---@field protected isHorizontal boolean
---@field private isRunning boolean
---@field private lastSentCharge number
---@field private maxRechargeSpeed number
---@field private prevCharge number
---@field private rechargeSpeed number
---@field aiRechargeTargetRatio number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.PowerContainer
CS.Barotrauma.Items.Components.PowerContainer = {}

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.PowerContainer.CrewAIOperate(deltaTime, character, objective) end

---@return number
function CS.Barotrauma.Items.Components.PowerContainer.GetCapacity() end

--- Finalized power out from the container for the connection, provided the given grid information Output power based on the maxpower all batteries can output. So all batteries can equally share powerout based on their output capabilities.
---@param connection CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.PowerContainer.GetConnectionPowerOut(connection, power, minMaxPower, load) end

--- Returns the power consumption if checking the powerIn connection, or a negative value if the output can provide power when checking powerOut. Power consumption is proportional to set recharge speed and if there is less than max charge.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.PowerContainer.GetCurrentPowerConsumption(connection) end

--- When the corresponding grid connection is resolved, adjust the container's charge.
---@param conn CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerContainer.GridResolved(conn) end

--- Minimum and maximum output for the queried connection. Powerin min max equals CurrPowerConsumption as its abnormal for there to be power out. PowerOut min power out is zero and max is the maxout unless below 10% charge where the output is scaled relative to the 10% charge.
---@param connection CS.Barotrauma.Items.Components.Connection
---@param load? number
---@return CS.Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.PowerContainer.MinMaxPowerOut(connection, load) end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.PowerContainer.Pick(picker) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerContainer.ReceiveSignal(signal, connection) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.PowerContainer.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerContainer.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerContainer.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.PowerDistributor: CS.Barotrauma.Items.Components.PowerTransfer
---@field protected Priority CS.Barotrauma.Items.Components.PowerPriority
---@field private cachedGroupData CS.System.Xml.Linq.XElement[]
---@field private powerGroups CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup[]
---@field private MaxNameLength integer
---@field private SupplyRatioStep number
---@field private SupplyRatioSteps integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.PowerDistributor
CS.Barotrauma.Items.Components.PowerDistributor = {}

---@private
---@param group CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@return number
function CS.Barotrauma.Items.Components.PowerDistributor.CalculatePowerOut(group) end

---@param original CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.PowerDistributor.Clone(original) end

---@param connection CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.PowerDistributor.GetConnectionPowerOut(connection, power, minMaxPower, load) end

---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.PowerDistributor.GetCurrentPowerConsumption(connection) end

---@private
---@param conn CS.Barotrauma.Items.Components.Connection
---@return boolean
function CS.Barotrauma.Items.Components.PowerDistributor.IsShortCircuited(conn) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.PowerDistributor.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

function CS.Barotrauma.Items.Components.PowerDistributor.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerDistributor.ReceiveSignal(signal, connection) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.PowerDistributor.Save(parentElement) end

---@protected
function CS.Barotrauma.Items.Components.PowerDistributor.SendSignals() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.PowerDistributor.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerDistributor.ServerEventWrite(msg, c, extraData) end

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
---@return nil
---@return CS.Barotrauma.Items.Components.PowerDistributor.EventType
---@return CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@return string
---@return number
function CS.Barotrauma.Items.Components.PowerDistributor.SharedEventRead(msg) end

---@private
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.PowerDistributor.SharedEventWrite(msg, extraData) end

---@class CS.Barotrauma.Items.Components.PowerDistributor.EventData
---@field EventType CS.Barotrauma.Items.Components.PowerDistributor.EventType
---@field PowerGroup CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@overload fun(PowerGroup: CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup, EventType: CS.Barotrauma.Items.Components.PowerDistributor.EventType): CS.Barotrauma.Items.Components.PowerDistributor.EventData
CS.Barotrauma.Items.Components.PowerDistributor.EventData = {}

---@enum CS.Barotrauma.Items.Components.PowerDistributor.EventType
CS.Barotrauma.Items.Components.PowerDistributor.EventType = {
    NameChange = 0,
    RatioChange = 1,
}

---@class CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
---@field DisplayName CS.Barotrauma.LocalizedString
---@field DisplayRatio number
---@field ModifiedLoad number
---@field Name string
---@field SupplyRatio number
---@field Load number
---@field PowerOut CS.Barotrauma.Items.Components.Connection
---@field RatioInput CS.Barotrauma.Items.Components.Connection
---@field RatioOutput CS.Barotrauma.Items.Components.Connection
---@field private distributor CS.Barotrauma.Items.Components.PowerDistributor
---@field private name string
---@field private supplyRatio number
---@overload fun(distributor: CS.Barotrauma.Items.Components.PowerDistributor, power: CS.Barotrauma.Items.Components.Connection, element: CS.System.Xml.Linq.XElement, ratioInput: CS.Barotrauma.Items.Components.Connection, ratioOutput: CS.Barotrauma.Items.Components.Connection): CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup
CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup = {}

---@param signal CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.ReceiveRatioSignal(signal) end

function CS.Barotrauma.Items.Components.PowerDistributor.PowerGroup.SendRatioSignal() end

--- Order in which power sources will provide to a grid, lower number is higher priority
---@enum CS.Barotrauma.Items.Components.PowerPriority
CS.Barotrauma.Items.Components.PowerPriority = {
    Default = 0,
    Reactor = 1,
    Relay = 3,
    Battery = 5,
}

---@class CS.Barotrauma.Items.Components.PowerRange
---@field Max number
---@field Min number
--- Used by reactors to communicate their maximum output to each other so they can divide the grid load between each other in a sensible way
---@field ReactorMaxOutput number
---@field Zero CS.Barotrauma.Items.Components.PowerRange
---@operator add(CS.Barotrauma.Items.Components.PowerRange): CS.Barotrauma.Items.Components.PowerRange
---@operator sub(CS.Barotrauma.Items.Components.PowerRange): CS.Barotrauma.Items.Components.PowerRange
---@overload fun(min: number, max: number): CS.Barotrauma.Items.Components.PowerRange
---@overload fun(min: number, max: number, reactorMaxOutput: number): CS.Barotrauma.Items.Components.PowerRange
CS.Barotrauma.Items.Components.PowerRange = {}

---@class CS.Barotrauma.Items.Components.PowerSourceGroup
---@field Connections CS.Barotrauma.Items.Components.Connection[]
---@field MinMaxPower CS.Barotrauma.Items.Components.PowerRange
---@overload fun(): CS.Barotrauma.Items.Components.PowerSourceGroup
CS.Barotrauma.Items.Components.PowerSourceGroup = {}

---@class CS.Barotrauma.Items.Components.PowerTransfer: CS.Barotrauma.Items.Components.Powered
---@field CanBeOverloaded boolean
---@field CanTransfer boolean
--- Additional load coming from somewhere else than the devices connected to the junction box (e.g. ballast flora or piezo crystals). Goes back to zero automatically if you stop setting the value.
---@field ExtraLoad number
---@field FireProbability number
---@field IsActive boolean
---@field Overload boolean
---@field OverloadVoltage number
---@field PowerConnections CS.Barotrauma.Items.Components.Connection[]
---@field PowerLoad number
---@field ShouldCauseDeterioration boolean
---@field ZapSoundTag string
---@field private canTransfer boolean
---@field private connectedRecipients table<CS.Barotrauma.Items.Components.Connection, fun(): CS.Barotrauma.Items.Components.Connection>
---@field private connectionDirty table<CS.Barotrauma.Items.Components.Connection, boolean>
---@field private extraLoad number
---@field private extraLoadSetTime number
---@field protected isBroken boolean
---@field private loadSignal string
---@field private overloadCooldownTimer number
---@field protected powerLoad number
---@field private powerSignal string
---@field private prevSentLoadValue integer
---@field private prevSentPowerValue integer
---@field private signalConnections fun(): CS.Barotrauma.Items.Components.Connection
---@field private OverloadCooldown number
---@field private recipientsToRefresh fun(): CS.Barotrauma.Items.Components.PowerTransfer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.PowerTransfer
CS.Barotrauma.Items.Components.PowerTransfer = {}

---@private
---@param c CS.Barotrauma.Items.Components.Connection
---@param connected fun(): CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerTransfer.GetConnected(c, connected) end

---@param conn CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.PowerTransfer.GetConnectionPowerOut(conn, power, minMaxPower, load) end

function CS.Barotrauma.Items.Components.PowerTransfer.OnItemLoaded() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.PowerTransfer.Pick(picker) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerTransfer.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.RefreshConnections() end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.RemoveComponentSpecific() end

---@protected
function CS.Barotrauma.Items.Components.PowerTransfer.SendSignals() end

function CS.Barotrauma.Items.Components.PowerTransfer.SetAllConnectionsDirty() end

---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.PowerTransfer.SetConnectionDirty(connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerTransfer.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateBroken(deltaTime, cam) end

---@protected
---@param deltaTime number
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateExtraLoad(deltaTime) end

---@protected
---@param deltaTime number
function CS.Barotrauma.Items.Components.PowerTransfer.UpdateOvervoltage(deltaTime) end

---@class CS.Barotrauma.Items.Components.Powered: CS.Barotrauma.Items.Components.ItemComponent
---@field CurrPowerConsumption number
---@field HasPower boolean
---@field IsActive boolean
---@field MinVoltage number
---@field PowerConsumption number
---@field PoweredByTinkering boolean
---@field PoweredList fun(): CS.Barotrauma.Items.Components.Powered
---@field protected Priority CS.Barotrauma.Items.Components.PowerPriority
--- Essentially Voltage / MinVoltage (= how much of the minimum required voltage has been satisfied), clamped between 0 and 1. Can be used by status effects or sounds to check if the item has enough power to run
---@field RelativeVoltage number
--- Deteriorate when powered. Specific types of Powered components can override this as needed.
---@field ShouldCauseDeterioration boolean
---@field Voltage number
---@field VulnerableToEMP boolean
---@field protected powerInIsPowerOut boolean
--- Throws an error if there is more than one power out connection. Use powerOuts if a component should handle multiple outputs.
---@field protected powerOut CS.Barotrauma.Items.Components.Connection
--- The amount of power currently consumed by the item. Negative values mean that the item is providing power to connected items
---@field protected currPowerConsumption number
--- The minimum voltage required for the item to work
---@field private minVoltage number
--- The maximum amount of power the item can draw from connected items
---@field protected powerConsumption number
---@field protected powerIn CS.Barotrauma.Items.Components.Connection
---@field protected powerOuts CS.Barotrauma.Items.Components.Connection[]
--- Current voltage of the item (load / power)
---@field private voltage number
---@field ChangedConnections fun(): CS.Barotrauma.Items.Components.Connection
---@field Grids table<integer, CS.Barotrauma.Items.Components.GridInfo>
--- Maximum voltage factor when the device is being overvolted. I.e. how many times more effectively the device can function when it's being overvolted
---@field protected MaxOverVoltageFactor number
---@field protected UpdateInterval number
--- List of all powered ItemComponents
---@field private poweredList CS.Barotrauma.Items.Components.Powered[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Powered
CS.Barotrauma.Items.Components.Powered = {}

--- Returns the amount of power that can be supplied by batteries directly connected to the item
---@protected
---@return number
function CS.Barotrauma.Items.Components.Powered.GetAvailableInstantaneousBatteryPower() end

--- Finalize how much power the device will be outputting to the connection
---@param conn CS.Barotrauma.Items.Components.Connection
---@param power number
---@param minMaxPower CS.Barotrauma.Items.Components.PowerRange
---@param load number
---@return number
function CS.Barotrauma.Items.Components.Powered.GetConnectionPowerOut(conn, power, minMaxPower, load) end

--- Current power consumption of the device (or amount of generated power if negative)
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Powered.GetCurrentPowerConsumption(connection) end

---@protected
---@return fun(): CS.Barotrauma.Items.Components.PowerContainer
function CS.Barotrauma.Items.Components.Powered.GetDirectlyConnectedBatteries() end

--- Can be overridden to perform updates for the device after the connected grid has resolved its power calculations, i.e. storing voltage for later updates
---@param conn CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Powered.GridResolved(conn) end

--- Minimum and maximum power the connection can provide
---@param conn CS.Barotrauma.Items.Components.Connection
---@param load? number
---@return CS.Barotrauma.Items.Components.PowerRange
function CS.Barotrauma.Items.Components.Powered.MinMaxPowerOut(conn, load) end

function CS.Barotrauma.Items.Components.Powered.OnItemLoaded() end

---@private
---@param conn CS.Barotrauma.Items.Components.Connection
---@return CS.Barotrauma.Items.Components.GridInfo
---@overload fun(conn: CS.Barotrauma.Items.Components.Connection, gridID: integer): CS.Barotrauma.Items.Components.GridInfo
function CS.Barotrauma.Items.Components.Powered.PropagateGrid(conn) end

---@protected
function CS.Barotrauma.Items.Components.Powered.RemoveComponentSpecific() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Powered.Update(deltaTime, cam) end

--- Allocate electrical devices into their grids based on connections
---@param useCache? boolean
function CS.Barotrauma.Items.Components.Powered.UpdateGrids(useCache) end

---@protected
---@param deltaTime number
function CS.Barotrauma.Items.Components.Powered.UpdateOnActiveEffects(deltaTime) end

--- Update the power calculations of all devices and grids Updates grids in the order of ConnCurrConsumption - Get load of device/ flag it as an outputting connection -- If outputting power -- MinMaxPower - Minimum and Maximum power output of the connection for devices to coordinate ConnPowerOut - Final power output based on the sum of the MinMaxPower -- Finally -- GridResolved - Indicate that a connection's grid has been finished being calculated Power outputting devices are calculated in stages based on their priority Reactors will output first, followed by relays then batteries.
---@param deltaTime number
function CS.Barotrauma.Items.Components.Powered.UpdatePower(deltaTime) end

---@param conn1 CS.Barotrauma.Items.Components.Connection
---@param conn2 CS.Barotrauma.Items.Components.Connection
---@return boolean
function CS.Barotrauma.Items.Components.Powered.ValidPowerConnection(conn1, conn2) end

---@class CS.Barotrauma.Items.Components.ProducedItem
---@field FertilizerConsumedPerFruiting number
---@field Probability number
---@field ProbabilityAtMaxCondition number
---@field ProbabilityAtMinCondition number
---@field Prefab CS.Barotrauma.ItemPrefab
---@field Producer CS.Barotrauma.Item
---@field StatusEffects CS.Barotrauma.StatusEffect[]
---@overload fun(producer: CS.Barotrauma.Item, prefab: CS.Barotrauma.ItemPrefab): CS.Barotrauma.Items.Components.ProducedItem
---@overload fun(producer: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ProducedItem
CS.Barotrauma.Items.Components.ProducedItem = {}

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ProducedItem.LoadSubElements(element) end

---@class CS.Barotrauma.Items.Components.Projectile: CS.Barotrauma.Items.Components.ItemComponent
---@field Attack CS.Barotrauma.Attack
---@field Attacker CS.Barotrauma.Character
---@field DamageDoors boolean
---@field DamageUser boolean
---@field DeactivationTime number
--- The time remaining for the projectile to become inactive (see DeactivationTime)
---@field DeactivationTimer number
---@field DoesStick boolean
---@field FriendlyFire boolean
---@field GoThroughLightTargets boolean
---@field HitScanCount integer
---@field HitScanMaxRange number
---@field Hits fun(): CS.FarseerPhysics.Dynamics.Body
---@field Hitscan boolean
---@field IgnoreProjectilesOfSameTypeWhileActive boolean
---@field IgnoreProjectilesWhileActive boolean
---@field ImpulseSpread number
---@field IsStuckToTarget boolean
---@field JointBreakPoint number
---@field LaunchImpulse number
---@field LaunchRotation number
---@field LaunchRotationRadians number
---@field LightTargetMassThreshold number
---@field MaxCharactersToHit integer
---@field MaxJointTranslation number
---@field MaxStructuresToHit integer
---@field MaxTargetsToHit integer
---@field Prismatic boolean
--- Is the projectile currently active, i.e. will the projectile do damage when it hits something. Can be used by status effects.
---@field ProjectileActive boolean
---@field RemoveOnHit boolean
---@field Spread number
---@field SpreadCounter integer
---@field StaticSpread boolean
---@field StickDuration number
---@field StickTarget CS.FarseerPhysics.Dynamics.Body
---@field StickToCharacters boolean
---@field StickToDeflective boolean
---@field StickToDoors boolean
---@field StickToItems boolean
---@field StickToLightTargets boolean
---@field StickToStructures boolean
---@field User CS.Barotrauma.Character
---@field IgnoredBodies CS.FarseerPhysics.Dynamics.Body[]
---@field LaunchSub CS.Barotrauma.Submarine
--- The item that launched this projectile (if any)
---@field Launcher CS.Barotrauma.Item
---@field private _user CS.Barotrauma.Character
---@field private currentHitScanIndex integer
---@field protected deactivationTimer number
---@field private hits fun(): CS.FarseerPhysics.Dynamics.Body
---@field private impactQueue fun(): CS.Barotrauma.Items.Components.Projectile.Impact
---@field private jointAxis CS.Microsoft.Xna.Framework.Vector2
---@field private lastTarget CS.FarseerPhysics.Dynamics.Fixture
---@field private launchPos CS.Microsoft.Xna.Framework.Vector2
---@field private launchRot number
---@field private maxJointTranslationInSimUnits number
---@field private originalCollisionCategories CS.FarseerPhysics.Dynamics.Category
---@field private originalCollisionTargets CS.FarseerPhysics.Dynamics.Category
---@field private projectileActive boolean
---@field private removePending boolean
---@field private spreadIndex integer
---@field private stickJoint CS.FarseerPhysics.Dynamics.Joints.Joint
---@field private stickTargetCharacter CS.Barotrauma.Character
---@field private stickTimer number
---@field private targets CS.Barotrauma.ISerializableEntity[]
--- Continuous collision detection is used while the projectile is moving faster than this.
---@field protected ContinuousCollisionThreshold number
---@field HitScanAbsoluteMaxRange number
---@field WaterDragCoefficient number
---@field private spreadPool number[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Projectile
CS.Barotrauma.Items.Components.Projectile = {}

---@private
function CS.Barotrauma.Items.Components.Projectile.DisableProjectileCollisions() end

---@private
---@param dir CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.DoHitscan(dir) end

---@protected
---@param impulse CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.DoLaunch(impulse) end

---@private
---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param submarine CS.Barotrauma.Submarine
---@return CS.Barotrauma.Items.Components.Projectile.HitscanResult[]
function CS.Barotrauma.Items.Components.Projectile.DoRayCast(rayStart, rayEnd, submarine) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.Projectile.Drop(dropper, setTransform) end

---@private
function CS.Barotrauma.Items.Components.Projectile.EnableProjectileCollisions() end

--- Gets the final rotation of the projectile after being launched, taking LaunchRotationRadians and the orientation of the projectile's physics body into account.
---@private
---@param unmodifiedLaunchRotation number
---@return number
function CS.Barotrauma.Items.Components.Projectile.GetLaunchRotation(unmodifiedLaunchRotation) end

---@private
---@return number
function CS.Barotrauma.Items.Components.Projectile.GetLightTargetMassThreshold() end

---@return number
function CS.Barotrauma.Items.Components.Projectile.GetSpreadFromPool() end

---@private
---@param target CS.FarseerPhysics.Dynamics.Fixture
---@param collisionNormal CS.Microsoft.Xna.Framework.Vector2
---@param velocity CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.HandleProjectileCollision(target, collisionNormal, velocity) end

---@private
function CS.Barotrauma.Items.Components.Projectile.HideItem() end

---@param body CS.Barotrauma.PhysicsBody
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.IsAttachedTo(body) end

---@private
---@param user CS.Barotrauma.Character
---@param simPosition CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param damageMultiplier? number
---@param launchImpulseModifier? number
function CS.Barotrauma.Items.Components.Projectile.Launch(user, simPosition, rotation, damageMultiplier, launchImpulseModifier) end

---@private
---@param hits fun(): CS.FarseerPhysics.Dynamics.Body
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.MaxTargetsToHitReached(hits) end

function CS.Barotrauma.Items.Components.Projectile.OnItemLoaded() end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param target CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.OnProjectileCollision(f1, target, contact) end

---@protected
function CS.Barotrauma.Items.Components.Projectile.RemoveComponentSpecific() end

function CS.Barotrauma.Items.Components.Projectile.ResetSpreadCounter() end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Projectile.ServerEventWrite(msg, c, extraData) end

---@param user CS.Barotrauma.Character
---@param weaponPos CS.Microsoft.Xna.Framework.Vector2
---@param spawnPos CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
---@param ignoredBodies CS.FarseerPhysics.Dynamics.Body[]
---@param createNetworkEvent boolean
---@param damageMultiplier? number
---@param launchImpulseModifier? number
function CS.Barotrauma.Items.Components.Projectile.Shoot(user, weaponPos, spawnPos, rotation, ignoredBodies, createNetworkEvent, damageMultiplier, launchImpulseModifier) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreCharacterCollision(character) end

--- Is the target fixture a character collider we should ignore a collision with? Projectiles only hit character colliders when SimplePhysicsEnabled is on, otherwise they must hit the actual limbs.
---@private
---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreCharacterFixture(fixture) end

--- Should the collision with the target submarine be ignored (e.g. did the projectile collide with the wall behind the turret when being launched)
---@param target CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
---@overload fun(target: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact): boolean, CS.FarseerPhysics.Dynamics.Fixture
function CS.Barotrauma.Items.Components.Projectile.ShouldIgnoreSubmarineCollision(target, contact) end

---@private
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.StickTargetRemoved() end

---@private
---@param targetBody CS.FarseerPhysics.Dynamics.Body
---@param axis CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Projectile.StickToTarget(targetBody, axis) end

function CS.Barotrauma.Items.Components.Projectile.Unstick() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Projectile.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param launchImpulseModifier? number
---@return boolean
---@overload fun(deltaTime: number, character: CS.Barotrauma.Character): boolean
function CS.Barotrauma.Items.Components.Projectile.Use(character, launchImpulseModifier) end

---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return boolean
function CS.Barotrauma.Items.Components.Projectile.ValidateEventData(data) end

---@class CS.Barotrauma.Items.Components.Projectile.EventData
---@field Launch boolean
---@field SpreadCounter integer
---@overload fun(launch: boolean, spreadCounter?: integer): CS.Barotrauma.Items.Components.Projectile.EventData
CS.Barotrauma.Items.Components.Projectile.EventData = {}

---@class CS.Barotrauma.Items.Components.Projectile.HitscanResult
---@field Fixture CS.FarseerPhysics.Dynamics.Fixture
---@field Fraction number
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@field Point CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@overload fun(fixture: CS.FarseerPhysics.Dynamics.Fixture, point: CS.Microsoft.Xna.Framework.Vector2, normal: CS.Microsoft.Xna.Framework.Vector2, fraction: number, sub: CS.Barotrauma.Submarine): CS.Barotrauma.Items.Components.Projectile.HitscanResult
CS.Barotrauma.Items.Components.Projectile.HitscanResult = {}

---@class CS.Barotrauma.Items.Components.Projectile.Impact
---@field Fixture CS.FarseerPhysics.Dynamics.Fixture
---@field LinearVelocity CS.Microsoft.Xna.Framework.Vector2
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@overload fun(fixture: CS.FarseerPhysics.Dynamics.Fixture, normal: CS.Microsoft.Xna.Framework.Vector2, velocity: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Items.Components.Projectile.Impact
CS.Barotrauma.Items.Components.Projectile.Impact = {}

---@enum CS.Barotrauma.Items.Components.Projectile.StickTargetType
CS.Barotrauma.Items.Components.Projectile.StickTargetType = {
    Structure = 0,
    Limb = 1,
    Character = 2,
    Item = 3,
    Submarine = 4,
    LevelWall = 5,
    Unknown = 6,
}

---@class CS.Barotrauma.Items.Components.Propulsion: CS.Barotrauma.Items.Components.ItemComponent
---@field ApplyToHands boolean
---@field FixedForce CS.Microsoft.Xna.Framework.Vector2
---@field Force number
---@field MaxVelocity number
---@field UsableIn CS.Barotrauma.Items.Components.Propulsion.UseEnvironment
---@field private useState number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Propulsion
CS.Barotrauma.Items.Components.Propulsion = {}

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Propulsion.Update(deltaTime, cam) end

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Propulsion.Use(deltaTime, character) end

---@enum CS.Barotrauma.Items.Components.Propulsion.UseEnvironment
CS.Barotrauma.Items.Components.Propulsion.UseEnvironment = {
    Air = 0,
    Water = 1,
    Both = 2,
    None = 3,
}

---@class CS.Barotrauma.Items.Components.Pump: CS.Barotrauma.Items.Components.Powered
---@field CanCauseLethalPressure boolean
---@field CurrFlow number
---@field CurrentBrokenVolume number
---@field CurrentStress number
---@field Disabled boolean
---@field FlowPercentage number
---@field HasPower boolean
---@field Hijacked boolean
---@field IsAutoControlled boolean
---@field IsHullFull boolean
---@field IsOn boolean
---@field MaxFlow number
--- Pumps deteriorate when actively pumping.
---@field ShouldCauseDeterioration boolean
---@field UpdateWhenInactive boolean
---@field TargetLevel number | nil
---@field private currFlow number
---@field private disabled boolean
---@field private flowPercentage number
---@field private hijacked boolean
---@field private isActiveLockTimer number
---@field private linkedHulls CS.Barotrauma.Hull[]
---@field private maxFlow number
---@field private networkUpdateTimer number
---@field private pumpSpeedLockTimer number
---@field private NetworkUpdateInterval number
---@field private TinkeringSpeedIncrease number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Pump
CS.Barotrauma.Items.Components.Pump = {}

---@param deltaTime number
---@param character CS.Barotrauma.Character
---@param objective CS.Barotrauma.AIObjectiveOperateItem
---@return boolean
function CS.Barotrauma.Items.Components.Pump.CrewAIOperate(deltaTime, character, objective) end

--- Power consumption of the Pump. Only consume power when active and adjust consumption based on condition.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.Pump.GetCurrentPowerConsumption(connection) end

---@param identifier CS.Barotrauma.Identifier
---@param allowMultiplePerShip? boolean
function CS.Barotrauma.Items.Components.Pump.InfectBallast(identifier, allowMultiplePerShip) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.Pump.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.Pump.RemoveComponentSpecific() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param c CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Pump.ServerEventRead(msg, c) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param c CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Pump.ServerEventWrite(msg, c, extraData) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Pump.Update(deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Pump.UpdateNetworking(deltaTime) end

---@class CS.Barotrauma.Items.Components.Quality: CS.Barotrauma.Items.Components.ItemComponent
---@field QualityLevel integer
---@field private qualityLevel integer
---@field private statValues table<CS.Barotrauma.Items.Components.Quality.StatType, number>
---@field MaxQuality integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Quality
CS.Barotrauma.Items.Components.Quality = {}

---@param submarine CS.Barotrauma.Submarine
---@param level CS.Barotrauma.Level
---@param randSync? CS.Barotrauma.Rand.RandSync
---@return integer
function CS.Barotrauma.Items.Components.Quality.GetSpawnedItemQuality(submarine, level, randSync) end

---@param statType CS.Barotrauma.Items.Components.Quality.StatType
---@return number
function CS.Barotrauma.Items.Components.Quality.GetValue(statType) end

---@enum CS.Barotrauma.Items.Components.Quality.StatType
CS.Barotrauma.Items.Components.Quality.StatType = {
    Condition = 0,
    ExplosionRadius = 1,
    ExplosionDamage = 2,
    RepairSpeed = 3,
    RepairToolStructureRepairMultiplier = 4,
    RepairToolStructureDamageMultiplier = 5,
    RepairToolDeattachTimeMultiplier = 6,
    FirepowerMultiplier = 7,
    StrikingPowerMultiplier = 8,
    StrikingSpeedMultiplier = 9,
    FiringRateMultiplier = 10,
}
