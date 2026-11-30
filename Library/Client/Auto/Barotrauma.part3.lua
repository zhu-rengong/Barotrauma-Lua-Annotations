---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

--- Can be used to check arbitrary campaign metadata set using SetDataAction.
---@class CS.Barotrauma.CheckDataAction: CS.Barotrauma.BinaryOptionAction
---@field CheckAgainstMetadata boolean
---@field Condition string
---@field ForceString boolean
---@field Identifier CS.Barotrauma.Identifier
---@field protected Operator CS.Barotrauma.PropertyConditional.ComparisonOperatorType
---@field protected value1 any
---@field protected value2 any
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.CheckDataAction
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugString: string): CS.Barotrauma.CheckDataAction
CS.Barotrauma.CheckDataAction = {}

---@private
---@param val1 boolean
---@param val2 boolean
---@return boolean | nil
function CS.Barotrauma.CheckDataAction.CompareBool(val1, val2) end

---@private
---@param val1 string
---@param val2 string
---@return boolean | nil
function CS.Barotrauma.CheckDataAction.CompareString(val1, val2) end

---@protected
---@return boolean | nil
function CS.Barotrauma.CheckDataAction.DetermineSuccess() end

---@protected
---@param campaignMode CS.Barotrauma.CampaignMode
---@return boolean
function CS.Barotrauma.CheckDataAction.GetBool(campaignMode) end

---@protected
---@param campaignMode CS.Barotrauma.CampaignMode
---@return number
function CS.Barotrauma.CheckDataAction.GetFloat(campaignMode) end

---@private
---@param campaignMode CS.Barotrauma.CampaignMode
---@return string
function CS.Barotrauma.CheckDataAction.GetString(campaignMode) end

---@return boolean
function CS.Barotrauma.CheckDataAction.GetSuccess() end

---@return string
function CS.Barotrauma.CheckDataAction.ToDebugString() end

---@private
---@param campaignMode CS.Barotrauma.CampaignMode
---@param value string
---@return boolean | nil
function CS.Barotrauma.CheckDataAction.TryBoolean(campaignMode, value) end

---@private
---@param campaignMode CS.Barotrauma.CampaignMode
---@param value string
---@return boolean | nil
function CS.Barotrauma.CheckDataAction.TryFloat(campaignMode, value) end

---@private
---@param campaignMode CS.Barotrauma.CampaignMode
---@param value string
---@return boolean | nil
function CS.Barotrauma.CheckDataAction.TryString(campaignMode, value) end

--- Check the state of the traitor event the action is defined in. Only valid for traitor events.
---@class CS.Barotrauma.CheckTraitorEventStateAction: CS.Barotrauma.BinaryOptionAction
---@field State CS.Barotrauma.ScriptedEvent.State
---@field private traitorEvent CS.Barotrauma.TraitorEvent
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.CheckTraitorEventStateAction
CS.Barotrauma.CheckTraitorEventStateAction = {}

---@protected
---@return boolean | nil
function CS.Barotrauma.CheckTraitorEventStateAction.DetermineSuccess() end

---@return string
function CS.Barotrauma.CheckTraitorEventStateAction.ToDebugString() end

--- Checks whether the specific target was voted as the traitor.
---@class CS.Barotrauma.CheckTraitorVoteAction: CS.Barotrauma.BinaryOptionAction
---@field Target CS.Barotrauma.Identifier
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.CheckTraitorVoteAction
CS.Barotrauma.CheckTraitorVoteAction = {}

---@protected
---@return boolean | nil
function CS.Barotrauma.CheckTraitorVoteAction.DetermineSuccess() end

---@return string
function CS.Barotrauma.CheckTraitorVoteAction.ToDebugString() end

---@enum CS.Barotrauma.CirclePhase
CS.Barotrauma.CirclePhase = {
    Start = 0,
    CloseIn = 1,
    FallBack = 2,
    Advance = 3,
    Strike = 4,
}

---@class CS.Barotrauma.CircuitBoxAddComponentEvent
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PrefabIdentifier integer
---@overload fun(PrefabIdentifier: integer, Position: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.CircuitBoxAddComponentEvent
CS.Barotrauma.CircuitBoxAddComponentEvent = {}

---@class CS.Barotrauma.CircuitBoxAddLabelEvent
---@field Body CS.Barotrauma.NetLimitedString
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Header CS.Barotrauma.NetLimitedString
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@overload fun(Position: CS.Microsoft.Xna.Framework.Vector2, Color: CS.Microsoft.Xna.Framework.Color, Header: CS.Barotrauma.NetLimitedString, Body: CS.Barotrauma.NetLimitedString): CS.Barotrauma.CircuitBoxAddLabelEvent
CS.Barotrauma.CircuitBoxAddLabelEvent = {}

---@class CS.Barotrauma.CircuitBoxClientAddWireEvent
---@field Color CS.Microsoft.Xna.Framework.Color
---@field End CS.Barotrauma.CircuitBoxConnectorIdentifier
---@field SelectedWirePrefabIdentifier integer
---@field Start CS.Barotrauma.CircuitBoxConnectorIdentifier
---@overload fun(Color: CS.Microsoft.Xna.Framework.Color, Start: CS.Barotrauma.CircuitBoxConnectorIdentifier, End: CS.Barotrauma.CircuitBoxConnectorIdentifier, SelectedWirePrefabIdentifier: integer): CS.Barotrauma.CircuitBoxClientAddWireEvent
CS.Barotrauma.CircuitBoxClientAddWireEvent = {}

---@class CS.Barotrauma.CircuitBoxComponent: CS.Barotrauma.CircuitBoxNode
--- Persistent ID of the component. ID internal to the circuit box, not to be confused with item IDs.
---@field ID integer
---@field private Label CS.Barotrauma.CircuitBoxLabel
---@field private Sprite CS.Barotrauma.Sprite
---@field Item CS.Barotrauma.Item
---@field UsedResource CS.Barotrauma.ItemPrefab
---@field private label CS.Barotrauma.CircuitBoxLabel | nil
---@field EditingHUD CS.Barotrauma.Option<CS.Barotrauma.GUIComponent>
---@overload fun(id: integer, item: CS.Barotrauma.Item, position: CS.Microsoft.Xna.Framework.Vector2, circuitBox: CS.Barotrauma.Items.Components.CircuitBox, usedResource: CS.Barotrauma.ItemPrefab): CS.Barotrauma.CircuitBoxComponent
CS.Barotrauma.CircuitBoxComponent = {}

---@param parent CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.CircuitBoxComponent.CreateEditingHUD(parent) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawRect CS.Microsoft.Xna.Framework.RectangleF
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxComponent.DrawHeader(spriteBatch, drawRect, color) end

function CS.Barotrauma.CircuitBoxComponent.Remove() end

function CS.Barotrauma.CircuitBoxComponent.RemoveEditingHUD() end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CircuitBoxComponent.Save() end

---@param element CS.Barotrauma.ContentXElement
---@param circuitBox CS.Barotrauma.Items.Components.CircuitBox
---@return CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxComponent>
function CS.Barotrauma.CircuitBoxComponent.TryLoadFromXML(element, circuitBox) end

---@param parent CS.Barotrauma.RectTransform
function CS.Barotrauma.CircuitBoxComponent.UpdateEditing(parent) end

---@class CS.Barotrauma.CircuitBoxConnection
---@field AnchorPoint CS.Microsoft.Xna.Framework.Vector2
---@field IsOutput boolean
---@field Label CS.Barotrauma.CircuitBoxLabel
---@field Length number
---@field Name string
---@field private Padding integer
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field CircuitBox CS.Barotrauma.Items.Components.CircuitBox
---@field Connection CS.Barotrauma.Items.Components.Connection
---@field ExternallyConnectedFrom CS.Barotrauma.CircuitBoxConnection[]
---@field Rect CS.Microsoft.Xna.Framework.RectangleF
---@field private connectorSprite CS.Barotrauma.Sprite
---@field private knobSprite CS.Barotrauma.Sprite
---@field private position CS.Microsoft.Xna.Framework.Vector2
---@field private screwSprite CS.Barotrauma.Sprite
---@field private tooltip CS.Barotrauma.Option<CS.Barotrauma.LocalizedString>
---@field Size number
CS.Barotrauma.CircuitBoxConnection = {}

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.CircuitBoxConnection.Contains(pos) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param parentPos CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxConnection.Draw(spriteBatch, drawPos, parentPos, color) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param camera CS.Barotrauma.Camera
function CS.Barotrauma.CircuitBoxConnection.DrawHUD(spriteBatch, camera) end

---@private
---@param circuitBox CS.Barotrauma.Items.Components.CircuitBox
function CS.Barotrauma.CircuitBoxConnection.InitProjSpecific(circuitBox) end

---@param signal CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.CircuitBoxConnection.ReceiveSignal(signal) end

---@param label CS.Barotrauma.LocalizedString
---@param node CS.Barotrauma.CircuitBoxNode
function CS.Barotrauma.CircuitBoxConnection.SetLabel(label, node) end

---@class CS.Barotrauma.CircuitBoxConnectorIdentifier
---@field SignalConnection CS.Barotrauma.Identifier
---@field TargetId CS.Barotrauma.Option<integer>
---@overload fun(SignalConnection: CS.Barotrauma.Identifier, TargetId: CS.Barotrauma.Option<integer>): CS.Barotrauma.CircuitBoxConnectorIdentifier
CS.Barotrauma.CircuitBoxConnectorIdentifier = {}

---@param circuitBox CS.Barotrauma.Items.Components.CircuitBox
---@return CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxConnection>
function CS.Barotrauma.CircuitBoxConnectorIdentifier.FindConnection(circuitBox) end

---@param connection CS.Barotrauma.CircuitBoxConnection
---@return CS.Barotrauma.CircuitBoxConnectorIdentifier
function CS.Barotrauma.CircuitBoxConnectorIdentifier.FromConnection(connection) end

---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.CircuitBoxConnectorIdentifier
function CS.Barotrauma.CircuitBoxConnectorIdentifier.Load(element) end

---@param name string
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CircuitBoxConnectorIdentifier.Save(name) end

---@return string
function CS.Barotrauma.CircuitBoxConnectorIdentifier.ToString() end

---@class CS.Barotrauma.CircuitBoxCursor
---@field HeldPrefab CS.Barotrauma.Option<CS.Barotrauma.ItemPrefab>
---@field IsActive boolean
---@field Color CS.Microsoft.Xna.Framework.Color
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field Info CS.Barotrauma.NetCircuitBoxCursorInfo
---@field private positionTimer number
---@field private prevPosition CS.Microsoft.Xna.Framework.Vector2
---@field private updateTimer number
---@field private UpdateTimeout number
---@overload fun(info: CS.Barotrauma.NetCircuitBoxCursorInfo): CS.Barotrauma.CircuitBoxCursor
CS.Barotrauma.CircuitBoxCursor = {}

---@param name string
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxCursor.GenerateColor(name) end

function CS.Barotrauma.CircuitBoxCursor.ResetTimers() end

---@param deltaTime number
function CS.Barotrauma.CircuitBoxCursor.Update(deltaTime) end

---@param newInfo CS.Barotrauma.NetCircuitBoxCursorInfo
function CS.Barotrauma.CircuitBoxCursor.UpdateInfo(newInfo) end

---@class CS.Barotrauma.CircuitBoxErrorEvent
---@field Message string
---@overload fun(Message: string): CS.Barotrauma.CircuitBoxErrorEvent
CS.Barotrauma.CircuitBoxErrorEvent = {}

---@class CS.Barotrauma.CircuitBoxEventData
---@field Data CS.Barotrauma.INetSerializableStruct
---@field Opcode CS.Barotrauma.CircuitBoxOpcode
---@overload fun(Data: CS.Barotrauma.INetSerializableStruct): CS.Barotrauma.CircuitBoxEventData
CS.Barotrauma.CircuitBoxEventData = {}

---@class CS.Barotrauma.CircuitBoxIdSelectionPair
---@field ID integer
---@field SelectedBy CS.Barotrauma.Option<integer>
---@overload fun(ID: integer, SelectedBy: CS.Barotrauma.Option<integer>): CS.Barotrauma.CircuitBoxIdSelectionPair
CS.Barotrauma.CircuitBoxIdSelectionPair = {}

---@class CS.Barotrauma.CircuitBoxInitializeStateFromServerEvent
---@field Components CS.Barotrauma.CircuitBoxServerCreateComponentEvent[]
---@field InputPos CS.Microsoft.Xna.Framework.Vector2
---@field LabelOverrides CS.Barotrauma.CircuitBoxRenameConnectionLabelsEvent[]
---@field Labels CS.Barotrauma.CircuitBoxServerAddLabelEvent[]
---@field OutputPos CS.Microsoft.Xna.Framework.Vector2
---@field Wires CS.Barotrauma.CircuitBoxServerCreateWireEvent[]
---@overload fun(Components: CS.Barotrauma.CircuitBoxServerCreateComponentEvent[], Wires: CS.Barotrauma.CircuitBoxServerCreateWireEvent[], Labels: CS.Barotrauma.CircuitBoxServerAddLabelEvent[], LabelOverrides: CS.Barotrauma.CircuitBoxRenameConnectionLabelsEvent[], InputPos: CS.Microsoft.Xna.Framework.Vector2, OutputPos: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.CircuitBoxInitializeStateFromServerEvent
CS.Barotrauma.CircuitBoxInitializeStateFromServerEvent = {}

---@class CS.Barotrauma.CircuitBoxInputConnection: CS.Barotrauma.CircuitBoxConnection
--- Circuit box input connection is classified as an output because it behaves like an output inside the circuit box. As in you can connect it to a input pin of a component.
---@field IsOutput boolean
---@field ExternallyConnectedTo CS.Barotrauma.CircuitBoxConnection[]
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, connection: CS.Barotrauma.Items.Components.Connection, box: CS.Barotrauma.Items.Components.CircuitBox): CS.Barotrauma.CircuitBoxInputConnection
CS.Barotrauma.CircuitBoxInputConnection = {}

---@param signal CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.CircuitBoxInputConnection.ReceiveSignal(signal) end

---@class CS.Barotrauma.CircuitBoxInputOutputNode: CS.Barotrauma.CircuitBoxNode
---@field ConnectionLabelOverrides table<string, string>
---@field NodeType CS.Barotrauma.CircuitBoxInputOutputNode.Type
---@field private ConnectionLabelOverrideElementName string
---@field private MaxConnectionLabelLength integer
---@field private PromptUserData string
---@overload fun(conns: (fun(): CS.Barotrauma.CircuitBoxConnection), initialPosition: CS.Microsoft.Xna.Framework.Vector2, type: CS.Barotrauma.CircuitBoxInputOutputNode.Type, circuitBox: CS.Barotrauma.Items.Components.CircuitBox): CS.Barotrauma.CircuitBoxInputOutputNode
CS.Barotrauma.CircuitBoxInputOutputNode = {}

---@private
---@param conns fun(): CS.Barotrauma.CircuitBoxConnection
function CS.Barotrauma.CircuitBoxInputOutputNode.InitSize(conns) end

---@param element CS.Barotrauma.ContentXElement
function CS.Barotrauma.CircuitBoxInputOutputNode.Load(element) end

---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CircuitBoxInputOutputNode.PromptEdit(parent) end

---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CircuitBoxInputOutputNode.RemoveEditPrompt(parent) end

---@param replace table<string, string>
function CS.Barotrauma.CircuitBoxInputOutputNode.ReplaceAllConnectionLabelOverrides(replace) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CircuitBoxInputOutputNode.Save() end

---@enum CS.Barotrauma.CircuitBoxInputOutputNode.Type
CS.Barotrauma.CircuitBoxInputOutputNode.Type = {
    Invalid = 0,
    Input = 1,
    Output = 2,
}

---@class CS.Barotrauma.CircuitBoxLabel
---@field Font CS.Barotrauma.GUIFont
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Value CS.Barotrauma.LocalizedString
---@overload fun(value: CS.Barotrauma.LocalizedString, font: CS.Barotrauma.GUIFont): CS.Barotrauma.CircuitBoxLabel
CS.Barotrauma.CircuitBoxLabel = {}

---@class CS.Barotrauma.CircuitBoxLabelNode: CS.Barotrauma.CircuitBoxNode
---@field DefaultHeaderText CS.Barotrauma.NetLimitedString
--- Persistent ID of the label. ID internal to the circuit box, not to be confused with item IDs.
---@field ID integer
---@field IsResizable boolean
---@field BodyText CS.Barotrauma.NetLimitedString
---@field Color CS.Microsoft.Xna.Framework.Color
---@field HeaderText CS.Barotrauma.NetLimitedString
---@field private bodyLabel CS.Barotrauma.GUITextBlock
---@field private headerLabel CS.Barotrauma.CircuitBoxLabel
---@field MinSize CS.Microsoft.Xna.Framework.Vector2
---@field private PromptUserData string
---@overload fun(id: integer, color: CS.Microsoft.Xna.Framework.Color, pos: CS.Microsoft.Xna.Framework.Vector2, circuitBox: CS.Barotrauma.Items.Components.CircuitBox): CS.Barotrauma.CircuitBoxLabelNode
CS.Barotrauma.CircuitBoxLabelNode = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxLabelNode.DrawBody(spriteBatch, rect, color) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxLabelNode.DrawHeader(spriteBatch, rect, color) end

---@param header CS.Barotrauma.NetLimitedString
---@param body CS.Barotrauma.NetLimitedString
function CS.Barotrauma.CircuitBoxLabelNode.EditText(header, body) end

---@param element CS.Barotrauma.ContentXElement
---@param circuitBox CS.Barotrauma.Items.Components.CircuitBox
---@return CS.Barotrauma.CircuitBoxLabelNode
function CS.Barotrauma.CircuitBoxLabelNode.LoadFromXML(element, circuitBox) end

---@param rect CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.CircuitBoxLabelNode.OnResized(rect) end

---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CircuitBoxLabelNode.PromptEditText(parent) end

---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CircuitBoxLabelNode.RemoveEditPrompt(parent) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CircuitBoxLabelNode.Save() end

---@private
---@param rect CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.CircuitBoxLabelNode.UpdateTextSizes(rect) end

--- This class handles a couple things: - Figuring out which components should be moved when dragging a certain part of the UI. - Finding components, connectors and wires under cursor. - Determines whether the user is dragging something.
---@class CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler
--- If the user is currently dragging a node
---@field IsDragging boolean
--- If the user grabbed a side of a node and is resizing a node
---@field IsResizing boolean
--- If the user is currently dragging a wire
---@field IsWiring boolean
---@field Nodes fun(): CS.Barotrauma.CircuitBoxNode
---@field private Wires fun(): CS.Barotrauma.CircuitBoxWire
---@field LastConnectorUnderCursor CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxConnection>
---@field LastResizeAffectedNode CS.Barotrauma.Option<CS.System.ValueTuple<CS.Barotrauma.CircuitBoxResizeDirection, CS.Barotrauma.CircuitBoxNode>>
---@field LastWireUnderCursor CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxWire>
---@field private circuitBoxUi CS.Barotrauma.CircuitBoxUI
---@field private connections CS.Barotrauma.CircuitBoxConnection[]
---@field private lastNodesUnderCursor fun(): CS.Barotrauma.CircuitBoxNode
---@field private lastSelectedComponents fun(): CS.Barotrauma.CircuitBoxNode
---@field private moveAffectedComponents fun(): CS.Barotrauma.CircuitBoxNode
---@field private startClick CS.Microsoft.Xna.Framework.Vector2
--- How far the user has to drag the mouse while holding down the button before dragging starts
---@field private dragTreshold number
---@overload fun(ui: CS.Barotrauma.CircuitBoxUI): CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler
CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler = {}

function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.ClearSnapshot() end

--- Called when the user releases the mouse button
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.EndDragging() end

--- Finds a possible connector under the cursor.
---@param cursorPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxConnection>
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.FindConnectorUnderCursor(cursorPos) end

--- Find all nodes that are currently under the cursor that are not selected by someone else.
---@param cursorPos CS.Microsoft.Xna.Framework.Vector2
---@return fun(): CS.Barotrauma.CircuitBoxNode
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.FindNodesUnderCursor(cursorPos) end

---@private
---@param nodes fun(): CS.Barotrauma.CircuitBoxNode
---@param cursorPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Option<CS.System.ValueTuple<CS.Barotrauma.CircuitBoxResizeDirection, CS.Barotrauma.CircuitBoxNode>>
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.FindResizeBorderUnderCursor(nodes, cursorPos) end

--- Finds a possible wire under the cursor.
---@param cursorPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxWire>
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.FindWireUnderCursor(cursorPos) end

---@param mousePos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.GetDragAmount(mousePos) end

---@return fun(): CS.Barotrauma.CircuitBoxNode
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.GetLastComponentsUnderCursor() end

---@return fun(): CS.Barotrauma.CircuitBoxNode
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.GetMoveAffectedComponents() end

--- Stores all nodes that should be moved when dragging starts.
---@private
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.SnapshotMoveAffectedNodes() end

--- Finds and stores all nodes, connectors and wires that are under the cursor when dragging starts.
---@private
---@param cursorPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.SnapshotNodesUnderCursor(cursorPos) end

--- Stores all nodes that are currently selected when dragging starts. There's no real way to change your selection while dragging so this is kinda pointless but we snapshot it anyway just in case.
---@private
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.SnapshotSelectedNodes() end

--- Called when the user holds down the mouse button
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.StartDragging() end

--- Finds all connections and gathers them into a single list for easier iteration.
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.UpdateConnections() end

---@param cursorPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler.UpdateDrag(cursorPos) end

---@class CS.Barotrauma.CircuitBoxMoveComponentEvent
---@field IOs CS.Barotrauma.CircuitBoxInputOutputNode.Type[]
---@field LabelIDs integer[]
---@field MoveAmount CS.Microsoft.Xna.Framework.Vector2
---@field TargetIDs integer[]
---@overload fun(TargetIDs: integer[], IOs: CS.Barotrauma.CircuitBoxInputOutputNode.Type[], LabelIDs: integer[], MoveAmount: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.CircuitBoxMoveComponentEvent
CS.Barotrauma.CircuitBoxMoveComponentEvent = {}

---@class CS.Barotrauma.CircuitBoxNode: CS.Barotrauma.CircuitBoxSelectable
---@field IsResizable boolean
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field CircuitBox CS.Barotrauma.Items.Components.CircuitBox
---@field Connectors CS.Barotrauma.CircuitBoxConnection[]
---@field DrawRect CS.Microsoft.Xna.Framework.RectangleF
---@field Rect CS.Microsoft.Xna.Framework.RectangleF
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field private TopDrawRect CS.Microsoft.Xna.Framework.RectangleF
---@field private position CS.Microsoft.Xna.Framework.Vector2
---@field Opacity number
---@overload fun(circuitBox: CS.Barotrauma.Items.Components.CircuitBox): CS.Barotrauma.CircuitBoxNode
CS.Barotrauma.CircuitBoxNode = {}

---@param newSize CS.Microsoft.Xna.Framework.Vector2
---@param newPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CircuitBoxNode.ApplyResize(newSize, newPos) end

---@param conns fun(): CS.Barotrauma.CircuitBoxConnection
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CircuitBoxNode.CalculateSize(conns) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxNode.Draw(spriteBatch, drawPos, color) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawRect CS.Microsoft.Xna.Framework.RectangleF
---@param topDrawRect CS.Microsoft.Xna.Framework.RectangleF
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxNode.DrawBackground(spriteBatch, drawRect, topDrawRect, color) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxNode.DrawBody(spriteBatch, rect, color) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CircuitBoxNode.DrawConnectors(spriteBatch, drawPos) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param camera CS.Barotrauma.Camera
function CS.Barotrauma.CircuitBoxNode.DrawHUD(spriteBatch, camera) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxNode.DrawHeader(spriteBatch, rect, color) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxNode.DrawSelection(spriteBatch, color) end

---@param drawRect CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.CircuitBoxNode.OnResized(drawRect) end

function CS.Barotrauma.CircuitBoxNode.OnUICreated() end

--- Sets the location of the rectangle to a specific position, keeping origin intact.
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param overridePos CS.Microsoft.Xna.Framework.Vector2
---@param originalPos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.CircuitBoxNode.OverrideRectLocation(rect, overridePos, originalPos) end

---@param directions CS.Barotrauma.CircuitBoxResizeDirection
---@param amount CS.Microsoft.Xna.Framework.Vector2
---@return CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.CircuitBoxNode.ResizeBy(directions, amount) end

---@protected
function CS.Barotrauma.CircuitBoxNode.UpdateDrawRects() end

---@protected
function CS.Barotrauma.CircuitBoxNode.UpdatePositions() end

---@class CS.Barotrauma.CircuitBoxNodeConnection: CS.Barotrauma.CircuitBoxConnection
---@field HasAvailableSlots boolean
---@field IsOutput boolean
---@field Component CS.Barotrauma.CircuitBoxComponent
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, component: CS.Barotrauma.CircuitBoxComponent, connection: CS.Barotrauma.Items.Components.Connection, circuitBox: CS.Barotrauma.Items.Components.CircuitBox): CS.Barotrauma.CircuitBoxNodeConnection
CS.Barotrauma.CircuitBoxNodeConnection = {}

---@param signal CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.CircuitBoxNodeConnection.ReceiveSignal(signal) end

---@enum CS.Barotrauma.CircuitBoxOpcode
CS.Barotrauma.CircuitBoxOpcode = {
    Error = 0,
    Cursor = 1,
    AddComponent = 2,
    MoveComponent = 3,
    AddWire = 4,
    RemoveWire = 5,
    SelectComponents = 6,
    SelectWires = 7,
    UpdateSelection = 8,
    DeleteComponent = 9,
    RenameLabel = 10,
    AddLabel = 11,
    RemoveLabel = 12,
    ResizeLabel = 13,
    RenameConnections = 14,
    ServerInitialize = 15,
}

---@class CS.Barotrauma.CircuitBoxOutputConnection: CS.Barotrauma.CircuitBoxConnection
--- Circuit box output connection is classified as an input because it behaves like an input inside the circuit box. As in you can connect it to a output pin of a component.
---@field IsOutput boolean
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, connection: CS.Barotrauma.Items.Components.Connection, circuitBox: CS.Barotrauma.Items.Components.CircuitBox): CS.Barotrauma.CircuitBoxOutputConnection
CS.Barotrauma.CircuitBoxOutputConnection = {}

---@param signal CS.Barotrauma.Items.Components.Signal
function CS.Barotrauma.CircuitBoxOutputConnection.ReceiveSignal(signal) end

---@class CS.Barotrauma.CircuitBoxRemoveComponentEvent
---@field TargetIDs integer[]
---@overload fun(TargetIDs: integer[]): CS.Barotrauma.CircuitBoxRemoveComponentEvent
CS.Barotrauma.CircuitBoxRemoveComponentEvent = {}

---@class CS.Barotrauma.CircuitBoxRemoveLabelEvent
---@field TargetIDs integer[]
---@overload fun(TargetIDs: integer[]): CS.Barotrauma.CircuitBoxRemoveLabelEvent
CS.Barotrauma.CircuitBoxRemoveLabelEvent = {}

---@class CS.Barotrauma.CircuitBoxRemoveWireEvent
---@field TargetIDs integer[]
---@overload fun(TargetIDs: integer[]): CS.Barotrauma.CircuitBoxRemoveWireEvent
CS.Barotrauma.CircuitBoxRemoveWireEvent = {}

---@class CS.Barotrauma.CircuitBoxRenameConnectionLabelsEvent
---@field Override CS.Barotrauma.NetDictionary<string, string>
---@field Type CS.Barotrauma.CircuitBoxInputOutputNode.Type
---@overload fun(Type: CS.Barotrauma.CircuitBoxInputOutputNode.Type, Override: CS.Barotrauma.NetDictionary<string, string>): CS.Barotrauma.CircuitBoxRenameConnectionLabelsEvent
CS.Barotrauma.CircuitBoxRenameConnectionLabelsEvent = {}

