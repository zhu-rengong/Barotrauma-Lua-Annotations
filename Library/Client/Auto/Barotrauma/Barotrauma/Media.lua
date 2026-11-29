---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Media

---@class Barotrauma.Media.Video: System.Object
---@field Width System.Int32
---@field Height System.Int32
---@field AudioGain System.Single
---@field LoadFailed System.Boolean
---@field IsPlaying System.Boolean
---@field private videoInternal System.IntPtr
---@field private texture Microsoft.Xna.Framework.Graphics.Texture2D
---@field private textureChanged System.Boolean
---@field private textureData System.Int32[]
---@field private mutex System.Object
---@field private sound Barotrauma.Sounds.VideoSound
---@field private VideoFrameCallback fun(videoInternal: System.IntPtr, data: System.IntPtr, dataElemSize: System.Int32, dataLen: System.Int32)
---@field private VideoAudioCallback fun(videoInternal: System.IntPtr, data: System.IntPtr, dataElemSize: System.Int32, dataLen: System.Int32)
---@field private videos System.Collections.Generic.Dictionary<System.IntPtr, Barotrauma.Media.Video>
CS.Barotrauma.Media.Video = {}

function CS.Barotrauma.Media.Video.Init() end

function CS.Barotrauma.Media.Video.Close() end

---@nodiscard
---@param graphicsDevice Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param soundManager Barotrauma.Sounds.SoundManager
---@param filename System.String
---@return Barotrauma.Media.Video
function CS.Barotrauma.Media.Video.Load(graphicsDevice, soundManager, filename) end

function CS.Barotrauma.Media.Video.Play() end

function CS.Barotrauma.Media.Video.Dispose() end

---@nodiscard
---@return Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.Media.Video.GetTexture() end

---@param data System.IntPtr
function CS.Barotrauma.Media.Video.SetFrameData(data) end

---@private
---@param videoInternal System.IntPtr
---@param data System.IntPtr
---@param dataElemSize System.Int32
---@param dataLen System.Int32
function CS.Barotrauma.Media.Video.VideoFrameUpdate(videoInternal, data, dataElemSize, dataLen) end

---@private
---@param videoInternal System.IntPtr
---@param data System.IntPtr
---@param dataElemSize System.Int32
---@param dataLen System.Int32
function CS.Barotrauma.Media.Video.VideoAudioUpdate(videoInternal, data, dataElemSize, dataLen) end

---@alias Barotrauma.Media.Video.Internal.EventCallback fun(videoInternal: System.IntPtr, data: System.IntPtr, dataElemSize: System.Int32, dataLen: System.Int32)
