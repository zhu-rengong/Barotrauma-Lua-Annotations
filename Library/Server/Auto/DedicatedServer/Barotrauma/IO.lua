---@meta
--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.IO

---@class Barotrauma.IO.File: System.Object
CS.Barotrauma.IO.File = {}

---@nodiscard
---@overload fun(path: System.String): System.Boolean
---@param path Barotrauma.ContentPath
---@return System.Boolean
function CS.Barotrauma.IO.File.Exists(path) end

---@param src System.String
---@param dest System.String
---@param overwrite? System.Boolean
---@param catchUnauthorizedAccessExceptions? System.Boolean
function CS.Barotrauma.IO.File.Copy(src, dest, overwrite, catchUnauthorizedAccessExceptions) end

---@param src System.String
---@param dest System.String
---@param catchUnauthorizedAccessExceptions? System.Boolean
function CS.Barotrauma.IO.File.Move(src, dest, catchUnauthorizedAccessExceptions) end

---@overload fun(path: System.String, catchUnauthorizedAccessExceptions?: System.Boolean)
---@param path Barotrauma.ContentPath
---@param catchUnauthorizedAccessExceptions? System.Boolean
function CS.Barotrauma.IO.File.Delete(path, catchUnauthorizedAccessExceptions) end

---@nodiscard
---@param path System.String
---@return System.DateTime
function CS.Barotrauma.IO.File.GetLastWriteTime(path) end

---@nodiscard
---@param path System.String
---@param mode System.IO.FileMode
---@param access? System.IO.FileAccess
---@param share? System.IO.FileShare | nil
---@param catchUnauthorizedAccessExceptions? System.Boolean
---@return Barotrauma.IO.FileStream
function CS.Barotrauma.IO.File.Open(path, mode, access, share, catchUnauthorizedAccessExceptions) end

---@nodiscard
---@param path System.String
---@param catchUnauthorizedAccessExceptions? System.Boolean
---@return Barotrauma.IO.FileStream
function CS.Barotrauma.IO.File.OpenRead(path, catchUnauthorizedAccessExceptions) end

---@nodiscard
---@param path System.String
---@param catchUnauthorizedAccessExceptions? System.Boolean
---@return Barotrauma.IO.FileStream
function CS.Barotrauma.IO.File.OpenWrite(path, catchUnauthorizedAccessExceptions) end

---@nodiscard
---@param path System.String
---@param catchUnauthorizedAccessExceptions? System.Boolean
---@return Barotrauma.IO.FileStream
function CS.Barotrauma.IO.File.Create(path, catchUnauthorizedAccessExceptions) end

---@param path System.String
---@param contents System.Byte[]
---@param catchUnauthorizedAccessExceptions? System.Boolean
function CS.Barotrauma.IO.File.WriteAllBytes(path, contents, catchUnauthorizedAccessExceptions) end

---@param path System.String
---@param contents System.String
---@param encoding? System.Text.Encoding
---@param catchUnauthorizedAccessExceptions? System.Boolean
function CS.Barotrauma.IO.File.WriteAllText(path, contents, encoding, catchUnauthorizedAccessExceptions) end

---@param path System.String
---@param contents System.Collections.Generic.IEnumerable<System.String>
---@param encoding? System.Text.Encoding
---@param catchUnauthorizedAccessExceptions? System.Boolean
function CS.Barotrauma.IO.File.WriteAllLines(path, contents, encoding, catchUnauthorizedAccessExceptions) end

---@nodiscard
---@param path System.String
---@param catchUnauthorizedAccessExceptions? System.Boolean
---@return System.Byte[]
function CS.Barotrauma.IO.File.ReadAllBytes(path, catchUnauthorizedAccessExceptions) end

---@nodiscard
---@param path System.String
---@param encoding? System.Text.Encoding
---@param catchUnauthorizedAccessExceptions? System.Boolean
---@return System.String
function CS.Barotrauma.IO.File.ReadAllText(path, encoding, catchUnauthorizedAccessExceptions) end

---@nodiscard
---@param path System.String
---@param encoding? System.Text.Encoding
---@param catchUnauthorizedAccessExceptions? System.Boolean
---@return System.String[]
function CS.Barotrauma.IO.File.ReadAllLines(path, encoding, catchUnauthorizedAccessExceptions) end

---@nodiscard
---@param str System.String
---@return System.String
function CS.Barotrauma.IO.File.SanitizeName(str) end

---@class Barotrauma.IO.FileStream: System.IO.Stream
---@field CanRead System.Boolean
---@field CanSeek System.Boolean
---@field CanTimeout System.Boolean
---@field CanWrite System.Boolean
---@field Length System.Int64
---@field Position System.Int64
---@field private innerStream System.IO.FileStream
---@field private fileName System.String
---@overload fun(fn: System.String, stream: System.IO.FileStream): Barotrauma.IO.FileStream
CS.Barotrauma.IO.FileStream = {}

---@nodiscard
---@param buffer System.Byte[]
---@param offset System.Int32
---@param count System.Int32
---@return System.Int32
function CS.Barotrauma.IO.FileStream.Read(buffer, offset, count) end

---@param buffer System.Byte[]
---@param offset System.Int32
---@param count System.Int32
function CS.Barotrauma.IO.FileStream.Write(buffer, offset, count) end

---@nodiscard
---@param offset System.Int64
---@param origin System.IO.SeekOrigin
---@return System.Int64
function CS.Barotrauma.IO.FileStream.Seek(offset, origin) end

---@param value System.Int64
function CS.Barotrauma.IO.FileStream.SetLength(value) end

function CS.Barotrauma.IO.FileStream.Flush() end

---@protected
---@param notCalledByFinalizer System.Boolean
function CS.Barotrauma.IO.FileStream.Dispose(notCalledByFinalizer) end

---@param fn System.String
---@param stream System.IO.FileStream
---@return Barotrauma.IO.FileStream
function CS.Barotrauma.IO.FileStream.__new(fn, stream) end