---@class CS.Barotrauma.CircuitBoxRenameLabelEvent
---@field Color CS.Microsoft.Xna.Framework.Color
---@field LabelId integer
---@field NewBody CS.Barotrauma.NetLimitedString
---@field NewHeader CS.Barotrauma.NetLimitedString
---@overload fun(LabelId: integer, Color: CS.Microsoft.Xna.Framework.Color, NewHeader: CS.Barotrauma.NetLimitedString, NewBody: CS.Barotrauma.NetLimitedString): CS.Barotrauma.CircuitBoxRenameLabelEvent
CS.Barotrauma.CircuitBoxRenameLabelEvent = {}

---@enum CS.Barotrauma.CircuitBoxResizeDirection
CS.Barotrauma.CircuitBoxResizeDirection = {
    None = 0,
    Down = 1,
    Right = 2,
    Left = 4,
}

---@class CS.Barotrauma.CircuitBoxResizeLabelEvent
---@field ID integer
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@overload fun(ID: integer, Position: CS.Microsoft.Xna.Framework.Vector2, Size: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.CircuitBoxResizeLabelEvent
CS.Barotrauma.CircuitBoxResizeLabelEvent = {}

---@class CS.Barotrauma.CircuitBoxSelectNodesEvent
---@field CharacterID integer
---@field IOs CS.Barotrauma.CircuitBoxInputOutputNode.Type[]
---@field LabelIDs integer[]
---@field Overwrite boolean
---@field TargetIDs integer[]
---@overload fun(TargetIDs: integer[], IOs: CS.Barotrauma.CircuitBoxInputOutputNode.Type[], LabelIDs: integer[], Overwrite: boolean, CharacterID: integer): CS.Barotrauma.CircuitBoxSelectNodesEvent
CS.Barotrauma.CircuitBoxSelectNodesEvent = {}

---@class CS.Barotrauma.CircuitBoxSelectWiresEvent
---@field CharacterID integer
---@field Overwrite boolean
---@field TargetIDs integer[]
---@overload fun(TargetIDs: integer[], Overwrite: boolean, CharacterID: integer): CS.Barotrauma.CircuitBoxSelectWiresEvent
CS.Barotrauma.CircuitBoxSelectWiresEvent = {}

---@class CS.Barotrauma.CircuitBoxSelectable
---@field IsSelectedByMe boolean
---@field IsSelected boolean
---@field SelectedBy integer
---@overload fun(): CS.Barotrauma.CircuitBoxSelectable
CS.Barotrauma.CircuitBoxSelectable = {}

---@param selectedBy CS.Barotrauma.Option<integer>
function CS.Barotrauma.CircuitBoxSelectable.SetSelected(selectedBy) end

---@class CS.Barotrauma.CircuitBoxServerAddLabelEvent
---@field Body CS.Barotrauma.NetLimitedString
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Header CS.Barotrauma.NetLimitedString
---@field ID integer
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@overload fun(ID: integer, Position: CS.Microsoft.Xna.Framework.Vector2, Size: CS.Microsoft.Xna.Framework.Vector2, Color: CS.Microsoft.Xna.Framework.Color, Header: CS.Barotrauma.NetLimitedString, Body: CS.Barotrauma.NetLimitedString): CS.Barotrauma.CircuitBoxServerAddLabelEvent
CS.Barotrauma.CircuitBoxServerAddLabelEvent = {}

---@class CS.Barotrauma.CircuitBoxServerCreateComponentEvent
---@field BackingItemId integer
---@field ComponentId integer
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field UsedResource integer
---@overload fun(BackingItemId: integer, UsedResource: integer, ComponentId: integer, Position: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.CircuitBoxServerCreateComponentEvent
CS.Barotrauma.CircuitBoxServerCreateComponentEvent = {}

---@class CS.Barotrauma.CircuitBoxServerCreateWireEvent
---@field BackingItemId CS.Barotrauma.Option<integer>
---@field Request CS.Barotrauma.CircuitBoxClientAddWireEvent
---@field WireId integer
---@overload fun(Request: CS.Barotrauma.CircuitBoxClientAddWireEvent, WireId: integer, BackingItemId: CS.Barotrauma.Option<integer>): CS.Barotrauma.CircuitBoxServerCreateWireEvent
CS.Barotrauma.CircuitBoxServerCreateWireEvent = {}

---@class CS.Barotrauma.CircuitBoxServerUpdateSelection
---@field ComponentIds CS.Barotrauma.CircuitBoxIdSelectionPair[]
---@field InputOutputs CS.Barotrauma.CircuitBoxTypeSelectionPair[]
---@field LabelIds CS.Barotrauma.CircuitBoxIdSelectionPair[]
---@field WireIds CS.Barotrauma.CircuitBoxIdSelectionPair[]
---@overload fun(ComponentIds: CS.Barotrauma.CircuitBoxIdSelectionPair[], WireIds: CS.Barotrauma.CircuitBoxIdSelectionPair[], InputOutputs: CS.Barotrauma.CircuitBoxTypeSelectionPair[], LabelIds: CS.Barotrauma.CircuitBoxIdSelectionPair[]): CS.Barotrauma.CircuitBoxServerUpdateSelection
CS.Barotrauma.CircuitBoxServerUpdateSelection = {}

---@class CS.Barotrauma.CircuitBoxSizes
---@field AnchorOffset integer
---@field ConnectorSize integer
---@field NodeBodyTextPadding integer
---@field NodeHeaderHeight integer
---@field NodeHeaderTextPadding integer
---@field NodeInitialPadding integer
---@field PlayableAreaSize number
---@field WireKnobLength integer
---@field WireWidth integer
CS.Barotrauma.CircuitBoxSizes = {}

---@class CS.Barotrauma.CircuitBoxTypeSelectionPair
---@field SelectedBy CS.Barotrauma.Option<integer>
---@field Type CS.Barotrauma.CircuitBoxInputOutputNode.Type
---@overload fun(Type: CS.Barotrauma.CircuitBoxInputOutputNode.Type, SelectedBy: CS.Barotrauma.Option<integer>): CS.Barotrauma.CircuitBoxTypeSelectionPair
CS.Barotrauma.CircuitBoxTypeSelectionPair = {}

---@class CS.Barotrauma.CircuitBoxUI
---@field Locked boolean
---@field CircuitBox CS.Barotrauma.Items.Components.CircuitBox
---@field MouseSnapshotHandler CS.Barotrauma.CircuitBoxMouseDragSnapshotHandler
---@field VirtualWires CS.Barotrauma.CircuitBoxWireRenderer[]
---@field private camera CS.Barotrauma.Camera
---@field private circuitComponent CS.Barotrauma.GUICustomComponent
---@field private componentList CS.Barotrauma.GUIListBox
---@field private componentMenu CS.Barotrauma.GUIFrame
---@field private componentMenuOpen boolean
---@field private componentMenuOpenState number
---@field private cursorPos CS.Microsoft.Xna.Framework.Vector2
---@field private cursorSprite CS.Barotrauma.Sprite
---@field private inventoryIndicatorText CS.Barotrauma.GUITextBlock
---@field private searchTerm string
---@field private selectedWireFrame CS.Barotrauma.GUIFrame
---@field private selection CS.Barotrauma.Option<CS.Microsoft.Xna.Framework.RectangleF>
---@field private toggleMenuButton CS.Barotrauma.GUIButton
---@field DraggedWire CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxWireRenderer>
---@field private gridSize CS.Microsoft.Xna.Framework.Vector2
---@field private lineBaseWidth number
---@field private lineWidth number
---@overload fun(box: CS.Barotrauma.Items.Components.CircuitBox): CS.Barotrauma.CircuitBoxUI
CS.Barotrauma.CircuitBoxUI = {}

function CS.Barotrauma.CircuitBoxUI.AddToGUIUpdateList() end

---@private
---@param prefab CS.Barotrauma.ItemPrefab
---@param parent CS.Barotrauma.RectTransform
function CS.Barotrauma.CircuitBoxUI.CreateComponentElement(prefab, parent) end

---@param parent CS.Barotrauma.GUIFrame
function CS.Barotrauma.CircuitBoxUI.CreateGUI(parent) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CircuitBoxUI.DrawCircuits(spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param screenRect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CircuitBoxUI.DrawHUD(spriteBatch, screenRect) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param borderColor CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxUI.DrawRectangleOnlyBorder(spriteBatch, rect, borderColor) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param fillColor CS.Microsoft.Xna.Framework.Color
---@param borderColor CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxUI.DrawRectangleWithBorder(spriteBatch, rect, fillColor, borderColor) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos1 CS.Microsoft.Xna.Framework.Vector2
---@param pos2 CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxUI.DrawSelection(spriteBatch, pos1, pos2, color) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CircuitBoxUI.GetCursorPosition() end

---@return CS.Barotrauma.Option<CS.Microsoft.Xna.Framework.Vector2>
function CS.Barotrauma.CircuitBoxUI.GetDragStart() end

---@private
---@return string
function CS.Barotrauma.CircuitBoxUI.GetInventoryText() end

---@private
---@param node CS.Barotrauma.CircuitBoxNode
---@return CS.Microsoft.Xna.Framework.Color
---@overload fun(wire: CS.Barotrauma.CircuitBoxWire): CS.Microsoft.Xna.Framework.Color
---@overload fun(selectedBy: integer, isSelectedByMe: boolean): CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxUI.GetSelectionColor(node) end

---@param nodes fun(): CS.Barotrauma.CircuitBoxNode
---@return CS.Barotrauma.CircuitBoxNode
function CS.Barotrauma.CircuitBoxUI.GetTopmostNode(nodes) end

---@private
function CS.Barotrauma.CircuitBoxUI.OpenContextMenu() end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param obj any
---@return boolean
function CS.Barotrauma.CircuitBoxUI.SelectWire(component, obj) end

---@param state boolean
function CS.Barotrauma.CircuitBoxUI.SetMenuVisibility(state) end

---@private
---@return boolean
function CS.Barotrauma.CircuitBoxUI.TrySelectComponentsUnderCursor() end

---@param deltaTime number
function CS.Barotrauma.CircuitBoxUI.Update(deltaTime) end

function CS.Barotrauma.CircuitBoxUI.UpdateComponentList() end

---@private
function CS.Barotrauma.CircuitBoxUI.UpdateSelection() end

---@class CS.Barotrauma.CircuitBoxWire: CS.Barotrauma.CircuitBoxSelectable
---@field DefaultWirePrefab CS.Barotrauma.ItemPrefab
--- Persistent ID of the wire. ID internal to the circuit box, not to be confused with item IDs.
---@field ID integer
---@field BackingWire CS.Barotrauma.Option<CS.Barotrauma.Item>
---@field Color CS.Microsoft.Xna.Framework.Color
---@field From CS.Barotrauma.CircuitBoxConnection
---@field Renderer CS.Barotrauma.CircuitBoxWireRenderer
---@field To CS.Barotrauma.CircuitBoxConnection
---@field UsedItemPrefab CS.Barotrauma.ItemPrefab
---@field DefaultWireColor CS.Microsoft.Xna.Framework.Color
---@field SelectedWirePrefab CS.Barotrauma.ItemPrefab
---@overload fun(circuitBox: CS.Barotrauma.Items.Components.CircuitBox, Id: integer, backingItem: CS.Barotrauma.Option<CS.Barotrauma.Item>, from: CS.Barotrauma.CircuitBoxConnection, to: CS.Barotrauma.CircuitBoxConnection, prefab: CS.Barotrauma.ItemPrefab): CS.Barotrauma.CircuitBoxWire
CS.Barotrauma.CircuitBoxWire = {}

function CS.Barotrauma.CircuitBoxWire.EnsureWireConnected() end

function CS.Barotrauma.CircuitBoxWire.Remove() end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CircuitBoxWire.Save() end

---@param element CS.Barotrauma.ContentXElement
---@param circuitBox CS.Barotrauma.Items.Components.CircuitBox
---@return CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxWire>
function CS.Barotrauma.CircuitBoxWire.TryLoadFromXML(element, circuitBox) end

function CS.Barotrauma.CircuitBoxWire.Update() end

---@class CS.Barotrauma.CircuitBoxWireRenderer
---@field private colliders CS.Microsoft.Xna.Framework.Vector2[][]
---@field private lastColor CS.Microsoft.Xna.Framework.Color
---@field private lastEnd CS.Microsoft.Xna.Framework.Vector2
---@field private lastStart CS.Microsoft.Xna.Framework.Vector2
---@field private skeleton CS.Barotrauma.SquareLine
---@field private texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private verts CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@field private wire CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxWire>
---@field private QuadsPerLine integer
---@field private TotalVertsPerWire integer
---@field private VertsPerLine integer
---@field private VertsPerQuad integer
---@overload fun(wire: CS.Barotrauma.Option<CS.Barotrauma.CircuitBoxWire>, start: CS.Microsoft.Xna.Framework.Vector2, end: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, wireSprite: CS.Barotrauma.Sprite): CS.Barotrauma.CircuitBoxWireRenderer
CS.Barotrauma.CircuitBoxWireRenderer = {}

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.CircuitBoxWireRenderer.Contains(pos) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param selectionColor CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxWireRenderer.Draw(spriteBatch, selectionColor) end

---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxWireRenderer.Recompute(start, __end__, color) end

---@private
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CircuitBoxWireRenderer.UpdateColor(color) end

---@class CS.Barotrauma.ClientExtensions
CS.Barotrauma.ClientExtensions = {}

---@class CS.Barotrauma.CoOpMode: CS.Barotrauma.MissionMode
---@overload fun(preset: CS.Barotrauma.GameModePreset, missionPrefabs: (fun(): CS.Barotrauma.MissionPrefab)): CS.Barotrauma.CoOpMode
---@overload fun(preset: CS.Barotrauma.GameModePreset, missionTypes: (fun(): CS.Barotrauma.Identifier), seed: string): CS.Barotrauma.CoOpMode
CS.Barotrauma.CoOpMode = {}

---@class CS.Barotrauma.CollectionExtensions
CS.Barotrauma.CollectionExtensions = {}

---@async
---@generic T
---@param generic0 userdata
---@param source fun(): T
---@param funcBody fun(arg: T): CS.System.Threading.Tasks.Task
---@param maxDegreeOfParallelism? integer
---@return CS.System.Threading.Tasks.Task
function CS.Barotrauma.CollectionExtensions.ParallelForEachAsync(generic0, source, funcBody, maxDegreeOfParallelism) end

---@class CS.Barotrauma.ColoredText
---@field Color CS.Microsoft.Xna.Framework.Color
---@field IsCommand boolean
---@field IsError boolean
---@field Text string
---@field Time string
---@overload fun(text: string, color: CS.Microsoft.Xna.Framework.Color, isCommand: boolean, isError: boolean): CS.Barotrauma.ColoredText
CS.Barotrauma.ColoredText = {}

--- Makes an NPC switch to a combat state (with options for different kinds of behaviors, such as offensive, arresting or retreating).
---@class CS.Barotrauma.CombatAction: CS.Barotrauma.EventAction
---@field AbandonOnReset boolean
---@field CombatMode CS.Barotrauma.AIObjectiveCombat.CombatMode
---@field CoolDown number
---@field EnemyTag CS.Barotrauma.Identifier
---@field GuardReaction CS.Barotrauma.AIObjectiveCombat.CombatMode
---@field IsInstigator boolean
---@field NPCTag CS.Barotrauma.Identifier
---@field WitnessReaction CS.Barotrauma.AIObjectiveCombat.CombatMode
---@field private affectedNpcs fun(): CS.Barotrauma.Character
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.CombatAction
CS.Barotrauma.CombatAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.CombatAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.CombatAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.CombatAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.CombatAction.Update(deltaTime) end

---@class CS.Barotrauma.CombatMission: CS.Barotrauma.Mission
---@field AllowRespawning boolean
---@field Description CS.Barotrauma.LocalizedString
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
--- Is the winner determined by some kind of a scoring mechanism?
---@field HasWinScore boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field SuccessMessage CS.Barotrauma.LocalizedString
--- Which type of submarine the team needs to stay in control of to win
---@field TargetSubmarineType CS.Barotrauma.TagAction.SubType
--- The score required to win the mission.
---@field WinScore integer
---@field Winner CS.Barotrauma.CharacterTeamType
--- Should the second team's sub be flipped horizontally?
---@field FlipSecondSub boolean
---@field PointsPerKill integer
--- Scores of both teams. What the scoring represents depends on how the mission is configured (kills, time in control of a beacon station?)
---@field Scores integer[]
---@field private allowRespawning boolean
---@field private botDeaths table<integer, integer>
---@field private botKills table<integer, integer>
---@field private clientDeaths table<integer, integer>
---@field private clientKills table<integer, integer>
---@field private descriptions CS.Barotrauma.LocalizedString[]
---@field private subs CS.Barotrauma.Submarine[]
---@field private targetSubmarine CS.Barotrauma.Submarine
---@field private targetSubmarineSonarLabel CS.Barotrauma.LocalizedString
---@field private winCondition CS.Barotrauma.CombatMission.WinCondition
---@field private teamNames CS.Barotrauma.LocalizedString[]
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.CombatMission
CS.Barotrauma.CombatMission = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.CombatMission.ClientRead(msg) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.CombatMission.DetermineCompleted(transitionType) end

---@param botInfo CS.Barotrauma.CharacterInfo
---@return integer
function CS.Barotrauma.CombatMission.GetBotDeathCount(botInfo) end

---@param botInfo CS.Barotrauma.CharacterInfo
---@return integer
function CS.Barotrauma.CombatMission.GetBotKillCount(botInfo) end

---@param client CS.Barotrauma.Networking.Client
---@return integer
function CS.Barotrauma.CombatMission.GetClientDeathCount(client) end

---@param client CS.Barotrauma.Networking.Client
---@return integer
function CS.Barotrauma.CombatMission.GetClientKillCount(client) end

---@param teamID CS.Barotrauma.CharacterTeamType
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.CombatMission.GetTeamColor(teamID) end

---@param teamID CS.Barotrauma.CharacterTeamType
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CombatMission.GetTeamName(teamID) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.CombatMission.IsInWinningTeam(character) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.CombatMission.StartMissionSpecific(level) end

---@enum CS.Barotrauma.CombatMission.WinCondition
CS.Barotrauma.CombatMission.WinCondition = {
    LastManStanding = 0,
    KillCount = 1,
    ControlSubmarine = 2,
}

--- Implementation of the Command pattern.
---@class CS.Barotrauma.Command
CS.Barotrauma.Command = {}

--- State no longer exists, clean up the lingering garbage
function CS.Barotrauma.Command.Cleanup() end

--- A method that should apply a new state on an object or perform an action
function CS.Barotrauma.Command.Execute() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Command.GetDescription() end

--- A method that should revert Execute() method's actions
function CS.Barotrauma.Command.UnExecute() end

---@class CS.Barotrauma.ConcatLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private left CS.Barotrauma.LocalizedString
---@field private right CS.Barotrauma.LocalizedString
---@operator len: integer
---@overload fun(l: CS.Barotrauma.LocalizedString, r: CS.Barotrauma.LocalizedString): CS.Barotrauma.ConcatLString
CS.Barotrauma.ConcatLString = {}

function CS.Barotrauma.ConcatLString.RetrieveValue() end

---@class CS.Barotrauma.ConditionalSprite
---@field ActiveSprite CS.Barotrauma.Sprite
---@field DeformableSprite CS.Barotrauma.DeformableSprite
---@field IsActive boolean
---@field Sprite CS.Barotrauma.Sprite
---@field Target CS.Barotrauma.ISerializableEntity
---@field Exclusive boolean
---@field LogicalOperator CS.Barotrauma.PropertyConditional.LogicalOperatorType
---@field conditionals CS.Barotrauma.PropertyConditional[]
---@overload fun(element: CS.Barotrauma.ContentXElement, target: CS.Barotrauma.ISerializableEntity, file?: string, lazyLoad?: boolean, sourceRectScale?: number): CS.Barotrauma.ConditionalSprite
CS.Barotrauma.ConditionalSprite = {}

function CS.Barotrauma.ConditionalSprite.CheckConditionals() end

function CS.Barotrauma.ConditionalSprite.Remove() end

---@class CS.Barotrauma.ContainedItemSprite
---@field AllowedContainerIdentifiers fun(): CS.Barotrauma.Identifier
---@field AllowedContainerTags fun(): CS.Barotrauma.Identifier
---@field DecorativeSpriteBehavior CS.Barotrauma.ContainedItemSprite.DecorativeSpriteBehaviorType
---@field Sprite CS.Barotrauma.Sprite
---@field UseWhenAttached boolean
---@overload fun(element: CS.Barotrauma.ContentXElement, path?: string, lazyLoad?: boolean): CS.Barotrauma.ContainedItemSprite
CS.Barotrauma.ContainedItemSprite = {}

---@param container CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.ContainedItemSprite.MatchesContainer(container) end

---@enum CS.Barotrauma.ContainedItemSprite.DecorativeSpriteBehaviorType
CS.Barotrauma.ContainedItemSprite.DecorativeSpriteBehaviorType = {
    None = 0,
    HideWhenVisible = 1,
    HideWhenNotVisible = 2,
}

---@class CS.Barotrauma.ContainerTagFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.ContainerTagPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.ContainerTagPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.ContainerTagFile
CS.Barotrauma.ContainerTagFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ContainerTagPrefab
function CS.Barotrauma.ContainerTagFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ContainerTagFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ContainerTagFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.ContainerTagPrefab: CS.Barotrauma.Prefab
--- Base name shown to players, without the suffix (eg. "(outpost)") which should only be shown in the editor
---@field BaseName CS.Barotrauma.LocalizedString
---@field Category CS.Barotrauma.Identifier
---@field Description CS.Barotrauma.LocalizedString
---@field Name CS.Barotrauma.LocalizedString
---@field RecommendedAmount integer
--- Can players select this tag in-game for containers on their own subs, outposts, or both? See Item). Consider eg. if the tag describes a kind of storage, or something like a device, game mechanics etc. Defined in XML as a comma-separated list of categories (eg. "Outpost,Submarine"), empty or missing means the tag cannot be selected.
---@field SelectableInGameFor fun(): CS.Barotrauma.Identifier
--- Should the tag's name be shown to players in the container's UI panel? Disable for tags that are editor concepts only (eg. loot).
---@field ShowInContainerUI boolean
---@field WarnIfLess boolean
---@field private nameTextTag CS.Barotrauma.Identifier
---@field private CategoryToSubmarineType table<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>
--- The categories that can be used as the values for SelectableInGameFor
---@field private PlayerFacingCategories fun(): CS.Barotrauma.Identifier
---@field Prefabs fun(): CS.Barotrauma.ContainerTagPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.ContainerTagFile): CS.Barotrauma.ContainerTagPrefab
CS.Barotrauma.ContainerTagPrefab = {}

--- Can the character change the container tags of the item in-game? Only containers that show their container type can be changed, and only on the submarines and outposts of the character's own team. Note: Doesn't check permissions, use the client and server overloads for that.
---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(item: CS.Barotrauma.Item, character: CS.Barotrauma.Character): boolean
function CS.Barotrauma.ContainerTagPrefab.CanChangeTags(item) end

---@private
---@param category CS.Barotrauma.Identifier
---@param sub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.ContainerTagPrefab.CategoryMatchesSub(category, sub) end

function CS.Barotrauma.ContainerTagPrefab.CheckForContainerTagErrors() end

function CS.Barotrauma.ContainerTagPrefab.Dispose() end

--- Returns a text describing the container type of the given container, or null if it has no matching tags. Considers the tags set on the item instance as well as the prefab, and only container tags with a tagname text. Uses the base name without the editor suffix (e.g. "(outpost)"), and tags with the same base name are counted once. If one tag matches, returns its name. If two match, returns both names combined. If more match, returns a generic "diverse item storage" text.
---@param container CS.Barotrauma.Items.Components.ItemContainer
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ContainerTagPrefab.GetContainerTypeText(container) end

--- The container tags of the item that are shown to players in the container's UI panel, see ItemContainer). Considers the tags set on the item instance as well as the prefab, and only container tags with a tagname text.
---@param item CS.Barotrauma.Item
---@return fun(): CS.Barotrauma.ContainerTagPrefab
function CS.Barotrauma.ContainerTagPrefab.GetDisplayedTags(item) end

--- Item) sorted by base name, with tags sharing the same base name included just once.
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.ContainerTagPrefab[]
function CS.Barotrauma.ContainerTagPrefab.GetDistinctDisplayedTags(item) end

---@return CS.Barotrauma.ContainerTagPrefab.ItemAndProbability[]
function CS.Barotrauma.ContainerTagPrefab.GetItemsAndSpawnProbabilities() end

--- The tags that can be selected for the item in-game: the tags whose SelectableInGameFor includes the type of the sub the item is in (player submarines or outposts). Only includes tags that are shown in the container UI and have a name text.
---@param item CS.Barotrauma.Item
---@return fun(): CS.Barotrauma.ContainerTagPrefab
function CS.Barotrauma.ContainerTagPrefab.GetSelectableTags(item) end

---@param sub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.ContainerTagPrefab.IsRecommendedForSub(sub) end

--- Can players select this tag in-game for containers on the sub, based on SelectableInGameFor?
---@param sub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.ContainerTagPrefab.IsSelectableInGame(sub) end

---@param item CS.Barotrauma.Item
---@param selectedTags fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ContainerTagPrefab.SetTags(item, selectedTags) end

---@class CS.Barotrauma.ContainerTagPrefab.ItemAndProbability
---@field CampaignProbability number
---@field Prefab CS.Barotrauma.ItemPrefab
---@field Probability number
---@overload fun(Prefab: CS.Barotrauma.ItemPrefab, Probability: number, CampaignProbability: number): CS.Barotrauma.ContainerTagPrefab.ItemAndProbability
CS.Barotrauma.ContainerTagPrefab.ItemAndProbability = {}

--- Base class for content file types, which are loaded from filelist.xml via reflection. PLEASE AVOID INHERITING FROM THIS CLASS DIRECTLY. Inheriting from GenericPrefabFile<T> is likely what you want.
---@class CS.Barotrauma.ContentFile
--- Can content packages containing this content file be downloaded by clients when joining a server?
---@field CanBeDownloadedFromServer boolean
--- The maximum number of instances of this content file type that can be loaded in a single content package. Used currently by plugin content type since having multiple plugin instances per content package would cause issues and there's no real reason to have more than one.
---@field MaxAllowedInstances integer
---@field NotSyncedInMultiplayer boolean
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field Hash CS.Barotrauma.Md5Hash
---@field Path CS.Barotrauma.ContentPath
---@field Types fun(): CS.Barotrauma.ContentFile.TypeInfo
CS.Barotrauma.ContentFile = {}

---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.ContentFile.CalculateHash() end

---@param contentPackage CS.Barotrauma.ContentPackage
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Result<CS.Barotrauma.ContentFile, CS.Barotrauma.ContentPackage.LoadError>
function CS.Barotrauma.ContentFile.CreateFromXElement(contentPackage, element) end

---@param contentFileElement CS.System.Xml.Linq.XElement
---@param package CS.Barotrauma.ContentPackage
---@param logWarning boolean
---@return boolean
function CS.Barotrauma.ContentFile.IsLegacyContentType(contentFileElement, package, logWarning) end

function CS.Barotrauma.ContentFile.LoadFile() end

---@param addPreloadedSprite fun(obj: CS.Barotrauma.Sprite)
function CS.Barotrauma.ContentFile.Preload(addPreloadedSprite) end

function CS.Barotrauma.ContentFile.Sort() end

function CS.Barotrauma.ContentFile.UnloadFile() end

