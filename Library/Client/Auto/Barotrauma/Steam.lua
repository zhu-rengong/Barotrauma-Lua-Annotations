---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Steam

---@class CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail
---@field ItemId string
---@field Loading boolean
---@field Texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private TextureRefs table<string, CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.RefCounter>
---@overload fun(item: CS.Steamworks.Ugc.Item, cancellationToken: CS.System.Threading.CancellationToken): CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail
CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail = {}

function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.Dispose() end

---@param obj any
---@return boolean
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.Equals(obj) end

---@return integer
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.GetHashCode() end

---@private
---@async
---@param item CS.Steamworks.Ugc.Item
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.Microsoft.Xna.Framework.Graphics.Texture2D>
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.GetTexture(item, cancellationToken) end

---@private
---@param itemId string
---@return fun(obj: CS.System.Threading.Tasks.Task)
function CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.SaveTextureToRefCounter(itemId) end

---@class CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.RefCounter
---@field package Count integer
---@field package Loading boolean
---@field package Texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(): CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.RefCounter
CS.Barotrauma.Steam.SteamManager.Workshop.ItemThumbnail.RefCounter = {}

---@class CS.Barotrauma.Steam.WorkshopMenu
---@field protected bbTagRegex CS.System.Text.RegularExpressions.Regex
CS.Barotrauma.Steam.WorkshopMenu = {}

---@protected
---@param parent CS.Barotrauma.GUIComponent
---@param id CS.Barotrauma.Identifier
---@param action fun()
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Steam.WorkshopMenu.CreateActionCarrier(parent, id, action) end

---@protected
---@param workshopItem CS.Steamworks.Ugc.Item
---@param container CS.Barotrauma.GUIListBox
function CS.Barotrauma.Steam.WorkshopMenu.CreateBBCodeElement(workshopItem, container) end

---@protected
---@param mod CS.Barotrauma.ContentPackage
---@param uiElement CS.Barotrauma.GUIComponent
---@param nameText CS.Barotrauma.GUITextBlock
function CS.Barotrauma.Steam.WorkshopMenu.CreateModErrorInfo(mod, uiElement, nameText) end

---@protected
---@param searchRectT CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUITextBox
function CS.Barotrauma.Steam.WorkshopMenu.CreateSearchBox(searchRectT) end

---@protected
---@param parent CS.Barotrauma.GUILayoutGroup
---@param str CS.Barotrauma.LocalizedString
---@param font CS.Barotrauma.GUIFont
---@param heightScale? number
---@return CS.Barotrauma.GUITextBlock
function CS.Barotrauma.Steam.WorkshopMenu.Label(parent, str, font, heightScale) end

---@protected
---@param p CS.Barotrauma.ContentPackage
---@param query string
---@return boolean
function CS.Barotrauma.Steam.WorkshopMenu.ModNameMatches(p, query) end

---@protected
---@param parent CS.Barotrauma.GUILayoutGroup
---@param heightScale? number
---@return CS.Barotrauma.RectTransform
function CS.Barotrauma.Steam.WorkshopMenu.NewItemRectT(parent, heightScale) end

---@protected
---@param v number
---@return string
function CS.Barotrauma.Steam.WorkshopMenu.Percentage(v) end

---@protected
---@param v number
---@return integer
function CS.Barotrauma.Steam.WorkshopMenu.Round(v) end

---@protected
---@param parent CS.Barotrauma.GUILayoutGroup
---@param heightScale number
---@param text string
---@return CS.Barotrauma.GUITextBox
function CS.Barotrauma.Steam.WorkshopMenu.ScrollableTextBox(parent, heightScale, text) end

---@protected
---@param parent CS.Barotrauma.GUILayoutGroup
---@param height? number
function CS.Barotrauma.Steam.WorkshopMenu.Spacer(parent, height) end

---@protected
function CS.Barotrauma.Steam.WorkshopMenu.UpdateModListItemVisibility() end

---@protected
---@generic T
---@param generic0 userdata
---@param parent CS.Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param values fun(): T
---@param currentValue T
---@param setter fun(obj: T)
---@param heightScale? number
---@return CS.Barotrauma.GUIDropDown
function CS.Barotrauma.Steam.WorkshopMenu.Dropdown(generic0, parent, textFunc, values, currentValue, setter, heightScale) end

---@protected
---@generic T
---@param generic0 userdata
---@param parent CS.Barotrauma.GUILayoutGroup
---@param textFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param currentValue T
---@param setter fun(obj: T)
---@return CS.Barotrauma.GUIDropDown
function CS.Barotrauma.Steam.WorkshopMenu.DropdownEnum(generic0, parent, textFunc, currentValue, setter) end

---@protected
---@generic T
---@param generic0 userdata
---@param dropdown CS.Barotrauma.GUIDropDown
---@param textFunc fun(arg: T): CS.Barotrauma.LocalizedString
---@param values fun(): T
---@param currentValue T
---@param setter fun(obj: T)
function CS.Barotrauma.Steam.WorkshopMenu.SwapDropdownValues(generic0, dropdown, textFunc, values, currentValue, setter) end
