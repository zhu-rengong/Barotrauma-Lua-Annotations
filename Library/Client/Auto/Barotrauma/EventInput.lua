---@meta
--- Auto-generated from Barotrauma
--- Namespace: EventInput

---@class EventInput.CharacterEventArgs: System.ValueType
---@field Character System.Char
---@field Param System.Int64
---@field RepeatCount System.Int64
---@field ExtendedKey System.Boolean
---@field AltPressed System.Boolean
---@field PreviousState System.Boolean
---@field TransitionState System.Boolean
---@overload fun(Character: System.Char, Param: System.Int64): EventInput.CharacterEventArgs
CS.EventInput.CharacterEventArgs = {}

---@param Character System.Char
---@param Param System.Int64
---@return EventInput.CharacterEventArgs
function CS.EventInput.CharacterEventArgs.__new(Character, Param) end

---@class EventInput.KeyEventArgs: System.ValueType
---@field KeyCode Microsoft.Xna.Framework.Input.Keys
---@field Character System.Char
---@overload fun(KeyCode: Microsoft.Xna.Framework.Input.Keys, Character: System.Char): EventInput.KeyEventArgs
CS.EventInput.KeyEventArgs = {}

---@param KeyCode Microsoft.Xna.Framework.Input.Keys
---@param Character System.Char
---@return EventInput.KeyEventArgs
function CS.EventInput.KeyEventArgs.__new(KeyCode, Character) end

---@alias EventInput.CharEnteredHandler fun(sender: System.Object, e: EventInput.CharacterEventArgs)

---@alias EventInput.KeyEventHandler fun(sender: System.Object, e: EventInput.KeyEventArgs)

---@alias EventInput.EditingTextHandler fun(sender: System.Object, e: Microsoft.Xna.Framework.TextEditingEventArgs)

---@class EventInput.EventInput: System.Object
---@field private initialized System.Boolean
CS.EventInput.EventInput = {}

---@param window Microsoft.Xna.Framework.GameWindow
function CS.EventInput.EventInput.Initialize(window) end

---@private
---@param sender System.Object
---@param e Microsoft.Xna.Framework.TextInputEventArgs
function CS.EventInput.EventInput.ReceiveInput(sender, e) end

---@private
---@param sender System.Object
---@param e Microsoft.Xna.Framework.TextInputEventArgs
function CS.EventInput.EventInput.ReceiveKeyDown(sender, e) end

---@private
---@param sender System.Object
---@param e Microsoft.Xna.Framework.TextEditingEventArgs
function CS.EventInput.EventInput.ReceiveTextEditing(sender, e) end

---@param character System.Char
function CS.EventInput.EventInput.OnCharEntered(character) end

---@class EventInput.IKeyboardSubscriber
---@field Selected System.Boolean
CS.EventInput.IKeyboardSubscriber = {}

---@overload fun(text: System.String)
---@param inputChar System.Char
function CS.EventInput.IKeyboardSubscriber.ReceiveTextInput(inputChar) end

---@param command System.Char
function CS.EventInput.IKeyboardSubscriber.ReceiveCommandInput(command) end

---@param key Microsoft.Xna.Framework.Input.Keys
function CS.EventInput.IKeyboardSubscriber.ReceiveSpecialInput(key) end

---@param text System.String
---@param start System.Int32
---@param length System.Int32
function CS.EventInput.IKeyboardSubscriber.ReceiveEditingInput(text, start, length) end

---@class EventInput.KeyboardDispatcher: System.Object
---@field Subscriber EventInput.IKeyboardSubscriber
---@field private _subscriber EventInput.IKeyboardSubscriber
---@overload fun(window: Microsoft.Xna.Framework.GameWindow): EventInput.KeyboardDispatcher
CS.EventInput.KeyboardDispatcher = {}

---@param sender System.Object
---@param e Microsoft.Xna.Framework.TextEditingEventArgs
function CS.EventInput.KeyboardDispatcher.EventInput_TextEditing(sender, e) end

---@param sender System.Object
---@param e EventInput.KeyEventArgs
function CS.EventInput.KeyboardDispatcher.EventInput_KeyDown(sender, e) end

---@private
---@param sender System.Object
---@param e EventInput.CharacterEventArgs
function CS.EventInput.KeyboardDispatcher.EventInput_CharEntered(sender, e) end

---@param window Microsoft.Xna.Framework.GameWindow
---@return EventInput.KeyboardDispatcher
function CS.EventInput.KeyboardDispatcher.__new(window) end