---@class CS.Barotrauma.ContentFile.TypeInfo
---@field AlternativeTypes fun(): CS.System.Type
---@field Names fun(): CS.Barotrauma.Identifier
---@field NotSyncedInMultiplayer boolean
---@field RequiredByCorePackage boolean
---@field Type CS.System.Type
---@field private contentPathMutator CS.System.Reflection.MethodInfo
---@overload fun(type: CS.System.Type): CS.Barotrauma.ContentFile.TypeInfo
CS.Barotrauma.ContentFile.TypeInfo = {}

---@param contentPackage CS.Barotrauma.ContentPackage
---@param path CS.Barotrauma.ContentPath
---@return CS.Barotrauma.ContentFile
function CS.Barotrauma.ContentFile.TypeInfo.CreateInstance(contentPackage, path) end

---@param path CS.Barotrauma.ContentPath
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.ContentFile.TypeInfo.MutateContentPath(path) end

---@class CS.Barotrauma.ContentPackage
--- Returns every single file that is currently active, that is, all files in this content package and all files from every single file group that has all conditionals met.
---@field ActiveFiles fun(): CS.Barotrauma.ContentFile
--- Returns every single file in this content package, including the ones in FileGroups that might not be loaded.
---@field AllFiles fun(): CS.Barotrauma.ContentFile
---@field DependenciesPresent fun(): CS.Barotrauma.ContentPackage.Dependency
---@field Dir string
--- An error that occurred when trying to enable this mod. This field doesn't directly affect whether or not this mod can be enabled, but if it's been set to anything other than Option.None then the game has already refused to enable it at least once.
---@field EnableError CS.Barotrauma.Option<CS.Barotrauma.ContentPackageManager.LoadProgress.Error>
--- Errors that occurred when loading this content package. Currently, all errors are considered fatal and the game will refuse to load a content package that has any errors.
---@field FatalLoadErrors CS.Barotrauma.ContentPackage.LoadError[]
---@field Files CS.Barotrauma.ContentFile[]
---@field FilesThatShouldPromptWarning fun(): CS.Barotrauma.PluginInfoFile
---@field HasAnyErrors boolean
--- Does the content package include some content that needs to match between all players in multiplayer.
---@field HasMultiplayerSyncedContent boolean
---@field Hash CS.Barotrauma.Md5Hash
---@field Index integer
---@field private LocalPackageColor CS.Microsoft.Xna.Framework.Color
--- An error caused by missing non-optional dependencies
---@field MissingDependencies fun(): CS.Barotrauma.ContentPackage.Dependency
---@field Name string
---@field Path string
--- Ugc item (workshop item) data that this content package corresponds to. Needs to be fetched with Action). You can also check UgcItemStatus to see if the item is available or not.
---@field UgcItem CS.Barotrauma.Option<CS.Steamworks.Ugc.Item>
---@field UgcItemStatus CS.Barotrauma.ContentPackage.UgcStatus
---@field private WorkshopPackageColor CS.Microsoft.Xna.Framework.Color
---@field AltNames string[]
---@field CheckSteamAppOwnership boolean
---@field Dependencies CS.Barotrauma.ContentPackage.Dependency[]
---@field FileGroups CS.Barotrauma.ContentPackage.FileGroup[]
---@field GameVersion CS.System.Version
---@field InstallTime CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
---@field ModIconPath CS.Barotrauma.Option<CS.Barotrauma.ContentPath>
---@field ModVersion string
--- When set to true, package must be enabled from the start of a campaign. Loading a save that was created without it shows a warning. NOTE: This only works if the content package is marked as having multiplayer synced content.
---@field RequiresFreshSave boolean
---@field SteamDlcAppId CS.Barotrauma.Option<CS.Steamworks.AppId>
---@field UgcId CS.Barotrauma.Option<CS.Barotrauma.ContentPackageId>
--- Accent color used to display the content package and e.g. subs and missions from it in UIs. Local mods and Workshop mods are forced to specific colors (otherwise they could make the UIs messy/unreadable and hard to tell what the colors mean).
---@field private accentColor CS.Microsoft.Xna.Framework.Color
---@field private dependenciesPresent CS.Barotrauma.ContentPackage.Dependency[]
---@field private missingDependencies CS.Barotrauma.ContentPackage.Dependency[]
---@field DefaultModVersion string
---@field DlcDir string
---@field FileListFileName string
---@field LocalModsDir string
---@field MinimumHashCompatibleVersion CS.System.Version
---@field WorkshopModsDir string
CS.Barotrauma.ContentPackage = {}

---@param message string
function CS.Barotrauma.ContentPackage.AddError(message) end

---@protected
---@param condition boolean
---@param errorMsg string
function CS.Barotrauma.ContentPackage.AssertCondition(condition, errorMsg) end

---@param logging? boolean
---@param name string
---@param modVersion string
---@return CS.Barotrauma.Md5Hash
function CS.Barotrauma.ContentPackage.CalculateHash(logging, name, modVersion) end

---@param packages fun(): CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.ContentPackage.CheckDependencies(packages) end

--- Accent color used to display the content package and e.g. subs and missions from it in UIs.
---@return CS.Microsoft.Xna.Framework.Color
---@overload fun(package: CS.Barotrauma.ContentPackage): CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.ContentPackage.GetAccentColor() end

---@param enabledPackages fun(): CS.Barotrauma.ContentPackage
---@return CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.ContentPackage.GetAccentColorForEnabledPackages(enabledPackages) end

--- Steam installs DLC depots relative to the game's install root. On macOS the game runs from inside the app bundle (Barotrauma.app/Contents/MacOS), so the DLC ends up next to Barotrauma.app, not inside it.
---@private
---@return string
function CS.Barotrauma.ContentPackage.GetDlcDir() end

---@param type CS.System.Type
---@return fun(): CS.Barotrauma.ContentFile
function CS.Barotrauma.ContentPackage.GetFiles(type) end

---@param package CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ContentPackage.GetToolTip(package) end

---@param expectedHash string
---@return boolean
function CS.Barotrauma.ContentPackage.HashMismatches(expectedHash) end

---@async
---@return CS.System.Threading.Tasks.Task<boolean>
function CS.Barotrauma.ContentPackage.IsUpToDate() end

---@return CS.Barotrauma.ContentPackage.LoadResult
function CS.Barotrauma.ContentPackage.LoadContent() end

---@return fun(): CS.Barotrauma.ContentPackageManager.LoadProgress
function CS.Barotrauma.ContentPackage.LoadContentEnumerable() end

function CS.Barotrauma.ContentPackage.LogErrors() end

---@param name CS.Barotrauma.Identifier
---@return boolean
---@overload fun(name: string): boolean
function CS.Barotrauma.ContentPackage.NameMatches(name) end

---@param path string
---@return boolean
function CS.Barotrauma.ContentPackage.PathAllowedAsLocalModFile(path) end

function CS.Barotrauma.ContentPackage.ReloadSubsAndItemAssemblies() end

---@private
---@param rootElement CS.System.Xml.Linq.XElement
---@return nil
---@return fun(): CS.System.Xml.Linq.XElement
---@return fun(): CS.System.Xml.Linq.XElement
---@return fun(): CS.System.Xml.Linq.XElement
function CS.Barotrauma.ContentPackage.SeparatePackageElements(rootElement) end

---@param onFinished fun(obj: CS.Steamworks.Data.PublishedFileId[])
function CS.Barotrauma.ContentPackage.TryFetchUgcChildren(onFinished) end

---@param onFinished fun(obj: string)
function CS.Barotrauma.ContentPackage.TryFetchUgcDescription(onFinished) end

---@private
---@param onFinished fun(obj: (CS.Steamworks.Ugc.Item | nil))
---@overload fun(onFinished: (fun()))
function CS.Barotrauma.ContentPackage.TryFetchUgcItem(onFinished) end

---@param path string
---@return CS.Barotrauma.Result<CS.Barotrauma.ContentPackage, CS.System.Exception>
function CS.Barotrauma.ContentPackage.TryLoad(path) end

function CS.Barotrauma.ContentPackage.UnloadContent() end

---@generic T
---@param generic0 userdata
function CS.Barotrauma.ContentPackage.LoadFilesOfType(generic0) end

---@generic T
---@param generic0 userdata
function CS.Barotrauma.ContentPackage.UnloadFilesOfType(generic0) end

---@class CS.Barotrauma.ContentPackage.Dependency
---@field DependencyIdentifier CS.Barotrauma.Identifier
---@field IsOptional boolean
---@field Order CS.Barotrauma.ContentPackage.Dependency.RelativeOrder
---@field PackageIds CS.Barotrauma.ContentPackageId[]
---@field PackageNames CS.Barotrauma.Identifier[]
---@field SteamAppIds CS.Steamworks.AppId[]
---@overload fun(package: CS.Barotrauma.ContentPackage, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.ContentPackage.Dependency
CS.Barotrauma.ContentPackage.Dependency = {}

---@param contentPackage CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.ContentPackage.Dependency.Matches(contentPackage) end

---@return string
function CS.Barotrauma.ContentPackage.Dependency.ToString() end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.ContentPackage.Dependency.ToXElement() end

---@param packages fun(): CS.Barotrauma.ContentPackage
---@return boolean
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.ContentPackage.Dependency.TryResolve(packages) end

---@enum CS.Barotrauma.ContentPackage.Dependency.RelativeOrder
CS.Barotrauma.ContentPackage.Dependency.RelativeOrder = {
    None = 0,
    Below = 1,
    Above = 2,
}

---@class CS.Barotrauma.ContentPackage.FileConditional
---@field private dependencyIdentifiers CS.Barotrauma.Identifier[]
---@field private logicalOperator CS.Barotrauma.PropertyConditional.LogicalOperatorType
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.ContentPackage.FileConditional
CS.Barotrauma.ContentPackage.FileConditional = {}

---@param dependenciesPresent fun(): CS.Barotrauma.ContentPackage.Dependency
---@return boolean
function CS.Barotrauma.ContentPackage.FileConditional.Match(dependenciesPresent) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.ContentPackage.FileConditional.ToXElement() end

---@class CS.Barotrauma.ContentPackage.FileGroup
---@field Conditionals CS.Barotrauma.ContentPackage.FileConditional[]
---@field FatalLoadErrors CS.Barotrauma.ContentPackage.LoadError[]
---@field Files CS.Barotrauma.ContentFile[]
---@overload fun(package: CS.Barotrauma.ContentPackage, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.ContentPackage.FileGroup
CS.Barotrauma.ContentPackage.FileGroup = {}

---@param dependenciesPresent fun(): CS.Barotrauma.ContentPackage.Dependency
---@return boolean
function CS.Barotrauma.ContentPackage.FileGroup.ShouldLoad(dependenciesPresent) end

---@class CS.Barotrauma.ContentPackage.LoadError
---@field Exception CS.System.Exception
---@field Message string
---@overload fun(Message: string, Exception: CS.System.Exception): CS.Barotrauma.ContentPackage.LoadError
CS.Barotrauma.ContentPackage.LoadError = {}

---@return string
function CS.Barotrauma.ContentPackage.LoadError.ToString() end

---@enum CS.Barotrauma.ContentPackage.LoadResult
CS.Barotrauma.ContentPackage.LoadResult = {
    Success = 0,
    Failure = 1,
}

---@enum CS.Barotrauma.ContentPackage.UgcStatus
CS.Barotrauma.ContentPackage.UgcStatus = {
    NotFetched = 0,
    Fetching = 1,
    Fetched = 2,
    Unavailable = 3,
}

---@class CS.Barotrauma.ContentPackageId
---@field StringRepresentation string
CS.Barotrauma.ContentPackageId = {}

---@param obj any
---@return boolean
function CS.Barotrauma.ContentPackageId.Equals(obj) end

---@return integer
function CS.Barotrauma.ContentPackageId.GetHashCode() end

---@param s string
---@return CS.Barotrauma.Option<CS.Barotrauma.ContentPackageId>
function CS.Barotrauma.ContentPackageId.Parse(s) end

---@return string
function CS.Barotrauma.ContentPackageId.ToString() end

---@class CS.Barotrauma.ContentPackageManager
---@field AllPackages fun(): CS.Barotrauma.ContentPackage
---@field CorePackages fun(): CS.Barotrauma.CorePackage
---@field ModsEnabled boolean
---@field RegularPackages fun(): CS.Barotrauma.RegularPackage
---@field VanillaCorePackage CS.Barotrauma.CorePackage
---@field private ApprovedAssemblies table<string, CS.Barotrauma.Md5Hash>
---@field private ApprovedAssembliesFilePath string
---@field CopyIndicatorFileName string
---@field CorePackageElementName string
---@field DlcPackages fun(): CS.Barotrauma.ContentPackage
---@field LocalPackages fun(): CS.Barotrauma.ContentPackage
---@field RegularPackagesElementName string
---@field RegularPackagesSubElementName string
---@field VanillaFileList string
---@field WorkshopPackages fun(): CS.Barotrauma.ContentPackage
CS.Barotrauma.ContentPackageManager = {}

---@param newApprovedPackages fun(): CS.Barotrauma.ContentPackage
function CS.Barotrauma.ContentPackageManager.ApproveContentPackages(newApprovedPackages) end

---@private
---@async
---@return CS.System.Threading.Tasks.Task<fun(): CS.Steamworks.Ugc.Item>
function CS.Barotrauma.ContentPackageManager.EnqueueWorkshopUpdates() end

---@param file CS.Barotrauma.PluginInfoFile
---@return table<string, CS.Barotrauma.PluginApprovalStatus>
---@overload fun(assemblyInfo: CS.Barotrauma.Plugins.PluginAssemblyInfo): CS.Barotrauma.PluginApprovalStatus
function CS.Barotrauma.ContentPackageManager.GetApprovalStatus(file) end

function CS.Barotrauma.ContentPackageManager.LogEnabledRegularPackageErrors() end

---@class CS.Barotrauma.ContentPackageManager.EnabledPackages
---@field All fun(): CS.Barotrauma.ContentPackage
---@field Core CS.Barotrauma.CorePackage
---@field FailedRegular fun(): CS.Barotrauma.RegularPackage
---@field MergedHash CS.Barotrauma.Md5Hash
---@field Regular fun(): CS.Barotrauma.RegularPackage
---@field private failedRegular CS.Barotrauma.RegularPackage[]
---@field private regular CS.Barotrauma.RegularPackage[]
CS.Barotrauma.ContentPackageManager.EnabledPackages = {}

---@param contentPackage CS.Barotrauma.ContentPackage
---@return integer
function CS.Barotrauma.ContentPackageManager.EnabledPackages.IndexOf(contentPackage) end

---@private
function CS.Barotrauma.ContentPackageManager.EnabledPackages.SortContent() end

---@param pkgs fun(): CS.Barotrauma.ContentPackage
function CS.Barotrauma.ContentPackageManager.EnabledPackages.ThrowIfDuplicates(pkgs) end

---@param packages CS.Barotrauma.RegularPackage[]
---@return boolean
function CS.Barotrauma.ContentPackageManager.EnabledPackages.TryReOrderPackagesToMatchDependencies(packages) end

---@class CS.Barotrauma.ContentPackageManager.EnabledPackages.BackupPackages
---@field Core CS.Barotrauma.CorePackage
---@field Regular CS.Barotrauma.RegularPackage[] | nil
CS.Barotrauma.ContentPackageManager.EnabledPackages.BackupPackages = {}

---@class CS.Barotrauma.ContentPackageManager.EnabledPackages.TypeComparer<T>
---@overload fun(): CS.Barotrauma.ContentPackageManager.EnabledPackages.TypeComparer<T>
CS.Barotrauma.ContentPackageManager.EnabledPackages.TypeComparer = {}

---@class CS.Barotrauma.ContentPackageManager.LoadProgress
---@field Result CS.Barotrauma.Result<number, CS.Barotrauma.ContentPackageManager.LoadProgress.Error>
---@overload fun(Result: CS.Barotrauma.Result<number, CS.Barotrauma.ContentPackageManager.LoadProgress.Error>): CS.Barotrauma.ContentPackageManager.LoadProgress
CS.Barotrauma.ContentPackageManager.LoadProgress = {}

---@param exception CS.System.Exception
---@return CS.Barotrauma.ContentPackageManager.LoadProgress
---@overload fun(errorMessages: (fun(): string)): CS.Barotrauma.ContentPackageManager.LoadProgress
function CS.Barotrauma.ContentPackageManager.LoadProgress.Failure(exception) end

---@param value number
---@return CS.Barotrauma.ContentPackageManager.LoadProgress
function CS.Barotrauma.ContentPackageManager.LoadProgress.Progress(value) end

---@param range CS.Barotrauma.Range<number>
---@return CS.Barotrauma.ContentPackageManager.LoadProgress
function CS.Barotrauma.ContentPackageManager.LoadProgress.Transform(range) end

---@class CS.Barotrauma.ContentPackageManager.LoadProgress.Error
---@field ErrorsOrException CS.Barotrauma.Either<string[], CS.System.Exception>
---@overload fun(ErrorsOrException: CS.Barotrauma.Either<string[], CS.System.Exception>): CS.Barotrauma.ContentPackageManager.LoadProgress.Error
---@overload fun(errorMessages: (fun(): string)): CS.Barotrauma.ContentPackageManager.LoadProgress.Error
---@overload fun(exception: CS.System.Exception): CS.Barotrauma.ContentPackageManager.LoadProgress.Error
CS.Barotrauma.ContentPackageManager.LoadProgress.Error = {}

---@class CS.Barotrauma.ContentPackageManager.PackageSource
---@field Core fun(): CS.Barotrauma.CorePackage
---@field Count integer
---@field IsReadOnly boolean
---@field Regular fun(): CS.Barotrauma.RegularPackage
---@field private corePackages fun(): CS.Barotrauma.CorePackage
---@field private directory string
---@field private onLoadFail fun(arg1: string, arg2: CS.System.Exception)
---@field private regularPackages fun(): CS.Barotrauma.RegularPackage
---@field private skipPredicate fun(obj: string): boolean
---@operator len: integer
---@overload fun(dir: string, skipPredicate: (fun(obj: string): boolean), onLoadFail: (fun(arg1: string, arg2: CS.System.Exception))): fun(): CS.Barotrauma.ContentPackage
CS.Barotrauma.ContentPackageManager.PackageSource = {}

---@private
---@param item CS.Barotrauma.ContentPackage
function CS.Barotrauma.ContentPackageManager.PackageSource.Add(item) end

---@private
function CS.Barotrauma.ContentPackageManager.PackageSource.Clear() end

---@param item CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.ContentPackageManager.PackageSource.Contains(item) end

---@private
---@param array CS.Barotrauma.ContentPackage[]
---@param arrayIndex integer
function CS.Barotrauma.ContentPackageManager.PackageSource.CopyTo(array, arrayIndex) end

---@return CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.ContentPackage>
---@overload fun(): CS.System.Collections.IEnumerator
function CS.Barotrauma.ContentPackageManager.PackageSource.GetEnumerator() end

---@param fileListPath string
---@return CS.Barotrauma.RegularPackage
function CS.Barotrauma.ContentPackageManager.PackageSource.GetRegularModByPath(fileListPath) end

---@private
---@param item CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.ContentPackageManager.PackageSource.Remove(item) end

---@class CS.Barotrauma.ContentPath
---@field FullPath string
---@field Value string
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field RawValue string
---@field private cachedFullPath string
---@field private cachedValue string
---@field private mutex any
---@field Empty CS.Barotrauma.ContentPath
---@field ModDirStr string
---@field OtherModDirFmt string
---@field private OtherModDirRegex CS.System.Text.RegularExpressions.Regex
---@field private prevCreatedRaw CS.Barotrauma.ContentPath
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, rawValue: string): CS.Barotrauma.ContentPath
CS.Barotrauma.ContentPath = {}

---@param suffix string
---@return boolean
function CS.Barotrauma.ContentPath.EndsWith(suffix) end

---@protected
---@param other CS.Barotrauma.ContentPath
---@return boolean
---@overload fun(obj: any): boolean
function CS.Barotrauma.ContentPath.Equals(other) end

---@param rawValue string
---@return CS.Barotrauma.ContentPath
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, rawValue: string): CS.Barotrauma.ContentPath
function CS.Barotrauma.ContentPath.FromRaw(rawValue) end

---@return integer
function CS.Barotrauma.ContentPath.GetHashCode() end

---@return boolean
function CS.Barotrauma.ContentPath.IsPathNullOrEmpty() end

---@return boolean
function CS.Barotrauma.ContentPath.IsPathNullOrWhiteSpace() end

---@private
---@param a string
---@param b string
---@return boolean
function CS.Barotrauma.ContentPath.StringEquality(a, b) end

---@return string
function CS.Barotrauma.ContentPath.ToString() end

---@class CS.Barotrauma.ContentXElement
---@field BaseUri string
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field Document CS.System.Xml.Linq.XDocument
---@field HasElements boolean
---@field Name CS.System.Xml.Linq.XName
---@field Parent CS.Barotrauma.ContentXElement
---@field Element CS.System.Xml.Linq.XElement
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.ContentXElement
CS.Barotrauma.ContentXElement = {}

---@param elem CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.Add(elem) end

---@param elem CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.AddAfterSelf(elem) end

---@param elem CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.AddFirst(elem) end

---@return fun(): CS.System.Xml.Linq.XAttribute
---@overload fun(name: string): fun(): CS.System.Xml.Linq.XAttribute
function CS.Barotrauma.ContentXElement.Attributes() end

---@param other CS.Barotrauma.ContentXElement
---@return boolean
function CS.Barotrauma.ContentXElement.ComesAfter(other) end

---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.Descendants() end

---@param key string
---@return boolean
function CS.Barotrauma.ContentXElement.DoesAttributeReferenceFileNameAlone(key) end

---@return string
function CS.Barotrauma.ContentXElement.ElementInnerText() end

---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.Elements() end

---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.ElementsBeforeSelf() end

---@param obj any
---@return boolean
function CS.Barotrauma.ContentXElement.Equals(obj) end

---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.FirstElement() end

---@param name string
---@return fun(): CS.Barotrauma.ContentXElement
---@overload fun(...: string): fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.GetAllChildElements(name) end

---@param name string
---@return CS.System.Xml.Linq.XAttribute
function CS.Barotrauma.ContentXElement.GetAttribute(name) end

---@param key string
---@param def boolean
---@return boolean
function CS.Barotrauma.ContentXElement.GetAttributeBool(key, def) end

---@param key string
---@return CS.Microsoft.Xna.Framework.Color | nil
---@overload fun(key: string, def: CS.Microsoft.Xna.Framework.Color): CS.Microsoft.Xna.Framework.Color, CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.ContentXElement.GetAttributeColor(key) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Color[]
---@return CS.Microsoft.Xna.Framework.Color[]
function CS.Barotrauma.ContentXElement.GetAttributeColorArray(key, def) end

---@param key string
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.ContentXElement.GetAttributeContentPath(key) end

---@param key string
---@param def number
---@return number
---@overload fun(def: number, ...: string): number
function CS.Barotrauma.ContentXElement.GetAttributeFloat(key, def) end

---@param key string
---@param def number[]
---@return number[]
function CS.Barotrauma.ContentXElement.GetAttributeFloatArray(key, def) end

---@param key string
---@param def string
---@return CS.Barotrauma.Identifier
---@overload fun(key: string, def: CS.Barotrauma.Identifier): CS.Barotrauma.Identifier
function CS.Barotrauma.ContentXElement.GetAttributeIdentifier(key, def) end

---@param def CS.Barotrauma.Identifier[]
---@param ... string
---@return CS.Barotrauma.Identifier[]
---@overload fun(key: string, def: CS.Barotrauma.Identifier[], trim?: boolean): CS.Barotrauma.Identifier[]
function CS.Barotrauma.ContentXElement.GetAttributeIdentifierArray(def, ...) end

---@param key string
---@param def fun(): CS.Barotrauma.Identifier
---@param trim? boolean
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.ContentXElement.GetAttributeIdentifierImmutableHashSet(key, def, trim) end

---@param key string
---@param def integer
---@return integer
function CS.Barotrauma.ContentXElement.GetAttributeInt(key, def) end

---@param key string
---@param def integer[]
---@return integer[]
function CS.Barotrauma.ContentXElement.GetAttributeIntArray(key, def) end

---@param key string
---@return number | nil
function CS.Barotrauma.ContentXElement.GetAttributeNullableFloat(key) end

---@param key string
---@return integer | nil
function CS.Barotrauma.ContentXElement.GetAttributeNullableInt(key) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.ContentXElement.GetAttributePoint(key, def) end

---@param key string
---@param def CS.Barotrauma.Range<integer>
---@return CS.Barotrauma.Range<integer>
---@return CS.Barotrauma.Range<integer>
function CS.Barotrauma.ContentXElement.GetAttributeRange(key, def) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.ContentXElement.GetAttributeRect(key, def) end

---@param key string
---@param def string
---@return string
function CS.Barotrauma.ContentXElement.GetAttributeString(key, def) end

---@param key string
---@param def string[]
---@param convertToLowerInvariant? boolean
---@return string[]
function CS.Barotrauma.ContentXElement.GetAttributeStringArray(key, def, convertToLowerInvariant) end

---@param key string
---@param def string
---@return string
function CS.Barotrauma.ContentXElement.GetAttributeStringUnrestricted(key, def) end

---@param key string
---@param def integer
---@return integer
function CS.Barotrauma.ContentXElement.GetAttributeUInt16(key, def) end

---@param key string
---@param def integer[]
---@return integer[]
function CS.Barotrauma.ContentXElement.GetAttributeUIntArray(key, def) end

---@param key string
---@param def integer[]
---@return integer[]
function CS.Barotrauma.ContentXElement.GetAttributeUshortArray(key, def) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ContentXElement.GetAttributeVector2(key, def) end

---@param key string
---@param def CS.Microsoft.Xna.Framework.Vector4
---@return CS.Microsoft.Xna.Framework.Vector4
---@return CS.Microsoft.Xna.Framework.Vector4
function CS.Barotrauma.ContentXElement.GetAttributeVector4(key, def) end

---@param key string
---@param def CS.System.Version
---@return CS.System.Version
function CS.Barotrauma.ContentXElement.GetAttributeVersion(key, def) end

---@param name string
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.GetChildElement(name) end

---@param name string
---@return fun(): CS.Barotrauma.ContentXElement
---@overload fun(...: string): fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElement.GetChildElements(name) end

---@return integer
function CS.Barotrauma.ContentXElement.GetHashCode() end

---@return boolean
function CS.Barotrauma.ContentXElement.IsOverride() end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.ContentXElement.NameAsIdentifier() end

---@return string
function CS.Barotrauma.ContentXElement.ParseContentPathFromUri() end

function CS.Barotrauma.ContentXElement.Remove() end

---@param key string
---@param val string
function CS.Barotrauma.ContentXElement.SetAttributeValue(key, val) end

---@return string
function CS.Barotrauma.ContentXElement.ToString() end

---@return CS.Barotrauma.Identifier
function CS.Barotrauma.ContentXElement.VariantOf() end

---@generic T
---@param generic0 userdata
---@param key string
---@param def T
---@return T
---@return T
function CS.Barotrauma.ContentXElement.GetAttributeEnum(generic0, key, def) end

---@generic T
---@param generic0 userdata
---@param key string
---@param def T[]
---@return T[]
function CS.Barotrauma.ContentXElement.GetAttributeEnumArray(generic0, key, def) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param key string
---@param def CS.System.ValueTuple<T1, T2>
---@return CS.System.ValueTuple<T1, T2>
---@return CS.System.ValueTuple<T1, T2>
function CS.Barotrauma.ContentXElement.GetAttributeTuple(generic0, generic1, key, def) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param key string
---@param def CS.System.ValueTuple<T1, T2>[]
---@return CS.System.ValueTuple<T1, T2>[]
---@return CS.System.ValueTuple<T1, T2>[]
function CS.Barotrauma.ContentXElement.GetAttributeTupleArray(generic0, generic1, key, def) end

---@class CS.Barotrauma.ContentXElementExtensions
CS.Barotrauma.ContentXElementExtensions = {}

