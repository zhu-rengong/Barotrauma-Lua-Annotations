---@meta
--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Namespace: -

---@class StatusEffectHookAction: System.Object
---@field private _eventService Barotrauma.LuaCs.IEventService
---@field private _element System.Xml.Linq.XElement
---@field private _statusEffect Barotrauma.StatusEffect
---@field private _hookIdentifier System.String
---@overload fun(element: System.Xml.Linq.XElement, statusEffect: Barotrauma.StatusEffect, eventService: Barotrauma.LuaCs.IEventService): StatusEffectHookAction
CS.StatusEffectHookAction = {}

---@param effectParams Barotrauma.Plugins.StatusEffectParams
function CS.StatusEffectHookAction.Apply(effectParams) end

---@param element System.Xml.Linq.XElement
---@param statusEffect Barotrauma.StatusEffect
---@param eventService Barotrauma.LuaCs.IEventService
---@return StatusEffectHookAction
function CS.StatusEffectHookAction.__new(element, statusEffect, eventService) end

---@class StatusEffectService: System.Object, Barotrauma.LuaCs.ISystem, Barotrauma.LuaCs.IReusableService, Barotrauma.LuaCs.IService
---@field IsDisposed System.Boolean
---@field private _eventService Barotrauma.LuaCs.IEventService
---@overload fun(eventService: Barotrauma.LuaCs.IEventService): StatusEffectService
CS.StatusEffectService = {}

function CS.StatusEffectService.Dispose() end

---@nodiscard
---@return FluentResults.Result
function CS.StatusEffectService.Reset() end

---@nodiscard
---@param element System.Xml.Linq.XElement
---@return System.Boolean
function CS.StatusEffectService.SupportsElement(element) end

---@nodiscard
---@param statusEffect Barotrauma.StatusEffect
---@param element System.Xml.Linq.XElement
---@return Barotrauma.Plugins.IStatusEffectAction
function CS.StatusEffectService.Create(statusEffect, element) end

---@param eventService Barotrauma.LuaCs.IEventService
---@return StatusEffectService
function CS.StatusEffectService.__new(eventService) end
