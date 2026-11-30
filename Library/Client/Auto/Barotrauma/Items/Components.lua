---@meta

--- Auto-generated from Barotrauma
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
---@field private containerHolder CS.Barotrauma.GUIFrame
---@field private containerIndicator CS.Barotrauma.GUIImage
---@field private indicatorStyleGreen CS.Barotrauma.GUIComponentStyle
---@field private indicatorStyleRed CS.Barotrauma.GUIComponentStyle
---@field private requiredSignalCount integer
---@field private terminalButtonStyles string[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ButtonTerminal
CS.Barotrauma.Items.Components.ButtonTerminal = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.ButtonTerminal.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ButtonTerminal.ClientEventWrite(msg, extraData) end

---@protected
function CS.Barotrauma.Items.Components.ButtonTerminal.CreateGUI() end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ButtonTerminal.InitProjSpecific(element) end

---@private
function CS.Barotrauma.Items.Components.ButtonTerminal.LoadActivatingItems() end

---@private
function CS.Barotrauma.Items.Components.ButtonTerminal.LoadSignals() end

function CS.Barotrauma.Items.Components.ButtonTerminal.OnItemLoaded() end

---@private
function CS.Barotrauma.Items.Components.ButtonTerminal.OnItemLoadedProjSpecific() end

---@protected
function CS.Barotrauma.Items.Components.ButtonTerminal.OnResolutionChanged() end

function CS.Barotrauma.Items.Components.ButtonTerminal.Reset() end

---@private
---@param signalIndex integer
---@param sender CS.Barotrauma.Character
---@param ignoreState? boolean
---@param overrideSignal string
---@return boolean
function CS.Barotrauma.Items.Components.ButtonTerminal.SendSignal(signalIndex, sender, ignoreState, overrideSignal) end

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
---@field ConnectionScrewSprite CS.Barotrauma.Sprite
---@field ConnectionSprite CS.Barotrauma.Sprite
---@field DisallowSellingItemsFromContainer boolean
---@field DontTransferInventoryBetweenSubs boolean
---@field IsActive boolean
---@field IsFull boolean
---@field Locked boolean
---@field NodeFrameSprite CS.Barotrauma.UISprite
---@field NodeTopSprite CS.Barotrauma.UISprite
---@field WireConnectorSprite CS.Barotrauma.Sprite
---@field WireContainer CS.Barotrauma.Items.Components.ItemContainer
---@field WireSprite CS.Barotrauma.Sprite
---@field ActiveCursors table<CS.Barotrauma.Character, CS.Barotrauma.CircuitBoxCursor>
---@field Components CS.Barotrauma.CircuitBoxComponent[]
---@field HeldComponent CS.Barotrauma.Option<CS.Barotrauma.ItemPrefab>
---@field InputOutputNodes CS.Barotrauma.CircuitBoxInputOutputNode[]
---@field Inputs CS.Barotrauma.CircuitBoxInputConnection[]
---@field Labels CS.Barotrauma.CircuitBoxLabelNode[]
---@field Outputs CS.Barotrauma.CircuitBoxOutputConnection[]
--- Works the same way as the Locked property, but isn't persistent.
---@field TemporarilyLocked boolean
---@field UI CS.Barotrauma.CircuitBoxUI
---@field Wires CS.Barotrauma.CircuitBoxWire[]
---@field containers CS.Barotrauma.Items.Components.ItemContainer[]
---@field private cursorUpdateTimer number
--- We want to load the components after the map has loaded since we need to link up the components to their items and pretty much all items have higher ID than the circuit box.
---@field private delayedElementToLoad CS.Barotrauma.Option<CS.Barotrauma.ContentXElement>
---@field private recordedCursorPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field private recordedDragStart CS.Barotrauma.Option<CS.Microsoft.Xna.Framework.Vector2>
---@field private recordedHeldPrefab CS.Barotrauma.Option<CS.Barotrauma.ItemPrefab>
--- If the circuit box was initialized by the server instead of from the save file. Used to ensure the wires the server sends are properly connected up when we load in.
---@field private wasInitializedByServer boolean
---@field private ComponentContainerIndex integer
---@field private CursorUpdateInterval number
---@field UnrealiableOpcodes fun(): CS.Barotrauma.CircuitBoxOpcode
---@field private WireContainerIndex integer
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.CircuitBox
CS.Barotrauma.Items.Components.CircuitBox = {}

---@param prefab CS.Barotrauma.ItemPrefab
---@param pos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.AddComponent(prefab, pos) end

---@param data CS.Barotrauma.CircuitBoxServerCreateComponentEvent
function CS.Barotrauma.Items.Components.CircuitBox.AddComponentFromData(data) end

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

---@param pos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.AddLabel(pos) end

---@private
---@param id integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param header CS.Barotrauma.NetLimitedString
---@param body CS.Barotrauma.NetLimitedString
function CS.Barotrauma.Items.Components.CircuitBox.AddLabelInternal(id, color, pos, header, body) end

---@param order? integer
function CS.Barotrauma.Items.Components.CircuitBox.AddToGUIUpdateList(order) end

---@param one CS.Barotrauma.CircuitBoxConnection
---@param two CS.Barotrauma.CircuitBoxConnection
function CS.Barotrauma.Items.Components.CircuitBox.AddWire(one, two) end

---@private
---@param id integer
---@param prefab CS.Barotrauma.ItemPrefab
---@param backingItem CS.Barotrauma.Option<CS.Barotrauma.Item>
---@param one CS.Barotrauma.CircuitBoxConnection
---@param two CS.Barotrauma.CircuitBoxConnection
function CS.Barotrauma.Items.Components.CircuitBox.AddWireDirect(id, prefab, backingItem, one, two) end

---@param data CS.Barotrauma.CircuitBoxServerCreateWireEvent
function CS.Barotrauma.Items.Components.CircuitBox.AddWireFromData(data) end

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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.CircuitBox.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.CircuitBox.ClientEventWrite(msg, extraData) end

---@param data CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Items.Components.CircuitBox.ClientRead(data) end

---@param info CS.Barotrauma.NetCircuitBoxCursorInfo
function CS.Barotrauma.Items.Components.CircuitBox.ClientReadCursor(info) end

---@param original CS.Barotrauma.Items.Components.CircuitBox
---@param clonedContainedItems table<integer, CS.Barotrauma.Item>
function CS.Barotrauma.Items.Components.CircuitBox.CloneFrom(original, clonedContainedItems) end

---@param one CS.Barotrauma.CircuitBoxConnection
---@param two CS.Barotrauma.CircuitBoxConnection
---@param onCreated fun(obj: CS.Barotrauma.Items.Components.CircuitBox.CreatedWire)
---@param selectedWirePrefab CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.Connect(one, two, onCreated, selectedWirePrefab) end

---@param data CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Items.Components.CircuitBox.CreateClientEvent(data) end

---@protected
function CS.Barotrauma.Items.Components.CircuitBox.CreateGUI() end

---@param ids fun(): integer
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.CircuitBox.CreateRefundItemsForUsedResources(ids, character) end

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

---@param id integer
---@return CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.CircuitBox.FindItemByID(id) end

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

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.CircuitBox.InitProjSpecific(element) end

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

---@param moveAmount CS.Microsoft.Xna.Framework.Vector2
---@param moveables fun(): CS.Barotrauma.CircuitBoxNode
function CS.Barotrauma.Items.Components.CircuitBox.MoveComponent(moveAmount, moveables) end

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

---@protected
function CS.Barotrauma.Items.Components.CircuitBox.OnResolutionChanged() end

function CS.Barotrauma.Items.Components.CircuitBox.OnViewUpdateProjSpecific() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.CircuitBox.ReceiveSignal(signal, connection) end

---@private
---@param ids fun(): integer
function CS.Barotrauma.Items.Components.CircuitBox.RemoveComponentInternal(ids) end

---@param node fun(): CS.Barotrauma.CircuitBoxComponent
function CS.Barotrauma.Items.Components.CircuitBox.RemoveComponents(node) end

---@param item CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.CircuitBox.RemoveItem(item) end

---@param labels fun(): CS.Barotrauma.CircuitBoxLabelNode
function CS.Barotrauma.Items.Components.CircuitBox.RemoveLabel(labels) end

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

---@param wires fun(): CS.Barotrauma.CircuitBoxWire
function CS.Barotrauma.Items.Components.CircuitBox.RemoveWires(wires) end

---@private
---@param type CS.Barotrauma.CircuitBoxInputOutputNode.Type
---@param overrides table<string, string>
function CS.Barotrauma.Items.Components.CircuitBox.RenameConnectionLabelsInternal(type, overrides) end

---@param label CS.Barotrauma.CircuitBoxLabelNode
---@param color CS.Microsoft.Xna.Framework.Color
---@param header CS.Barotrauma.NetLimitedString
---@param body CS.Barotrauma.NetLimitedString
function CS.Barotrauma.Items.Components.CircuitBox.RenameLabel(label, color, header, body) end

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

---@param node CS.Barotrauma.CircuitBoxNode
---@param dir CS.Barotrauma.CircuitBoxResizeDirection
---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.CircuitBox.ResizeNode(node, dir, amount) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.CircuitBox.Save(parentElement) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.Select(character) end

---@param moveables fun(): CS.Barotrauma.CircuitBoxNode
---@param overwrite boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectComponents(moveables, overwrite) end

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

---@param wires fun(): CS.Barotrauma.CircuitBoxWire
---@param overwrite boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectWires(wires, overwrite) end

---@private
---@param ids fun(): integer
---@param characterId integer
---@param overwrite boolean
function CS.Barotrauma.Items.Components.CircuitBox.SelectWiresInternal(ids, characterId, overwrite) end

---@private
---@param cursorPositions CS.Microsoft.Xna.Framework.Vector2[]
---@param dragStart CS.Barotrauma.Option<CS.Microsoft.Xna.Framework.Vector2>
---@param heldComponent CS.Barotrauma.Option<CS.Barotrauma.Identifier>
function CS.Barotrauma.Items.Components.CircuitBox.SendCursorState(cursorPositions, dragStart, heldComponent) end

---@param opcode CS.Barotrauma.CircuitBoxOpcode
---@param data CS.Barotrauma.INetSerializableStruct
function CS.Barotrauma.Items.Components.CircuitBox.SendMessage(opcode, data) end

---@param node CS.Barotrauma.CircuitBoxInputOutputNode
---@param newOverrides table<string, string>
function CS.Barotrauma.Items.Components.CircuitBox.SetConnectionLabelOverrides(node, newOverrides) end

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.CircuitBox.ShouldDrawHUDComponentSpecific(character) end

---@param prefab CS.Barotrauma.ItemPrefab
---@param user CS.Barotrauma.Character
---@param container CS.Barotrauma.Items.Components.ItemContainer
---@param onSpawned fun(obj: CS.Barotrauma.Item)
function CS.Barotrauma.Items.Components.CircuitBox.SpawnItem(prefab, user, container, onSpawned) end

---@private
function CS.Barotrauma.Items.Components.CircuitBox.TryInitializeNodes() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.CircuitBox.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.CircuitBox.UpdateHUDComponentSpecific(character, deltaTime, cam) end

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
---@field private ConnectionSpriteSize number
--- Display name ignoring DisplayNameOverride
---@field DefaultDisplayName CS.Barotrauma.LocalizedString
---@field DisplayName CS.Barotrauma.LocalizedString
---@field DraggingConnected CS.Barotrauma.Items.Components.Wire
---@field FlashTimer number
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
---@field private flashColor CS.Microsoft.Xna.Framework.Color
---@field private flashDuration number
---@field private item CS.Barotrauma.Item
---@field private lastPowerToolTip CS.System.ValueTuple<integer, CS.Barotrauma.LocalizedString>
---@field private lastSignalToolTip CS.System.ValueTuple<string, CS.Barotrauma.LocalizedString>
---@field private recipients CS.Barotrauma.Items.Components.Connection[]
---@field private recipientsDirty boolean
---@field private removedWires fun(): CS.Barotrauma.Items.Components.Wire
---@field private wires fun(): CS.Barotrauma.Items.Components.Wire
---@field private DefaultMaxWires integer
---@field private connectionSprite CS.Barotrauma.Sprite
---@field private connectionSpriteHighlight CS.Barotrauma.Sprite
---@field private connector CS.Barotrauma.Sprite
---@field private screwSprites CS.Barotrauma.Sprite[]
---@field private wireVertical CS.Barotrauma.Sprite
---@overload fun(element: CS.Barotrauma.ContentXElement, connectionIndex: integer, connectionPanel: CS.Barotrauma.Items.Components.ConnectionPanel, idRemap: CS.Barotrauma.IdRemap, isItemSwap: boolean): CS.Barotrauma.Items.Components.Connection
CS.Barotrauma.Items.Components.Connection = {}

---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@return boolean
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.Items.Components.Connection.CheckConnectionLabelOverlap(panel) end

function CS.Barotrauma.Items.Components.Connection.ClearConnections() end

---@param wire CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.ConnectWire(wire) end

---@param wire CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.DisconnectWire(wire) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param labelPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Connection.DrawConnection(spriteBatch, panel, position, labelPos) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param c CS.Barotrauma.Items.Components.Connection
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param scale number
---@return nil
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Connection.DrawConnectionDebugInfo(spriteBatch, c, position, scale) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@param dragArea CS.Microsoft.Xna.Framework.Rectangle
---@param character CS.Barotrauma.Character
---@return nil
---@return CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Barotrauma.LocalizedString>
function CS.Barotrauma.Items.Components.Connection.DrawConnections(spriteBatch, panel, dragArea, character) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param wire CS.Barotrauma.Items.Components.Wire
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param start CS.Microsoft.Xna.Framework.Vector2
---@param equippedWire CS.Barotrauma.Items.Components.Wire
---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@param label CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Connection.DrawWire(spriteBatch, wire, __end__, start, equippedWire, panel, label) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param wirePosition CS.Microsoft.Xna.Framework.Vector2
---@param mouseIn boolean
---@param equippedWire CS.Barotrauma.Items.Components.Wire
---@param wireInterval number
function CS.Barotrauma.Items.Components.Connection.DrawWires(spriteBatch, panel, position, wirePosition, mouseIn, equippedWire, wireInterval) end

---@param it CS.Barotrauma.Item
---@return CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.Connection.FindWireByItem(it) end

---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param flashDuration? number
function CS.Barotrauma.Items.Components.Connection.Flash(color, flashDuration) end

---@private
---@param height integer
---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@return integer
function CS.Barotrauma.Items.Components.Connection.GetConnectorIntervalLeft(height, panel) end

---@private
---@param height integer
---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@return integer
function CS.Barotrauma.Items.Components.Connection.GetConnectorIntervalRight(height, panel) end

---@private
---@param connectorPosition CS.Microsoft.Xna.Framework.Vector2
---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@param connection CS.Barotrauma.Items.Components.Connection
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Connection.GetInputLabelPosition(connectorPosition, panel, connection) end

---@private
---@param labelPos CS.Microsoft.Xna.Framework.Vector2
---@param text string
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Items.Components.Connection.GetLabelArea(labelPos, text) end

---@private
---@param x integer
---@param y integer
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Connection.GetLeftPos(x, y) end

---@private
---@param connectorPosition CS.Microsoft.Xna.Framework.Vector2
---@param panel CS.Barotrauma.Items.Components.ConnectionPanel
---@param connection CS.Barotrauma.Items.Components.Connection
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Connection.GetOutputLabelPosition(connectorPosition, panel, connection) end

---@private
---@param x integer
---@param y integer
---@param width integer
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Connection.GetRightPos(x, y, width) end

---@private
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Connection.GetToolTip() end

---@private
---@param connection CS.Barotrauma.Items.Components.Connection
---@param wire CS.Barotrauma.Items.Components.Wire
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Connection.GetWireLabel(connection, wire) end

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

---@param deltaTime number
function CS.Barotrauma.Items.Components.Connection.UpdateFlashTimer(deltaTime) end

---@return boolean
function CS.Barotrauma.Items.Components.Connection.WireSlotsAvailable() end

---@class CS.Barotrauma.Items.Components.ConnectionPanel: CS.Barotrauma.Items.Components.ItemComponent
--- Allows rewiring the connection panel despite rewiring being disabled on a server
---@field AlwaysAllowRewiring boolean
---@field IsActive boolean
---@field Locked boolean
---@field RecreateGUIOnResolutionChange boolean
---@field ShouldDebugDrawWiring boolean
--- Non-persistent way to lock connection panels just for the current round (the changes won't be saved in the the submarine/outpost file).
---@field TemporarilyLocked boolean
---@field User CS.Barotrauma.Character
---@field Connections CS.Barotrauma.Items.Components.Connection[]
--- Wires that have been disconnected from the panel, but not removed completely (visible at the bottom of the connection panel).
---@field DisconnectedWires fun(): CS.Barotrauma.Items.Components.Wire
--- Used to lock connection panels in outposts. Affects the value returned by TemporarilyLocked
---@field TemporarilyLockedInNonPlayerOutpost boolean
---@field private disconnectedWireIds integer[]
---@field private dragArea CS.Barotrauma.GUIComponent
---@field private linksInitialized boolean
---@field private originalMaxSize CS.Microsoft.Xna.Framework.Point
---@field private originalRelativeSize CS.Microsoft.Xna.Framework.Vector2
---@field private rewireSoundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private rewireSoundTimer number
---@field private temporarilyLocked boolean
---@field private user CS.Barotrauma.Character
---@field DebugWiringEnabledUntil number
---@field DebugWiringMode boolean
---@field HighlightedWire CS.Barotrauma.Items.Components.Wire
---@field private MaxConnectionCount integer
---@field private RewireSoundDuration number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ConnectionPanel
CS.Barotrauma.Items.Components.ConnectionPanel = {}

---@private
---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Items.Components.ConnectionPanel.ApplyRemoteState(msg) end

---@return boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.CanRewire() end

--- Check if the character manages to succesfully rewire the panel, and if not, apply OnFailure effects
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.CheckCharacterSuccess(character) end

---@private
function CS.Barotrauma.Items.Components.ConnectionPanel.CheckForLabelOverlap() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.ConnectionPanel.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.ConnectionPanel.ClientEventWrite(msg, extraData) end

---@protected
function CS.Barotrauma.Items.Components.ConnectionPanel.CreateGUI() end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.ConnectionPanel.DrawConnections(spriteBatch, container) end

--- Returns all wires connected to this connection panel, and also the wires that have been disconnected but not removed completely (visible at the bottom of the connection panel).
---@return fun(): CS.Barotrauma.Items.Components.Wire
function CS.Barotrauma.Items.Components.ConnectionPanel.GetAllWires() end

---@private
function CS.Barotrauma.Items.Components.ConnectionPanel.InitProjSpecific() end

function CS.Barotrauma.Items.Components.ConnectionPanel.InitializeLinks() end

---@param element CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.Load(element, usePrefabValues, idRemap, isItemSwap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.Move(amount, ignoreContacts) end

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

---@protected
function CS.Barotrauma.Items.Components.ConnectionPanel.ShallowRemoveComponentSpecific() end

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ConnectionPanel.ShouldDrawHUDComponentSpecific(character) end

function CS.Barotrauma.Items.Components.ConnectionPanel.TriggerRewiringSound() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ConnectionPanel.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ConnectionPanel.UpdateBroken(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ConnectionPanel.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.ConnectionPanel.UpdateProjSpecific(deltaTime) end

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
---@field protected selectedConnectionIndex integer
---@field protected selectedConnectionIndexStr string
---@field protected selectedConnectionName string
CS.Barotrauma.Items.Components.ConnectionSelectorComponent = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.ClientEventRead(msg, sendingTime) end

---@protected
---@param connectionIndex integer
---@return string
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.GetConnectionName(connectionIndex) end

---@protected
---@return fun(): CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.GetConnections() end

function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ConnectionSelectorComponent.ReceiveSignal(signal, connection) end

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
---@field private isHUDsHidden boolean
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

---@param order? integer
function CS.Barotrauma.Items.Components.Controller.AddToGUIUpdateList(order) end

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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Controller.ClientEventRead(msg, sendingTime) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Controller.DrawHUD(spriteBatch, character) end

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

---@private
---@param value boolean
function CS.Barotrauma.Items.Components.Controller.HideHUDs(value) end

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

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Controller.Update(deltaTime, cam) end

function CS.Barotrauma.Items.Components.Controller.UpdateMsg() end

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
---@field private ElementMaxSize CS.Microsoft.Xna.Framework.Point
---@field ElementStates string
---@field GetKeyBinds fun(): CS.Barotrauma.InputType
---@field IsEnabled boolean
---@field Labels string
---@field RecreateGUIOnResolutionChange boolean
---@field ShowInsufficientPowerWarning boolean
---@field Signals string
---@field private customInterfaceElementList CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement[]
---@field private elementStates boolean[]
---@field private insufficientPowerWarning CS.Barotrauma.GUIComponent
---@field private labels string[]
---@field private signals string[]
---@field private suppressNetworkEvents boolean
---@field private uiElementContainer CS.Barotrauma.GUILayoutGroup
---@field private uiElements CS.Barotrauma.GUIComponent[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.CustomInterface
CS.Barotrauma.Items.Components.CustomInterface = {}

---@private
---@param btnElement CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param user CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.CustomInterface.ButtonClicked(btnElement, user) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.CustomInterface.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.CustomInterface.ClientEventWrite(msg, extraData) end

---@param editor CS.Barotrauma.SerializableEntityEditor
function CS.Barotrauma.Items.Components.CustomInterface.CreateEditingHUD(editor) end

---@protected
function CS.Barotrauma.Items.Components.CustomInterface.CreateGUI() end

---@private
---@param element CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
---@param label CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.CustomInterface.GetLabelText(element, label) end

---@param index integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param duration number
---@param pulsateAmount? number
function CS.Barotrauma.Items.Components.CustomInterface.HighlightElement(index, color, duration, pulsateAmount) end

---@private
function CS.Barotrauma.Items.Components.CustomInterface.InitProjSpecific() end

---@private
---@param btnElement CS.Barotrauma.Items.Components.CustomInterface.CustomInterfaceElement
function CS.Barotrauma.Items.Components.CustomInterface.OnButtonPressed(btnElement) end

function CS.Barotrauma.Items.Components.CustomInterface.OnItemLoaded() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.CustomInterface.ReceiveSignal(signal, connection) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.CustomInterface.Save(parentElement) end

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

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.CustomInterface.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@private
---@param newLabels string[]
function CS.Barotrauma.Items.Components.CustomInterface.UpdateLabels(newLabels) end

---@private
function CS.Barotrauma.Items.Components.CustomInterface.UpdateLabelsProjSpecific() end

---@private
---@param uiElement CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.CustomInterface.UpdateSignalProjSpecific(uiElement) end

---@private
---@param newSignals string[]
function CS.Barotrauma.Items.Components.CustomInterface.UpdateSignals(newSignals) end

---@private
function CS.Barotrauma.Items.Components.CustomInterface.UpdateSignalsProjSpecific() end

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
---@field ActivateButton CS.Barotrauma.GUIButton
---@field ActivateButtonText string
---@field DeconstructItemsSimultaneously boolean
---@field DeconstructionSpeed number
---@field InfoAreaWidth number
---@field InfoText string
---@field InputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field OutputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field RecreateGUIOnResolutionChange boolean
--- Desconstructor rely on setting LastActiveTime to make the item deteriorate during deconstructing.
---@field ShouldCauseDeterioration boolean
---@field ShowOutput boolean
--- Should the output items left in the deconstructor be automatically moved to the main sub at the end of the round if the deconstructor is not in the main sub?
---@field RelocateOutputToMainSub boolean
---@field private activateButton CS.Barotrauma.GUIButton
---@field private inSufficientPowerWarning CS.Barotrauma.GUIComponent
---@field private infoArea CS.Barotrauma.GUITextBlock
---@field private inputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private inputInventoryHolder CS.Barotrauma.GUIComponent
---@field private outputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private outputDisplayListBox CS.Barotrauma.GUIListBox
---@field private outputInventoryHolder CS.Barotrauma.GUIComponent
---@field private pendingState boolean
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Deconstructor.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Deconstructor.ClientEventWrite(msg, extraData) end

---@protected
function CS.Barotrauma.Items.Components.Deconstructor.CreateGUI() end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param overlayComponent CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.Deconstructor.DrawOverLay(spriteBatch, overlayComponent) end

---@private
---@param checkRequiredOtherItems? boolean
---@return fun(): CS.System.ValueTuple<CS.Barotrauma.Item, CS.Barotrauma.DeconstructItem>
function CS.Barotrauma.Items.Components.Deconstructor.GetAvailableOutputs(checkRequiredOtherItems) end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Deconstructor.InitProjSpecific(element) end

--- Move items towards the last slot in the inventory if there's free slots
---@private
function CS.Barotrauma.Items.Components.Deconstructor.MoveInputQueue() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.Items.Components.Deconstructor.OnActivateButtonClicked(button, obj) end

function CS.Barotrauma.Items.Components.Deconstructor.OnItemLoaded() end

---@private
function CS.Barotrauma.Items.Components.Deconstructor.OnItemLoadedProjSpecific() end

---@private
---@param container CS.Barotrauma.Items.Components.ItemContainer
function CS.Barotrauma.Items.Components.Deconstructor.OnItemSlotsChanged(container) end

---@protected
function CS.Barotrauma.Items.Components.Deconstructor.OnResolutionChanged() end

---@private
---@param targetItem CS.Barotrauma.Item
---@param inputItems fun(): CS.Barotrauma.Item
---@param validDeconstructItems CS.Barotrauma.DeconstructItem[]
---@param allowRemove? boolean
function CS.Barotrauma.Items.Components.Deconstructor.ProcessItem(targetItem, inputItems, validDeconstructItems, allowRemove) end

---@private
function CS.Barotrauma.Items.Components.Deconstructor.PutItemsToLinkedContainer() end

---@private
---@param items CS.Barotrauma.Item[]
function CS.Barotrauma.Items.Components.Deconstructor.RefreshOutputDisplay(items) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Deconstructor.Select(character) end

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

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Deconstructor.UpdateHUDComponentSpecific(character, deltaTime, cam) end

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
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field ForceDockingDirection CS.Barotrauma.Items.Components.DockingPort.DirectionType
---@field IsHorizontal boolean
---@field IsLocked boolean
---@field List fun(): CS.Barotrauma.Items.Components.DockingPort
---@field MainDockingPort boolean
---@field WasDocked boolean
---@field private allowOutpostAutoDocking CS.Barotrauma.Items.Components.DockingPort.AllowOutpostAutoDocking
---@field private autodockingVerification CS.Barotrauma.GUIMessageBox
---@field private bodies CS.FarseerPhysics.Dynamics.Body[]
---@field private convexHulls CS.Barotrauma.Lights.ConvexHull[]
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.DockingPort.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.DockingPort.ClientEventWrite(msg, extraData) end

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

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.DockingPort.Draw(spriteBatch, editing, itemDepth, overrideColor) end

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

---@private
function CS.Barotrauma.Items.Components.DockingPort.RemoveConvexHulls() end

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
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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
---@field ShadowScale CS.Microsoft.Xna.Framework.Vector2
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
---@field private convexHull CS.Barotrauma.Lights.ConvexHull
---@field private convexHull2 CS.Barotrauma.Lights.ConvexHull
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
---@field private lastConvexHullState number
---@field private lastOpenState number
---@field private lastUser CS.Barotrauma.Character
---@field private linkedGap CS.Barotrauma.Gap
---@field private openState number
---@field private resetPredictionTimer number
---@field private scaleBrokenSprite boolean
---@field private shake number
---@field private shakePos CS.Microsoft.Xna.Framework.Vector2
---@field private shakeTimer number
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Door.ClientEventRead(msg, sendingTime) end

---@private
function CS.Barotrauma.Items.Components.Door.DisableBody() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Door.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@private
function CS.Barotrauma.Items.Components.Door.EnableBody() end

---@private
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.Items.Components.Door.GetConvexHullCorners(rect) end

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

---@private
function CS.Barotrauma.Items.Components.Door.OnFailedToOpen() end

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

---@param isDisabled boolean
function CS.Barotrauma.Items.Components.Door.SetDisabled(isDisabled) end

---@private
---@param open boolean
---@param isNetworkMessage boolean
---@param sendNetworkMessage boolean
---@param forcedOpen boolean
function CS.Barotrauma.Items.Components.Door.SetState(open, isNetworkMessage, sendNetworkMessage, forcedOpen) end

---@private
---@param convexHull CS.Barotrauma.Lights.ConvexHull
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Items.Components.Door.SetVertices(convexHull, rect) end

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

---@private
function CS.Barotrauma.Items.Components.Door.UpdateConvexHulls() end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Door.UpdateProjSpecific(deltaTime) end

---@class CS.Barotrauma.Items.Components.ElectricalDischarger: CS.Barotrauma.Items.Components.Powered
---@field Attack CS.Barotrauma.Attack
---@field ChildArcVariance number
---@field ChildArcVarianceAcrossStructures number
---@field private CurrentChildArcVariance number
---@field private CurrentDischargeDuration number
---@field private CurrentElectricityColor1 CS.Microsoft.Xna.Framework.Color
---@field private CurrentElectricityColor2 CS.Microsoft.Xna.Framework.Color
---@field private CurrentElectricityScale CS.Microsoft.Xna.Framework.Vector2
---@field private CurrentMainArcVariance number
---@field private CurrentRange number
---@field private CurrentRangeMultiplierInWalls number
---@field private CurrentRaycastRange number
---@field private CurrentSparkParticleColorMultiplier CS.Microsoft.Xna.Framework.Color
---@field DischargeDuration number
---@field ElectricityColor1 CS.Microsoft.Xna.Framework.Color
---@field ElectricityColor2 CS.Microsoft.Xna.Framework.Color
---@field ElectricityScale CS.Microsoft.Xna.Framework.Vector2
---@field ElectricityScaleRandomMultiplier CS.Microsoft.Xna.Framework.Vector2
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
---@field SmokeParticle CS.Barotrauma.Identifier
---@field SmokeParticleSize CS.Microsoft.Xna.Framework.Vector2
---@field SparkParticle CS.Barotrauma.Identifier
---@field SparkParticleColorMultiplier CS.Microsoft.Xna.Framework.Color
---@field SparkParticleInterval number
---@field SparkParticleLifetime number
---@field SparkParticleSize CS.Microsoft.Xna.Framework.Vector2
---@field private charactersInRange CS.System.ValueTuple<CS.Barotrauma.Character, CS.Barotrauma.Items.Components.ElectricalDischarger.Node>[]
---@field private charging boolean
--- Ammo of the turret this discharger belongs to, captured when the discharge is triggered by the turret's shot. Can modify the discharge.
---@field private dischargeAmmo CS.Barotrauma.Items.Components.TurretAmmo
---@field private frameOffset integer
---@field private nodes CS.Barotrauma.Items.Components.ElectricalDischarger.Node[]
---@field private originalAttack CS.Barotrauma.Attack
---@field private reloadTimer number
---@field private smokeParticlePrefab CS.Barotrauma.Particles.ParticlePrefab
---@field private sparkParticlePrefab CS.Barotrauma.Particles.ParticlePrefab
---@field private timer number
---@field private user CS.Barotrauma.Character
---@field private MaxNodeDistance number
---@field private MaxNodes integer
---@field private electricitySprite CS.Barotrauma.SpriteSheet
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.ElectricalDischarger.ClientEventRead(msg, sendingTime) end

---@private
function CS.Barotrauma.Items.Components.ElectricalDischarger.Discharge() end

---@private
function CS.Barotrauma.Items.Components.ElectricalDischarger.DischargeProjSpecific() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Items.Components.ElectricalDischarger.DrawElectricity(spriteBatch) end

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

---@private
function CS.Barotrauma.Items.Components.ElectricalDischarger.InitProjSpecific() end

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
---@field AnimSpeed number
---@field CurrentBrokenVolume number
---@field CurrentStress number
---@field CurrentVolume number
---@field DisablePropellerDamage boolean
---@field DisablePropellerParticles boolean
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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
---@field private autoControlIndicator CS.Barotrauma.GUITickBox
---@field private controlLockTimer number
---@field private damageTimer number
---@field private force number
---@field private forceSlider CS.Barotrauma.GUIScrollBar
---@field private hasPower boolean
--- Latest signal the set_force connection received, used to set targetForce in the Update method. We use a separate variable, because otherwise specific item update orders and sending multiple signals to set_force would lead to bugs: targetForce could be set to 0, then a power grid might update as if the engine was off and mark the voltage of the grid as 1, then another item could set the targetForce to 100 and make it run without power.
---@field private lastReceivedTargetForce number | nil
---@field private maxForce number
---@field private particleEmitters CS.Barotrauma.Particles.ParticleEmitter[]
---@field private particleTimer number
---@field private particlesPerSec integer
---@field private powerIndicator CS.Barotrauma.GUITickBox
---@field private prevVoltage number
---@field private propellerDamage CS.Barotrauma.Attack
---@field private propellerSprite CS.Barotrauma.SpriteSheet
---@field private spriteIndex number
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Engine.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Engine.ClientEventWrite(msg, extraData) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Engine.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@private
---@param deltaTime number
---@param forceVector CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.Engine.EmitParticles(deltaTime, forceVector) end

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

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Engine.InitProjSpecific(element) end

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

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Engine.Update(deltaTime, cam) end

---@private
---@param noise number
function CS.Barotrauma.Items.Components.Engine.UpdateAITargets(noise) end

---@private
---@param deltaTime number
function CS.Barotrauma.Items.Components.Engine.UpdateAnimation(deltaTime) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Engine.UpdateBroken(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Engine.UpdateHUDComponentSpecific(character, deltaTime, cam) end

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
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.EntitySpawnerComponent.Draw(spriteBatch, editing, itemDepth, overrideColor) end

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
---@field ActivateButton CS.Barotrauma.GUIButton
---@field AmountToFabricate integer
---@field CreateButtonText string
---@field FabricationLimitReachedText string
---@field FabricationSpeed number
---@field InputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field OutputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field RecreateGUIOnResolutionChange boolean
---@field SelectedItem CS.Barotrauma.FabricationRecipe
---@field SelectedItemIdentifier CS.Barotrauma.Identifier
--- Fabricators rely on setting LastActiveTime to make the item deteriorate during fabrication.
---@field ShouldCauseDeterioration boolean
---@field ShowAvailableOnlyTickBox boolean
---@field ShowCategoryButtons boolean
---@field ShowSortByDropdown boolean
---@field SkillRequirementMultiplier number
---@field private State CS.Barotrauma.Items.Components.Fabricator.FabricatorState
---@field private LastSelectedRecipe CS.Barotrauma.Option<CS.Barotrauma.Items.Components.Fabricator.SelectedRecipe>
---@field OnItemFabricated fun(arg1: CS.Barotrauma.Item, arg2: CS.Barotrauma.Character)
---@field private activateButton CS.Barotrauma.GUIButton
---@field private amountInput CS.Barotrauma.GUIScrollBar
---@field private amountRemaining integer
---@field private amountTextMax CS.Barotrauma.GUITextBlock
---@field private amountToFabricate integer
---@field private availableIngredients table<CS.Barotrauma.Identifier, CS.Barotrauma.Item[]>
---@field private availableOnlyTickBox CS.Barotrauma.GUITickBox
---@field private chosenIngredients CS.Barotrauma.Item[]
--- Which character's skills the current view is displayed based on
---@field private displayingForCharacter CS.Barotrauma.Character
---@field private fabricatedItem CS.Barotrauma.FabricationRecipe
---@field private fabricationLimits table<integer, integer>
---@field private fabricationRecipes table<integer, CS.Barotrauma.FabricationRecipe>
---@field private hasPower boolean
---@field private inSufficientPowerWarning CS.Barotrauma.GUIComponent
---@field private ingredientFlexibilityCache table<CS.Barotrauma.ItemPrefab, integer>
---@field private ingredientHighlightTimer number
---@field private inputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private inputInventoryHolder CS.Barotrauma.GUIComponent
---@field private itemCategoryButtons CS.Barotrauma.GUIButton[]
---@field private itemFilterBox CS.Barotrauma.GUITextBox
---@field private itemList CS.Barotrauma.GUIListBox
---@field private linkedInventories fun(): CS.Barotrauma.Inventory
---@field private missingIngredientCounts table<CS.Barotrauma.FabricationRecipe.RequiredItem, integer>
---@field private nothingToShowText CS.Barotrauma.GUITextBlock
---@field private outputContainer CS.Barotrauma.Items.Components.ItemContainer
---@field private outputInventoryHolder CS.Barotrauma.GUIComponent
---@field private outputSlot CS.Barotrauma.GUIComponent
---@field private outputTopArea CS.Barotrauma.GUILayoutGroup
---@field private paddedOutputArea CS.Barotrauma.GUILayoutGroup
---@field private pendingFabricatedItem CS.Barotrauma.FabricationRecipe
---@field private progressState number
---@field private refreshIngredientsTimer number
---@field private requiredTime number
---@field private requiredTimeBlock CS.Barotrauma.GUITextBlock
---@field private requiresRecipeText CS.Barotrauma.GUITextBlock
---@field private savedFabricatedItem string
---@field private savedRequiredTime number
---@field private savedTimeUntilReady number
---@field private selectedItem CS.Barotrauma.FabricationRecipe
---@field private selectedItemCategory CS.Barotrauma.MapEntityCategory | nil
---@field private selectedItemFrame CS.Barotrauma.GUIFrame
---@field private selectedItemReqsFrame CS.Barotrauma.GUIFrame
---@field private sortByDropdown CS.Barotrauma.GUIDropDown
---@field private state CS.Barotrauma.Items.Components.Fabricator.FabricatorState
---@field private timeUntilReady number
---@field private tooltip CS.Barotrauma.Items.Components.Fabricator.ToolTip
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

---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.ClearFilter() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Fabricator.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Fabricator.ClientEventWrite(msg, extraData) end

---@protected
function CS.Barotrauma.Items.Components.Fabricator.CreateGUI() end

---@private
function CS.Barotrauma.Items.Components.Fabricator.CreateRecipes() end

---@private
---@param recipe CS.Barotrauma.Items.Components.Fabricator.SelectedRecipe
function CS.Barotrauma.Items.Components.Fabricator.CreateSelectedItemUI(recipe) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param overlayComponent CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.Fabricator.DrawInputOverLay(spriteBatch, overlayComponent) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param overlayComponent CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.Fabricator.DrawOutputOverLay(spriteBatch, overlayComponent) end

---@private
function CS.Barotrauma.Items.Components.Fabricator.Fabricate() end

---@param character CS.Barotrauma.Character
---@param skills CS.Barotrauma.Skill[]
---@return number
function CS.Barotrauma.Items.Components.Fabricator.FabricationDegreeOfSuccess(character, skills) end

---@private
---@param category CS.Barotrauma.MapEntityCategory | nil
---@param filter string
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.FilterEntities(category, filter) end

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
---@param fabricationRecipe CS.Barotrauma.FabricationRecipe
---@return CS.Barotrauma.RichString
function CS.Barotrauma.Items.Components.Fabricator.GetRecipeNameAndAmount(fabricationRecipe) end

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
---@param itemNameList fun(): CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.Fabricator.GetSuitableIngredientText(itemNameList) end

---@private
---@return CS.Barotrauma.Networking.Client
function CS.Barotrauma.Items.Components.Fabricator.GetUsingClient() end

---@private
function CS.Barotrauma.Items.Components.Fabricator.HideEmptyItemListCategories() end

---@param identifier string
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.Items.Components.Fabricator.HighlightRecipe(identifier, color) end

---@private
function CS.Barotrauma.Items.Components.Fabricator.InitInventoryUIs() end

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

---@private
function CS.Barotrauma.Items.Components.Fabricator.OnItemLoadedProjSpecific() end

function CS.Barotrauma.Items.Components.Fabricator.OnMapLoaded() end

function CS.Barotrauma.Items.Components.Fabricator.OnPlayerSkillsChanged() end

---@protected
function CS.Barotrauma.Items.Components.Fabricator.OnResolutionChanged() end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.Pick(picker) end

---@private
function CS.Barotrauma.Items.Components.Fabricator.RefreshActivateButtonText() end

---@private
function CS.Barotrauma.Items.Components.Fabricator.RefreshAvailableIngredients() end

function CS.Barotrauma.Items.Components.Fabricator.RefreshSelectedItem() end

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

---@private
---@param user CS.Barotrauma.Character
---@param selectedItem CS.Barotrauma.FabricationRecipe
---@param overrideRequiredTime number | nil
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.SelectItem(user, selectedItem, overrideRequiredTime) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Fabricator.SelectProjSpecific(character) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param recipe CS.Barotrauma.FabricationRecipe
function CS.Barotrauma.Items.Components.Fabricator.SetRecipeTooltip(component, recipe) end

---@private
---@param items fun(): CS.Barotrauma.Item
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.Fabricator.SortIngredients(items) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Fabricator.SortItems(character) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.Items.Components.Fabricator.StartButtonClicked(button, obj) end

---@private
---@param selectedItem CS.Barotrauma.FabricationRecipe
---@param user CS.Barotrauma.Character
---@param addToServerLog? boolean
function CS.Barotrauma.Items.Components.Fabricator.StartFabricating(selectedItem, user, addToServerLog) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Fabricator.Update(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.Fabricator.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.Fabricator.UpdateRequiredTimeProjSpecific() end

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

---@class CS.Barotrauma.Items.Components.Fabricator.SelectedRecipe
---@field OverrideRequiredTime CS.Barotrauma.Option<number>
---@field SelectedItem CS.Barotrauma.FabricationRecipe
---@field User CS.Barotrauma.Character
---@overload fun(User: CS.Barotrauma.Character, SelectedItem: CS.Barotrauma.FabricationRecipe, OverrideRequiredTime: CS.Barotrauma.Option<number>): CS.Barotrauma.Items.Components.Fabricator.SelectedRecipe
CS.Barotrauma.Items.Components.Fabricator.SelectedRecipe = {}

---@enum CS.Barotrauma.Items.Components.Fabricator.SortBy
CS.Barotrauma.Items.Components.Fabricator.SortBy = {
    Category = 0,
    Alphabetical = 1,
    SkillRequirement = 2,
    Price = 3,
}

---@class CS.Barotrauma.Items.Components.Fabricator.ToolTip
---@field TargetElement CS.Microsoft.Xna.Framework.Rectangle
---@field Tooltip CS.Barotrauma.LocalizedString
---@overload fun(): CS.Barotrauma.Items.Components.Fabricator.ToolTip
CS.Barotrauma.Items.Components.Fabricator.ToolTip = {}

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
---@field TooltipValueMax number
---@field TooltipValueMin number
---@field private materialName CS.Barotrauma.LocalizedString
---@field private selectedEffect CS.Barotrauma.AfflictionPrefab
---@field private selectedTaintedEffect CS.Barotrauma.AfflictionPrefab
---@field private tainted boolean
---@field private targetCharacter CS.Barotrauma.Character
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.GeneticMaterial
CS.Barotrauma.Items.Components.GeneticMaterial = {}

---@param name CS.Barotrauma.LocalizedString
---@param description CS.Barotrauma.LocalizedString
---@return nil
---@return CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.GeneticMaterial.AddTooltipInfo(name, description) end

---@param otherGeneticMaterial CS.Barotrauma.Items.Components.GeneticMaterial
---@return boolean
function CS.Barotrauma.Items.Components.GeneticMaterial.CanBeCombinedWith(otherGeneticMaterial) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.GeneticMaterial.ClientEventRead(msg, sendingTime) end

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

---@param deconstructor CS.Barotrauma.Items.Components.Deconstructor
---@param buttonText CS.Barotrauma.LocalizedString
---@param infoText CS.Barotrauma.LocalizedString
---@return nil
---@return CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.GeneticMaterial.ModifyDeconstructInfo(deconstructor, buttonText, infoText) end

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
---@field DecayAtlas CS.Barotrauma.Sprite
---@field FailedRectangles fun(): CS.Microsoft.Xna.Framework.Rectangle
---@field FlowerSprites CS.Barotrauma.Sprite[]
---@field LeafSprites CS.Barotrauma.Sprite[]
---@field ProducedItems CS.Barotrauma.Items.Components.ProducedItem[]
---@field private ProducedSeed CS.Barotrauma.Items.Components.ProducedItem
---@field VineAtlas CS.Barotrauma.Sprite
---@field VineSprites table<CS.Barotrauma.Items.Components.VineTileType, CS.Barotrauma.Items.Components.VineSprite>
---@field Vines CS.Barotrauma.Items.Components.VineTile[]
---@field private fireCheckCooldown number
---@field private flowerTiles integer[]
---@field private flowerVariants integer
---@field private health number
---@field private leafVariants integer
---@field private mutex any
---@field private secondsSinceGrowth number
---@field private secondsSinceProduct number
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Growable.ClientEventRead(msg, sendingTime) end

---@private
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param planter CS.Barotrauma.Items.Components.Planter
---@param slot CS.Barotrauma.Items.Components.PlantSlot
---@return boolean
function CS.Barotrauma.Items.Components.Growable.CollidesWithWorld(rect, planter, slot) end

---@param planter CS.Barotrauma.Items.Components.Planter
---@return number
function CS.Barotrauma.Items.Components.Growable.CurrentSalinityEffect(planter) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param planter CS.Barotrauma.Items.Components.Planter
---@param offset CS.Microsoft.Xna.Framework.Vector2
---@param depth number
function CS.Barotrauma.Items.Components.Growable.Draw(spriteBatch, planter, offset, depth) end

---@private
---@param vine CS.Barotrauma.Items.Components.VineTile
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param depth number
---@param perBranchDepth number
function CS.Barotrauma.Items.Components.Growable.DrawBranch(vine, spriteBatch, position, depth, perBranchDepth) end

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

---@protected
function CS.Barotrauma.Items.Components.Growable.RemoveComponentSpecific() end

---@private
function CS.Barotrauma.Items.Components.Growable.ResetPlanterSize() end

--- Recalculates MaxHealth and sets the plant to full health.
function CS.Barotrauma.Items.Components.Growable.RestoreFullHealth() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Items.Components.Growable.Save(parentElement) end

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
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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
--- Has an attach request been sent to the server during the current press of the Use key? Used for preventing repeated attach requests when holding down the key.
---@field private attachRequestSent boolean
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

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.Holdable.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.Items.Components.Holdable.ClientEventWrite(msg, extraData) end

function CS.Barotrauma.Items.Components.Holdable.DeattachFromWall() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Holdable.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.Holdable.DrawHUD(spriteBatch, character) end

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

--- Is the character currently aiming with the item to attach it somewhere (i.e. seeing the placement preview)?
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.IsBeingPlacedBy(character) end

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

---@param data CS.Barotrauma.Networking.NetEntityEvent.IData
---@return boolean
function CS.Barotrauma.Items.Components.Holdable.ValidateEventData(data) end

---@class CS.Barotrauma.Items.Components.Holdable.AttachEventData
---@field AttachPos CS.Microsoft.Xna.Framework.Vector2
---@field Attacher CS.Barotrauma.Character
---@overload fun(attachPos: CS.Microsoft.Xna.Framework.Vector2, attacher: CS.Barotrauma.Character): CS.Barotrauma.Items.Components.Holdable.AttachEventData
CS.Barotrauma.Items.Components.Holdable.AttachEventData = {}

---@class CS.Barotrauma.Items.Components.IDeteriorateUnderStress
---@field CurrentStress number
CS.Barotrauma.Items.Components.IDeteriorateUnderStress = {}

---@class CS.Barotrauma.Items.Components.IDrawableComponent
--- The extents of the sprites or other graphics this component needs to draw. Used to determine which items are visible on the screen.
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
CS.Barotrauma.Items.Components.IDrawableComponent = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.IDrawableComponent.Draw(spriteBatch, editing, itemDepth, overrideColor) end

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
---@field StoredOwnerAppearance CS.Barotrauma.Items.Components.IdCard.OwnerAppearance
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

---@class CS.Barotrauma.Items.Components.IdCard.OwnerAppearance
---@field Attachments CS.Barotrauma.WearableSprite[]
---@field FacialHairColor CS.Microsoft.Xna.Framework.Color
---@field HairColor CS.Microsoft.Xna.Framework.Color
---@field JobPrefab CS.Barotrauma.JobPrefab
---@field Portrait CS.Barotrauma.Sprite
---@field SheetIndex CS.Microsoft.Xna.Framework.Vector2
---@field SkinColor CS.Microsoft.Xna.Framework.Color
---@overload fun(): CS.Barotrauma.Items.Components.IdCard.OwnerAppearance
CS.Barotrauma.Items.Components.IdCard.OwnerAppearance = {}

---@param characterInfo CS.Barotrauma.CharacterInfo
---@param idCard CS.Barotrauma.Items.Components.IdCard
function CS.Barotrauma.Items.Components.IdCard.OwnerAppearance.ExtractAppearance(characterInfo, idCard) end

---@param tags fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, string>
function CS.Barotrauma.Items.Components.IdCard.OwnerAppearance.ExtractJobPrefab(tags) end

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
---@field AllowUIOverlap boolean
---@field AlternativeLayout CS.Barotrauma.Items.Components.ItemComponent.GUILayoutSettings
---@field AutoActivateOnUse boolean
---@field CanBeCombined boolean
---@field CanBePicked boolean
---@field CanBeSelected boolean
---@field CharacterUsable boolean
---@field CloseByClickingOutsideGUIFrame boolean
---@field CombatPriority number
---@field DefaultLayout CS.Barotrauma.Items.Components.ItemComponent.GUILayoutSettings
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
---@field GuiFrame CS.Barotrauma.GUIFrame
---@field GuiFrameOffset CS.Microsoft.Xna.Framework.Point
--- Overlay (just a non-interactable sprite) drawn when the item is selected, equipped or focused to via Controllers (e.g. when operating a turret via a periscope or a camera via a monitor).
---@field HUDOverlay CS.Barotrauma.Sprite
---@field HUDOverlayAnimSpeed number
---@field HasAnyStatusEffects boolean
---@field HasSounds boolean
---@field HasSoundsOfType boolean[]
---@field HudLayer integer
---@field HudPriority integer
---@field Identifier CS.Barotrauma.Identifier
---@field IgnoreSignals boolean
---@field InheritParentIsActive boolean
---@field InventoryHotkeyTooltip CS.Barotrauma.LocalizedString
---@field IsActive boolean
---@field IsActiveConditionalComparison CS.Barotrauma.PropertyConditional.LogicalOperatorType
---@field Item CS.Barotrauma.Item
---@field LinkUIToComponent string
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
---@field RecreateGUIOnResolutionChange boolean
---@field RemoveOnCombined boolean
---@field SelectKey CS.Barotrauma.InputType
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
--- Is this component currently in a state where it should cause the item to deteriorate over time (e.g. currently being actively used)? See ShouldDeteriorate. Another way for components to cause deterioration is to set LastActiveTime manually as needed.
---@field ShouldCauseDeterioration boolean
--- Can be used by status effects or conditionals to the speed of the item
---@field Speed number
---@field UpdateWhenBroken boolean
---@field UpdateWhenInactive boolean
---@field UseAlternativeLayout boolean
---@field DisabledRequiredItems CS.Barotrauma.RelatedItem[]
---@field protected GuiFrameSource CS.System.Xml.Linq.XElement
---@field InheritStatusEffects boolean
---@field IsActiveConditionals CS.Barotrauma.PropertyConditional[]
---@field IsActiveTimer number
---@field OnActiveStateChanged fun(obj: boolean)
---@field OnUsed CS.Barotrauma.NamedEvent<CS.Barotrauma.Items.Components.ItemComponent.ItemUseInfo>
---@field ReplacedBy CS.Barotrauma.Items.Components.ItemComponent
---@field RequiredItems table<CS.Barotrauma.RelatedItem.RelationType, CS.Barotrauma.RelatedItem[]>
---@field RequiredSkills CS.Barotrauma.Skill[]
---@field WasSecondaryUsed boolean
---@field WasUsed boolean
---@field protected aiUpdateTimer number
---@field protected canBeCombined boolean
---@field protected canBePicked boolean
---@field protected canBeSelected boolean
---@field protected characterUsable boolean
--- Starts the timer for delayed client-side corrections (Boolean)) - in other words, the client will not attempt to read server updates for this component until the timer elapses.
---@field protected correctionTimer number
---@field protected delayedCorrectionCoroutine CS.Barotrauma.CoroutineHandle
---@field private drawable boolean
---@field private guiFrameDragHandle CS.Barotrauma.GUIDragHandle
---@field private guiFrameUpdatePending boolean
---@field private hasSoundsOfType boolean[]
---@field private isActive boolean
---@field protected item CS.Barotrauma.Item
---@field private lastMuffleCheckTime number
---@field private linkToUIComponent CS.Barotrauma.Items.Components.ItemComponent
---@field private loopingSound CS.Barotrauma.Items.Components.ItemSound
---@field private loopingSoundChannel CS.Barotrauma.Sounds.SoundChannel
---@field protected name string
---@field originalElement CS.Barotrauma.ContentXElement
---@field private parent CS.Barotrauma.Items.Components.ItemComponent
--- Contains only the emitters that have an ID defined.
---@field protected particleEmittersById table<CS.Barotrauma.Identifier, CS.Barotrauma.Particles.ParticleEmitter>
---@field private playingOneshotSoundChannels CS.Barotrauma.Sounds.SoundChannel[]
---@field protected removeOnCombined boolean
---@field private shouldMuffleLooping boolean
---@field private soundSelectionModes table<CS.Barotrauma.ActionType, CS.Barotrauma.Items.Components.SoundSelectionMode>
---@field private sounds table<CS.Barotrauma.ActionType, CS.Barotrauma.Items.Components.ItemSound[]>
---@field private statusEffectLists table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
---@field private useAlternativeLayout boolean
---@field protected AIUpdateInterval number
--- The default delay for delayed client-side corrections (see Boolean).
---@field protected CorrectionDelay number
---@field protected _drawInLightMap fun(): CS.Barotrauma.Items.Components.IDrawableComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ItemComponent
CS.Barotrauma.Items.Components.ItemComponent = {}

---@param order? integer
function CS.Barotrauma.Items.Components.ItemComponent.AddToGUIUpdateList(order) end

---@param name CS.Barotrauma.LocalizedString
---@param description CS.Barotrauma.LocalizedString
---@return nil
---@return CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.ItemComponent.AddTooltipInfo(name, description) end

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

---@param editor CS.Barotrauma.SerializableEntityEditor
function CS.Barotrauma.Items.Components.ItemComponent.CreateEditingHUD(editor) end

--- Overload this method and implement. The method is automatically called when the resolution changes.
---@protected
function CS.Barotrauma.Items.Components.ItemComponent.CreateGUI() end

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

---@private
---@param buffer CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
---@param waitForMidRoundSync boolean
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Items.Components.ItemComponent.DoDelayedCorrection(buffer, sendingTime, waitForMidRoundSync) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemComponent.DrawHUD(spriteBatch, character) end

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

--- Returns a collection of items that should be highlighted when this item is equipped
---@param character CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.Items.Components.ItemComponent.GetEquippedItemHighlights(character) end

---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.ItemComponent.GetLinkUIToComponent() end

--- Returns the status effect lists without taking the potential overrides into account. In most cases you'd want to use GetAllStatusEffects or ActionType) instead.
---@return table<CS.Barotrauma.ActionType, CS.Barotrauma.StatusEffect[]>
function CS.Barotrauma.Items.Components.ItemComponent.GetRawStatusEffectLists() end

---@return CS.Barotrauma.Items.Components.ItemComponent
function CS.Barotrauma.Items.Components.ItemComponent.GetReplacementOrThis() end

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

---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.NeedsSoundUpdate() end

--- Launches when the parent of the GuiFrame is changed.
---@protected
---@param newParent CS.Barotrauma.RectTransform
function CS.Barotrauma.Items.Components.ItemComponent.OnGUIParentChanged(newParent) end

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

function CS.Barotrauma.Items.Components.ItemComponent.OnPlayerSkillsChanged() end

---@protected
function CS.Barotrauma.Items.Components.ItemComponent.OnResolutionChanged() end

---@private
function CS.Barotrauma.Items.Components.ItemComponent.OnResolutionChangedPrivate() end

function CS.Barotrauma.Items.Components.ItemComponent.OnScaleChanged() end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ItemComponent.OverrideRequiredItems(element) end

function CS.Barotrauma.Items.Components.ItemComponent.ParseMsg() end

--- a Character has picked the item
---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.Pick(picker) end

---@param type CS.Barotrauma.ActionType
---@param user CS.Barotrauma.Character
---@overload fun(itemSound: CS.Barotrauma.Items.Components.ItemSound, position: CS.Microsoft.Xna.Framework.Vector2)
function CS.Barotrauma.Items.Components.ItemComponent.PlaySound(type, user) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ItemComponent.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.ItemComponent.ReleaseGuiFrame() end

---@protected
function CS.Barotrauma.Items.Components.ItemComponent.ReloadGuiFrame() end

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

--- Allows this item component to be added to the action list if it's currently equipped
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.ShouldAllowEquippedInteraction(character) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.ShouldDrawHUD(character) end

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.ShouldDrawHUDComponentSpecific(character) end

--- Starts a coroutine that will read the correct state of the component from the NetBuffer when correctionTimer reaches zero. Useful in cases where we a client is constantly adjusting some value, and we don't want state updates from the server to interfere with it (e.g. setting the value back to what a client just set it to, when the client has already modified the value further).
---@protected
---@param buffer CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
---@param waitForMidRoundSync? boolean
function CS.Barotrauma.Items.Components.ItemComponent.StartDelayedCorrection(buffer, sendingTime, waitForMidRoundSync) end

function CS.Barotrauma.Items.Components.ItemComponent.StopLoopingSound() end

---@param type CS.Barotrauma.ActionType
function CS.Barotrauma.Items.Components.ItemComponent.StopSounds(type) end

---@protected
---@param particleEmitter CS.Barotrauma.Particles.ParticleEmitter
---@return boolean
function CS.Barotrauma.Items.Components.ItemComponent.TryAddParticleEmitterByID(particleEmitter) end

---@protected
function CS.Barotrauma.Items.Components.ItemComponent.TryCreateDragHandle() end

---@param id CS.Barotrauma.Identifier
---@return boolean
---@return CS.Barotrauma.Particles.ParticleEmitter
function CS.Barotrauma.Items.Components.ItemComponent.TryGetParticleEmitter(id) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemComponent.Unequip(character) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemComponent.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemComponent.UpdateBroken(deltaTime, cam) end

---@param deltaTime number
function CS.Barotrauma.Items.Components.ItemComponent.UpdateEditing(deltaTime) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemComponent.UpdateHUD(character, deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemComponent.UpdateHUDComponentSpecific(character, deltaTime, cam) end

function CS.Barotrauma.Items.Components.ItemComponent.UpdateSounds() end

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

---@class CS.Barotrauma.Items.Components.ItemComponent.GUILayoutSettings
---@field AbsoluteOffset CS.Microsoft.Xna.Framework.Point | nil
---@field AbsoluteSize CS.Microsoft.Xna.Framework.Point | nil
---@field Anchor CS.Barotrauma.Anchor | nil
---@field Pivot CS.Barotrauma.Pivot | nil
---@field RelativeOffset CS.Microsoft.Xna.Framework.Vector2 | nil
---@field RelativeSize CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(): CS.Barotrauma.Items.Components.ItemComponent.GUILayoutSettings
CS.Barotrauma.Items.Components.ItemComponent.GUILayoutSettings = {}

---@param target CS.Barotrauma.RectTransform
function CS.Barotrauma.Items.Components.ItemComponent.GUILayoutSettings.ApplyTo(target) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Items.Components.ItemComponent.GUILayoutSettings
function CS.Barotrauma.Items.Components.ItemComponent.GUILayoutSettings.Load(element) end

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
--- Depth at which the contained sprites are drawn. If not set, the original depth of the item sprites is used.
---@field ContainedSpriteDepth number
---@field ContainedStateIndicator CS.Barotrauma.Sprite
---@field ContainedStateIndicatorEmpty CS.Barotrauma.Sprite
---@field ContainedStateIndicatorSlot integer
---@field ContainedStateIndicatorStyle string
---@field DrawInventory boolean
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field ExtraStackSize integer
---@field HideItems boolean
---@field IndicatorStyle CS.Barotrauma.GUIComponentStyle
---@field InventoryBackSprite CS.Barotrauma.Sprite
---@field InventoryBottomSprite CS.Barotrauma.Sprite
---@field InventoryTopSprite CS.Barotrauma.Sprite
--- Can be used by status effects to check whether the inventory is full.
---@field IsFull boolean
---@field ItemInterval CS.Microsoft.Xna.Framework.Vector2
---@field ItemPos CS.Microsoft.Xna.Framework.Vector2
---@field ItemRotation number
---@field ItemsPerRow integer
---@field ItemsUseInventoryPlacement boolean
---@field KeepOpenWhenEquipped boolean
--- Can be used by status effects to lock the inventory
---@field Locked boolean
--- The capacity of the main container without taking the sub containers into account. Only differs when there's a sub container defined for the component.
---@field MainContainerCapacity integer
---@field MaxStackSize integer
---@field MovableFrame boolean
---@field QuickUseMovesItemsInside boolean
---@field RecreateGUIOnResolutionChange boolean
---@field RemoveContainedItemsOnDeconstruct boolean
---@field ShowConditionInContainedStateIndicator boolean
---@field ShowContainedStateIndicator boolean
---@field ShowContainerType boolean
---@field ShowMergeButton boolean
---@field ShowSortButton boolean
---@field ShowTotalStackCapacityInContainedStateIndicator boolean
---@field SlotsPerRow integer
---@field SpawnWithId string
---@field SpawnWithIdOnce boolean
---@field SpawnWithIdWhenBroken boolean
---@field UILabel string
---@field HasSubContainers boolean
---@field Inventory CS.Barotrauma.ItemInventory
---@field OnContainedItemsChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.Items.Components.ItemContainer>
---@field private activeContainedItems CS.Barotrauma.Items.Components.ItemContainer.ActiveContainedItem[]
---@field private autoInjectCooldown number
---@field private autoInteractWithContainedTags fun(): CS.Barotrauma.Identifier
---@field private canChangeTagsInGUI boolean
---@field private capacity integer
---@field private containableItemIdentifiers fun(): CS.Barotrauma.Identifier
---@field private containableRestrictions fun(): CS.Barotrauma.Identifier
---@field private containedItems CS.Barotrauma.Items.Components.ItemContainer.ContainedItem[]
--- Can be used to set the sprite depth individually for each contained item
---@field private containedSpriteDepths number[]
---@field private containerTypeTextInGUI string
---@field private guiCustomComponent CS.Barotrauma.GUICustomComponent
---@field hasSignalConnections boolean
---@field private hideItems boolean
---@field private initializingLoadedItems boolean
---@field private inventoryBackSprite CS.Barotrauma.Sprite
---@field private inventoryBottomSprite CS.Barotrauma.Sprite
---@field private inventoryTopSprite CS.Barotrauma.Sprite
---@field private itemIds integer[][]
---@field private itemRotation number
---@field private maxStackSize integer
---@field private prevContainedItemRefreshPosition CS.Microsoft.Xna.Framework.Vector2
---@field private prevContainedItemRefreshRotation number
---@field private prevTotalConditionPercentage number
---@field private prevTotalConditionValue number
---@field private prevTotalItems integer
---@field private slotIcons CS.Barotrauma.Sprite[]
---@field private slotRestrictions CS.Barotrauma.Items.Components.ItemContainer.SlotRestrictions[]
---@field private subContainersCanAutoInject boolean
---@field private tagsVersionInGUI integer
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

---@protected
function CS.Barotrauma.Items.Components.ItemContainer.CreateGUI() end

--- Lets the player pick the container tags of the item among the tags available for the sub/outpost it's in.
---@private
function CS.Barotrauma.Items.Components.ItemContainer.CreateTagSelectionPopup() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.ItemContainer.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param itemDepth number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.ItemContainer.DrawContainedItems(spriteBatch, itemDepth, overrideColor) end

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

---@return number
function CS.Barotrauma.Items.Components.ItemContainer.GetContainedIndicatorState() end

---@private
---@param drawPosition boolean
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.GetContainedPosition(drawPosition) end

--- Text describing what kind of container this is, shown under the label. Null if it shouldn't be shown.
---@private
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.ItemContainer.GetContainerTypeText() end

---@param slotIndex integer
---@return integer
function CS.Barotrauma.Items.Components.ItemContainer.GetMaxStackSize(slotIndex) end

---@param slotIndex integer
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.Items.Components.ItemContainer.GetSlotIcon(slotIndex) end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Items.Components.ItemContainer.GetUILabel() end

---@param character CS.Barotrauma.Character
---@param addMessage boolean
---@param msg CS.Barotrauma.LocalizedString
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.HasRequiredItems(character, addMessage, msg) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.ItemContainer.InitProjSpecific(element) end

--- Is the container currently accessible. Use this method for checking the accessibility logic, instead of using custom logic on the properties. Use LocalizedString) instead to do a transitive check, where the items of the character are also checked.
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.IsAccessible() end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.ItemContainer.KeepOpenWhenEquippedBy(character) end

---@param componentElement CS.Barotrauma.ContentXElement
---@param usePrefabValues boolean
---@param idRemap CS.Barotrauma.IdRemap
---@param isItemSwap boolean
function CS.Barotrauma.Items.Components.ItemContainer.Load(componentElement, usePrefabValues, idRemap, isItemSwap) end

---@private
function CS.Barotrauma.Items.Components.ItemContainer.MergeStacks() end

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

--- Recreates the GUI if the item's tags have changed the container type text, or if the character's permission to change the tags has changed, since the GUI was created. The layout depends on the height of the text and the number of buttons, so they can't just be swapped in place. Needed e.g. because the tags and the sub of an item loaded from a submarine file are only set after the GUI has been created.
---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Items.Components.ItemContainer.RefreshGUIIfOutdated(character) end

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
function CS.Barotrauma.Items.Components.ItemContainer.SortItems() end

---@private
function CS.Barotrauma.Items.Components.ItemContainer.TrySpawnAlwaysContainedItems() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemContainer.Update(deltaTime, cam) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemContainer.UpdateBroken(deltaTime, cam) end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemContainer.UpdateHUDComponentSpecific(character, deltaTime, cam) end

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
---@field private BaseToRealTextScaleFactor number
---@field DisplayText CS.Barotrauma.LocalizedString
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field IgnoreLocalization boolean
---@field Padding CS.Microsoft.Xna.Framework.Vector4
---@field ScrollSpeed number
---@field Scrollable boolean
---@field Text string
---@field private TextBlock CS.Barotrauma.GUITextBlock
---@field TextColor CS.Microsoft.Xna.Framework.Color
---@field TextScale number
---@field private charWidths number[]
---@field private ignoreLocalization boolean
---@field private needsScrolling boolean
---@field private padding CS.Microsoft.Xna.Framework.Vector4
---@field private parseSpecialTextTagOnStart boolean
---@field private prevColorSignal string
---@field private prevRect CS.Microsoft.Xna.Framework.Rectangle
---@field private prevScale number
---@field private sb CS.System.Text.StringBuilder
---@field private scrollAmount number
---@field private scrollIndex integer
---@field private scrollPadding number
---@field private scrollable boolean
---@field private scrollingText string
---@field private text string
---@field private textBlock CS.Barotrauma.GUITextBlock
---@field private textColor CS.Microsoft.Xna.Framework.Color
---@field private BaseTextSize number
---@field private SpecialTextTags string[]
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.ItemLabel
CS.Barotrauma.Items.Components.ItemLabel = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.ItemLabel.ClientEventRead(msg, sendingTime) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.ItemLabel.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@return fun(): string
function CS.Barotrauma.Items.Components.ItemLabel.GetExtraTextPickerEntries() end

function CS.Barotrauma.Items.Components.ItemLabel.OnScaleChanged() end

---@private
function CS.Barotrauma.Items.Components.ItemLabel.ParseSpecialTextTag() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.ItemLabel.ReceiveSignal(signal, connection) end

---@private
function CS.Barotrauma.Items.Components.ItemLabel.RecreateTextBlock() end

---@private
---@param value string
function CS.Barotrauma.Items.Components.ItemLabel.SetDisplayText(value) end

---@private
function CS.Barotrauma.Items.Components.ItemLabel.SetScrollingText() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.ItemLabel.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.ItemLabel.UpdateScrollingText() end

---@class CS.Barotrauma.Items.Components.ItemSound
---@field Range number
---@field VolumeMultiplier number
---@field Loop boolean
---@field OnlyPlayInSameSub boolean
---@field RoundSound CS.Barotrauma.RoundSound
---@field Type CS.Barotrauma.ActionType
---@overload fun(sound: CS.Barotrauma.RoundSound, type: CS.Barotrauma.ActionType, loop?: boolean, onlyPlayInSameSub?: boolean): CS.Barotrauma.Items.Components.ItemSound
CS.Barotrauma.Items.Components.ItemSound = {}

---@class CS.Barotrauma.Items.Components.Ladder: CS.Barotrauma.Items.Components.ItemComponent
---@field BackgroundSpriteDepth number
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
---@field List CS.Barotrauma.Items.Components.Ladder[]
---@field private backgroundSprite CS.Barotrauma.Sprite
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.Ladder
CS.Barotrauma.Items.Components.Ladder = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.Ladder.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@private
---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.Items.Components.Ladder.InitProjSpecific(element) end

---@protected
function CS.Barotrauma.Items.Components.Ladder.RemoveComponentSpecific() end

---@private
function CS.Barotrauma.Items.Components.Ladder.RemoveProjSpecific() end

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
---@field private trigger CS.Barotrauma.PhysicsBody
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.LevelResource
CS.Barotrauma.Items.Components.LevelResource = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.LevelResource.ClientEventRead(msg, sendingTime) end

---@private
function CS.Barotrauma.Items.Components.LevelResource.CreateTriggerBody() end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.LevelResource.Move(amount, ignoreContacts) end

function CS.Barotrauma.Items.Components.LevelResource.OnItemLoaded() end

---@protected
function CS.Barotrauma.Items.Components.LevelResource.RemoveComponentSpecific() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.LevelResource.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.LightComponent: CS.Barotrauma.Items.Components.Powered
---@field AlphaBlend boolean
---@field BlinkFrequency number
---@field CastShadows boolean
--- The color of the light, taking into account the ammo of the turret the light is attached to. Only lights with an identifier can have their color defined by the ammo (see Identifier)).
---@field private CurrentLightColor CS.Microsoft.Xna.Framework.Color
---@field DrawBehindSubs boolean
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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
---@field Light CS.Barotrauma.Lights.LightSource
---@field LightColor CS.Microsoft.Xna.Framework.Color
---@field LightOffset CS.Microsoft.Xna.Framework.Vector2
---@field LightSpriteScale number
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
---@field private lastReceivedState boolean | nil
---@field private lastToggleSignalTime number
--- The current brightness of the light source, affected by powerconsumption/voltage
---@field private lightBrightness number
---@field private lightColor CS.Microsoft.Xna.Framework.Color
--- The current multiplier for the light color (usually equal to lightBrightness, but in the case of e.g. blinking lights the multiplier doesn't go to 0 when the light turns off, because otherwise it'd take a while for it turn back on based on the lightBrightness which is interpolated towards the current voltage).
---@field private lightColorMultiplier number
---@field private plantLight number
---@field private prevColorSignal string
---@field private pulseAmount number
---@field private pulseFrequency number
---@field private range number
---@field private resetPredictionCoroutine CS.Barotrauma.CoroutineHandle
---@field private resetPredictionTimer number
---@field private rotation number
---@field private turret CS.Barotrauma.Items.Components.Turret
--- All light sources that emit plant light (PlantLight > 0 and currently on). Used for raycast-based plant light calculations.
---@field ActivePlantLightSources fun(): CS.Barotrauma.Items.Components.LightComponent
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.LightComponent
CS.Barotrauma.Items.Components.LightComponent = {}

function CS.Barotrauma.Items.Components.LightComponent.CheckIfNeedsUpdate() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.LightComponent.ClientEventRead(msg, sendingTime) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.LightComponent.Draw(spriteBatch, editing, itemDepth, overrideColor) end

---@param dropper CS.Barotrauma.Character
---@param setTransform? boolean
function CS.Barotrauma.Items.Components.LightComponent.Drop(dropper, setTransform) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.LightComponent.FlipX(relativeToSub) end

---@param relativeToSub boolean
function CS.Barotrauma.Items.Components.LightComponent.FlipY(relativeToSub) end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Items.Components.LightComponent.GetLightOffset() end

--- Is the item currently in an inventory, and visible in that inventory? E.g. held by a character or on a shelf that shows the contained items.
---@private
---@return boolean
function CS.Barotrauma.Items.Components.LightComponent.IsVisibleInInventory() end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Items.Components.LightComponent.Move(amount, ignoreContacts) end

function CS.Barotrauma.Items.Components.LightComponent.OnItemLoaded() end

function CS.Barotrauma.Items.Components.LightComponent.OnMapLoaded() end

function CS.Barotrauma.Items.Components.LightComponent.OnScaleChanged() end

---@private
function CS.Barotrauma.Items.Components.LightComponent.OnStateChanged() end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.LightComponent.ReceiveSignal(signal, connection) end

---@protected
function CS.Barotrauma.Items.Components.LightComponent.RemoveComponentSpecific() end

--- Reset client-side prediction of the light's state to the last known state sent by the server after resetPredictionTimer runs out
---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Items.Components.LightComponent.ResetPredictionAfterDelay() end

---@private
---@param enabled boolean
---@param brightness number
function CS.Barotrauma.Items.Components.LightComponent.SetLightSourceState(enabled, brightness) end

function CS.Barotrauma.Items.Components.LightComponent.SetLightSourceTransform() end

---@private
function CS.Barotrauma.Items.Components.LightComponent.SetLightSourceTransformProjSpecific() end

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
---@field private spriteOverrides CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.SpriteOverride[]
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

---@class CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.SpriteOverride
---@field SpeciesGroup CS.Barotrauma.Identifier
---@field SpeciesName CS.Barotrauma.Identifier
---@field Sprite CS.Barotrauma.Sprite
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.SpriteOverride
CS.Barotrauma.Items.Components.LinkedControllerCharacterComponent.SpriteOverride = {}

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
---@field private maxValueLength integer
---@field private value string
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.MemoryComponent
CS.Barotrauma.Items.Components.MemoryComponent = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Items.Components.MemoryComponent.ClientEventRead(msg, sendingTime) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.MemoryComponent.ReceiveSignal(signal, connection) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MemoryComponent.Update(deltaTime, cam) end

---@class CS.Barotrauma.Items.Components.MiniMap: CS.Barotrauma.Items.Components.Powered
---@field EnableElectricalView boolean
---@field EnableHullStatus boolean
---@field EnableItemFinder boolean
---@field private IsPortableItemAllowed boolean
---@field IsUsableOutsidePlayerSub boolean
---@field RequireOxygenDetectors boolean
---@field RequireWaterDetectors boolean
---@field ShowHullIntegrity boolean
---@field private Zoom number
---@field private MiniMapBlips fun(): CS.Microsoft.Xna.Framework.Vector2
---@field private blipState number
---@field private cardRefreshTimer number
---@field private cardsToDraw fun(): CS.Barotrauma.Items.Components.MiniMapSprite
---@field private currentMode CS.Barotrauma.Items.Components.MiniMapMode
---@field private displayedSubs CS.Barotrauma.Submarine[]
---@field private doorChildren table<CS.Barotrauma.Items.Components.MiniMapGUIComponent, CS.Barotrauma.GUIComponent>
---@field private dragMap boolean
---@field private dragMapStart CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private electricalChildren table<CS.Barotrauma.Items.Components.MiniMapGUIComponent, CS.Barotrauma.GUIComponent>
---@field private electricalFrame CS.Barotrauma.GUIComponent
---@field private electricalMapComponents table<CS.Barotrauma.MapEntity, CS.Barotrauma.Items.Components.MiniMapGUIComponent>
---@field private elementSize CS.Microsoft.Xna.Framework.Point
---@field private hasPower boolean
---@field private hullDatas table<CS.Barotrauma.Hull, CS.Barotrauma.Items.Components.MiniMap.HullData>
---@field private hullInfoFrame CS.Barotrauma.GUIFrame
---@field private hullStatusComponents table<CS.Barotrauma.MapEntity, CS.Barotrauma.Items.Components.MiniMapGUIComponent>
---@field private itemsFoundOnSub fun(): CS.Barotrauma.ItemPrefab
---@field private mapOffset CS.Microsoft.Xna.Framework.Vector2
---@field private miniMapContainer CS.Barotrauma.GUIComponent
---@field private miniMapFrame CS.Barotrauma.GUIComponent
---@field private modeSwitchButtons CS.Barotrauma.GUIButton[]
---@field private noPowerTip CS.Barotrauma.LocalizedString
---@field private prevResolution CS.Microsoft.Xna.Framework.Point
---@field private recalculate boolean
---@field private reportFrame CS.Barotrauma.GUILayoutGroup
---@field private resetDataTime CS.System.DateTime
---@field private scissorComponent CS.Barotrauma.GUIScissorComponent
---@field private searchAutoComplete CS.Barotrauma.GUIComponent
---@field private searchBar CS.Barotrauma.GUITextBox
---@field private searchBarFrame CS.Barotrauma.GUILayoutGroup
---@field private searchedPrefab CS.Barotrauma.ItemPrefab
---@field private subEntities CS.Barotrauma.MapEntity[]
---@field private submarineContainer CS.Barotrauma.GUIFrame
---@field private submarinePreview CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private tooltipFirstLine CS.Barotrauma.GUITextBlock
---@field private tooltipHeader CS.Barotrauma.GUITextBlock
---@field private tooltipSecondLine CS.Barotrauma.GUITextBlock
---@field private tooltipThirdLine CS.Barotrauma.GUITextBlock
---@field private weaponChildren table<CS.Barotrauma.Items.Components.MiniMapGUIComponent, CS.Barotrauma.GUIComponent>
---@field private zoom number
---@field private BlueprintBlue CS.Microsoft.Xna.Framework.Color
---@field private DefaultNeutralColor CS.Microsoft.Xna.Framework.Color
---@field private DoorIndicatorColor CS.Microsoft.Xna.Framework.Color
---@field private ElectricalBaseColor CS.Microsoft.Xna.Framework.Color
---@field private HoverColor CS.Microsoft.Xna.Framework.Color
---@field private HullWaterColor CS.Microsoft.Xna.Framework.Color
---@field private HullWaterLineColor CS.Microsoft.Xna.Framework.Color
---@field MiniMapBaseColor CS.Microsoft.Xna.Framework.Color
---@field private NoPowerColor CS.Microsoft.Xna.Framework.Color
---@field private NoPowerDoorColor CS.Microsoft.Xna.Framework.Color
---@field private NoPowerElectricalColor CS.Microsoft.Xna.Framework.Color
---@field private WetHullColor CS.Microsoft.Xna.Framework.Color
---@field private cardRefreshDelay number
---@field private defaultZoom number
---@field private dragTreshold integer
---@field private maxBlipState number
---@field private maxZoom number
---@field private minZoom number
---@overload fun(item: CS.Barotrauma.Item, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.Items.Components.MiniMap
CS.Barotrauma.Items.Components.MiniMap = {}

---@param order? integer
function CS.Barotrauma.Items.Components.MiniMap.AddToGUIUpdateList(order) end

---@private
---@param sub CS.Barotrauma.Submarine
---@param container CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Items.Components.MiniMap.BakeSubmarine(sub, container) end

---@private
function CS.Barotrauma.Items.Components.MiniMap.ClearHUD() end

---@private
---@param hulls CS.Barotrauma.Hull[]
---@return table<CS.Barotrauma.Hull, CS.Barotrauma.Hull[]>
function CS.Barotrauma.Items.Components.MiniMap.CombinedHulls(hulls) end

---@private
---@param mainHull CS.Barotrauma.Hull
---@param linkedHulls CS.Barotrauma.Hull[]
---@param parent CS.Barotrauma.GUIComponent
---@param worldBorders CS.Microsoft.Xna.Framework.RectangleF
---@return CS.Barotrauma.Items.Components.MiniMapHullData
function CS.Barotrauma.Items.Components.MiniMap.ConstructHullPolygon(mainHull, linkedHulls, parent, worldBorders) end

---@private
---@param sender CS.Barotrauma.GUITextBox
---@param key CS.Microsoft.Xna.Framework.Input.Keys
function CS.Barotrauma.Items.Components.MiniMap.ControlSearchTooltip(sender, key) end

---@protected
function CS.Barotrauma.Items.Components.MiniMap.CreateGUI() end

---@private
---@param prefab CS.Barotrauma.ItemPrefab
---@param parent CS.Barotrauma.RectTransform
function CS.Barotrauma.Items.Components.MiniMap.CreateItemFrame(prefab, parent) end

---@param sub CS.Barotrauma.Submarine
---@param parent CS.Barotrauma.GUIComponent
---@param settings CS.Barotrauma.Items.Components.MiniMapSettings
---@return CS.Barotrauma.GUIFrame
---@overload fun(sub: CS.Barotrauma.Submarine, parent: CS.Barotrauma.GUIComponent, settings: CS.Barotrauma.Items.Components.MiniMapSettings, pointsOfInterest: (fun(): CS.Barotrauma.MapEntity)): CS.Barotrauma.GUIFrame, table<CS.Barotrauma.MapEntity, CS.Barotrauma.Items.Components.MiniMapGUIComponent>
function CS.Barotrauma.Items.Components.MiniMap.CreateMiniMap(sub, parent, settings) end

--- If the items have an identical name and icon (e.g. a variant with an alternative fabrication/deconstruction recipe), they're displayed as if they were the same item, not as two separate entries.
---@private
---@param prefab1 CS.Barotrauma.ItemPrefab
---@param prefab2 CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.Items.Components.MiniMap.DisplayAsSameItem(prefab1, prefab2) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.MiniMap.DrawHUDBack(spriteBatch, container) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.Items.Components.MiniMap.DrawHUDFront(spriteBatch, container) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param hull CS.Barotrauma.Hull
---@param data CS.Barotrauma.Items.Components.MiniMap.HullData
---@param frame CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.MiniMap.DrawHullCards(spriteBatch, hull, data, frame) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch
---@param item CS.Barotrauma.Item
---@param parent CS.Microsoft.Xna.Framework.Rectangle
---@param border CS.Microsoft.Xna.Framework.Rectangle
---@param inflate integer
function CS.Barotrauma.Items.Components.MiniMap.DrawItem(spriteBatch, item, parent, border, inflate) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch
---@param structure CS.Barotrauma.Structure
---@param parent CS.Microsoft.Xna.Framework.Rectangle
---@param border CS.Microsoft.Xna.Framework.Rectangle
---@param inflate integer
function CS.Barotrauma.Items.Components.MiniMap.DrawStructure(spriteBatch, structure, parent, border, inflate) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.Items.Components.MiniMap.DrawSubmarine(spriteBatch) end

--- Power consumption of the MiniMap. Only consume power when active and adjust consumption based on condition.
---@param connection CS.Barotrauma.Items.Components.Connection
---@return number
function CS.Barotrauma.Items.Components.MiniMap.GetCurrentPowerConsumption(connection) end

---@private
---@param prefab CS.Barotrauma.ItemPrefab
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.Items.Components.MiniMap.GetPreviewSprite(prefab) end

---@private
---@param component CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.MiniMap.HideGUIComponent(component) end

---@private
function CS.Barotrauma.Items.Components.MiniMap.HideModeSpecificFrames() end

---@private
function CS.Barotrauma.Items.Components.MiniMap.InitProjSpecific() end

--- Docked subs only get drawn on the minimap if they're in the same team and of the same type (e.g. a player-owned outpost docked to the main sub is not drawn)
---@private
---@param sub CS.Barotrauma.Submarine
---@param dockedSub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Items.Components.MiniMap.IsDisplayedWith(sub, dockedSub) end

---@param picker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Items.Components.MiniMap.Pick(picker) end

---@param signal CS.Barotrauma.Items.Components.Signal
---@param connection CS.Barotrauma.Items.Components.Connection
function CS.Barotrauma.Items.Components.MiniMap.ReceiveSignal(signal, connection) end

---@private
function CS.Barotrauma.Items.Components.MiniMap.RefreshHUD() end

---@protected
function CS.Barotrauma.Items.Components.MiniMap.RemoveComponentSpecific() end

---@private
---@param entity CS.Barotrauma.MapEntity
---@param parentRect CS.Microsoft.Xna.Framework.RectangleF
---@param worldBorders CS.Microsoft.Xna.Framework.RectangleF
---@return CS.Microsoft.Xna.Framework.RectangleF
---@overload fun(rect: CS.Microsoft.Xna.Framework.RectangleF, parentRect: CS.Microsoft.Xna.Framework.RectangleF, worldBorders: CS.Microsoft.Xna.Framework.RectangleF): CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.Items.Components.MiniMap.ScaleRectToUI(entity, parentRect, worldBorders) end

---@private
---@param text string
function CS.Barotrauma.Items.Components.MiniMap.SearchItems(text) end

---@private
---@param tooltip CS.Barotrauma.GUIComponent
---@param box CS.Barotrauma.GUITextBox
function CS.Barotrauma.Items.Components.MiniMap.SetAutoCompletePosition(tooltip, box) end

---@private
function CS.Barotrauma.Items.Components.MiniMap.SetDefaultMode() end

---@private
---@param pos CS.Microsoft.Xna.Framework.Point
---@param header CS.Barotrauma.LocalizedString
---@param line1 CS.Barotrauma.LocalizedString
---@param line2 CS.Barotrauma.LocalizedString
---@param line3 CS.Barotrauma.LocalizedString
---@param line1Color CS.Microsoft.Xna.Framework.Color | nil
---@param line2Color CS.Microsoft.Xna.Framework.Color | nil
---@param line3Color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.MiniMap.SetTooltip(pos, header, line1, line2, line3, line1Color, line2Color, line3Color) end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MiniMap.Update(deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.MiniMap.UpdateElectricalView() end

---@private
function CS.Barotrauma.Items.Components.MiniMap.UpdateHUDBack() end

---@param character CS.Barotrauma.Character
---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Items.Components.MiniMap.UpdateHUDComponentSpecific(character, deltaTime, cam) end

---@private
function CS.Barotrauma.Items.Components.MiniMap.UpdateHullStatus() end

---@private
---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.Items.Components.MiniMap.UpdateIDCards(sub) end

---@private
---@param box CS.Barotrauma.GUITextBox
---@param text string
---@return boolean
function CS.Barotrauma.Items.Components.MiniMap.UpdateSearchTooltip(box, text) end

---@private
---@param targetItem CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.Items.Components.MiniMap.VisibleOnItemFinder(targetItem) end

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

---@class CS.Barotrauma.Items.Components.MiniMapGUIComponent
---@field BorderComponent CS.Barotrauma.GUIComponent
---@field RectComponent CS.Barotrauma.GUIComponent
---@overload fun(rectComponent: CS.Barotrauma.GUIComponent): CS.Barotrauma.Items.Components.MiniMapGUIComponent
---@overload fun(RectComponent: CS.Barotrauma.GUIComponent, BorderComponent: CS.Barotrauma.GUIComponent): CS.Barotrauma.Items.Components.MiniMapGUIComponent
CS.Barotrauma.Items.Components.MiniMapGUIComponent = {}

---@return nil
---@return CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Items.Components.MiniMapGUIComponent.Deconstruct() end

---@class CS.Barotrauma.Items.Components.MiniMapHullData
---@field Bounds CS.Microsoft.Xna.Framework.RectangleF
---@field ParentSize CS.Microsoft.Xna.Framework.Point
---@field Polygon CS.Microsoft.Xna.Framework.Vector2[][]
---@field RectDatas CS.System.ValueTuple<CS.Microsoft.Xna.Framework.RectangleF, CS.Barotrauma.Hull>[]
---@overload fun(polygon: CS.Microsoft.Xna.Framework.Vector2[][], bounds: CS.Microsoft.Xna.Framework.RectangleF, parentSize: CS.Microsoft.Xna.Framework.Point, rects: CS.Microsoft.Xna.Framework.RectangleF[], hulls: CS.Barotrauma.Hull[]): CS.Barotrauma.Items.Components.MiniMapHullData
CS.Barotrauma.Items.Components.MiniMapHullData = {}

---@enum CS.Barotrauma.Items.Components.MiniMapMode
CS.Barotrauma.Items.Components.MiniMapMode = {
    None = 0,
    HullStatus = 1,
    ElectricalView = 2,
    ItemFinder = 3,
}

---@class CS.Barotrauma.Items.Components.MiniMapSettings
---@field CreateHullElements boolean
---@field ElementColor CS.Microsoft.Xna.Framework.Color
---@field Default CS.Barotrauma.Items.Components.MiniMapSettings
---@overload fun(createHullElements?: boolean, elementColor: (CS.Microsoft.Xna.Framework.Color | nil)): CS.Barotrauma.Items.Components.MiniMapSettings
CS.Barotrauma.Items.Components.MiniMapSettings = {}

---@class CS.Barotrauma.Items.Components.MiniMapSprite
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Sprite CS.Barotrauma.Sprite
---@overload fun(prefab: CS.Barotrauma.JobPrefab): CS.Barotrauma.Items.Components.MiniMapSprite
---@overload fun(order: CS.Barotrauma.Order): CS.Barotrauma.Items.Components.MiniMapSprite
---@overload fun(Sprite: CS.Barotrauma.Sprite, Color: CS.Microsoft.Xna.Framework.Color): CS.Barotrauma.Items.Components.MiniMapSprite
CS.Barotrauma.Items.Components.MiniMapSprite = {}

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
---@field DrawSize CS.Microsoft.Xna.Framework.Vector2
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

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param itemDepth? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Items.Components.MotionSensor.Draw(spriteBatch, editing, itemDepth, overrideColor) end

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