---@param elements fun(): CS.Barotrauma.ContentXElement
---@return fun(): CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElementExtensions.Elements(elements) end

---@param element CS.System.Xml.Linq.XElement
---@param contentPackage CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.ContentXElementExtensions.FromPackage(element, contentPackage) end

---@class CS.Barotrauma.ContextMenuOption
---@field IsEnabled boolean
---@field Label CS.Barotrauma.LocalizedString
---@field OnSelected fun()
---@field SubOptions CS.Barotrauma.ContextMenuOption[]
---@field Tooltip CS.Barotrauma.LocalizedString
---@overload fun(label: string, isEnabled: boolean, onSelected: (fun())): CS.Barotrauma.ContextMenuOption
---@overload fun(labelTag: CS.Barotrauma.Identifier, isEnabled: boolean, onSelected: (fun())): CS.Barotrauma.ContextMenuOption
---@overload fun(label: CS.Barotrauma.LocalizedString, isEnabled: boolean, onSelected: (fun())): CS.Barotrauma.ContextMenuOption
---@overload fun(label: string, isEnabled: boolean, ...: CS.Barotrauma.ContextMenuOption): CS.Barotrauma.ContextMenuOption
CS.Barotrauma.ContextMenuOption = {}

--- Triggers a "conversation popup" with text and support for different branching options.
---@class CS.Barotrauma.ConversationAction: CS.Barotrauma.EventAction
---@field ContinueAutomatically boolean
---@field ContinueConversation boolean
---@field DialogType CS.Barotrauma.ConversationAction.DialogTypes
---@field DisableCloseButton boolean
---@field EndEventIfInterrupted boolean
---@field EventSprite string
---@field FadeScreenToBlack boolean
---@field FadeToBlack boolean
---@field ForceSay boolean
---@field ForceSayEvenIfCantSpeak boolean
---@field ForceSayInRadio boolean
---@field ForceSayOnlyShowToOthers boolean
---@field ForceSayOptions CS.Barotrauma.ForceSayOptions
---@field ForceSayRemoveQuotes boolean
---@field ForceSayRemoveSquareBrackets boolean
---@field ForceSayText string
---@field IgnoreInterruptDistance boolean
---@field Interrupted CS.Barotrauma.EventAction.SubactionGroup
---@field InterruptedGotoLabel string
---@field InvokerTag CS.Barotrauma.Identifier
--- Is a menu that should prevent conversations from starting open? Same as InputBlockingMenuOpen, except that the campaign map is allowed (the player can browse the map while in a conversation).
---@field IsBlockedByMenu boolean
---@field private IsCampaignMapOpen boolean
---@field IsDialogOpen boolean
--- Is the dialog of this action open and waiting for the target(s) to choose an option?
---@field private IsWaitingForResponse boolean
---@field OnlyInterruptInDialogue boolean
---@field Options CS.Barotrauma.ConversationAction.OptionActionGroup[]
---@field ParentMission CS.Barotrauma.Mission
---@field Priority integer
---@field Speaker CS.Barotrauma.Character
---@field SpeakerTag CS.Barotrauma.Identifier
---@field TargetTag CS.Barotrauma.Identifier
---@field Text string
---@field WaitForInteraction boolean
---@field Identifier integer
---@field private dialogBox CS.Barotrauma.GUIMessageBox
---@field private dialogOpened boolean
--- A fallback speaking entity resolved from the SpeakerTag when no matching characters are found.
---@field private forceSaySpeakingEntity CS.Barotrauma.ISpeakable
---@field private interrupt boolean
--- The character who started the conversation with the speaker, also passed down to nested conversations. Used as the target when checking for interruptions if the conversation has no TargetTag.
---@field private invokingCharacter CS.Barotrauma.Character
---@field private lastActiveTime number
---@field private npcFollowObjective CS.Barotrauma.AIObjective
---@field private openingFromSubConversation boolean
---@field private prevGotoObjective CS.Barotrauma.AIObjective
---@field private prevIdleObjective CS.Barotrauma.AIObjective
---@field private selectedOption integer
---@field private startDelay number
---@field private textElement CS.System.Xml.Linq.XElement
--- Other events can't trigger conversations if some other event has triggered one within this time. Intended to prevent multiple events from triggering conversations at the same time.
---@field private BlockOtherConversationsDuration number
---@field private InterruptDistance number
---@field private actionCount integer
---@field private lastActiveAction CS.Barotrauma.ConversationAction
---@field private lastMessageBox CS.Barotrauma.GUIMessageBox
---@field private shouldFadeToBlack boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.ConversationAction
CS.Barotrauma.ConversationAction = {}

---@private
---@param speaker CS.Barotrauma.Character
function CS.Barotrauma.ConversationAction.ClearTalkInteraction(speaker) end

---@private
---@param parentBox CS.Barotrauma.GUIListBox
---@param text CS.Barotrauma.LocalizedString
---@param speaker CS.Barotrauma.Character
---@param options fun(): string
---@param drawChathead? boolean
---@return CS.Barotrauma.GUIButton[]
function CS.Barotrauma.ConversationAction.CreateConversation(parentBox, text, speaker, options, drawChathead) end

---@param text CS.Barotrauma.LocalizedString
---@param speaker CS.Barotrauma.Character
---@param options fun(): string
---@param closingOptions integer[]
---@param eventSprite string
---@param actionId integer
---@param fadeToBlack boolean
---@param dialogType CS.Barotrauma.ConversationAction.DialogTypes
---@param continueConversation? boolean
---@param disableCloseButton? boolean
---@overload fun(text: CS.Barotrauma.LocalizedString, speaker: CS.Barotrauma.Character, options: (fun(): string), closingOptions: integer[], spriteIdentifier: string, actionInstance: CS.Barotrauma.ConversationAction, actionId: (integer | nil), fadeToBlack?: boolean, dialogType?: CS.Barotrauma.ConversationAction.DialogTypes, continueConversation?: boolean, disableCloseButton?: boolean)
function CS.Barotrauma.ConversationAction.CreateDialog(text, speaker, options, closingOptions, eventSprite, actionId, fadeToBlack, dialogType, continueConversation, disableCloseButton) end

---@private
---@param buttons fun(): CS.Barotrauma.GUIButton
---@param selectedButton CS.Barotrauma.GUIButton
---@overload fun(buttons: (fun(): CS.Barotrauma.GUIButton), isSelectedButton: (fun(arg: CS.Barotrauma.GUIButton): boolean))
function CS.Barotrauma.ConversationAction.DisableButtons(buttons, selectedButton) end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ConversationAction.GetDisplayText() end

---@return integer[]
function CS.Barotrauma.ConversationAction.GetEndingOptions() end

---@private
---@param dialogTypes CS.Barotrauma.ConversationAction.DialogTypes
---@return CS.System.Tuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Point>
function CS.Barotrauma.ConversationAction.GetSizes(dialogTypes) end

---@return fun(): CS.Barotrauma.EventAction
function CS.Barotrauma.ConversationAction.GetSubActions() end

---@private
---@param _ fun(): CS.Barotrauma.Entity
---@param duration number
---@return boolean
function CS.Barotrauma.ConversationAction.IsBlockedByAnotherConversation(_, duration) end

--- Does the character currently have a conversation prompt open? Only applies to player-controlled characters.
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.ConversationAction.IsConversationOpenFor(character) end

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.ConversationAction.IsFinished(goTo) end

---@private
---@param e CS.Barotrauma.Entity
---@param requirePlayerControlled? boolean
---@return boolean
function CS.Barotrauma.ConversationAction.IsValidTarget(e, requirePlayerControlled) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.ConversationAction.Reset(shouldEndConversations) end

---@private
function CS.Barotrauma.ConversationAction.ResetSpeaker() end

--- Retriggers the conversation after the specified delay.
---@param delay number
function CS.Barotrauma.ConversationAction.RetriggerAfter(delay) end

---@param actionId integer
---@param option integer
---@param isClosingOption boolean
function CS.Barotrauma.ConversationAction.SelectOption(actionId, option, isClosingOption) end

---@private
---@param actionId integer
function CS.Barotrauma.ConversationAction.SendIgnore(actionId) end

---@private
---@param actionId integer
---@param selectedOption integer
function CS.Barotrauma.ConversationAction.SendResponse(actionId, selectedOption) end

---@param goTo string
---@return boolean
function CS.Barotrauma.ConversationAction.SetGoToTarget(goTo) end

---@private
---@param requireTarget boolean
---@return boolean
function CS.Barotrauma.ConversationAction.ShouldInterrupt(requireTarget) end

---@private
---@param speaker CS.Barotrauma.Character
---@param targetCharacter CS.Barotrauma.Character
function CS.Barotrauma.ConversationAction.ShowDialog(speaker, targetCharacter) end

---@private
---@param speaker CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.ConversationAction.SpeakerHasBlockingConversationActive(speaker) end

---@return string
function CS.Barotrauma.ConversationAction.ToDebugString() end

---@private
---@param speaker CS.Barotrauma.Character
---@param targetCharacter CS.Barotrauma.Character
function CS.Barotrauma.ConversationAction.TryStartConversation(speaker, targetCharacter) end

---@param deltaTime number
function CS.Barotrauma.ConversationAction.Update(deltaTime) end

---@enum CS.Barotrauma.ConversationAction.DialogTypes
CS.Barotrauma.ConversationAction.DialogTypes = {
    Regular = 0,
    Small = 1,
    Mission = 2,
}

---@class CS.Barotrauma.ConversationAction.OptionActionGroup: CS.Barotrauma.EventAction.SubactionGroup
---@field EndConversation boolean
---@field ForceSay boolean
---@field ForceSayEvenIfCantSpeak boolean
---@field ForceSayInRadio boolean
---@field ForceSayOnlyShowToOthers boolean
---@field ForceSayOptions CS.Barotrauma.ForceSayOptions
---@field ForceSayRemoveQuotes boolean
---@field ForceSayRemoveSquareBrackets boolean
---@field ForceSayText string
---@field Text string
---@overload fun(scriptedEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.ConversationAction.OptionActionGroup
CS.Barotrauma.ConversationAction.OptionActionGroup = {}

---@class CS.Barotrauma.CoreEntityPrefab: CS.Barotrauma.MapEntityPrefab
---@field Aliases fun(): string
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field Category CS.Barotrauma.MapEntityCategory
---@field GapPrefab CS.Barotrauma.CoreEntityPrefab
---@field HullPrefab CS.Barotrauma.CoreEntityPrefab
---@field Name CS.Barotrauma.LocalizedString
---@field OriginalName string
---@field SpawnPointPrefab CS.Barotrauma.CoreEntityPrefab
---@field Sprite CS.Barotrauma.Sprite
---@field Tags fun(): CS.Barotrauma.Identifier
---@field WayPointPrefab CS.Barotrauma.CoreEntityPrefab
---@field private constructor CS.System.Reflection.ConstructorInfo
---@field Prefabs fun(): CS.Barotrauma.CoreEntityPrefab
---@overload fun(identifier: CS.Barotrauma.Identifier, constructor: CS.System.Reflection.ConstructorInfo, resizeHorizontal?: boolean, resizeVertical?: boolean, linkable?: boolean, allowedLinks: (fun(): CS.Barotrauma.Identifier), aliases: (fun(): string)): CS.Barotrauma.CoreEntityPrefab
CS.Barotrauma.CoreEntityPrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CoreEntityPrefab.CreateInstance(rect) end

function CS.Barotrauma.CoreEntityPrefab.Dispose() end

function CS.Barotrauma.CoreEntityPrefab.InitCorePrefabs() end

---@class CS.Barotrauma.CorePackage: CS.Barotrauma.ContentPackage
---@overload fun(doc: CS.System.Xml.Linq.XDocument, path: string): CS.Barotrauma.CorePackage
CS.Barotrauma.CorePackage = {}

---@class CS.Barotrauma.CoroutineHandle
---@field AbortRequested boolean
---@field Coroutine CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.CoroutineStatus>
---@field Exception CS.System.Exception
---@field Name string
---@overload fun(coroutine: CS.System.Collections.Generic.IEnumerator<CS.Barotrauma.CoroutineStatus>, name?: string): CS.Barotrauma.CoroutineHandle
CS.Barotrauma.CoroutineHandle = {}

---@class CS.Barotrauma.CoroutineStatus
---@field Failure CS.Barotrauma.CoroutineStatus
---@field Running CS.Barotrauma.CoroutineStatus
---@field Success CS.Barotrauma.CoroutineStatus
CS.Barotrauma.CoroutineStatus = {}

---@param deltaTime number
---@return boolean
function CS.Barotrauma.CoroutineStatus.CheckFinished(deltaTime) end

---@param handle CS.Barotrauma.CoroutineHandle
---@return boolean
function CS.Barotrauma.CoroutineStatus.EndsCoroutine(handle) end

---@class CS.Barotrauma.CorpsePrefab: CS.Barotrauma.HumanPrefab
---@field MaxMoney integer
---@field MinMoney integer
---@field SpawnPosition CS.Barotrauma.Level.PositionType
---@field Prefabs fun(): CS.Barotrauma.CorpsePrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.CorpsesFile): CS.Barotrauma.CorpsePrefab
CS.Barotrauma.CorpsePrefab = {}

function CS.Barotrauma.CorpsePrefab.Dispose() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.CorpsePrefab
function CS.Barotrauma.CorpsePrefab.Get(identifier) end

---@param sync? CS.Barotrauma.Rand.RandSync
---@return CS.Barotrauma.CorpsePrefab
function CS.Barotrauma.CorpsePrefab.Random(sync) end

---@class CS.Barotrauma.CorpsesFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.CorpsePrefab>
---@field protected Prefabs fun(): CS.Barotrauma.CorpsePrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.CorpsesFile
CS.Barotrauma.CorpsesFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.CorpsePrefab
function CS.Barotrauma.CorpsesFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CorpsesFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.CorpsesFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.CrashInfoScreen: CS.Barotrauma.Screen
---@field private blamedMod CS.Barotrauma.Option<CS.Barotrauma.ContentPackage>
---@field private blamedModDisabled boolean
---@field private crashDataBox CS.Barotrauma.GUITextBox
---@field private crashDataList CS.Barotrauma.GUIListBox
---@field private crashLogPath string
---@field private disableCpButton CS.Barotrauma.GUIButton
---@field private loadedThumbnail CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail
---@field private loadedThumbnailLocal CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private modImageContainer CS.Barotrauma.GUIFrame
---@field private modList CS.Barotrauma.GUIListBox
---@field private modNameText CS.Barotrauma.GUITextBlock
---@field private modVersionText CS.Barotrauma.GUITextBlock
---@field private openRepositoryBtn CS.Barotrauma.GUIButton
---@field private openWorkshopBtn CS.Barotrauma.GUIButton
---@field private repoUrl string
---@field private reportToModAuthorBtn CS.Barotrauma.GUIButton
---@field private updateCount integer
---@field private BaroIssueTrackerUrl string
---@field CrashDataPath string
---@field private GrayColor CS.Microsoft.Xna.Framework.Vector3
---@field private StreamWorkshopUrlFormat string
---@overload fun(): CS.Barotrauma.CrashInfoScreen
CS.Barotrauma.CrashInfoScreen = {}

---@private
---@param thumbnailContainer CS.Barotrauma.GUIFrame
---@param textureGetter fun(): CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@param throbberEnabled fun(): boolean
---@param grayScaleEnabled fun(): boolean
function CS.Barotrauma.CrashInfoScreen.CreateAsyncThumbnailComponent(thumbnailContainer, textureGetter, throbberEnabled, grayScaleEnabled) end

function CS.Barotrauma.CrashInfoScreen.Deselect() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CrashInfoScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
---@param url string
function CS.Barotrauma.CrashInfoScreen.OpenUrl(url) end

---@private
---@param textBox CS.Barotrauma.GUITextBox
---@param container CS.Barotrauma.GUIListBox
function CS.Barotrauma.CrashInfoScreen.ResizeTextBoxToFit(textBox, container) end

function CS.Barotrauma.CrashInfoScreen.Select() end

---@private
---@param container CS.Barotrauma.GUIFrame
---@param path string
function CS.Barotrauma.CrashInfoScreen.SetLocalThumbnail(container, path) end

---@private
---@param container CS.Barotrauma.GUIFrame
---@param workshopId CS.Barotrauma.SteamWorkshopId
function CS.Barotrauma.CrashInfoScreen.SetWorkshopThumbnail(container, workshopId) end

---@return boolean
function CS.Barotrauma.CrashInfoScreen.ShouldShowCrashScreen() end

---@private
---@param container CS.Barotrauma.GUIFrame
function CS.Barotrauma.CrashInfoScreen.ShowDefaultThumbnail(container) end

---@param deltaTime number
function CS.Barotrauma.CrashInfoScreen.Update(deltaTime) end

---@class CS.Barotrauma.CreatureMetrics
---@field Encountered fun(): CS.Barotrauma.Identifier
---@field IsInitialized boolean
---@field Killed fun(): CS.Barotrauma.Identifier
--- Resets every round.
---@field RecentlyEncountered fun(): CS.Barotrauma.Identifier
---@field UnlockAll boolean
---@field Unlocked fun(): CS.Barotrauma.Identifier
---@field private path string
---@field private vanillaCharacters fun(): CS.Barotrauma.CharacterFile
CS.Barotrauma.CreatureMetrics = {}

---@param species CS.Barotrauma.Identifier
function CS.Barotrauma.CreatureMetrics.AddEncounter(species) end

function CS.Barotrauma.CreatureMetrics.Init() end

---@private
function CS.Barotrauma.CreatureMetrics.Load() end

---@param species CS.Barotrauma.Identifier
function CS.Barotrauma.CreatureMetrics.RecordKill(species) end

function CS.Barotrauma.CreatureMetrics.Save() end

---@private
function CS.Barotrauma.CreatureMetrics.SyncSets() end

---@param species CS.Barotrauma.Identifier
function CS.Barotrauma.CreatureMetrics.UnlockInEditor(species) end

---@class CS.Barotrauma.CreditsPlayer: CS.Barotrauma.GUIComponent
---@field AllowMouseWheelScroll boolean
---@field Finished boolean
---@field Scroll number
---@field ScrollBarEnabled boolean
---@field AutoRestart boolean
---@field CloseButton CS.Barotrauma.GUIButton
---@field private configElement CS.Barotrauma.ContentXElement
---@field private listBox CS.Barotrauma.GUIListBox
---@field private scrollSpeed number
---@overload fun(rectT: CS.Barotrauma.RectTransform, configFile: string): CS.Barotrauma.CreditsPlayer
CS.Barotrauma.CreditsPlayer = {}

---@private
function CS.Barotrauma.CreditsPlayer.Load() end

function CS.Barotrauma.CreditsPlayer.Restart() end

---@protected
---@param deltaTime number
function CS.Barotrauma.CreditsPlayer.Update(deltaTime) end

--- Responsible for keeping track of the characters in the player crew, saving and loading their orders, managing the crew list UI
---@class CS.Barotrauma.CrewManager
---@field ActiveOrders CS.Barotrauma.CrewManager.ActiveOrder[]
---@field CanIssueOrders boolean
--- Present only in single player games. In multiplayer. The chatbox is found from GameSession.Client.
---@field ChatBox CS.Barotrauma.ChatBox
---@field HasBots boolean
---@field IsCommandInterfaceOpen boolean
--- This property stores the preference in settings. Don't use for automatic logic. Use AutoHideCrewList(), and ResetCrewList().
---@field IsCrewMenuOpen boolean
---@field IsSinglePlayer boolean
---@field ReportButtonFrame CS.Barotrauma.GUIComponent
---@field private WasCommandInterfaceDisabledThisUpdate boolean
---@field private dismissedOrderPrefab CS.Barotrauma.OrderPrefab
---@field ActiveReadyCheck CS.Barotrauma.ReadyCheck
---@field AllowCharacterSwitch boolean
---@field DragOrder boolean
---@field DraggedOrderPrefab CS.Barotrauma.OrderPrefab
---@field OrderOptionButtons CS.Barotrauma.GUIButton[]
---@field private _isCrewMenuOpen boolean
---@field private assignmentNodeSize CS.Microsoft.Xna.Framework.Point
---@field private availableCategories CS.Barotrauma.OrderCategory[]
---@field private background CS.Barotrauma.GUIImage
---@field private cancelIcon CS.Barotrauma.Sprite
---@field private centerNode CS.Barotrauma.GUIButton
---@field private centerNodeMargin number
---@field private centerNodeSize CS.Microsoft.Xna.Framework.Point
---@field private characterContext CS.Barotrauma.Character
---@field private characterInfos CS.Barotrauma.CharacterInfo[]
---@field private characters CS.Barotrauma.Character[]
---@field private clicklessSelectionActive boolean
---@field private commandFrame CS.Barotrauma.GUIFrame
---@field private contextualOrders CS.Barotrauma.Order[]
---@field private conversationLineTimer number
---@field private conversationTimer number
---@field private crewArea CS.Barotrauma.GUILayoutGroup
---@field private crewList CS.Barotrauma.GUIListBox
---@field private crewListEntrySize CS.Microsoft.Xna.Framework.Point
---@field private crewListOpenState number
---@field private dragOrderTreshold number
---@field private dragPoint CS.Microsoft.Xna.Framework.Vector2
---@field private dropOrder boolean
---@field private expandNode CS.Barotrauma.GUIButton
---@field private expandNodeHotkey CS.Microsoft.Xna.Framework.Input.Keys
---@field private extraOptionCharacters CS.Barotrauma.Character[]
---@field private extraOptionNodes CS.Barotrauma.GUIComponent[]
---@field private framesToSkip integer
---@field private guiFrame CS.Barotrauma.GUIFrame
---@field private historyNodes fun(): CS.Barotrauma.GUIButton
---@field private hullContext CS.Barotrauma.Hull
---@field private isContextual boolean
---@field private isOpeningClick boolean
---@field private isSelectionHighlighted boolean
---@field private itemContext CS.Barotrauma.Item
---@field private jobIndicatorBackground CS.Barotrauma.Sprite
---@field private nodeConnectors CS.Barotrauma.GUICustomComponent
---@field private nodeDistance integer
---@field private nodeSize CS.Microsoft.Xna.Framework.Point
---@field private optionNodeMargin number
---@field private optionNodes CS.Barotrauma.CrewManager.OptionNode[]
---@field private pendingConversationLines CS.System.ValueTuple<CS.Barotrauma.Character, string>[]
---@field private prevUIScale number
---@field private previousOrderArrow CS.Barotrauma.Sprite
---@field private reserveBench CS.Barotrauma.CharacterInfo[]
---@field private returnNode CS.Barotrauma.GUIButton
---@field private returnNodeHotkey CS.Microsoft.Xna.Framework.Input.Keys
---@field private returnNodeMargin number
---@field private returnNodeSize CS.Microsoft.Xna.Framework.Point
---@field private screenResolution CS.Microsoft.Xna.Framework.Point
---@field private selectedNode CS.Barotrauma.GUIButton
---@field private selectionTime number
---@field private shorcutCenterNodeOffset CS.Microsoft.Xna.Framework.Point
---@field private shortcutCenterNode CS.Barotrauma.GUIFrame
---@field private shortcutCenterNodeMargin number
---@field private shortcutCenterNodeSize CS.Microsoft.Xna.Framework.Point
---@field private shortcutNodeMargin number
---@field private shortcutNodeSize CS.Microsoft.Xna.Framework.Point
---@field private shortcutNodes CS.Barotrauma.GUIComponent[]
---@field private targetFrame CS.Barotrauma.GUIFrame
---@field private timeSelected number
---@field private traitorButtons CS.Barotrauma.GUITickBox[]
---@field private wallContext CS.Barotrauma.WallSection
---@field private welcomeMessageNPC CS.Barotrauma.Character
---@field private CommandNodeAnimDuration number
---@field private ConversationIntervalMax number
---@field private ConversationIntervalMin number
---@field private ConversationIntervalMultiplierMultiplayer number
---@field MaxCrewSize integer
---@field PreferCrewMenuOpen boolean
---@field private maxShortcutNodeCount integer
--- node.Color = node.HighlightColor * nodeColorMultiplier
---@field private nodeColorMultiplier number
---@field private returnNodeDistanceModifier number
---@overload fun(isSinglePlayer: boolean): CS.Barotrauma.CrewManager
---@overload fun(element: CS.System.Xml.Linq.XElement, isSinglePlayer: boolean): CS.Barotrauma.CrewManager
CS.Barotrauma.CrewManager = {}

---@param character CS.Barotrauma.Character
---@param changeItemTeams? boolean
---@param createNetworkEvent? boolean
function CS.Barotrauma.CrewManager.AddCharacter(character, changeItemTeams, createNetworkEvent) end

---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.AddCharacterInfo(characterInfo) end

--- Add character to the list without actually adding it to the crew
---@param character CS.Barotrauma.Character
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.AddCharacterToCrewList(character) end

---@param conversationLines CS.System.ValueTuple<CS.Barotrauma.Character, string>[]
function CS.Barotrauma.CrewManager.AddConversation(conversationLines) end

--- Displays the specified order in the crew UI next to the character.
---@param character CS.Barotrauma.Character
---@param order CS.Barotrauma.Order
function CS.Barotrauma.CrewManager.AddCurrentOrderIcon(character, order) end

---@private
---@param character CS.Barotrauma.Character
---@param oldCharacterComponent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.AddOldPreviousOrderIcons(character, oldCharacterComponent) end

---@param order CS.Barotrauma.Order
---@param fadeOutTime number | nil
---@return boolean
function CS.Barotrauma.CrewManager.AddOrder(order, fadeOutTime) end

---@private
---@param character CS.Barotrauma.Character
---@param characterComponent CS.Barotrauma.GUIComponent
---@param orderInfo CS.Barotrauma.Order
function CS.Barotrauma.CrewManager.AddPreviousOrderIcon(character, characterComponent, orderInfo) end

--- Adds the message to the single player chatbox.
---@param message CS.Barotrauma.Networking.ChatMessage
---@overload fun(senderName: CS.Barotrauma.LocalizedString, text: CS.Barotrauma.LocalizedString, messageType: CS.Barotrauma.Networking.ChatMessageType, sender: CS.Barotrauma.Entity)
---@overload fun(senderName: string, text: string, messageType: CS.Barotrauma.Networking.ChatMessageType, sender: CS.Barotrauma.Entity)
function CS.Barotrauma.CrewManager.AddSinglePlayerChatMessage(message) end

function CS.Barotrauma.CrewManager.AddToGUIUpdateList() end

--- Updates an item (ie. its wifi and ID card components) to the given team.
---@param item CS.Barotrauma.Item
---@param teamID CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.CrewManager.ApplyTeamChangeToItem(item, teamID) end

function CS.Barotrauma.CrewManager.AutoHideCrewList() end

---@private
---@return boolean
function CS.Barotrauma.CrewManager.CanCharacterBeHeard() end

---@private
---@param node CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.CrewManager.CanOpenManualAssignment(node) end

---@private
---@param node CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.CrewManager.CanOpenManualAssignmentMinimapOrder(node) end

--- Changes the team of all the items in the character's inventory to the character's current team. Thus, callers must change the character's team before calling this.
---@param character CS.Barotrauma.Character
---@param sub CS.Barotrauma.Submarine
---@param allowStealing boolean
function CS.Barotrauma.CrewManager.ChangeItemTeam(character, sub, allowStealing) end

--- Sets which character is selected in the crew UI (highlight effect etc)
---@param component CS.Barotrauma.GUIComponent
---@param selection any
---@return boolean
function CS.Barotrauma.CrewManager.CharacterClicked(component, selection) end

function CS.Barotrauma.CrewManager.ClearCharacterInfos() end

function CS.Barotrauma.CrewManager.ClearCurrentOrders() end

---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.CrewManager.ClientReadActiveOrders(inc) end

