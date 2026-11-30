---@meta

--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Namespace: Barotrauma.LuaCs.Compatibility

---@class CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook: CS.Barotrauma.LuaCs.ILuaPatcher
CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook = {}

---@deprecated
---@param eventName string
---@param callback fun(args: any[]): any
---@param owner any
---@overload fun(eventName: string, identifier: string, callback: (fun(args: any[]): any), owner: any)
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.Add(eventName, callback, owner) end

---@param eventName string
---@param ... any
---@return any
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.Call(eventName, ...) end

---@param eventName string
---@param identifier string
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.Remove(eventName, identifier) end

---@enum CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType
CS.Barotrauma.LuaCs.Compatibility.ILuaCsHook.HookMethodType = {
    Before = 0,
    After = 1,
}

---@class CS.Barotrauma.LuaCs.Compatibility.ILuaCsLogger: CS.Barotrauma.LuaCs.Compatibility.ILuaCsShim
CS.Barotrauma.LuaCs.Compatibility.ILuaCsLogger = {}

---@class CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking: CS.Barotrauma.LuaCs.Compatibility.ILuaCsShim
---@field FileSenderMaxPacketsPerUpdate integer
---@field LastClientListUpdateID integer
CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking = {}

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.ClientWriteLobby(client) end

---@param entity CS.Barotrauma.Networking.INetSerializable
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.CreateEntityEvent(entity, extraData) end

---@param url string
---@param callback fun(args: any[])
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.HttpGet(url, callback, headers, savePath) end

---@param url string
---@param callback fun(args: any[])
---@param data string
---@param contentType? string
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.HttpPost(url, callback, data, contentType, headers, savePath) end

---@param url string
---@param callback fun(args: any[])
---@param data string
---@param method? string
---@param contentType? string
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.HttpRequest(url, callback, data, method, contentType, headers, savePath) end

---@param netId string
---@param action fun(args: any[])
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.Receive(netId, action) end

---@param url string
---@param callback fun(args: any[])
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.RequestGetHTTP(url, callback, headers, savePath) end

---@param url string
---@param callback fun(args: any[])
---@param data string
---@param contentType? string
---@param headers table<string, string>
---@param savePath string
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.RequestPostHTTP(url, callback, data, contentType, headers, savePath) end

---@param mesage CS.Barotrauma.Networking.IWriteMessage
---@param connection CS.Barotrauma.Networking.NetworkConnection
---@param deliveryMethod? CS.Barotrauma.Networking.DeliveryMethod
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.Send(mesage, connection, deliveryMethod) end

---@return CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.Start() end

---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsNetworking.UpdateClientPermissions(client) end

---@class CS.Barotrauma.LuaCs.Compatibility.ILuaCsShim: CS.Barotrauma.LuaCs.IService
CS.Barotrauma.LuaCs.Compatibility.ILuaCsShim = {}

---@class CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer: CS.Barotrauma.LuaCs.IReusableService
---@field AccumulatorMax number
---@field Time number
CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer = {}

function CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer.Clear() end

---@return number
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer.GetTime() end

---@param action fun(args: any[])
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer.NextFrame(action) end

---@param action fun(args: any[])
---@param millisecondDelay integer
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsTimer.Wait(action, millisecondDelay) end

---@class CS.Barotrauma.LuaCs.Compatibility.ILuaCsUtility: CS.Barotrauma.LuaCs.Compatibility.ILuaCsShim
CS.Barotrauma.LuaCs.Compatibility.ILuaCsUtility = {}

---@param file string
---@return boolean
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsUtility.CanReadFromPath(file) end

---@param file string
---@return boolean
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsUtility.CanWriteToPath(file) end

---@package
---@param path string
---@param write? boolean
---@param origin? CS.Barotrauma.LuaCs.LuaCsMessageOrigin
---@return boolean
function CS.Barotrauma.LuaCs.Compatibility.ILuaCsUtility.IsPathAllowedException(path, write, origin) end
