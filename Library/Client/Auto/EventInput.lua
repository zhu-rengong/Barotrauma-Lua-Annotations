---@meta

--- Auto-generated from Barotrauma
--- Namespace: EventInput

---@alias CS.EventInput.CharEnteredHandler fun(sender: any, e: CS.EventInput.CharacterEventArgs)

---@class CS.EventInput.CharacterEventArgs
---@field AltPressed boolean
---@field Character string
---@field ExtendedKey boolean
---@field Param integer
---@field PreviousState boolean
---@field RepeatCount integer
---@field TransitionState boolean
---@overload fun(Character: string, Param: integer): CS.EventInput.CharacterEventArgs
CS.EventInput.CharacterEventArgs = {}

---@alias CS.EventInput.EditingTextHandler fun(sender: any, e: CS.Microsoft.Xna.Framework.TextEditingEventArgs)

---@class CS.EventInput.EventInput
---@field private initialized boolean
--- Raised when the user is editing text and IME is in progress.
---@field EditingText CS.EventFacade<fun(sender: any, e: CS.Microsoft.Xna.Framework.TextEditingEventArgs)>
CS.EventInput.EventInput = {}

--- Initialize the TextInput with the given GameWindow.
---@param window CS.Microsoft.Xna.Framework.GameWindow
function CS.EventInput.EventInput.Initialize(window) end

---@param character string
function CS.EventInput.EventInput.OnCharEntered(character) end

---@private
---@param sender any
---@param e CS.Microsoft.Xna.Framework.TextInputEventArgs
function CS.EventInput.EventInput.ReceiveInput(sender, e) end

---@private
---@param sender any
---@param e CS.Microsoft.Xna.Framework.TextInputEventArgs
function CS.EventInput.EventInput.ReceiveKeyDown(sender, e) end

---@private
---@param sender any
---@param e CS.Microsoft.Xna.Framework.TextEditingEventArgs
function CS.EventInput.EventInput.ReceiveTextEditing(sender, e) end

---@class CS.EventInput.IKeyboardSubscriber
---@field Selected boolean
CS.EventInput.IKeyboardSubscriber = {}

---@param command string
function CS.EventInput.IKeyboardSubscriber.ReceiveCommandInput(command) end

---@param text string
---@param start integer
---@param length integer
function CS.EventInput.IKeyboardSubscriber.ReceiveEditingInput(text, start, length) end

---@param key CS.Microsoft.Xna.Framework.Input.Keys
function CS.EventInput.IKeyboardSubscriber.ReceiveSpecialInput(key) end

---@param inputChar string
---@overload fun(text: string)
function CS.EventInput.IKeyboardSubscriber.ReceiveTextInput(inputChar) end

---@class CS.EventInput.KeyEventArgs
---@field Character string
---@field KeyCode CS.Microsoft.Xna.Framework.Input.Keys
---@overload fun(KeyCode: CS.Microsoft.Xna.Framework.Input.Keys, Character: string): CS.EventInput.KeyEventArgs
CS.EventInput.KeyEventArgs = {}

---@alias CS.EventInput.KeyEventHandler fun(sender: any, e: CS.EventInput.KeyEventArgs)

---@class CS.EventInput.KeyboardDispatcher
---@field Subscriber CS.EventInput.IKeyboardSubscriber
---@field private _subscriber CS.EventInput.IKeyboardSubscriber
---@overload fun(window: CS.Microsoft.Xna.Framework.GameWindow): CS.EventInput.KeyboardDispatcher
CS.EventInput.KeyboardDispatcher = {}

---@private
---@param sender any
---@param e CS.EventInput.CharacterEventArgs
function CS.EventInput.KeyboardDispatcher.EventInput_CharEntered(sender, e) end

---@param sender any
---@param e CS.EventInput.KeyEventArgs
function CS.EventInput.KeyboardDispatcher.EventInput_KeyDown(sender, e) end

---@param sender any
---@param e CS.Microsoft.Xna.Framework.TextEditingEventArgs
function CS.EventInput.KeyboardDispatcher.EventInput_TextEditing(sender, e) end