---@private
---@param order CS.Barotrauma.Order
---@param character CS.Barotrauma.Character
---@param offset CS.Microsoft.Xna.Framework.Point
---@param hotkey integer
---@param nameLabelScale? number
function CS.Barotrauma.CrewManager.CreateAssignmentNode(order, character, offset, hotkey, nameLabelScale) end

---@private
---@param node CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.CrewManager.CreateAssignmentNodes(node) end

---@private
---@param parent CS.Barotrauma.RectTransform
---@param tooltip CS.Barotrauma.LocalizedString
function CS.Barotrauma.CrewManager.CreateBlockIcon(parent, tooltip) end

---@private
---@param entityContext CS.Barotrauma.Entity
---@param forceContextual? boolean
function CS.Barotrauma.CrewManager.CreateCommandUI(entityContext, forceContextual) end

--- Create order nodes based on the item context
---@private
function CS.Barotrauma.CrewManager.CreateContextualOrderNodes() end

---@private
---@param parent CS.Barotrauma.RectTransform
---@param hotkey integer
---@param enlargeIcon? boolean
function CS.Barotrauma.CrewManager.CreateHotkeyIcon(parent, hotkey, enlargeIcon) end

---@private
---@param order CS.Barotrauma.Order
---@param submarine CS.Barotrauma.Submarine
---@param matchingItems CS.Barotrauma.Item[]
function CS.Barotrauma.CrewManager.CreateMinimapNodes(order, submarine, matchingItems) end

---@private
function CS.Barotrauma.CrewManager.CreateNodeConnectors() end

---@private
---@param parent CS.Barotrauma.RectTransform
---@param style string
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param tooltip CS.Barotrauma.LocalizedString
---@overload fun(relativeSize: CS.Microsoft.Xna.Framework.Vector2, parent: CS.Barotrauma.RectTransform, sprite: CS.Barotrauma.Sprite, color: CS.Microsoft.Xna.Framework.Color, tooltip: CS.Barotrauma.LocalizedString): CS.Barotrauma.GUIImage
---@overload fun(absoluteSize: CS.Microsoft.Xna.Framework.Point, parent: CS.Barotrauma.RectTransform, sprite: CS.Barotrauma.Sprite, color: CS.Microsoft.Xna.Framework.Color, tooltip: CS.Barotrauma.LocalizedString): CS.Barotrauma.GUIImage
function CS.Barotrauma.CrewManager.CreateNodeIcon(parent, style, color, tooltip) end

---@private
---@param userData any
---@return boolean
function CS.Barotrauma.CrewManager.CreateNodes(userData) end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
---@param objective CS.Barotrauma.AIObjective
---@overload fun(characterComponent: CS.Barotrauma.GUIComponent, sprite: CS.Barotrauma.Sprite, tooltip: CS.Barotrauma.LocalizedString)
---@overload fun(character: CS.Barotrauma.Character, identifier: CS.Barotrauma.Identifier, option: CS.Barotrauma.Identifier, targetEntity: CS.Barotrauma.Entity)
function CS.Barotrauma.CrewManager.CreateObjectiveIcon(characterComponent, objective) end

---@private
---@param orderPrefab CS.Barotrauma.OrderPrefab
---@param targetHull CS.Barotrauma.Hull
---@return boolean
function CS.Barotrauma.CrewManager.CreateOrder(orderPrefab, targetHull) end

---@private
---@param category CS.Barotrauma.OrderCategory
---@param offset CS.Microsoft.Xna.Framework.Point
---@param hotkey integer
function CS.Barotrauma.CrewManager.CreateOrderCategoryNode(category, offset, hotkey) end

---@private
function CS.Barotrauma.CrewManager.CreateOrderCategoryNodes() end

---@private
---@param size CS.Microsoft.Xna.Framework.Point
---@param parent CS.Barotrauma.RectTransform
---@param offset CS.Microsoft.Xna.Framework.Point
---@param order CS.Barotrauma.Order
---@param hotkey integer
---@param disableNode? boolean
---@param isMissingTargets? boolean
---@param checkIfOrderCanBeHeard? boolean
---@return CS.Barotrauma.GUIButton
function CS.Barotrauma.CrewManager.CreateOrderNode(size, parent, offset, order, hotkey, disableNode, isMissingTargets, checkIfOrderCanBeHeard) end

---@private
---@param orderCategory CS.Barotrauma.OrderCategory
function CS.Barotrauma.CrewManager.CreateOrderNodes(orderCategory) end

---@private
---@param size CS.Microsoft.Xna.Framework.Point
---@param parent CS.Barotrauma.RectTransform
---@param offset CS.Microsoft.Xna.Framework.Point
---@param order CS.Barotrauma.Order
---@param hotkey integer
---@return CS.Barotrauma.GUIButton
function CS.Barotrauma.CrewManager.CreateOrderOptionNode(size, parent, offset, order, hotkey) end

---@private
---@param order CS.Barotrauma.Order
---@param targetItem CS.Barotrauma.Item
function CS.Barotrauma.CrewManager.CreateOrderOptionNodes(order, targetItem) end

---@private
---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.LocalizedString
---@overload fun(orderPrefab: CS.Barotrauma.OrderPrefab, option: CS.Barotrauma.Identifier, targetEntity: CS.Barotrauma.Entity): CS.Barotrauma.LocalizedString
function CS.Barotrauma.CrewManager.CreateOrderTooltip(order) end

---@private
function CS.Barotrauma.CrewManager.CreateRandomConversation() end

---@param crewManager CS.Barotrauma.CrewManager
---@param parent CS.Barotrauma.GUIComponent
---@param reports fun(): CS.Barotrauma.OrderPrefab
---@param isHorizontal boolean
function CS.Barotrauma.CrewManager.CreateReportButtons(crewManager, parent, reports, isHorizontal) end

---@private
function CS.Barotrauma.CrewManager.CreateReturnNodeHotkey() end

---@private
function CS.Barotrauma.CrewManager.CreateShortcutNodes() end

--- Closes the command UI and keeps it from opening for one frame.
function CS.Barotrauma.CrewManager.DisableCommandUI() end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.DisableOrderHighlight(characterComponent) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.CrewManager.DrawMiniMapOverlay(spriteBatch, container) end

---@private
---@param startNodePos CS.Microsoft.Xna.Framework.Vector2
---@param startNodeMargin number
---@param endNode CS.Barotrauma.GUIComponent
---@param endNodeMargin number
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param widthMultiplier? number
function CS.Barotrauma.CrewManager.DrawNodeConnector(startNodePos, startNodeMargin, endNode, endNodeMargin, spriteBatch, widthMultiplier) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param container CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.DrawNodeConnectors(spriteBatch, container) end

---@private
---@param node CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.CrewManager.ExpandAssignmentNodes(node, userData) end

---@private
---@return CS.Barotrauma.Entity
function CS.Barotrauma.CrewManager.FindEntityContext() end

---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.FireCharacter(characterInfo) end

---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CrewManager.GetActiveCrewArea() end

---@private
---@param characters integer
---@param firstRing? boolean
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.CrewManager.GetAssignmentNodeOffsets(characters, firstRing) end

---@private
---@return CS.Barotrauma.OrderCategory[]
function CS.Barotrauma.CrewManager.GetAvailableCategories() end

---@private
---@param startPoint CS.Microsoft.Xna.Framework.Vector2
---@param endPoint CS.Microsoft.Xna.Framework.Vector2
---@param flipY? boolean
---@param flipX? boolean
---@return number
function CS.Barotrauma.CrewManager.GetBearing(startPoint, endPoint, flipY, flipX) end

---@private
---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.Character
---@overload fun(order: CS.Barotrauma.Order, controlledCharacter: CS.Barotrauma.Character, characters: (fun(): CS.Barotrauma.Character), includeSelf?: boolean): CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.GetCharacterForQuickAssignment(order) end

--- NOTE: When called from client code, this method will include players, but NOT when called from server code. CrewManager is used for dealing with things relevant to AI characters, like hiring, firing, renaming, and the reserve bench. In single player/client code, player CharacterInfos are still stored in it but only for displaying crew listings in the GUI correctly. Use GetSessionCrewCharacters to get all the characters regardless if they're player or AI controlled.
---@param includeReserveBench? boolean
---@return fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.GetCharacterInfos(includeReserveBench) end

--- Note: this is only works client-side. TODO: make it work server-side too?
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.GetCharacters() end

---@private
---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.Character[]
function CS.Barotrauma.CrewManager.GetCharactersForManualAssignment(order) end

---@param order CS.Barotrauma.Order
---@param characters fun(): CS.Barotrauma.Character
---@param controlledCharacter CS.Barotrauma.Character
---@param includeSelf boolean
---@param extraCharacters fun(): CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.GetCharactersSortedForOrder(order, characters, controlledCharacter, includeSelf, extraCharacters) end

---@private
---@param nodes integer
---@return integer
function CS.Barotrauma.CrewManager.GetCircumferencePointCount(nodes) end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIListBox
function CS.Barotrauma.CrewManager.GetCurrentOrderIconList(characterComponent) end

---@private
---@param nodeCount integer
---@return number
function CS.Barotrauma.CrewManager.GetFirstNodeAngle(nodeCount) end

---@private
---@param character CS.Barotrauma.Character
---@param order CS.Barotrauma.Order
---@return integer
function CS.Barotrauma.CrewManager.GetManualOrderPriority(character, order) end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.GetObjectiveIconParent(characterComponent) end

---@private
---@param objective CS.Barotrauma.AIObjective
---@return CS.Barotrauma.LocalizedString
---@overload fun(identifier: CS.Barotrauma.Identifier, option: CS.Barotrauma.Identifier, targetEntity: CS.Barotrauma.Entity): CS.Barotrauma.LocalizedString
function CS.Barotrauma.CrewManager.GetObjectiveIconTooltip(objective) end

---@private
---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.CrewManager.GetOrderIconSprite(order) end

---@private
---@param order CS.Barotrauma.Order
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CrewManager.GetOrderNameBasedOnContextuality(order) end

---@private
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.GetOrderableFriendlyNPCs() end

--- Returns the potential crew spawnpositions for the crew in the loaded outpost
---@param team CS.Barotrauma.CharacterTeamType
---@return fun(): CS.Barotrauma.WayPoint
function CS.Barotrauma.CrewManager.GetOutpostSpawnpoints(team) end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.CrewManager.GetPreviousOrderIconGroup(characterComponent) end

---@return fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.GetReserveBenchInfos() end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
---@return CS.Barotrauma.GUIComponent
---@overload fun(character: CS.Barotrauma.Character): CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.GetSoundIconParent(characterComponent) end

---@private
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.CrewManager.GetTargetSubmarine() end

---@private
function CS.Barotrauma.CrewManager.HideMinimap() end

---@private
function CS.Barotrauma.CrewManager.InitProjectSpecific() end

function CS.Barotrauma.CrewManager.InitRound() end

function CS.Barotrauma.CrewManager.InitSinglePlayerRound() end

---@param character CS.Barotrauma.Character
---@param mainSubWaypoint CS.Barotrauma.WayPoint
---@param spawnWaypoint CS.Barotrauma.WayPoint
---@param randSync? CS.Barotrauma.Rand.RandSync
---@param createNetworkEvent? boolean
function CS.Barotrauma.CrewManager.InitializeCharacter(character, mainSubWaypoint, spawnWaypoint, randSync, createNetworkEvent) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.CrewManager.IsFired(character) end

---@private
---@param order CS.Barotrauma.Order
---@return boolean
---@overload fun(order: CS.Barotrauma.OrderPrefab): boolean
function CS.Barotrauma.CrewManager.IsOrderAvailable(order) end

---@param killedCharacter CS.Barotrauma.Character
---@param resetCrewListIndex? boolean
function CS.Barotrauma.CrewManager.KillCharacter(killedCharacter, resetCrewListIndex) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.CrewManager.KillCharacterAnim(component) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CrewManager.LoadCharacterElements(element) end

--- Restores the crew-wide orders (e.g. ignore orders) after loading a campaign save. There's no corresponding save method, since the ignored status is saved on the entities themselves (OrderedToBeIgnored, OrderedToBeIgnored). Character-specific orders are saved and loaded separately in SaveOrderData.
---@param legacyElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.CrewManager.LoadCrewWideOrders(legacyElement) end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.CrewManager.LoadLegacyCrewWideOrders(element) end

---@private
---@param node CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.CrewManager.NavigateBackward(node, userData) end

---@private
---@param node CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.CrewManager.NavigateForward(node, userData) end

---@private
---@param crewList CS.Barotrauma.GUIListBox
---@param draggedElementData any
function CS.Barotrauma.CrewManager.OnCrewListRearranged(crewList, draggedElementData) end

---@private
---@param orderList CS.Barotrauma.GUIListBox
---@param userData any
function CS.Barotrauma.CrewManager.OnOrdersRearranged(orderList, userData) end

---@param entityContext CS.Barotrauma.Entity
---@param forceContextual? boolean
function CS.Barotrauma.CrewManager.OpenCommandUI(entityContext, forceContextual) end

--- Remove the character from the crew (and crew menus).
---@param character CS.Barotrauma.Character
---@param removeInfo? boolean
---@param resetCrewListIndex? boolean
---@param changeItemTeams? boolean
---@param createNetworkEvent? boolean
function CS.Barotrauma.CrewManager.RemoveCharacter(character, removeInfo, resetCrewListIndex, changeItemTeams, createNetworkEvent) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.RemoveCharacterFromCrewList(character) end

--- Remove info of a selected character. The character will not be visible in any menus or the round summary.
---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.RemoveCharacterInfo(characterInfo) end

---@private
function CS.Barotrauma.CrewManager.RemoveExtraOptionNodes() end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.RemoveLastOrderIcon(characterComponent) end

---@private
---@param iconGroup CS.Barotrauma.GUILayoutGroup
---@return boolean
function CS.Barotrauma.CrewManager.RemoveLastPreviousOrderIcon(iconGroup) end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.RemoveObjectiveIcon(characterComponent) end

---@private
function CS.Barotrauma.CrewManager.RemoveOptionNodes() end

---@param characterInfo CS.Barotrauma.CharacterInfo
---@param newName string
function CS.Barotrauma.CrewManager.RenameCharacter(characterInfo, newName) end

---@private
---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.CrewManager.RenameCharacterProjSpecific(characterInfo) end

function CS.Barotrauma.CrewManager.Reset() end

---@private
---@param c CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.ResetCrewListIndex(c) end

function CS.Barotrauma.CrewManager.ResetCrewListOpenState() end

--- Recreate the ignore orders for loaded entities, so they're displayed and can be unignored.
---@private
function CS.Barotrauma.CrewManager.RestoreIgnoreOrders() end

---@param revivedCharacter CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.ReviveCharacter(revivedCharacter) end

--- Saves the current crew. Note that this is client-only code (only used in the single player campaign) - saving in multiplayer is handled in the server-side code of MultiPlayerCampaign.
---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.CrewManager.Save(parentElement) end

---@private
function CS.Barotrauma.CrewManager.ScaleCommandUI() end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.SelectCharacter(character) end

function CS.Barotrauma.CrewManager.SelectNextCharacter() end

function CS.Barotrauma.CrewManager.SelectPreviousCharacter() end

---@private
---@param node CS.Barotrauma.GUIButton
---@param resetAnchor? boolean
function CS.Barotrauma.CrewManager.SetCenterNode(node, resetAnchor) end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
function CS.Barotrauma.CrewManager.SetCharacterComponentTooltip(characterComponent) end

--- Sets the character's current order (if it's close enough to receive messages from orderGiver) and displays the order in the crew UI
---@param character CS.Barotrauma.Character
---@param order CS.Barotrauma.Order
---@param isNewOrder? boolean
function CS.Barotrauma.CrewManager.SetCharacterOrder(character, order, isNewOrder) end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.SetCharacterSpeaking(character) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param character CS.Barotrauma.Character
function CS.Barotrauma.CrewManager.SetCharacterTooltip(component, character) end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.CrewManager.SetClientSpeaking(client) end

---@private
---@param characterComponent CS.Barotrauma.GUIComponent
---@param orderIdentifier CS.Barotrauma.Identifier
---@param orderOption CS.Barotrauma.Identifier
---@overload fun(character: CS.Barotrauma.Character, orderIdentifier: CS.Barotrauma.Identifier, orderOption: CS.Barotrauma.Identifier)
function CS.Barotrauma.CrewManager.SetOrderHighlight(characterComponent, orderIdentifier, orderOption) end

---@param client CS.Barotrauma.Networking.Client
---@param muted boolean
---@param mutedLocally boolean
function CS.Barotrauma.CrewManager.SetPlayerVoiceIconState(client, muted, mutedLocally) end

---@private
---@param node CS.Barotrauma.GUIButton
---@param offset CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.CrewManager.SetReturnNode(node, offset) end

--- Order the crew list according to the characters' CrewListIndex
---@private
function CS.Barotrauma.CrewManager.SortCrewList() end

function CS.Barotrauma.CrewManager.ToggleCommandUI() end

---@private
---@param orderIdentifier string
---@param enabled boolean
---@overload fun(orderIdentifier: CS.Barotrauma.Identifier, enabled: boolean)
function CS.Barotrauma.CrewManager.ToggleReportButton(orderIdentifier, enabled) end

---@private
---@param amount integer
---@return integer
function CS.Barotrauma.CrewManager.TryAdjustIndex(amount) end

---@private
---@return boolean
---@return CS.Barotrauma.Hull
---@return CS.Barotrauma.WallSection
function CS.Barotrauma.CrewManager.TryGetBreachedHullAtHoveredWall() end

---@param deltaTime number
function CS.Barotrauma.CrewManager.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.CrewManager.UpdateConversations(deltaTime) end

--- Refresh the CrewListIndex of the characters based on their order in the crew list
---@private
function CS.Barotrauma.CrewManager.UpdateCrewListIndices() end

---@param updatedCrewManager CS.Barotrauma.CharacterInfo[]
---@return boolean
function CS.Barotrauma.CrewManager.UpdateCrewManagerIfNecessary(updatedCrewManager) end

---@private
function CS.Barotrauma.CrewManager.UpdateOrderDrag() end

---@private
---@param deltaTime number
function CS.Barotrauma.CrewManager.UpdateProjectSpecific(deltaTime) end

--- Enables/disables report buttons when needed
function CS.Barotrauma.CrewManager.UpdateReports() end

---@param updatedReserveBench fun(): CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.CrewManager.UpdateReserveBenchIfNeeded(updatedReserveBench) end

---@class CS.Barotrauma.CrewManager.ActiveOrder
---@field FadeOutTime number | nil
---@field Order CS.Barotrauma.Order
---@overload fun(order: CS.Barotrauma.Order, fadeOutTime: (number | nil)): CS.Barotrauma.CrewManager.ActiveOrder
CS.Barotrauma.CrewManager.ActiveOrder = {}

---@class CS.Barotrauma.CrewManager.CharacterInfoComparer
---@overload fun(): CS.Barotrauma.CrewManager.CharacterInfoComparer
CS.Barotrauma.CrewManager.CharacterInfoComparer = {}

---@param x CS.Barotrauma.CharacterInfo
---@param y CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.CrewManager.CharacterInfoComparer.Equals(x, y) end

---@param obj CS.Barotrauma.CharacterInfo
---@return integer
function CS.Barotrauma.CrewManager.CharacterInfoComparer.GetHashCode(obj) end

---@class CS.Barotrauma.CrewManager.OptionNode
---@field Button CS.Barotrauma.GUIButton
---@field Keys CS.Microsoft.Xna.Framework.Input.Keys
---@overload fun(guiComponent: CS.Barotrauma.GUIButton, keys: CS.Microsoft.Xna.Framework.Input.Keys): CS.Barotrauma.CrewManager.OptionNode
CS.Barotrauma.CrewManager.OptionNode = {}

---@enum CS.Barotrauma.CursorState
CS.Barotrauma.CursorState = {
    Default = 0,
    Hand = 1,
    Move = 2,
    IBeam = 3,
    Dragging = 4,
    Waiting = 5,
    WaitingBackground = 6,
}

--- Defines a mission where the success and failure are determined solely by its state. Intended to be used alongside MissionStateAction.
---@class CS.Barotrauma.CustomMission: CS.Barotrauma.Mission
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field FailureState integer
---@field RequireDestinationReached boolean
---@field SuccessState integer
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.CustomMission
CS.Barotrauma.CustomMission = {}

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.CustomMission.DetermineCompleted(transitionType) end

---@class CS.Barotrauma.DamageModifier
---@field AfflictionIdentifiers string
---@field AfflictionTypes string
---@field ArmorSector CS.Microsoft.Xna.Framework.Vector2
---@field ArmorSectorInRadians CS.Microsoft.Xna.Framework.Vector2
---@field DamageMultiplier number
---@field DamageParticle string
---@field DamageSound string
---@field DeflectProjectiles boolean
---@field Name string
---@field ParsedAfflictionIdentifiers CS.Barotrauma.Identifier[]
---@field ParsedAfflictionTypes CS.Barotrauma.Identifier[]
---@field ProbabilityMultiplier number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field private parsedAfflictionIdentifiers CS.Barotrauma.Identifier[]
---@field private parsedAfflictionTypes CS.Barotrauma.Identifier[]
---@field private rawAfflictionIdentifierString string
---@field private rawAfflictionTypeString string
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string, checkErrors?: boolean): CS.Barotrauma.DamageModifier
CS.Barotrauma.DamageModifier = {}

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.DamageModifier.Deserialize(element) end

