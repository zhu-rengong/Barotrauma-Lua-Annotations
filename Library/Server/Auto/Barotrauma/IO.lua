---@meta

--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.IO

---@class CS.Barotrauma.IO.File
CS.Barotrauma.IO.File = {}

---@param src string
---@param dest string
---@param overwrite? boolean
---@param catchUnauthorizedAccessExceptions? boolean
function CS.Barotrauma.IO.File.Copy(src, dest, overwrite, catchUnauthorizedAccessExceptions) end

---@param path string
---@param catchUnauthorizedAccessExceptions? boolean
---@return CS.Barotrauma.IO.FileStream
function CS.Barotrauma.IO.File.Create(path, catchUnauthorizedAccessExceptions) end

---@param path CS.Barotrauma.ContentPath
---@param catchUnauthorizedAccessExceptions? boolean
---@overload fun(path: string, catchUnauthorizedAccessExceptions?: boolean)
function CS.Barotrauma.IO.File.Delete(path, catchUnauthorizedAccessExceptions) end

---@param path CS.Barotrauma.ContentPath
---@return boolean
---@overload fun(path: string): boolean
function CS.Barotrauma.IO.File.Exists(path) end

---@param path string
---@return CS.System.DateTime
function CS.Barotrauma.IO.File.GetLastWriteTime(path) end

---@param src string
---@param dest string
---@param catchUnauthorizedAccessExceptions? boolean
function CS.Barotrauma.IO.File.Move(src, dest, catchUnauthorizedAccessExceptions) end

---@param path string
---@param mode CS.System.IO.FileMode
---@param access? CS.System.IO.FileAccess
---@param share CS.System.IO.FileShare | nil
---@param catchUnauthorizedAccessExceptions? boolean
---@return CS.Barotrauma.IO.FileStream
function CS.Barotrauma.IO.File.Open(path, mode, access, share, catchUnauthorizedAccessExceptions) end

---@param path string
---@param catchUnauthorizedAccessExceptions? boolean
---@return CS.Barotrauma.IO.FileStream
function CS.Barotrauma.IO.File.OpenRead(path, catchUnauthorizedAccessExceptions) end

---@param path string
---@param catchUnauthorizedAccessExceptions? boolean
---@return CS.Barotrauma.IO.FileStream
function CS.Barotrauma.IO.File.OpenWrite(path, catchUnauthorizedAccessExceptions) end

---@param path string
---@param catchUnauthorizedAccessExceptions? boolean
---@return integer[]
function CS.Barotrauma.IO.File.ReadAllBytes(path, catchUnauthorizedAccessExceptions) end

---@param path string
---@param encoding CS.System.Text.Encoding
---@param catchUnauthorizedAccessExceptions? boolean
---@return string[]
function CS.Barotrauma.IO.File.ReadAllLines(path, encoding, catchUnauthorizedAccessExceptions) end

---@param path string
---@param encoding CS.System.Text.Encoding
---@param catchUnauthorizedAccessExceptions? boolean
---@return string
function CS.Barotrauma.IO.File.ReadAllText(path, encoding, catchUnauthorizedAccessExceptions) end

---@param str string
---@return string
function CS.Barotrauma.IO.File.SanitizeName(str) end

---@param path string
---@param contents integer[]
---@param catchUnauthorizedAccessExceptions? boolean
function CS.Barotrauma.IO.File.WriteAllBytes(path, contents, catchUnauthorizedAccessExceptions) end

---@param path string
---@param contents fun(): string
---@param encoding CS.System.Text.Encoding
---@param catchUnauthorizedAccessExceptions? boolean
function CS.Barotrauma.IO.File.WriteAllLines(path, contents, encoding, catchUnauthorizedAccessExceptions) end

---@param path string
---@param contents string
---@param encoding CS.System.Text.Encoding
---@param catchUnauthorizedAccessExceptions? boolean
function CS.Barotrauma.IO.File.WriteAllText(path, contents, encoding, catchUnauthorizedAccessExceptions) end

---@class CS.Barotrauma.IO.FileStream: CS.System.IO.Stream
---@field CanRead boolean
---@field CanSeek boolean
---@field CanTimeout boolean
---@field CanWrite boolean
---@field Length integer
---@field Position integer
---@field private fileName string
---@field private innerStream CS.System.IO.FileStream
---@overload fun(fn: string, stream: CS.System.IO.FileStream): CS.Barotrauma.IO.FileStream
CS.Barotrauma.IO.FileStream = {}

---@protected
---@param notCalledByFinalizer boolean
function CS.Barotrauma.IO.FileStream.Dispose(notCalledByFinalizer) end

function CS.Barotrauma.IO.FileStream.Flush() end

---@param buffer integer[]
---@param offset integer
---@param count integer
---@return integer
function CS.Barotrauma.IO.FileStream.Read(buffer, offset, count) end

---@param offset integer
---@param origin CS.System.IO.SeekOrigin
---@return integer
function CS.Barotrauma.IO.FileStream.Seek(offset, origin) end

---@param value integer
function CS.Barotrauma.IO.FileStream.SetLength(value) end

---@param buffer integer[]
---@param offset integer
---@param count integer
function CS.Barotrauma.IO.FileStream.Write(buffer, offset, count) end
