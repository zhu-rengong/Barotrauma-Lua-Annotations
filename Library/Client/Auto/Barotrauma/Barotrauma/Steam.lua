---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Steam

---@class Barotrauma.Steam.WorkshopMenu: System.Object
---@field protected bbTagRegex System.Text.RegularExpressions.Regex
---@overload fun(parent: Barotrauma.GUIFrame): Barotrauma.Steam.WorkshopMenu
CS.Barotrauma.Steam.WorkshopMenu = {}

---@protected
---@param workshopItem Steamworks.Ugc.Item
---@param container Barotrauma.GUIListBox
function CS.Barotrauma.Steam.WorkshopMenu.CreateBBCodeElement(workshopItem, container) end

---@protected
---@nodiscard
---@param parent Barotrauma.GUILayoutGroup
---@param heightScale? System.Single
---@return Barotrauma.RectTransform
function CS.Barotrauma.Steam.WorkshopMenu.NewItemRectT(parent, heightScale) end

---@protected
---@param parent Barotrauma.GUILayoutGroup
---@param height? System.Single
function CS.Barotrauma.Steam.WorkshopMenu.Spacer(parent, height) end

---@protected
---@nodiscard
---@param parent Barotrauma.GUILayoutGroup
---@param str Barotrauma.LocalizedString
---@param font Barotrauma.GUIFont
---@param heightScale? System.Single
---@return Barotrauma.GUITextBlock
function CS.Barotrauma.Steam.WorkshopMenu.Label(parent, str, font, heightScale) end

---@protected
---@nodiscard
---@param parent Barotrauma.GUILayoutGroup
---@param heightScale System.Single
---@param text System.String
---@return Barotrauma.GUITextBox
function CS.Barotrauma.Steam.WorkshopMenu.ScrollableTextBox(parent, heightScale, text) end

---@protected
---@nodiscard
---@param v System.Single
---@return System.Int32
function CS.Barotrauma.Steam.WorkshopMenu.Round(v) end

---@protected
---@nodiscard
---@param v System.Single
---@return System.String
function CS.Barotrauma.Steam.WorkshopMenu.Percentage(v) end

---@protected
---@nodiscard
---@param parent Barotrauma.GUIComponent
---@param id Barotrauma.Identifier
---@param action fun()
---@return Barotrauma.GUIComponent
function CS.Barotrauma.Steam.WorkshopMenu.CreateActionCarrier(parent, id, action) end

---@protected
---@nodiscard
---@param searchRectT Barotrauma.RectTransform
---@return Barotrauma.GUITextBox
function CS.Barotrauma.Steam.WorkshopMenu.CreateSearchBox(searchRectT) end

---@protected
---@param mod Barotrauma.ContentPackage
---@param uiElement Barotrauma.GUIComponent
---@param nameText Barotrauma.GUITextBlock
function CS.Barotrauma.Steam.WorkshopMenu.CreateModErrorInfo(mod, uiElement, nameText) end

---@protected
function CS.Barotrauma.Steam.WorkshopMenu.UpdateModListItemVisibility() end

---@protected
---@nodiscard
---@param p Barotrauma.ContentPackage
---@param query System.String
---@return System.Boolean
function CS.Barotrauma.Steam.WorkshopMenu.ModNameMatches(p, query) end

---@protected
---@nodiscard
---@generic T : System.Enum
---@param generic0 userdata
---@param parent Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): Barotrauma.LocalizedString
---@param currentValue T
---@param setter fun(obj: T)
---@return Barotrauma.GUIDropDown
function CS.Barotrauma.Steam.WorkshopMenu.DropdownEnum(generic0, parent, textFunc, currentValue, setter) end

---@protected
---@nodiscard
---@generic T
---@param generic0 userdata
---@param parent Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): Barotrauma.LocalizedString
---@param values System.Collections.Generic.IReadOnlyList<T>
---@param currentValue T
---@param setter fun(obj: T)
---@param heightScale? System.Single
---@return Barotrauma.GUIDropDown
function CS.Barotrauma.Steam.WorkshopMenu.Dropdown(generic0, parent, textFunc, values, currentValue, setter, heightScale) end

---@protected
---@generic T
---@param generic0 userdata
---@param dropdown Barotrauma.GUIDropDown
---@param textFunc fun(arg: T): Barotrauma.LocalizedString
---@param values System.Collections.Generic.IReadOnlyList<T>
---@param currentValue T
---@param setter fun(obj: T)
function CS.Barotrauma.Steam.WorkshopMenu.SwapDropdownValues(generic0, dropdown, textFunc, values, currentValue, setter) end

---@param parent Barotrauma.GUIFrame
---@return Barotrauma.Steam.WorkshopMenu
function CS.Barotrauma.Steam.WorkshopMenu.__new(parent) end

---@class Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail: System.Object
---@field ItemId System.UInt64
---@field Texture Microsoft.Xna.Framework.Graphics.Texture2D
---@field Loading System.Boolean
---@field private TextureRefs System.Collections.Generic.Dictionary<System.UInt64, Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.RefCounter>
---@overload fun(item: Steamworks.Ugc.Item, cancellationToken: System.Threading.CancellationToken): Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail
CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail = {}

function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.Dispose() end

---@private
---@nodiscard
---@async
---@param item Steamworks.Ugc.Item
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<Microsoft.Xna.Framework.Graphics.Texture2D>
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.GetTexture(item, cancellationToken) end

---@private
---@nodiscard
---@param itemId System.UInt64
---@return fun(obj: System.Threading.Tasks.Task)
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.SaveTextureToRefCounter(itemId) end

---@nodiscard
---@return System.Int32
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.GetHashCode() end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.Equals(obj) end

---@param item Steamworks.Ugc.Item
---@param cancellationToken System.Threading.CancellationToken
---@return Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.__new(item, cancellationToken) end

---@class Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.RefCounter: System.ValueType
---@field package Loading System.Boolean
---@field package Texture Microsoft.Xna.Framework.Graphics.Texture2D
---@field package Count System.Int32
CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.RefCounter = {}