--- Returns true if the type or the identifier matches the defined types/identifiers.
---@param affliction CS.Barotrauma.Affliction
---@return boolean
---@overload fun(identifier: string, type: string): boolean
---@overload fun(identifier: CS.Barotrauma.Identifier, type: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.DamageModifier.MatchesAffliction(affliction) end

---@param identifier string
---@return boolean
---@overload fun(identifier: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.DamageModifier.MatchesAfflictionIdentifier(identifier) end

---@param type string
---@return boolean
---@overload fun(type: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.DamageModifier.MatchesAfflictionType(type) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.DamageModifier.Serialize(element) end

---@class CS.Barotrauma.DamageSound: CS.Barotrauma.SoundPrefab
---@field DamageRange CS.Microsoft.Xna.Framework.Vector2
---@field DamageType CS.Barotrauma.Identifier
---@field IgnoreMuffling boolean
---@field RequiredTag CS.Barotrauma.Identifier
---@field DamageSoundPrefabs fun(): CS.Barotrauma.DamageSound
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.SoundsFile): CS.Barotrauma.DamageSound
CS.Barotrauma.DamageSound = {}

---@class CS.Barotrauma.DeathPrompt
---@field private content CS.Barotrauma.GUIComponent
---@field private deathPromptFrame CS.Barotrauma.GUIFrame
---@field private newCharacterPanel CS.Barotrauma.GUIComponent
---@field private skillPanel CS.Barotrauma.GUIComponent
---@field private takeOverBotPanel CS.Barotrauma.GUIComponent
---@field private createPromptCoroutine CS.Barotrauma.CoroutineHandle
---@field private takeOverBotPanelFrame CS.Barotrauma.GUIComponent
---@overload fun(): CS.Barotrauma.DeathPrompt
CS.Barotrauma.DeathPrompt = {}

function CS.Barotrauma.DeathPrompt.AddToGUIUpdateList() end

function CS.Barotrauma.DeathPrompt.Close() end

function CS.Barotrauma.DeathPrompt.CloseBotPanel() end

---@param delay number
function CS.Barotrauma.DeathPrompt.Create(delay) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.DeathPrompt.CreateNewCharacterPanel(parent) end

---@private
function CS.Barotrauma.DeathPrompt.CreatePrompt() end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.DeathPrompt.CreateSkillPanel(parent, characterInfo) end

---@overload fun(parent: CS.Barotrauma.GUIComponent, deathPrompt: CS.Barotrauma.DeathPrompt): CS.Barotrauma.GUIComponent
function CS.Barotrauma.DeathPrompt.CreateTakeOverBotPanel() end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param guiCustomComponent CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.DeathPrompt.DrawBackground(spriteBatch, guiCustomComponent) end

---@private
---@return fun(): CS.Barotrauma.CharacterInfo
function CS.Barotrauma.DeathPrompt.GetAvailableBots() end

function CS.Barotrauma.DeathPrompt.UpdateBotList() end

---@class CS.Barotrauma.DebugConsole
---@field Commands CS.Barotrauma.DebugConsole.Command[]
---@field IsOpen boolean
---@field TextBox CS.Barotrauma.GUITextBox
---@field private BanDurationFormatHelp string
---@field CheatsEnabled boolean
---@field private ItemQualityNames string[]
---@field private MaxMessages integer
---@field MessageHandler CS.Barotrauma.NamedEvent<CS.Barotrauma.ColoredText>
---@field Messages CS.Barotrauma.ColoredText[]
---@field Paused boolean
---@field SavePath string
---@field private activeQuestionCallback fun(answer: string)
---@field private activeQuestionText CS.Barotrauma.GUITextBlock
---@field private chatManager CS.Barotrauma.ChatManager
---@field private commands CS.Barotrauma.DebugConsole.Command[]
---@field private currentAutoCompletedCommand string
---@field private currentAutoCompletedIndex integer
---@field private frame CS.Barotrauma.GUIFrame
---@field private isOpen boolean
---@field private listBox CS.Barotrauma.GUIListBox
---@field private loggedErrorIdentifiers fun(): string
---@field private maxLength integer
---@field private messagesPerFile integer
---@field private previousControlledCharacter CS.System.WeakReference<CS.Barotrauma.Character>
---@field private queuedMessages fun(): CS.Barotrauma.ColoredText
---@field private textBox CS.Barotrauma.GUITextBox
---@field private unsavedMessages CS.Barotrauma.ColoredText[]
CS.Barotrauma.DebugConsole = {}

---@package
---@param message string
---@param callingAssembly CS.System.Reflection.Assembly
---@return string
function CS.Barotrauma.DebugConsole.AddAssemblyInfoToMessage(message, callingAssembly) end

---@package
---@param message string
---@param contentPackage CS.Barotrauma.ContentPackage
---@return string
function CS.Barotrauma.DebugConsole.AddContentPackageInfoToMessage(message, contentPackage) end

---@private
---@param msg CS.Barotrauma.ColoredText
function CS.Barotrauma.DebugConsole.AddMessage(msg) end

--- Throws the error in debug builds. In non-debug builds, logs it instead. Use for handling non-critical errors that shouldn't go unnoticed in debug builds (like warnings might), but which don't break the game and thus doesn't have to open the console.
---@param error string
---@param contentPackage CS.Barotrauma.ContentPackage
function CS.Barotrauma.DebugConsole.AddSafeError(error, contentPackage) end

function CS.Barotrauma.DebugConsole.AddToGUIUpdateList() end

---@param warning string
---@param contentPackage CS.Barotrauma.ContentPackage
---@param pluginAssembly CS.System.Reflection.Assembly
function CS.Barotrauma.DebugConsole.AddWarning(warning, contentPackage, pluginAssembly) end

---@private
---@param names string
---@param onClientExecute fun(obj: string[])
function CS.Barotrauma.DebugConsole.AssignOnClientExecute(names, onClientExecute) end

---@private
---@param names string
---@param onExecute fun(obj: string[])
function CS.Barotrauma.DebugConsole.AssignOnExecute(names, onExecute) end

---@private
---@param names string
---@param relay boolean
function CS.Barotrauma.DebugConsole.AssignRelayToServer(names, relay) end

---@param command string
---@param increment? integer
---@return string
function CS.Barotrauma.DebugConsole.AutoComplete(command, increment) end

---@package
---@param contentPackage CS.Barotrauma.ContentPackage
---@return string
function CS.Barotrauma.DebugConsole.ContentPackageLogName(contentPackage) end

---@private
---@param errorMsg string
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.DebugConsole.CreateMessageBox(errorMsg) end

function CS.Barotrauma.DebugConsole.DeactivateCheats() end

function CS.Barotrauma.DebugConsole.DequeueMessages() end

--- Executes the specific command or commands
---@param inputtedCommands string
function CS.Barotrauma.DebugConsole.ExecuteCommand(inputtedCommands) end

---@param commandName string
---@return CS.Barotrauma.DebugConsole.Command
function CS.Barotrauma.DebugConsole.FindCommand(commandName) end

---@private
---@param args string[]
---@param ignoreRemotePlayers? boolean
---@param allowedRemotePlayer CS.Barotrauma.Networking.Client
---@param botsOnly? boolean
---@return CS.Barotrauma.Character
function CS.Barotrauma.DebugConsole.FindMatchingCharacter(args, ignoreRemotePlayers, allowedRemotePlayer, botsOnly) end

---@private
---@param args string[]
---@return fun(): CS.Barotrauma.Character
---@overload fun(speciesName: string): fun(): CS.Barotrauma.Character
function CS.Barotrauma.DebugConsole.FindMatchingSpecies(args) end

---@private
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param componentCost integer
---@param newComponentCost integer
---@param newPrices table<CS.Barotrauma.ItemPrefab, integer>
---@return nil
---@return integer
---@return integer
function CS.Barotrauma.DebugConsole.GetAdjustedPrice(itemPrefab, componentCost, newComponentCost, newPrices) end

---@private
---@param clientName string
---@param args string[]
---@param onReady fun(arg1: string, arg2: (CS.System.TimeSpan | nil))
function CS.Barotrauma.DebugConsole.GetBanReasonAndDuration(clientName, args, onReady) end

---@private
---@param includeMeArgument? boolean
---@param includeCrewArgument? boolean
---@return string[]
function CS.Barotrauma.DebugConsole.GetCharacterNames(includeMeArgument, includeCrewArgument) end

---@private
---@param itemCost integer
---@param componentCost integer
---@return number
function CS.Barotrauma.DebugConsole.GetComponentCostDifference(itemCost, componentCost) end

---@private
---@param path string
---@return CS.Barotrauma.ContentFile
function CS.Barotrauma.DebugConsole.GetContentFile(path) end

---@private
---@return fun(): string
function CS.Barotrauma.DebugConsole.GetItemNameOrIdParams() end

---@private
---@return fun(): string
function CS.Barotrauma.DebugConsole.GetSpawnPosParams() end

---@private
---@return string[]
function CS.Barotrauma.DebugConsole.GetSpawnedSpeciesNames() end

---@private
---@param args string[]
---@param action fun(obj: CS.Barotrauma.Character)
---@param targetClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.DebugConsole.HandleCommandForCrewOrSingleCharacter(args, action, targetClient) end

---@private
---@param healedCharacter CS.Barotrauma.Character
---@param healAll boolean
---@param targetClient CS.Barotrauma.Networking.Client
function CS.Barotrauma.DebugConsole.HealCharacter(healedCharacter, healAll, targetClient) end

function CS.Barotrauma.DebugConsole.Init() end

---@private
function CS.Barotrauma.DebugConsole.InitProjectSpecific() end

---@private
function CS.Barotrauma.DebugConsole.InitShowSoldItems() end

---@private
---@param command CS.Barotrauma.Identifier
---@param client CS.Barotrauma.Networking.GameClient
---@return boolean
function CS.Barotrauma.DebugConsole.IsCommandPermitted(command, client) end

---@private
---@return string[]
function CS.Barotrauma.DebugConsole.ListAvailableLocations() end

---@private
---@return string[]
function CS.Barotrauma.DebugConsole.ListAvailableSubmarines() end

---@private
---@param includeMeArgument? boolean
---@param includeCrewArgument? boolean
---@return string[]
function CS.Barotrauma.DebugConsole.ListCharacterNames(includeMeArgument, includeCrewArgument) end

---@private
---@return string[]
function CS.Barotrauma.DebugConsole.ListContentFilePaths() end

---@param message CS.Barotrauma.LocalizedString
---@overload fun(message: string)
function CS.Barotrauma.DebugConsole.Log(message) end

---@param msg string
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param contentPackage CS.Barotrauma.ContentPackage
function CS.Barotrauma.DebugConsole.LogError(msg, color, contentPackage) end

---@private
---@param item CS.Barotrauma.ItemPrefab
---@param filter string
---@param includeStores boolean
---@param soldOnly boolean
---@return boolean
function CS.Barotrauma.DebugConsole.MatchesFilter(item, filter, includeStores, soldOnly) end

---@private
---@param priceEl CS.System.Xml.Linq.XElement
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param filter string
---@param soldOnly boolean
---@return boolean
function CS.Barotrauma.DebugConsole.MatchesPriceElement(priceEl, itemPrefab, filter, soldOnly) end

---@param command string
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.DebugConsole.NewCommand(command, color) end

---@param msg CS.Barotrauma.LocalizedString
---@param color CS.Microsoft.Xna.Framework.Color | nil
---@param debugOnly? boolean
---@overload fun(msg: string, color: (CS.Microsoft.Xna.Framework.Color | nil), debugOnly?: boolean)
---@overload fun(msg: string, color: CS.Microsoft.Xna.Framework.Color, isCommand: boolean, isError: boolean)
function CS.Barotrauma.DebugConsole.NewMessage(msg, color, debugOnly) end

---@private
---@param newPrices table<CS.Barotrauma.ItemPrefab, integer>
---@param materialPrefab CS.Barotrauma.ItemPrefab
---@param fabricableItems CS.Barotrauma.FabricationRecipe[]
---@param newPrice integer
---@param adjustDown boolean
---@param depth? string
---@param adjustItemType? CS.Barotrauma.DebugConsole.AdjustItemTypes
function CS.Barotrauma.DebugConsole.PrintItemCosts(newPrices, materialPrefab, fabricableItems, newPrice, adjustDown, depth, adjustItemType) end

---@private
---@param item CS.Barotrauma.ItemPrefab
---@param hideStoreOverrides? boolean
function CS.Barotrauma.DebugConsole.PrintItemInfo(item, hideStoreOverrides) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.DebugConsole.ReadDebugValues(msg) end

---@private
---@param character CS.Barotrauma.Character
---@param variant? integer
function CS.Barotrauma.DebugConsole.ReloadWearables(character, variant) end

function CS.Barotrauma.DebugConsole.ResetAutoComplete() end

function CS.Barotrauma.DebugConsole.SaveLogs() end

---@private
---@param command CS.Barotrauma.DebugConsole.Command
function CS.Barotrauma.DebugConsole.ShowHelpMessage(command) end

---@param question string
---@param onAnswered fun(answer: string)
---@param args string[]
---@param argCount? integer
function CS.Barotrauma.DebugConsole.ShowQuestionPrompt(question, onAnswered, args, argCount) end

---@private
---@param characterList fun(): CS.Barotrauma.Character
---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.DebugConsole.SortSpawnedSpecies(characterList) end

---@private
---@param args string[]
---@param cursorWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param usePreConfiguredNPC? boolean
function CS.Barotrauma.DebugConsole.SpawnCharacter(args, cursorWorldPos, usePreConfiguredNPC) end

---@private
---@param args string[]
---@param cursorPos CS.Microsoft.Xna.Framework.Vector2
---@param controlledCharacter CS.Barotrauma.Character
---@return nil
---@return string
function CS.Barotrauma.DebugConsole.SpawnItem(args, cursorPos, controlledCharacter) end

---@param numClients? integer
function CS.Barotrauma.DebugConsole.StartLocalMPSession(numClients) end

---@private
---@param cursorWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param controlledCharacter CS.Barotrauma.Character
---@param args string[]
function CS.Barotrauma.DebugConsole.TeleportCharacter(cursorWorldPos, controlledCharacter, args) end

---@private
---@param targetCharacter CS.Barotrauma.Character
---@param locationNameArgument string
---@param defaultWorldPosition CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.DebugConsole.TeleportSpecificCharacter(targetCharacter, locationNameArgument, defaultWorldPosition) end

---@param fixedSeed string
---@param amount integer | nil
---@param onMapGenerated fun(arg1: string, arg2: CS.Barotrauma.Map, arg3: CS.Barotrauma.CampaignMode)
---@param onBatchFinished fun()
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.DebugConsole.TestMaps(fixedSeed, amount, onMapGenerated, onBatchFinished) end

---@param error string
---@param e CS.System.Exception
---@param contentPackage CS.Barotrauma.ContentPackage
---@param pluginAssembly CS.System.Reflection.Assembly
---@param createMessageBox? boolean
---@param appendStackTrace? boolean
function CS.Barotrauma.DebugConsole.ThrowError(error, e, contentPackage, pluginAssembly, createMessageBox, appendStackTrace) end

---@param gaIdentifier string
---@param errorMsg string
function CS.Barotrauma.DebugConsole.ThrowErrorAndLogToGA(gaIdentifier, errorMsg) end

---@param error CS.Barotrauma.LocalizedString
---@param e CS.System.Exception
---@param contentPackage CS.Barotrauma.ContentPackage
---@param pluginAssembly CS.System.Reflection.Assembly
---@param createMessageBox? boolean
---@param appendStackTrace? boolean
function CS.Barotrauma.DebugConsole.ThrowErrorLocalized(error, e, contentPackage, pluginAssembly, createMessageBox, appendStackTrace) end

--- Log the error message, but only if an error with the same identifier hasn't been thrown yet during this session.
---@param identifier string
---@param errorMsg string
---@param e CS.System.Exception
function CS.Barotrauma.DebugConsole.ThrowErrorOnce(identifier, errorMsg, e) end

function CS.Barotrauma.DebugConsole.Toggle() end

---@private
---@param restrictions CS.Barotrauma.EnemyTargetingRestrictions
function CS.Barotrauma.DebugConsole.ToggleEnemyAITargetingRestrictions(restrictions) end

---@private
---@param firstArg string
---@param secondArg string
---@param action fun(obj: CS.Barotrauma.Sprite)
---@return boolean
function CS.Barotrauma.DebugConsole.TryDoActionOnSprite(firstArg, secondArg, action) end

---@private
---@param locationName string
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.DebugConsole.TryFindTeleportPosition(locationName) end

---@private
---@param s string
---@return boolean
---@return CS.System.TimeSpan | nil
function CS.Barotrauma.DebugConsole.TryParseBanDuration(s) end

---@private
---@param s string
---@return boolean
---@return CS.System.TimeSpan
function CS.Barotrauma.DebugConsole.TryParseTimeSpan(s) end

---@private
---@param args string[]
function CS.Barotrauma.DebugConsole.TrySpawnItem(args) end

---@param deltaTime number
function CS.Barotrauma.DebugConsole.Update(deltaTime) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.DebugConsole.WriteDebugValues(msg) end

---@private
---@generic TFile
---@param generic0 userdata
---@return TFile[]
function CS.Barotrauma.DebugConsole.GetContentFiles(generic0) end

---@private
---@generic TFile
---@param generic0 userdata
---@param submarineName string
---@return TFile
function CS.Barotrauma.DebugConsole.GetSubmarineFile(generic0, submarineName) end

---@private
---@generic TFile
---@param generic0 userdata
---@return TFile[]
function CS.Barotrauma.DebugConsole.GetSubmarineFiles(generic0) end

---@private
---@generic TFile
---@param generic0 userdata
---@return string[]
function CS.Barotrauma.DebugConsole.ListSubmarineFileNames(generic0) end

---@enum CS.Barotrauma.DebugConsole.AdjustItemTypes
CS.Barotrauma.DebugConsole.AdjustItemTypes = {
    NoAdjustment = 0,
    Additive = 1,
    Multiplicative = 2,
}

---@class CS.Barotrauma.DebugConsole.Command
---@field GetValidArgs fun(): string[][]
---@field Help string
---@field IsCheat boolean
---@field Names CS.Barotrauma.Identifier[]
---@field OnClientExecute fun(obj: string[])
---@field OnExecute fun(obj: string[])
---@field RelayToServer boolean
---@overload fun(name: string, help: string, onExecute: (fun(obj: string[])), getValidArgs: (fun(): string[][]), isCheat?: boolean): CS.Barotrauma.DebugConsole.Command
CS.Barotrauma.DebugConsole.Command = {}

---@param args string[]
function CS.Barotrauma.DebugConsole.Command.ClientExecute(args) end

function CS.Barotrauma.DebugConsole.Command.Dispose() end

---@param args string[]
function CS.Barotrauma.DebugConsole.Command.Execute(args) end

---@return integer
function CS.Barotrauma.DebugConsole.Command.GetHashCode() end

---@param searchPattern string
---@return boolean
function CS.Barotrauma.DebugConsole.Command.Matches(searchPattern) end

---@class CS.Barotrauma.Decal
---@field BaseAlpha number
---@field CenterPosition CS.Microsoft.Xna.Framework.Vector2
---@field Color CS.Microsoft.Xna.Framework.Color
---@field FadeInTime number
---@field FadeOutTime number
---@field FadeTimer number
---@field LifeTime number
---@field NonClampedPosition CS.Microsoft.Xna.Framework.Vector2
---@field SpriteIndex integer
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field Prefab CS.Barotrauma.DecalPrefab
---@field Scale number
---@field Sprite CS.Barotrauma.Sprite
---@field private affectedSections fun(): CS.Barotrauma.BackgroundSection
---@field private baseAlpha number
---@field private cleaned boolean
---@field private clippedSourceRect CS.Microsoft.Xna.Framework.Rectangle
---@field private fadeTimer number
---@field private hull CS.Barotrauma.Hull
---@field private position CS.Microsoft.Xna.Framework.Vector2
---@overload fun(prefab: CS.Barotrauma.DecalPrefab, scale: number, worldPosition: CS.Microsoft.Xna.Framework.Vector2, hull: CS.Barotrauma.Hull, multiplyByPrefabScale: boolean, spriteIndex: (integer | nil)): CS.Barotrauma.Decal
CS.Barotrauma.Decal = {}

---@param section CS.Barotrauma.BackgroundSection
---@return boolean
function CS.Barotrauma.Decal.AffectsSection(section) end

---@param val number
function CS.Barotrauma.Decal.Clean(val) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param hull CS.Barotrauma.Hull
---@param depth number
function CS.Barotrauma.Decal.Draw(spriteBatch, hull, depth) end

---@param val number
function CS.Barotrauma.Decal.ForceRefreshFadeTimer(val) end

---@private
---@return number
function CS.Barotrauma.Decal.GetAlpha() end

function CS.Barotrauma.Decal.StopFadeIn() end

---@param deltaTime number
function CS.Barotrauma.Decal.Update(deltaTime) end

---@class CS.Barotrauma.DecalManager
---@field GrimeSpriteCount integer
---@field GrimeSprites fun(): CS.Barotrauma.GrimeSprite
---@field Prefabs fun(): CS.Barotrauma.DecalPrefab
CS.Barotrauma.DecalManager = {}

---@param decalIdentifier CS.Barotrauma.Identifier
---@param scale number
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param hull CS.Barotrauma.Hull
---@param multiplyByPrefabScale boolean
---@param spriteIndex integer | nil
---@return CS.Barotrauma.Decal
function CS.Barotrauma.DecalManager.CreateDecal(decalIdentifier, scale, worldPosition, hull, multiplyByPrefabScale, spriteIndex) end

---@param configFile CS.Barotrauma.DecalsFile
function CS.Barotrauma.DecalManager.LoadFromFile(configFile) end

---@param configFile CS.Barotrauma.DecalsFile
function CS.Barotrauma.DecalManager.RemoveByFile(configFile) end

function CS.Barotrauma.DecalManager.SortAll() end

---@class CS.Barotrauma.DecalPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field Name string
---@field Color CS.Microsoft.Xna.Framework.Color
---@field FadeInTime number
---@field FadeOutTime number
---@field LifeTime number
---@field MaxScale number
---@field MinScale number
---@field Sprites CS.Barotrauma.Sprite[]
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.DecalsFile): CS.Barotrauma.DecalPrefab
CS.Barotrauma.DecalPrefab = {}

function CS.Barotrauma.DecalPrefab.Dispose() end

---@class CS.Barotrauma.DecalsFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.DecalsFile
CS.Barotrauma.DecalsFile = {}

function CS.Barotrauma.DecalsFile.LoadFile() end

function CS.Barotrauma.DecalsFile.Sort() end

function CS.Barotrauma.DecalsFile.UnloadFile() end

---@class CS.Barotrauma.DeconstructItem
---@field ActivateButtonText string
---@field Amount integer
---@field Commonness number
---@field CopyCondition boolean
---@field InfoText string
---@field InfoTextOnOtherItemMissing string
---@field ItemIdentifier CS.Barotrauma.Identifier
---@field MaxCondition number
---@field MinCondition number
---@field OutConditionMax number
---@field OutConditionMin number
---@field RequiredDeconstructor CS.Barotrauma.Identifier[]
---@field RequiredOtherItem CS.Barotrauma.Identifier[]
---@overload fun(element: CS.System.Xml.Linq.XElement, parentDebugName: CS.Barotrauma.Identifier): CS.Barotrauma.DeconstructItem
CS.Barotrauma.DeconstructItem = {}

---@param deconstructor CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.DeconstructItem.IsValidDeconstructor(deconstructor) end

---@class CS.Barotrauma.DecorativeSprite
--- The sprite is only animated if these conditions are fulfilled
---@field package AnimationConditionals CS.Barotrauma.PropertyConditional[]
---@field BlinkFrequency number
---@field Color CS.Microsoft.Xna.Framework.Color
---@field FlipHorizontally boolean
---@field FlipVertically boolean
--- The sprite is only drawn if these conditions are fulfilled
---@field package IsActiveConditionals CS.Barotrauma.PropertyConditional[]
---@field Name string
---@field Offset CS.Microsoft.Xna.Framework.Vector2
---@field OffsetAnim CS.Barotrauma.DecorativeSprite.AnimationType
---@field OffsetAnimSpeed number
--- If > 0, only one sprite of the same group is used (chosen randomly)
---@field RandomGroupID integer
---@field RandomOffset CS.Microsoft.Xna.Framework.Vector2
---@field RandomRotation CS.Microsoft.Xna.Framework.Vector2
---@field RandomScale CS.Microsoft.Xna.Framework.Vector2
---@field Rotation number
---@field RotationAnim CS.Barotrauma.DecorativeSprite.AnimationType
---@field RotationSpeed number
---@field Scale number
---@field ScaleAnim CS.Barotrauma.DecorativeSprite.AnimationType
---@field ScaleAnimAmount CS.Microsoft.Xna.Framework.Vector2
---@field ScaleAnimSpeed number
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteEffects CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@field private absRotationSpeedRadians number
---@field private blinkTimer number
---@field private randomRotationRadians CS.Microsoft.Xna.Framework.Vector2
---@field private rotationRadians number
---@field private rotationSpeedRadians number
---@field private scale number
---@overload fun(element: CS.Barotrauma.ContentXElement, path?: string, file?: string, lazyLoad?: boolean): CS.Barotrauma.DecorativeSprite
CS.Barotrauma.DecorativeSprite = {}

---@private
---@param state number
---@param speed number
---@return CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.DecorativeSprite.GetNoiseVector(state, speed) end

---@param offsetState number
---@param randomOffsetMultiplier CS.Microsoft.Xna.Framework.Vector2
---@param rotation? number
---@return CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.DecorativeSprite.GetOffset(offsetState, randomOffsetMultiplier, rotation) end

---@param rotationState number
---@param randomRotationFactor number
---@return number
---@return number
function CS.Barotrauma.DecorativeSprite.GetRotation(rotationState, randomRotationFactor) end

---@param scaleState number
---@param randomScaleModifier number
---@return CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.DecorativeSprite.GetScale(scaleState, randomScaleModifier) end

function CS.Barotrauma.DecorativeSprite.Remove() end

---@param spriteGroups table<integer, CS.Barotrauma.DecorativeSprite[]>
---@param animStates table<CS.Barotrauma.DecorativeSprite, CS.Barotrauma.DecorativeSprite.State>
---@param entityID integer
---@param deltaTime number
---@param checkConditional fun(arg: CS.Barotrauma.PropertyConditional): boolean
function CS.Barotrauma.DecorativeSprite.UpdateSpriteStates(spriteGroups, animStates, entityID, deltaTime, checkConditional) end

---@enum CS.Barotrauma.DecorativeSprite.AnimationType
CS.Barotrauma.DecorativeSprite.AnimationType = {
    None = 0,
    Sine = 1,
    Noise = 2,
    Circle = 3,
}

---@class CS.Barotrauma.DecorativeSprite.State
---@field IsActive boolean
---@field OffsetState number
---@field RandomOffsetMultiplier CS.Microsoft.Xna.Framework.Vector2
---@field RandomRotationFactor number
---@field RandomScaleFactor number
---@field RotationState number
---@field ScaleState number
---@overload fun(): CS.Barotrauma.DecorativeSprite.State
CS.Barotrauma.DecorativeSprite.State = {}

---@class CS.Barotrauma.DeformableSprite
---@field Effect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field Invert boolean
---@field Origin CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Sprite CS.Barotrauma.Sprite
---@field Subdivisions CS.Microsoft.Xna.Framework.Point
---@field private deformAmount CS.Microsoft.Xna.Framework.Vector2[]
---@field private deformArrayHeight integer
---@field private deformArrayWidth integer
---@field private flippedVertexBuffer CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
---@field private indexBuffer CS.Microsoft.Xna.Framework.Graphics.IndexBuffer
---@field private initialized boolean
---@field private spritePos CS.Microsoft.Xna.Framework.Point
---@field private spriteSize CS.Microsoft.Xna.Framework.Point
---@field private subDivX integer
---@field private subDivY integer
---@field private triangleCount integer
---@field private uvBottomRight CS.Microsoft.Xna.Framework.Vector2
---@field private uvBottomRightFlipped CS.Microsoft.Xna.Framework.Vector2
---@field private uvTopLeft CS.Microsoft.Xna.Framework.Vector2
---@field private uvTopLeftFlipped CS.Microsoft.Xna.Framework.Vector2
---@field private vertexBuffer CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
---@field private effect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field private list CS.Barotrauma.DeformableSprite[]
---@overload fun(element: CS.Barotrauma.ContentXElement, subdivisionsX: (integer | nil), subdivisionsY: (integer | nil), filePath?: string, lazyLoad?: boolean, invert?: boolean, sourceRectScale?: number): CS.Barotrauma.DeformableSprite
CS.Barotrauma.DeformableSprite = {}

---@param parent CS.Barotrauma.GUIComponent
---@param deformations CS.Barotrauma.SpriteDeformations.SpriteDeformation[]
---@param parentDebugName string
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.DeformableSprite.CreateEditor(parent, deformations, parentDebugName) end

---@param deformFunction fun(arg: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Vector2
---@overload fun(deform: CS.Microsoft.Xna.Framework.Vector2[])
function CS.Barotrauma.DeformableSprite.Deform(deformFunction) end

---@param cam CS.Barotrauma.Camera
---@param pos CS.Microsoft.Xna.Framework.Vector3
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param rotate number
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@param mirror? boolean
---@param invert? boolean
function CS.Barotrauma.DeformableSprite.Draw(cam, pos, origin, rotate, scale, color, mirror, invert) end

function CS.Barotrauma.DeformableSprite.EnsureLazyLoaded() end

---@param pos CS.Microsoft.Xna.Framework.Vector3
---@param origin CS.Microsoft.Xna.Framework.Vector2
---@param rotate number
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Matrix
function CS.Barotrauma.DeformableSprite.GetTransform(pos, origin, rotate, scale) end

---@private
function CS.Barotrauma.DeformableSprite.Init() end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param subdivisionsX integer | nil
---@param subdivisionsY integer | nil
---@param lazyLoad boolean
---@param invert boolean
function CS.Barotrauma.DeformableSprite.InitProjSpecific(element, subdivisionsX, subdivisionsY, lazyLoad, invert) end

function CS.Barotrauma.DeformableSprite.Remove() end

function CS.Barotrauma.DeformableSprite.Reset() end

---@private
function CS.Barotrauma.DeformableSprite.SetupIndexBuffer() end

---@private
function CS.Barotrauma.DeformableSprite.SetupVertexBuffers() end

---@class CS.Barotrauma.DelayedEffect: CS.Barotrauma.StatusEffect
---@field private delay number
---@field private delayType CS.Barotrauma.DelayedEffect.DelayTypes
---@field DelayList CS.Barotrauma.DelayedListElement[]
---@overload fun(element: CS.Barotrauma.ContentXElement, parentDebugName: string): CS.Barotrauma.DelayedEffect
CS.Barotrauma.DelayedEffect = {}

---@param type CS.Barotrauma.ActionType
---@param deltaTime number
---@param entity CS.Barotrauma.Entity
---@param target CS.Barotrauma.ISerializableEntity
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(type: CS.Barotrauma.ActionType, deltaTime: number, entity: CS.Barotrauma.Entity, targets: (fun(): CS.Barotrauma.ISerializableEntity), worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil))
function CS.Barotrauma.DelayedEffect.Apply(type, deltaTime, entity, target, worldPosition) end

---@param deltaTime number
function CS.Barotrauma.DelayedEffect.Update(deltaTime) end

---@enum CS.Barotrauma.DelayedEffect.DelayTypes
CS.Barotrauma.DelayedEffect.DelayTypes = {
    Timer = 0,
    ReachCursor = 1,
}

---@class CS.Barotrauma.DelayedListElement
---@field Delay number
---@field Entity CS.Barotrauma.Entity
--- Should the delayed effect attempt to determine the position of the effect based on the targets, or just use the position that was passed to the constructor.
---@field GetPositionBasedOnTargets boolean
---@field Parent CS.Barotrauma.DelayedEffect
---@field StartPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@field Targets CS.Barotrauma.ISerializableEntity[]
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(parentEffect: CS.Barotrauma.DelayedEffect, parentEntity: CS.Barotrauma.Entity, targets: (fun(): CS.Barotrauma.ISerializableEntity), delay: number, worldPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil), startPosition: (CS.Microsoft.Xna.Framework.Vector2 | nil)): CS.Barotrauma.DelayedListElement
CS.Barotrauma.DelayedListElement = {}

---@class CS.Barotrauma.DestructibleLevelWall: CS.Barotrauma.LevelWall
---@field Alpha number
---@field Damage number
---@field Destroyed boolean
---@field FadeOutDuration number
---@field FadeOutTimer number
---@field Health number
---@field MaxHealth number
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field NetworkUpdatePending boolean
---@overload fun(vertices: CS.Microsoft.Xna.Framework.Vector2[], color: CS.Microsoft.Xna.Framework.Color, level: CS.Barotrauma.Level, health: (number | nil), giftWrap?: boolean): CS.Barotrauma.DestructibleLevelWall
CS.Barotrauma.DestructibleLevelWall = {}

---@param damage number
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@overload fun(attacker: CS.Barotrauma.Character, worldPosition: CS.Microsoft.Xna.Framework.Vector2, attack: CS.Barotrauma.Attack, impulseDirection: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, playSound?: boolean): CS.Barotrauma.AttackResult
function CS.Barotrauma.DestructibleLevelWall.AddDamage(damage, worldPosition) end

---@private
---@param damage number
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.DestructibleLevelWall.AddDamageProjSpecific(damage, worldPosition) end

---@private
function CS.Barotrauma.DestructibleLevelWall.CreateFragments() end

function CS.Barotrauma.DestructibleLevelWall.Destroy() end

---@param damage number
function CS.Barotrauma.DestructibleLevelWall.SetDamage(damage) end

---@param deltaTime number
function CS.Barotrauma.DestructibleLevelWall.Update(deltaTime) end

---@enum CS.Barotrauma.Direction
CS.Barotrauma.Direction = {
    None = 0,
    Left = 1,
    Right = 2,
}

