---@meta

--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Namespace: <global>

---@class CS.StatusEffectHookAction
---@field private _element CS.System.Xml.Linq.XElement
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@field private _hookIdentifier string
---@field private _statusEffect CS.Barotrauma.StatusEffect
---@overload fun(element: CS.System.Xml.Linq.XElement, statusEffect: CS.Barotrauma.StatusEffect, eventService: CS.Barotrauma.LuaCs.IEventService): CS.StatusEffectHookAction
CS.StatusEffectHookAction = {}

---@param effectParams CS.Barotrauma.Plugins.StatusEffectParams
function CS.StatusEffectHookAction.Apply(effectParams) end

---@class CS.StatusEffectService
---@field IsDisposed boolean
---@field private _eventService CS.Barotrauma.LuaCs.IEventService
---@overload fun(eventService: CS.Barotrauma.LuaCs.IEventService): CS.StatusEffectService
CS.StatusEffectService = {}

---@param statusEffect CS.Barotrauma.StatusEffect
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Plugins.IStatusEffectAction
function CS.StatusEffectService.Create(statusEffect, element) end

function CS.StatusEffectService.Dispose() end

---@return CS.FluentResults.Result
function CS.StatusEffectService.Reset() end

---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.StatusEffectService.SupportsElement(element) end
