---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Media

---@class CS.Barotrauma.Media.Video
---@field AudioGain number
---@field Height integer
---@field IsPlaying boolean
---@field LoadFailed boolean
---@field Width integer
---@field private mutex any
---@field private sound CS.Barotrauma.Sounds.VideoSound
---@field private texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private textureChanged boolean
---@field private textureData integer[]
---@field private videoInternal CS.System.IntPtr
---@field private VideoAudioCallback fun(videoInternal: CS.System.IntPtr, data: CS.System.IntPtr, dataElemSize: integer, dataLen: integer)
---@field private VideoFrameCallback fun(videoInternal: CS.System.IntPtr, data: CS.System.IntPtr, dataElemSize: integer, dataLen: integer)
---@field private videos table<CS.System.IntPtr, CS.Barotrauma.Media.Video>
---@overload fun(graphicsDevice: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, soundManager: CS.Barotrauma.Sounds.SoundManager, filename: string): CS.Barotrauma.Media.Video
CS.Barotrauma.Media.Video = {}

function CS.Barotrauma.Media.Video.Close() end

function CS.Barotrauma.Media.Video.Dispose() end

---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.Media.Video.GetTexture() end

function CS.Barotrauma.Media.Video.Init() end

---@param graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param soundManager CS.Barotrauma.Sounds.SoundManager
---@param filename string
---@return CS.Barotrauma.Media.Video
function CS.Barotrauma.Media.Video.Load(graphicsDevice, soundManager, filename) end

function CS.Barotrauma.Media.Video.Play() end

---@param data CS.System.IntPtr
function CS.Barotrauma.Media.Video.SetFrameData(data) end

---@private
---@param videoInternal CS.System.IntPtr
---@param data CS.System.IntPtr
---@param dataElemSize integer
---@param dataLen integer
function CS.Barotrauma.Media.Video.VideoAudioUpdate(videoInternal, data, dataElemSize, dataLen) end

---@private
---@param videoInternal CS.System.IntPtr
---@param data CS.System.IntPtr
---@param dataElemSize integer
---@param dataLen integer
function CS.Barotrauma.Media.Video.VideoFrameUpdate(videoInternal, data, dataElemSize, dataLen) end

---@alias CS.Barotrauma.Media.Video.Internal.EventCallback fun(videoInternal: CS.System.IntPtr, data: CS.System.IntPtr, dataElemSize: integer, dataLen: integer)