---@class CS.Barotrauma.DisembarkPerkFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.DisembarkPerkPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.DisembarkPerkPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.DisembarkPerkFile
CS.Barotrauma.DisembarkPerkFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.DisembarkPerkPrefab
function CS.Barotrauma.DisembarkPerkFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.DisembarkPerkFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.DisembarkPerkFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.DisembarkPerkPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field Cost integer
---@field Description CS.Barotrauma.LocalizedString
--- When this perk is selected, the perks in this set cannot be selected at the same time.
---@field MutuallyExclusivePerks fun(): CS.Barotrauma.Identifier
---@field Name CS.Barotrauma.LocalizedString
---@field PerkBehaviors CS.Barotrauma.PerkBehaviors.PerkBase[]
--- When set to an identifier of another perk, this perk cannot be selected unless the prerequisite perk is selected.
---@field Prerequisite CS.Barotrauma.Identifier
---@field SortCategory CS.Barotrauma.Identifier
--- After the perks have been sorted by category and cost, they are sorted using this key. Use if you want the perks to be arranged in specific order when their cost are the same.
---@field SortKey integer
---@field Prefabs fun(): CS.Barotrauma.DisembarkPerkPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, prefabFile: CS.Barotrauma.DisembarkPerkFile): CS.Barotrauma.DisembarkPerkPrefab
CS.Barotrauma.DisembarkPerkPrefab = {}

function CS.Barotrauma.DisembarkPerkPrefab.Dispose() end

---@class CS.Barotrauma.DummyFireSource: CS.Barotrauma.FireSource
---@field DamageRange number
---@field protected SpreadToOtherHullsProbability number
---@field CausedByPsychosis boolean
---@field private maxSize CS.Microsoft.Xna.Framework.Vector2
---@overload fun(maxSize: CS.Microsoft.Xna.Framework.Vector2, worldPosition: CS.Microsoft.Xna.Framework.Vector2, spawningHull: CS.Barotrauma.Hull, isNetworkMessage?: boolean): CS.Barotrauma.DummyFireSource
CS.Barotrauma.DummyFireSource = {}

---@protected
---@param growModifier number
---@param deltaTime number
function CS.Barotrauma.DummyFireSource.AdjustXPos(growModifier, deltaTime) end

---@protected
function CS.Barotrauma.DummyFireSource.LimitSize() end

---@protected
---@param deltaTime number
function CS.Barotrauma.DummyFireSource.ReduceOxygen(deltaTime) end

---@class CS.Barotrauma.DurationListElement
---@field Duration number
---@field User CS.Barotrauma.Character
---@field Entity CS.Barotrauma.Entity
---@field Parent CS.Barotrauma.StatusEffect
---@field Targets CS.Barotrauma.ISerializableEntity[]
---@field Timer number
---@overload fun(parentEffect: CS.Barotrauma.StatusEffect, parentEntity: CS.Barotrauma.Entity, targets: (fun(): CS.Barotrauma.ISerializableEntity), duration: number, user: CS.Barotrauma.Character): CS.Barotrauma.DurationListElement
CS.Barotrauma.DurationListElement = {}

---@param duration number
---@param newUser CS.Barotrauma.Character
function CS.Barotrauma.DurationListElement.Reset(duration, newUser) end

--- Dynamically loaded files do not have a type defined in the vanilla game, It could be an erroneous or misspelled type name, or a type defined by a plugin. Since ContentFiles are loaded before the content package is loaded, even if the content package is disabled, we need this type for plugin-defined content types since the plugin code is not loaded until the content package is loaded.
---@class CS.Barotrauma.DynamicallyLoadedFile: CS.Barotrauma.ContentFile
--- We cannot be sure if the content is synced in multiplayer since the underlying content file is not known at the point when this is checked. So the best we can do is assume it based on if the plugin info is synced in multiplayer or not.
---@field NotSyncedInMultiplayer boolean
---@field ContentName string
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.DynamicallyLoadedFile
---@overload fun(contentName: string, contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.DynamicallyLoadedFile
CS.Barotrauma.DynamicallyLoadedFile = {}

---@private
function CS.Barotrauma.DynamicallyLoadedFile.Fail() end

function CS.Barotrauma.DynamicallyLoadedFile.LoadFile() end

function CS.Barotrauma.DynamicallyLoadedFile.Sort() end

---@private
---@return boolean
---@return CS.Barotrauma.ContentFile
function CS.Barotrauma.DynamicallyLoadedFile.TryFindFile() end

function CS.Barotrauma.DynamicallyLoadedFile.UnloadFile() end

---@class CS.Barotrauma.EditableParams
---@field private Doc CS.System.Xml.Linq.XDocument
---@field FileName string
---@field FileNameWithoutExtension string
---@field Folder string
---@field IsLoaded boolean
---@field MainElement CS.Barotrauma.ContentXElement
---@field Name string
---@field OriginalElement CS.Barotrauma.ContentXElement
---@field Path CS.Barotrauma.ContentPath
---@field SerializableEntityEditor CS.Barotrauma.SerializableEntityEditor
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field protected doc CS.System.Xml.Linq.XDocument
---@field protected rootElement CS.Barotrauma.ContentXElement
CS.Barotrauma.EditableParams = {}

---@param editor CS.Barotrauma.ParamsEditor
---@param space? integer
function CS.Barotrauma.EditableParams.AddToEditor(editor, space) end

---@protected
---@param name string
---@param ... any
---@return CS.Barotrauma.ContentXElement
function CS.Barotrauma.EditableParams.CreateElement(name, ...) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.EditableParams.Deserialize(element) end

---@protected
---@return string
function CS.Barotrauma.EditableParams.GetName() end

---@protected
---@param file CS.Barotrauma.ContentPath
---@return boolean
function CS.Barotrauma.EditableParams.Load(file) end

---@param forceReload? boolean
---@return boolean
function CS.Barotrauma.EditableParams.Reset(forceReload) end

---@param fileNameWithoutExtension string
---@param settings CS.System.Xml.XmlWriterSettings
---@return boolean
function CS.Barotrauma.EditableParams.Save(fileNameWithoutExtension, settings) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.EditableParams.Serialize(element) end

---@protected
---@param fullPath CS.Barotrauma.ContentPath
function CS.Barotrauma.EditableParams.UpdatePath(fullPath) end

---@class CS.Barotrauma.EditorImage
---@field Bounds CS.Microsoft.Xna.Framework.Rectangle
---@field DrawTarget CS.Barotrauma.EditorImage.DrawTargetType
---@field Image CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field ImagePath string
---@field Opacity number
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Rotation number
---@field Scale number
---@field Selected boolean
---@field private disableMove boolean
---@field private isDragging boolean
---@field private prevAngle number
---@field private widgets table<string, CS.Barotrauma.Widget>
---@overload fun(path: string, pos: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.EditorImage
CS.Barotrauma.EditorImage = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EditorImage.Draw(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.EditorImage.DrawEditing(spriteBatch, cam) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EditorImage.DrawWidgets(spriteBatch) end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.EditorImage.GetMousePos() end

---@private
---@param drawPosition CS.Microsoft.Xna.Framework.Vector2
---@return number
function CS.Barotrauma.EditorImage.GetRotationAngle(drawPosition) end

---@private
---@param id string
---@param size integer
---@param thickness? number
---@param initMethod fun(obj: CS.Barotrauma.Widget)
---@return CS.Barotrauma.Widget
function CS.Barotrauma.EditorImage.GetWidget(id, size, thickness, initMethod) end

---@return boolean
function CS.Barotrauma.EditorImage.IsMouseOn() end

---@param deltaTime number
function CS.Barotrauma.EditorImage.Update(deltaTime) end

function CS.Barotrauma.EditorImage.UpdateRectangle() end

---@enum CS.Barotrauma.EditorImage.DrawTargetType
CS.Barotrauma.EditorImage.DrawTargetType = {
    Camera = 0,
    World = 1,
}

---@class CS.Barotrauma.EditorImageManager
---@field EditorMode boolean
---@field Images CS.Barotrauma.EditorImage[]
---@field private PendingImages CS.Barotrauma.EditorImageManager.EditorImageContainer[]
---@field private editModeText CS.Barotrauma.LocalizedString
---@field private screenImages CS.Barotrauma.EditorImage[]
---@field private textSize CS.Microsoft.Xna.Framework.Vector2
---@field private worldImages CS.Barotrauma.EditorImage[]
---@overload fun(): CS.Barotrauma.EditorImageManager
CS.Barotrauma.EditorImageManager = {}

---@param alsoPending? boolean
function CS.Barotrauma.EditorImageManager.Clear(alsoPending) end

function CS.Barotrauma.EditorImageManager.CreateImageWizard() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.EditorImageManager.Draw(spriteBatch, cam) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.EditorImageManager.DrawEditing(spriteBatch, cam) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.EditorImageManager.DrawImages(spriteBatch, cam) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.EditorImageManager.Load(element) end

function CS.Barotrauma.EditorImageManager.OnEditorSelected() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.EditorImageManager.Save(element) end

---@private
function CS.Barotrauma.EditorImageManager.TryLoadPendingImages() end

---@param deltaTime number
function CS.Barotrauma.EditorImageManager.Update(deltaTime) end

---@private
function CS.Barotrauma.EditorImageManager.UpdateImageCategories() end

---@class CS.Barotrauma.EditorImageManager.EditorImageContainer
---@field DrawTarget CS.Barotrauma.EditorImage.DrawTargetType
---@field Opacity number
---@field Path string
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Rotation number
---@field Scale number
---@overload fun(): CS.Barotrauma.EditorImageManager.EditorImageContainer
CS.Barotrauma.EditorImageManager.EditorImageContainer = {}

---@return CS.Barotrauma.EditorImage
function CS.Barotrauma.EditorImageManager.EditorImageContainer.CreateImage() end

---@param img CS.Barotrauma.EditorImage
---@return CS.Barotrauma.EditorImageManager.EditorImageContainer
function CS.Barotrauma.EditorImageManager.EditorImageContainer.ImageToContainer(img) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.EditorImageManager.EditorImageContainer | nil
function CS.Barotrauma.EditorImageManager.EditorImageContainer.Load(element) end

---@param image CS.Barotrauma.EditorImageManager.EditorImageContainer
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EditorImageManager.EditorImageContainer.SerializeImage(image) end

---@class CS.Barotrauma.EditorNode
---@field protected BackgroundColor CS.Microsoft.Xna.Framework.Color
---@field CanAddConnections boolean
---@field HeaderRectangle CS.Microsoft.Xna.Framework.Rectangle
---@field Name string
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Rectangle CS.Microsoft.Xna.Framework.Rectangle
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Connections CS.Barotrauma.EventEditorNodeConnection[]
---@field ID integer
---@field IsHighlighted boolean
---@field IsSelected boolean
---@field RemovableTypes CS.Barotrauma.NodeConnectionType[]
---@field private HeaderSize integer
---@overload fun(name: string): CS.Barotrauma.EditorNode
CS.Barotrauma.EditorNode = {}

---@param connectionType CS.Barotrauma.NodeConnectionType
function CS.Barotrauma.EditorNode.AddConnection(connectionType) end

function CS.Barotrauma.EditorNode.AddOption() end

function CS.Barotrauma.EditorNode.ClearConnections() end

---@param otherNode CS.Barotrauma.EditorNode
---@param type CS.Barotrauma.NodeConnectionType
---@overload fun(connection: CS.Barotrauma.EventEditorNodeConnection, ownConnection: CS.Barotrauma.EventEditorNodeConnection)
function CS.Barotrauma.EditorNode.Connect(otherNode, type) end

---@param conn CS.Barotrauma.EventEditorNodeConnection
function CS.Barotrauma.EditorNode.Disconnect(conn) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EditorNode.Draw(spriteBatch) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EditorNode.DrawBack(spriteBatch) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EditorNode.DrawConnections(spriteBatch) end

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EditorNode.DrawFront(spriteBatch) end

---@param mousePos CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.EventEditorNodeConnection
function CS.Barotrauma.EditorNode.GetConnectionOnMouse(mousePos) end

---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.EditorNode.GetDrawRectangle() end

---@return CS.Barotrauma.EditorNode
---@overload fun(type: CS.Barotrauma.NodeConnectionType): CS.Barotrauma.EditorNode
function CS.Barotrauma.EditorNode.GetNext() end

---@return CS.Barotrauma.EditorNode
function CS.Barotrauma.EditorNode.GetParent() end

---@param type1 CS.System.Type
---@param type2 CS.System.Type
---@return boolean
function CS.Barotrauma.EditorNode.IsInstanceOf(type1, type2) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.EditorNode
function CS.Barotrauma.EditorNode.Load(element) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.EditorNode.LoadConnections(element) end

---@param connection CS.Barotrauma.EventEditorNodeConnection
function CS.Barotrauma.EditorNode.RemoveOption(connection) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EditorNode.Save() end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EditorNode.SaveConnections() end

---@protected
---@param connection CS.Barotrauma.EventEditorNodeConnection
---@return boolean
function CS.Barotrauma.EditorNode.ShouldDrawConnection(connection) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.EditorNode.ToXML() end

---@class CS.Barotrauma.EditorScreen: CS.Barotrauma.Screen
---@field IsEditor boolean
---@field BackgroundColor CS.Microsoft.Xna.Framework.Color
---@overload fun(): CS.Barotrauma.EditorScreen
CS.Barotrauma.EditorScreen = {}

function CS.Barotrauma.EditorScreen.CreateBackgroundColorPicker() end

function CS.Barotrauma.EditorScreen.Deselect() end

---@protected
function CS.Barotrauma.EditorScreen.DeselectEditorSpecific() end

---@class CS.Barotrauma.Either<T, U>
CS.Barotrauma.Either = {}

---@generic V
---@param generic0 userdata
---@param t fun(arg: T): V
---@param u fun(arg: U): V
---@return V
function CS.Barotrauma.Either.Match(generic0, t, u) end

---@generic V
---@param generic0 userdata
---@return boolean
---@return V
function CS.Barotrauma.Either.TryCast(generic0) end

---@class CS.Barotrauma.EliminateTargetsMission: CS.Barotrauma.Mission
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field private TargetSub CS.Barotrauma.Submarine
---@field PrioritizeThalamus boolean
---@field TargetSubType CS.Barotrauma.SubmarineType
---@field private allTargets fun(): CS.Barotrauma.Entity
---@field private existingTargets fun(): CS.Barotrauma.Entity
---@field private minEnemyCount integer
---@field private spawnedTargets fun(): CS.Barotrauma.Character
---@field private targetEnemyIdentifiers CS.Barotrauma.Identifier[]
---@field private targetItemIdentifiers CS.Barotrauma.Identifier[]
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.EliminateTargetsMission
CS.Barotrauma.EliminateTargetsMission = {}

---@private
---@return boolean
function CS.Barotrauma.EliminateTargetsMission.AllTargetsEliminated() end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EliminateTargetsMission.ClientReadInitial(msg) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.EliminateTargetsMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.EliminateTargetsMission.EndMissionSpecific(completed) end

---@private
---@param enemy CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EliminateTargetsMission.IsEnemyDefeated(enemy) end

---@private
---@param item CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.EliminateTargetsMission.IsItemDestroyed(item) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.EliminateTargetsMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.EliminateTargetsMission.UpdateMissionSpecific(deltaTime) end

---@enum CS.Barotrauma.EncounterType
CS.Barotrauma.EncounterType = {
    Patrol = 0,
    Transport = 1,
    Cave = 2,
    Wreck = 3,
}

---@class CS.Barotrauma.EndMission: CS.Barotrauma.Mission
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
---@field private Phase CS.Barotrauma.EndMission.MissionPhase
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
---@field State integer
---@field private boss CS.Barotrauma.Character
---@field private bossPrefab CS.Barotrauma.CharacterPrefab
---@field private bossSpawnPoint CS.Barotrauma.WayPoint
---@field protected bossWakeUpDelay number
---@field protected cameraWaitDuration number
---@field private destructibleItemTag CS.Barotrauma.Identifier
---@field private destructibleItems CS.Barotrauma.Item[]
---@field private endCinematicSound string
---@field private endCinematicTimer number
---@field private minionCount integer
---@field private minionPrefab CS.Barotrauma.CharacterPrefab
---@field private minionScatter number
---@field private minions CS.Barotrauma.Character[]
---@field private projectilePrefab CS.Barotrauma.ItemPrefab
---@field private projectileTimer number
---@field private spawnPointTag CS.Barotrauma.Identifier
---@field private startCinematicDistance number
---@field protected wakeUpCinematicDelay number
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.EndMission
CS.Barotrauma.EndMission = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EndMission.ClientReadInitial(msg) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.EndMission.DetermineCompleted(transitionType) end

---@private
function CS.Barotrauma.EndMission.OnStateChangedProjSpecific() end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.EndMission.StartMissionSpecific(level) end

---@protected
---@param deltaTime number
function CS.Barotrauma.EndMission.UpdateMissionSpecific(deltaTime) end

---@private
function CS.Barotrauma.EndMission.UpdateProjSpecific() end

---@enum CS.Barotrauma.EndMission.MissionPhase
CS.Barotrauma.EndMission.MissionPhase = {
    Initial = 0,
    NoItemsDestroyed = 1,
    SomeItemsDestroyed = 2,
    AllItemsDestroyed = 3,
    BossKilled = 4,
}

---@class CS.Barotrauma.EnemyAIController: CS.Barotrauma.AIController
--- Shorthand for AI with null checking.
---@field AIParams CS.Barotrauma.CharacterParams.AIParams
---@field ActiveAttack CS.Barotrauma.Attack
---@field AttackHumans boolean
---@field AttackLimb CS.Barotrauma.Limb
---@field AttackRooms boolean
---@field CanAttackDoors boolean
---@field CanEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field CanFlip boolean
---@field CombatStrength number
---@field CurrentTargetMemory CS.Barotrauma.AITargetMemory
---@field CurrentTargetingParams CS.Barotrauma.CharacterParams.TargetParams
---@field private FishAnimController CS.Barotrauma.FishAnimController
---@field private FleeHealthThreshold number
---@field private Hearing number
---@field private IsAggressiveBoarder boolean
---@field private IsAttackRunning boolean
---@field private IsBeingChased boolean
---@field private IsCoolDownRunning boolean
---@field IsInAggressiveState boolean
---@field private IsLatchedOnSub boolean
---@field LatchOntoAI CS.Barotrauma.LatchOntoAI
---@field private PathSteering CS.Barotrauma.IndoorsSteeringManager
---@field PetBehavior CS.Barotrauma.PetBehavior
---@field PreviousState CS.Barotrauma.AIState
---@field PriorityFearIncrement number
---@field Reverse boolean
---@field private Sight number
---@field State CS.Barotrauma.AIState
---@field SwarmBehavior CS.Barotrauma.SwarmBehavior
---@field private CirclePhase CS.Barotrauma.CirclePhase
--- Enable the character to attack the outposts and the characters inside them. Disabled by default in normal levels, enabled in outpost levels.
---@field TargetOutposts boolean
---@field private _activeAttack CS.Barotrauma.Attack
---@field private _aiParams CS.Barotrauma.CharacterParams.AIParams
---@field private _attackLimb CS.Barotrauma.Limb
---@field private _previousAttackLimb CS.Barotrauma.Limb
---@field private _state CS.Barotrauma.AIState
---@field private _targetingTags CS.Barotrauma.Identifier[]
---@field private activeTriggers table<CS.Barotrauma.StatusEffect.AITrigger, CS.Barotrauma.CharacterParams.TargetParams>
---@field private aggressionIntensity number
---@field private aimTimer number
---@field private attackLimbSelectionInterval number
---@field private attackLimbSelectionTimer number
---@field private attackLimbs CS.Barotrauma.Limb[]
---@field private attackSimPos CS.Microsoft.Xna.Framework.Vector2
---@field private attackVector CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private attackWorldPos CS.Microsoft.Xna.Framework.Vector2
---@field private avoidTimer number
---@field private blockCheckInterval number
---@field private blockCheckTimer number
---@field private breakCircling boolean
---@field private canAttackCharacters boolean
---@field private canAttackDoors boolean
---@field private canAttackItems boolean
---@field private canAttackWalls boolean
---@field private canSeeTarget boolean
---@field private circleDir number
---@field private circleFallbackDistance number
---@field private circleOffset CS.Microsoft.Xna.Framework.Vector2
---@field private circleRotation number
---@field private circleRotationSpeed number
---@field private currentAttackIntensity number
---@field private currentTargetMemory CS.Barotrauma.AITargetMemory
---@field private currentTargetingParams CS.Barotrauma.CharacterParams.TargetParams
---@field private disableTailCoroutine CS.Barotrauma.CoroutineHandle
---@field private droppingTimer number
---@field private hullWeights number[]
--- How long will the character keep standing still in the idle state?
---@field private idleStandStillTimer number
--- How long will the character wander around before they start standing still in the idle state?
---@field private idleWanderTimer number
---@field private ignoredTargets fun(): CS.Barotrauma.AITarget
---@field private inactiveTriggers fun(): CS.Barotrauma.StatusEffect.AITrigger
---@field private insideSteering CS.Barotrauma.SteeringManager
---@field private inverseDir boolean
---@field private isBlocked boolean
---@field private isStateChanged boolean
---@field private lastAttackUpdateTime number
---@field private lastDroppingTime number
---@field private lastVisibilityCheckTime number
---@field private maxSteeringBuffer number
---@field private memoryFadeTime number
---@field private minSteeringBuffer number
--- Parameters originally defined in the AI params and modified temporarily.
---@field private modifiedParams table<CS.Barotrauma.Identifier, fun(): CS.Barotrauma.CharacterParams.TargetParams>
---@field private movementMargin number
---@field private myBodies CS.FarseerPhysics.Dynamics.Body[]
---@field private newPatrolTargetIntervalMax number
---@field private newPatrolTargetIntervalMin number
---@field private newPatrolTargetTimer number
---@field private observeTimer number
---@field private outsideSteering CS.Barotrauma.SteeringManager
---@field private patrolTarget CS.Barotrauma.Hull
---@field private patrolTimerMargin number
---@field private playDeadTimer number
---@field private previousTargetingRestrictions CS.Barotrauma.EnemyTargetingRestrictions
---@field private priorityFearIncreasement number
---@field private reachTimer number
---@field private removals CS.Barotrauma.AITarget[]
---@field private requiredHoleCount integer
---@field private returnDir CS.Microsoft.Xna.Framework.Vector2
---@field private returnTimer number
---@field private reverse boolean
---@field private searchingNewHull boolean
---@field private sinTime number
--- How long do we hold on to the current state after losing a target before we reset back to the original state. In other words, how long do we have to idle before the original state is restored.
---@field private stateResetCooldown number
---@field private stateResetTimer number
---@field private steeringBuffer number
---@field private steeringBufferIncreaseSpeed number
---@field private strikeTimer number
---@field private sweepTimer number
---@field private targetHulls CS.Barotrauma.Hull[]
---@field private targetIgnoreTime number
---@field private targetIgnoreTimer number
---@field private targetLimbs CS.Barotrauma.Limb[]
---@field private targetMemories table<CS.Barotrauma.AITarget, CS.Barotrauma.AITargetMemory>
---@field private targetValue number
--- Parameters created temporarily. Not originally defined in the AI params at all.
---@field private tempParams table<CS.Barotrauma.Identifier, CS.Barotrauma.CharacterParams.TargetParams>
---@field private tempParamsList CS.Barotrauma.CharacterParams.TargetParams[]
--- The monster won't try to damage these submarines. Applies to hulls, structures and static items (items without a physics body) belonging to these submarines. Does not apply to non-static items, e.g. flares or other provocative items.
---@field private unattackableSubmarines fun(): CS.Barotrauma.Submarine
---@field private updateMemoriesInverval number
---@field private updateMemoriesTimer number
---@field private updateTargetsInterval number
---@field private updateTargetsTimer number
---@field private wallHits CS.System.ValueTuple<CS.FarseerPhysics.Dynamics.Body, integer, CS.Microsoft.Xna.Framework.Vector2>[]
---@field private wallTarget CS.Barotrauma.EnemyAIController.WallTarget
---@field private weights number[]
---@field DisableEnemyAI boolean
--- How much damage a friendly player needs to do before a pet with AttackWhenProvoked attacks them.
---@field private FriendlyProvocationThreshold number
---@field private MaxDroppingInterval number
---@field private MaxDroppingTime number
--- How long the character has to idle without a target before it can start playing dead (again).
---@field private PlayDeadCoolDown number
---@field TargetingRestrictions CS.Barotrauma.EnemyTargetingRestrictions
---@field private VisibilityCheckStep number
---@field private minPriority number
---@field private reachTimeOut number
---@overload fun(c: CS.Barotrauma.Character, seed: string): CS.Barotrauma.EnemyAIController
CS.Barotrauma.EnemyAIController = {}

---@private
---@param deltaTime number
---@param target CS.Barotrauma.ISpatialEntity
---@param weapon CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.EnemyAIController.Aim(deltaTime, target, weapon) end

---@param attack CS.Barotrauma.Attack
---@param targetEntity CS.Barotrauma.ISpatialEntity
function CS.Barotrauma.EnemyAIController.AimRangedAttack(attack, targetEntity) end

---@param wall CS.Barotrauma.Structure
---@param sectionIndex integer
---@return boolean
function CS.Barotrauma.EnemyAIController.CanPassThroughHole(wall, sectionIndex) end

---@private
---@param target CS.Barotrauma.AITarget
---@param dist? number
---@param distSquared? number
---@param checkVisibility? boolean
---@return boolean
function CS.Barotrauma.EnemyAIController.CanPerceive(target, dist, distSquared, checkVisibility) end

--- This method uses Boolean) and caches the results.
---@private
---@param target CS.Barotrauma.ISpatialEntity
---@return boolean
function CS.Barotrauma.EnemyAIController.CanSeeTarget(target) end

---@private
---@param targetParams CS.Barotrauma.CharacterParams.TargetParams
---@param state CS.Barotrauma.AIState
---@param priority number | nil
---@overload fun(tag: CS.Barotrauma.Identifier, state: CS.Barotrauma.AIState, priority: (number | nil), onlyExisting?: boolean, ignoreAttacksIfNotInSameSub?: boolean)
function CS.Barotrauma.EnemyAIController.ChangeParams(targetParams, state, priority) end

---@private
---@param tag CS.Barotrauma.Identifier
---@param state CS.Barotrauma.AIState
---@param priority number | nil
---@overload fun(target: CS.Barotrauma.Character, state: CS.Barotrauma.AIState, priority: (number | nil))
function CS.Barotrauma.EnemyAIController.ChangeTargetState(tag, state, priority) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.EnemyAIController.DebugDraw(spriteBatch) end

---@param deltaTime number
---@return boolean
function CS.Barotrauma.EnemyAIController.Escape(deltaTime) end

---@param probability number | nil
function CS.Barotrauma.EnemyAIController.EvaluatePlayDeadProbability(probability) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.FadeMemories(deltaTime) end

---@private
function CS.Barotrauma.EnemyAIController.FindTargetHulls() end

---@private
---@param attackWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param ignoredLimb CS.Barotrauma.Limb
---@return CS.Barotrauma.Limb
function CS.Barotrauma.EnemyAIController.GetAttackLimb(attackWorldPos, ignoredLimb) end

---@private
---@param limb CS.Barotrauma.Limb
---@return CS.Barotrauma.Item
function CS.Barotrauma.EnemyAIController.GetEquippedItem(limb) end

--- The number of living friendly characters (including this one) within the radius.
---@private
---@param radius number
---@return integer
function CS.Barotrauma.EnemyAIController.GetGroupSize(radius) end

---@private
---@param attack CS.Barotrauma.Attack
---@return fun(): CS.Barotrauma.Limb
function CS.Barotrauma.EnemyAIController.GetLimbsToAimWith(attack) end

---@private
---@param item CS.Barotrauma.Item
---@return CS.Barotrauma.Character
function CS.Barotrauma.EnemyAIController.GetOwner(item) end

---@private
---@param target CS.Barotrauma.AITarget
---@return number
function CS.Barotrauma.EnemyAIController.GetPerceivingRange(target) end

---@private
---@param range number
---@return number
function CS.Barotrauma.EnemyAIController.GetPerceptionRange(range) end

---@private
---@param dmg number
---@param vitality number
---@return number
function CS.Barotrauma.EnemyAIController.GetRelativeDamage(dmg, vitality) end

---@param attackLimb CS.Barotrauma.Limb
---@param target CS.Barotrauma.Character
---@param targetLimbType? CS.Barotrauma.LimbType
---@return CS.Barotrauma.Limb
function CS.Barotrauma.EnemyAIController.GetTargetLimb(attackLimb, target, targetLimbType) end

---@private
---@param target CS.Barotrauma.AITarget
---@param addIfNotFound? boolean
---@param keepAlive? boolean
---@return CS.Barotrauma.AITargetMemory
function CS.Barotrauma.EnemyAIController.GetTargetMemory(target, addIfNotFound, keepAlive) end

---@private
---@param targetTag CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.CharacterParams.TargetParams
---@overload fun(targetingTags: (fun(): CS.Barotrauma.Identifier)): fun(): CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.EnemyAIController.GetTargetParams(targetTag) end

---@private
---@param aiTarget CS.Barotrauma.AITarget
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.EnemyAIController.GetTargetingTags(aiTarget) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.HandleLaddersAndPlatforms(deltaTime) end

---@param target CS.Barotrauma.AITarget
function CS.Barotrauma.EnemyAIController.IgnoreTarget(target) end

---@private
---@param other CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsAttackingOwner(other) end

---@param c CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsBeingChasedBy(c) end

---@private
---@param deltaTime number
---@param steerPos CS.Microsoft.Xna.Framework.Vector2
---@param collisionCategory? CS.FarseerPhysics.Dynamics.Category
---@return boolean
function CS.Barotrauma.EnemyAIController.IsBlocked(deltaTime, steerPos, collisionCategory) end

---@param target CS.Barotrauma.Character
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsLatchedTo(target, character) end

---@param target CS.Barotrauma.Character
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsLatchedToSomeoneElse(target, character) end

---@private
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@return boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.EnemyAIController.IsPositionInsideAllowedZone(pos) end

--- Has the other character made enough damage to provoked this one? Used with AttackWhenProvoked.
---@private
---@param otherCharacter CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsProvokedBy(otherCharacter) end

---@private
---@param target CS.Barotrauma.AITarget
---@param otherTarget CS.Barotrauma.AITarget
---@return boolean
function CS.Barotrauma.EnemyAIController.IsSameTarget(target, otherTarget) end

---@param target CS.Barotrauma.Character
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EnemyAIController.IsTargetBeingChasedBy(target, character) end

---@private
---@param target CS.Barotrauma.AITarget
---@return boolean
function CS.Barotrauma.EnemyAIController.IsTargetInPlayerTeam(target) end

---@private
---@param attackingLimb CS.Barotrauma.Limb
---@param currentContexts fun(): CS.Barotrauma.AttackContext
---@param target CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.EnemyAIController.IsValidAttack(attackingLimb, currentContexts, target) end

---@param trigger CS.Barotrauma.StatusEffect.AITrigger
function CS.Barotrauma.EnemyAIController.LaunchTrigger(trigger) end

---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.EnemyAIController.OnAttacked(attacker, attackResult) end

---@protected
---@param from CS.Barotrauma.AIState
---@param to CS.Barotrauma.AIState
function CS.Barotrauma.EnemyAIController.OnStateChanged(from, to) end

---@protected
---@param previousTarget CS.Barotrauma.AITarget
---@param newTarget CS.Barotrauma.AITarget
function CS.Barotrauma.EnemyAIController.OnTargetChanged(previousTarget, newTarget) end

function CS.Barotrauma.EnemyAIController.ReevaluateAttacks() end

---@private
function CS.Barotrauma.EnemyAIController.ReleaseDragTargets() end

--- Lets go of the target the character is currently eating (grabbing)
---@private
---@param resetAiState? boolean
function CS.Barotrauma.EnemyAIController.ReleaseEatingTarget(resetAiState) end

---@private
function CS.Barotrauma.EnemyAIController.ResetOriginalState() end

---@private
---@param targetParams CS.Barotrauma.CharacterParams.TargetParams
function CS.Barotrauma.EnemyAIController.ResetParams(targetParams) end

---@param target CS.Barotrauma.AITarget
---@overload fun(target: CS.Barotrauma.AITarget, priority: number)
function CS.Barotrauma.EnemyAIController.SelectTarget(target) end

---@private
---@param timer? number
function CS.Barotrauma.EnemyAIController.SetAimTimer(timer) end

---@private
function CS.Barotrauma.EnemyAIController.SetStateResetTimer() end

--- Set the submarine(s) the monster won't attack. Applies to hulls, structures and static items (items without a physics body) belonging to these submarines. Does not apply to non-static items, e.g. flares or other provocative items.
---@param submarine CS.Barotrauma.Submarine
---@param includeOwnSub? boolean
---@param includeConnectedSubs? boolean
---@param clearExisting? boolean
function CS.Barotrauma.EnemyAIController.SetUnattackableSubmarines(submarine, includeOwnSub, includeConnectedSubs, clearExisting) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.SteerInsideLevel(deltaTime) end

---@param wall CS.Barotrauma.Structure
---@param section CS.Barotrauma.WallSection
---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@return boolean
---@overload fun(gap: CS.Barotrauma.Gap, targetWorldPos: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, maxDistance?: number, attemptColliderReorientationWithTightGaps?: boolean): boolean
function CS.Barotrauma.EnemyAIController.SteerThroughGap(wall, section, targetWorldPos, deltaTime) end

--- Try to break any doors on the character's current path.
---@private
---@param pathSteering CS.Barotrauma.IndoorsSteeringManager
---@param targetHull CS.Barotrauma.Hull
---@return boolean
function CS.Barotrauma.EnemyAIController.TryBreakDoorsInPath(pathSteering, targetHull) end

--- Resets the target's state to the original value defined in the xml.
---@private
---@param tag CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.EnemyAIController.TryResetOriginalState(tag) end

---@private
---@param deltaTime number
---@return boolean
function CS.Barotrauma.EnemyAIController.TrySteerThroughGaps(deltaTime) end

---@param deltaTime number
function CS.Barotrauma.EnemyAIController.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.UpdateAttack(deltaTime) end

--- Executes some specific behavior if the character is not ready to attack yet. Returns true if the character can attack now.
---@private
---@param currentAttackLimb CS.Barotrauma.Limb
---@param behaviorIfCantAttack fun()
---@return boolean
function CS.Barotrauma.EnemyAIController.UpdateBehaviorIfCantAttackYet(currentAttackLimb, behaviorIfCantAttack) end

---@private
function CS.Barotrauma.EnemyAIController.UpdateCurrentMemoryLocation() end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.UpdateEating(deltaTime) end

---@private
---@param attackWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
---@param followThrough boolean
---@param checkBlocking? boolean
---@param avoidObstacles? boolean
---@return boolean
function CS.Barotrauma.EnemyAIController.UpdateFallBack(attackWorldPos, deltaTime, followThrough, checkBlocking, avoidObstacles) end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.UpdateFollow(deltaTime) end

---@private
---@param deltaTime number
---@param followLastTarget? boolean
function CS.Barotrauma.EnemyAIController.UpdateIdle(deltaTime, followLastTarget) end

---@private
---@param deltaTime number
---@param attackSimPos CS.Microsoft.Xna.Framework.Vector2
---@param damageTarget CS.Barotrauma.IDamageable
---@param distance? number
---@param targetLimb CS.Barotrauma.Limb
---@return boolean
function CS.Barotrauma.EnemyAIController.UpdateLimbAttack(deltaTime, attackSimPos, damageTarget, distance, targetLimb) end

---@private
---@param deltaTime number
---@param followLastTarget? boolean
function CS.Barotrauma.EnemyAIController.UpdatePatrol(deltaTime, followLastTarget) end

function CS.Barotrauma.EnemyAIController.UpdateTargets() end

---@private
---@param deltaTime number
function CS.Barotrauma.EnemyAIController.UpdateTriggers(deltaTime) end

---@private
---@param requiredHoleCount integer
function CS.Barotrauma.EnemyAIController.UpdateWallTarget(requiredHoleCount) end

---@generic T
---@param generic0 userdata
---@return boolean
---@return T
function CS.Barotrauma.EnemyAIController.TryGetAttackTarget(generic0) end

---@class CS.Barotrauma.EnemyAIController.WallTarget
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field SectionIndex integer
---@field Structure CS.Barotrauma.Structure
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, structure: CS.Barotrauma.Structure, sectionIndex?: integer): CS.Barotrauma.EnemyAIController.WallTarget
CS.Barotrauma.EnemyAIController.WallTarget = {}

---@enum CS.Barotrauma.EnemyHealthBarMode
CS.Barotrauma.EnemyHealthBarMode = {
    ShowAll = 0,
    BossHealthBarsOnly = 1,
    HideAll = 2,
}

---@enum CS.Barotrauma.EnemyTargetingRestrictions
CS.Barotrauma.EnemyTargetingRestrictions = {
    None = 0,
    PlayerCharacters = 1,
    PlayerSubmarines = 2,
}

---@class CS.Barotrauma.Entity
---@field AiTarget CS.Barotrauma.AITarget
--- Which content package is this entity from (if it's something like an item or a character that's loaded from a package, otherwise we assume it's the vanilla package).
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field EntityCount integer
---@field ErrorLine string
--- Means the item no longer has any persistent, unique ID that it can be safely referred by. Normally set after the item has been removed, but may be manually freed for "temporary" entities such as gaps on walls.
---@field IdFreed boolean
--- Indetectable characters can't be spotted by AIs and aren't visible on the sonar or health scanner.
---@field InDetectable boolean
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Removed boolean
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SpawnTime number
---@field Submarine CS.Barotrauma.Submarine
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field CreationIndex string
---@field CreationStackTrace string
--- Unique, but non-persistent identifier. Stays the same if the entities are created in the exactly same order, but doesn't persist e.g. between the rounds.
---@field ID integer
---@field protected aiTarget CS.Barotrauma.AITarget
---@field private spawnTime number
---@field DummyID integer
---@field EntitySpawnerID integer
---@field MaxEntityCount integer
---@field NullEntityID integer
---@field ReservedIDStart integer
---@field RespawnManagerID integer
---@field Spawner CS.Barotrauma.EntitySpawner
---@field private creationCounter string
---@field private creationCounterMutex any
---@field private dictionary table<integer, CS.Barotrauma.Entity>
CS.Barotrauma.Entity = {}

---@protected
---@param id integer
---@param submarine CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.Entity.DetermineID(id, submarine) end

---@param count integer
---@param filename string
function CS.Barotrauma.Entity.DumpIds(count, filename) end

--- Find an entity based on the ID
---@param ID integer
---@return CS.Barotrauma.Entity
function CS.Barotrauma.Entity.FindEntityByID(ID) end

---@private
---@param idOffset integer
---@return integer
function CS.Barotrauma.Entity.FindFreeId(idOffset) end

--- Finds a contiguous block of free IDs of at least the given size
---@param minBlockSize integer
---@return integer
function CS.Barotrauma.Entity.FindFreeIdBlock(minBlockSize) end

--- Removes the entity from the entity dictionary and frees up the ID it was using.
function CS.Barotrauma.Entity.FreeID() end

---@return fun(): CS.Barotrauma.Entity
function CS.Barotrauma.Entity.GetEntities() end

function CS.Barotrauma.Entity.Remove() end

function CS.Barotrauma.Entity.RemoveAll() end

---@class CS.Barotrauma.EntityGrid
---@field WorldRect CS.Microsoft.Xna.Framework.Rectangle
---@field Submarine CS.Barotrauma.Submarine
---@field private allEntities CS.Barotrauma.MapEntity[]
---@field private cellSize number
---@field private entities CS.Barotrauma.MapEntity[][]
---@field private limits CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(submarine: CS.Barotrauma.Submarine, cellSize: number): CS.Barotrauma.EntityGrid
---@overload fun(worldRect: CS.Microsoft.Xna.Framework.Rectangle, cellSize: number): CS.Barotrauma.EntityGrid
CS.Barotrauma.EntityGrid = {}

function CS.Barotrauma.EntityGrid.Clear() end

---@return fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.EntityGrid.GetAllEntities() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.MapEntity[]
function CS.Barotrauma.EntityGrid.GetEntities(position) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2): CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.EntityGrid.GetIndices(rect) end

---@private
function CS.Barotrauma.EntityGrid.InitializeGrid() end

---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.EntityGrid.InsertEntity(entity) end

---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.EntityGrid.RemoveEntity(entity) end

---@class CS.Barotrauma.EntitySpawner: CS.Barotrauma.Entity
---@field receivedEvents CS.System.ValueTuple<CS.Barotrauma.Entity, boolean>[]
---@field private spawnOrRemoveQueue fun(): CS.Barotrauma.Either<CS.Barotrauma.EntitySpawner.IEntitySpawnInfo, CS.Barotrauma.EntitySpawner.EntityRemoveInfo>
---@overload fun(): CS.Barotrauma.EntitySpawner
CS.Barotrauma.EntitySpawner = {}

---@param speciesName CS.Barotrauma.Identifier
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param onSpawn fun(obj: CS.Barotrauma.Character)
---@overload fun(speciesName: CS.Barotrauma.Identifier, position: CS.Microsoft.Xna.Framework.Vector2, sub: CS.Barotrauma.Submarine, onSpawn: (fun(obj: CS.Barotrauma.Character)))
---@overload fun(speciesName: CS.Barotrauma.Identifier, worldPosition: CS.Microsoft.Xna.Framework.Vector2, characterInfo: CS.Barotrauma.CharacterInfo, onSpawn: (fun(obj: CS.Barotrauma.Character)))
function CS.Barotrauma.EntitySpawner.AddCharacterToSpawnQueue(speciesName, worldPosition, onSpawn) end

---@param entity CS.Barotrauma.Entity
---@param onRemoved fun(obj: CS.Barotrauma.Entity)
function CS.Barotrauma.EntitySpawner.AddEntityToRemoveQueue(entity, onRemoved) end

---@param item CS.Barotrauma.Item
---@param onRemoved fun(obj: CS.Barotrauma.Entity)
function CS.Barotrauma.EntitySpawner.AddItemToRemoveQueue(item, onRemoved) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param condition number | nil
---@param quality integer | nil
---@param onSpawned fun(obj: CS.Barotrauma.Item)
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, position: CS.Microsoft.Xna.Framework.Vector2, sub: CS.Barotrauma.Submarine, condition: (number | nil), quality: (integer | nil), onSpawned: (fun(obj: CS.Barotrauma.Item)))
---@overload fun(itemPrefab: CS.Barotrauma.ItemPrefab, inventory: CS.Barotrauma.Inventory, condition: (number | nil), quality: (integer | nil), onSpawned: (fun(obj: CS.Barotrauma.Item)), spawnIfInventoryFull?: boolean, ignoreLimbSlots?: boolean, slot?: CS.Barotrauma.InvSlotType)
function CS.Barotrauma.EntitySpawner.AddItemToSpawnQueue(itemPrefab, worldPosition, condition, quality, onSpawned) end

---@param message CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.EntitySpawner.ClientEventRead(message, sendingTime) end

---@param predicate fun(obj: CS.Barotrauma.EntitySpawner.IEntitySpawnInfo): boolean
---@return integer
function CS.Barotrauma.EntitySpawner.CountSpawnQueue(predicate) end

---@param entity CS.Barotrauma.Entity
---@return boolean
function CS.Barotrauma.EntitySpawner.IsInRemoveQueue(entity) end

---@param predicate fun(obj: CS.Barotrauma.EntitySpawner.IEntitySpawnInfo): boolean
---@return boolean
function CS.Barotrauma.EntitySpawner.IsInSpawnQueue(predicate) end

---@param createNetworkEvents? boolean
function CS.Barotrauma.EntitySpawner.ProcessAll(createNetworkEvents) end

function CS.Barotrauma.EntitySpawner.Reset() end

---@return string
function CS.Barotrauma.EntitySpawner.ToString() end

---@param createNetworkEvents? boolean
function CS.Barotrauma.EntitySpawner.Update(createNetworkEvents) end

---@class CS.Barotrauma.EntitySpawner.CharacterSpawnInfo
---@field CharacterInfo CS.Barotrauma.CharacterInfo
---@field Identifier CS.Barotrauma.Identifier
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field private onSpawned fun(obj: CS.Barotrauma.Character)
---@overload fun(identifier: CS.Barotrauma.Identifier, worldPosition: CS.Microsoft.Xna.Framework.Vector2, onSpawn: (fun(obj: CS.Barotrauma.Character))): CS.Barotrauma.EntitySpawner.CharacterSpawnInfo
---@overload fun(identifier: CS.Barotrauma.Identifier, position: CS.Microsoft.Xna.Framework.Vector2, sub: CS.Barotrauma.Submarine, onSpawn: (fun(obj: CS.Barotrauma.Character))): CS.Barotrauma.EntitySpawner.CharacterSpawnInfo
---@overload fun(identifier: CS.Barotrauma.Identifier, position: CS.Microsoft.Xna.Framework.Vector2, characterInfo: CS.Barotrauma.CharacterInfo, onSpawn: (fun(obj: CS.Barotrauma.Character))): CS.Barotrauma.EntitySpawner.CharacterSpawnInfo
CS.Barotrauma.EntitySpawner.CharacterSpawnInfo = {}

---@param spawnedCharacter CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.CharacterSpawnInfo.OnSpawned(spawnedCharacter) end

---@return CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.CharacterSpawnInfo.Spawn() end

---@class CS.Barotrauma.EntitySpawner.EntityRemoveInfo
---@field Entity CS.Barotrauma.Entity
---@field OnRemoved fun(obj: CS.Barotrauma.Entity)
---@overload fun(entity: CS.Barotrauma.Entity, onRemoved: (fun(obj: CS.Barotrauma.Entity))): CS.Barotrauma.EntitySpawner.EntityRemoveInfo
CS.Barotrauma.EntitySpawner.EntityRemoveInfo = {}

---@class CS.Barotrauma.EntitySpawner.IEntitySpawnInfo
CS.Barotrauma.EntitySpawner.IEntitySpawnInfo = {}

---@param entity CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.IEntitySpawnInfo.OnSpawned(entity) end

---@return CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.IEntitySpawnInfo.Spawn() end

---@class CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo
---@field Name string
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field private onSpawned fun(obj: CS.Barotrauma.Character)
---@overload fun(name: string, worldPosition: CS.Microsoft.Xna.Framework.Vector2, onSpawn: (fun(obj: CS.Barotrauma.Character))): CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo
CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo = {}

---@param spawnedCharacter CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo.OnSpawned(spawnedCharacter) end

---@return CS.Barotrauma.Entity
function CS.Barotrauma.EntitySpawner.SubmarineSpawnInfo.Spawn() end

---@class CS.Barotrauma.EscortMission: CS.Barotrauma.Mission
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
--- Number of escorted characters by default.
---@field private baseEscortedCharacters integer
---@field private calculatedReward integer
---@field private characterStatusEffects table<CS.Barotrauma.HumanPrefab, CS.Barotrauma.StatusEffect[]>
---@field private missionSub CS.Barotrauma.Submarine
--- A scaling factor for the number of escorted characters, relative to the recommended crew size of the sub. The total amount of escorted characters is calculated as baseEscortedCharacters + scalingEscortedCharacters * (RecommendedCrewSizeMin + RecommendedCrewSizeMax) / 2
---@field private scalingEscortedCharacters number
--- Dialog tag the terrorists use in their dialog when they become hostile.
---@field private terroristAnnounceDialogTag string
--- The probability for the escorted characters to be "terrorists" (turning them hostile when the sub has progressed enough in the level). A value of 0.5 would mean about half of the characters are terrorist, 1 would mean they all are. There's 20% of randomness applied to the value to make it less predictable.
---@field private terroristChance number
---@field private terroristCharacters CS.Barotrauma.Character[]
---@field private terroristDistanceSquared number
---@field private terroristItemConfig CS.Barotrauma.ContentXElement
---@field private terroristsShouldAct boolean
---@field private vipCharacter CS.Barotrauma.Character
---@field private TerroristTeamChangeIdentifier string
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.EscortMission
CS.Barotrauma.EscortMission = {}

---@private
function CS.Barotrauma.EscortMission.CalculateReward() end

---@private
---@param inMission? boolean
---@return integer
function CS.Barotrauma.EscortMission.CalculateScalingEscortedCharacterCount(inMission) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.EscortMission.ClientReadInitial(msg) end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.EscortMission.DetermineCompleted(transitionType) end

---@protected
---@param completed boolean
function CS.Barotrauma.EscortMission.EndMissionSpecific(completed) end

---@param sub CS.Barotrauma.Submarine
---@return number
function CS.Barotrauma.EscortMission.GetBaseReward(sub) end

---@private
function CS.Barotrauma.EscortMission.InitCharacters() end

---@private
function CS.Barotrauma.EscortMission.InitEscort() end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EscortMission.IsAlive(character) end

---@private
---@param characterList fun(): CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EscortMission.NonTerroristsStillAlive(characterList) end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.EscortMission.StartMissionSpecific(level) end

---@private
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.EscortMission.Survived(character) end

---@private
function CS.Barotrauma.EscortMission.TryToTriggerTerrorists() end

---@protected
---@param deltaTime number
function CS.Barotrauma.EscortMission.UpdateMissionSpecific(deltaTime) end

---@class CS.Barotrauma.Event
---@field DebugDrawPos CS.Microsoft.Xna.Framework.Vector2
---@field Initialized boolean
---@field IsFinished boolean
---@field ParentSet CS.Barotrauma.EventSet
---@field Prefab CS.Barotrauma.EventPrefab
---@field RandomSeed integer
---@field SpawnPosFilter fun(arg: CS.Barotrauma.Level.InterestingPosition): boolean
---@field TriggeringMission CS.Barotrauma.Mission
---@field protected isFinished boolean
---@field protected prefab CS.Barotrauma.EventPrefab
---@field Finished CS.EventFacade<fun()>
---@overload fun(prefab: CS.Barotrauma.EventPrefab, seed: integer): CS.Barotrauma.Event
CS.Barotrauma.Event = {}

function CS.Barotrauma.Event.Finish() end

---@return string
function CS.Barotrauma.Event.GetDebugInfo() end

---@return fun(): CS.Barotrauma.ContentFile
function CS.Barotrauma.Event.GetFilesToPreload() end

---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.Event.Init(parentSet) end

---@protected
---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.Event.InitEventSpecific(parentSet) end

---@return boolean
function CS.Barotrauma.Event.LevelMeetsRequirements() end

---@return string
function CS.Barotrauma.Event.ToString() end

---@param deltaTime number
function CS.Barotrauma.Event.Update(deltaTime) end

---@class CS.Barotrauma.EventAction
---@field ParentMission CS.Barotrauma.Mission
---@field ParentEvent CS.Barotrauma.ScriptedEvent
CS.Barotrauma.EventAction = {}

---@protected
---@param entity CS.Barotrauma.Entity
---@param hullTag CS.Barotrauma.Identifier
---@param linkedHullTag CS.Barotrauma.Identifier
function CS.Barotrauma.EventAction.ApplyTagsToHulls(entity, hullTag, linkedHullTag) end

---@return boolean
function CS.Barotrauma.EventAction.CanBeFinished() end

---@protected
---@return string
function CS.Barotrauma.EventAction.GetEventDebugName() end

---@return fun(): CS.Barotrauma.EventAction
function CS.Barotrauma.EventAction.GetSubActions() end

---@param scriptedEvent CS.Barotrauma.ScriptedEvent
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.EventAction
function CS.Barotrauma.EventAction.Instantiate(scriptedEvent, element) end

--- Has the action finished.
---@param goToLabel string
---@return boolean
---@return string
function CS.Barotrauma.EventAction.IsFinished(goToLabel) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.EventAction.Reset(shouldEndConversations) end

---@param goTo string
---@return boolean
function CS.Barotrauma.EventAction.SetGoToTarget(goTo) end

--- Rich test to display in debugdraw
---@return string
function CS.Barotrauma.EventAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.EventAction.Update(deltaTime) end

---@class CS.Barotrauma.EventAction.SubactionGroup
---@field CurrentSubAction CS.Barotrauma.EventAction
---@field Actions CS.Barotrauma.EventAction[]
---@field private currentSubAction integer
---@overload fun(scriptedEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.EventAction.SubactionGroup
CS.Barotrauma.EventAction.SubactionGroup = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.EventAction.SubactionGroup.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.EventAction.SubactionGroup.Reset(shouldEndConversations) end

---@param goTo string
---@return boolean
function CS.Barotrauma.EventAction.SubactionGroup.SetGoToTarget(goTo) end

---@param deltaTime number
function CS.Barotrauma.EventAction.SubactionGroup.Update(deltaTime) end

---@class CS.Barotrauma.EventConversationNode: CS.Barotrauma.EventTextDisplayNode
---@field protected ShowOptions boolean
---@overload fun(type: CS.System.Type, name: string): CS.Barotrauma.EventConversationNode
CS.Barotrauma.EventConversationNode = {}

---@class CS.Barotrauma.EventEditorNodeConnection
---@field Attribute string
---@field EndConversation boolean
---@field ID integer
---@field OptionText string
---@field OverrideValue any
---@field PropertyInfo CS.System.Reflection.PropertyInfo
---@field Type CS.Barotrauma.NodeConnectionType
---@field ValueType CS.System.Type
---@field private WrappedValue string
---@field ConnectedTo CS.Barotrauma.EventEditorNodeConnection[]
---@field DrawRectangle CS.Microsoft.Xna.Framework.Rectangle
---@field Parent CS.Barotrauma.EditorNode
---@field private actualValue any
---@field private bgColor CS.Microsoft.Xna.Framework.Color
---@field private optionText string
---@field private outlineColor CS.Microsoft.Xna.Framework.Color
---@field private overrideValue any
---@field private wrappedValue string
---@field private defaultColor CS.Microsoft.Xna.Framework.Color
---@field private pinkColor CS.Microsoft.Xna.Framework.Color
---@field private purpleColor CS.Microsoft.Xna.Framework.Color
---@field private yellowColor CS.Microsoft.Xna.Framework.Color
---@overload fun(parent: CS.Barotrauma.EditorNode, type: CS.Barotrauma.NodeConnectionType, attribute?: string, valueType: CS.System.Type, propertyInfo: CS.System.Reflection.PropertyInfo): CS.Barotrauma.EventEditorNodeConnection
CS.Barotrauma.EventEditorNodeConnection = {}

---@param otherNode CS.Barotrauma.EventEditorNodeConnection
---@return boolean
function CS.Barotrauma.EventEditorNodeConnection.CanConnect(otherNode) end

function CS.Barotrauma.EventEditorNodeConnection.ClearConnections() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param parentRectangle CS.Microsoft.Xna.Framework.Rectangle
---@param yOffset integer
function CS.Barotrauma.EventEditorNodeConnection.Draw(spriteBatch, parentRectangle, yOffset) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param yOffset integer
---@param width? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.EventEditorNodeConnection.DrawConnections(spriteBatch, yOffset, width, overrideColor) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param text string
---@param fullText string
function CS.Barotrauma.EventEditorNodeConnection.DrawLabel(spriteBatch, pos, text, fullText) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param yOffset integer
---@param width? number
---@param overrideColor CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.EventEditorNodeConnection.DrawSquareLine(spriteBatch, position, yOffset, width, overrideColor) end

---@param valueType CS.System.Type
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.EventEditorNodeConnection.GetPropertyColor(valueType) end

---@private
---@param parentRectangle CS.Microsoft.Xna.Framework.Rectangle
---@param yOffset integer
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.EventEditorNodeConnection.GetRenderPos(parentRectangle, yOffset) end

---@return any
function CS.Barotrauma.EventEditorNodeConnection.GetValue() end
