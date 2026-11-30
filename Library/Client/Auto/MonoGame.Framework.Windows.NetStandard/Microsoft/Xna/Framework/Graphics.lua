---@meta
--- Auto-generated from MonoGame.Framework.Windows.NetStandard
--- Namespace: Microsoft.Xna.Framework.Graphics

---@enum Microsoft.Xna.Framework.Graphics.SpriteEffects
CS.Microsoft.Xna.Framework.Graphics.SpriteEffects = {
    None = 0,
    FlipHorizontally = 1,
    FlipVertically = 2,
}

---@class Microsoft.Xna.Framework.Graphics.SpriteBatch: Microsoft.Xna.Framework.Graphics.GraphicsResource, Microsoft.Xna.Framework.Graphics.ISpriteBatch
---@field private _batcher Microsoft.Xna.Framework.Graphics.SpriteBatcher
---@field private _sortMode Microsoft.Xna.Framework.Graphics.SpriteSortMode
---@field private _blendState Microsoft.Xna.Framework.Graphics.BlendState
---@field private _samplerState Microsoft.Xna.Framework.Graphics.SamplerState
---@field private _depthStencilState Microsoft.Xna.Framework.Graphics.DepthStencilState
---@field private _rasterizerState Microsoft.Xna.Framework.Graphics.RasterizerState
---@field private _effect Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams
---@field private _beginCalled System.Boolean
---@field private _spriteEffect Microsoft.Xna.Framework.Graphics.Effect
---@field private _matrixTransform Microsoft.Xna.Framework.Graphics.EffectParameter
---@field private _spritePass Microsoft.Xna.Framework.Graphics.EffectPass
---@field private _matrix Microsoft.Xna.Framework.Matrix | nil
---@field private _lastViewport Microsoft.Xna.Framework.Graphics.Viewport
---@field private _projection Microsoft.Xna.Framework.Matrix
---@field private _tempRect Microsoft.Xna.Framework.Rectangle
---@field private _texCoordTL Microsoft.Xna.Framework.Vector2
---@field private _texCoordBR Microsoft.Xna.Framework.Vector2
---@field package NeedsHalfPixelOffset System.Boolean
---@overload fun(graphicsDevice: Microsoft.Xna.Framework.Graphics.GraphicsDevice): Microsoft.Xna.Framework.Graphics.SpriteBatch
CS.Microsoft.Xna.Framework.Graphics.SpriteBatch = {}

---@param sortMode? Microsoft.Xna.Framework.Graphics.SpriteSortMode
---@param blendState? Microsoft.Xna.Framework.Graphics.BlendState
---@param samplerState? Microsoft.Xna.Framework.Graphics.SamplerState
---@param depthStencilState? Microsoft.Xna.Framework.Graphics.DepthStencilState
---@param rasterizerState? Microsoft.Xna.Framework.Graphics.RasterizerState
---@param effect? Microsoft.Xna.Framework.Graphics.Effect
---@param transformMatrix? Microsoft.Xna.Framework.Matrix | nil
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.Begin(sortMode, blendState, samplerState, depthStencilState, rasterizerState, effect, transformMatrix) end

---@nodiscard
---@return Microsoft.Xna.Framework.Graphics.Effect
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.GetCurrentEffect() end

function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.End() end

---@overload fun(effect?: Microsoft.Xna.Framework.Graphics.Effect, parameters?: System.Collections.Generic.Dictionary<System.String, System.Object>)
---@param effectWithParams Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.SwapEffect(effectWithParams) end

---@private
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.Setup() end

---@private
---@overload fun(spriteFont: Microsoft.Xna.Framework.Graphics.SpriteFont, text: System.String)
---@overload fun(spriteFont: Microsoft.Xna.Framework.Graphics.SpriteFont, text: System.Text.StringBuilder)
---@param texture Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.CheckValid(texture) end

---@overload fun(texture: Microsoft.Xna.Framework.Graphics.Texture2D, destinationRectangle: Microsoft.Xna.Framework.Rectangle, color: Microsoft.Xna.Framework.Color)
---@overload fun(texture: Microsoft.Xna.Framework.Graphics.Texture2D, vertices: Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[], layerDepth: System.Single, count?: System.Int32 | nil)
---@overload fun(texture: Microsoft.Xna.Framework.Graphics.Texture2D, position: Microsoft.Xna.Framework.Vector2, sourceRectangle: Microsoft.Xna.Framework.Rectangle | nil, color: Microsoft.Xna.Framework.Color)
---@overload fun(texture: Microsoft.Xna.Framework.Graphics.Texture2D, destinationRectangle: Microsoft.Xna.Framework.Rectangle, sourceRectangle: Microsoft.Xna.Framework.Rectangle | nil, color: Microsoft.Xna.Framework.Color)
---@overload fun(texture: Microsoft.Xna.Framework.Graphics.Texture2D, destinationRectangle: Microsoft.Xna.Framework.Rectangle, sourceRectangle: Microsoft.Xna.Framework.Rectangle | nil, color: Microsoft.Xna.Framework.Color, rotation: System.Single, origin: Microsoft.Xna.Framework.Vector2, effects: Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: System.Single)
---@overload fun(texture: Microsoft.Xna.Framework.Graphics.Texture2D, position: Microsoft.Xna.Framework.Vector2, sourceRectangle: Microsoft.Xna.Framework.Rectangle | nil, color: Microsoft.Xna.Framework.Color, rotation: System.Single, origin: Microsoft.Xna.Framework.Vector2, scale: Microsoft.Xna.Framework.Vector2, effects: Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: System.Single)
---@overload fun(texture: Microsoft.Xna.Framework.Graphics.Texture2D, position: Microsoft.Xna.Framework.Vector2, sourceRectangle: Microsoft.Xna.Framework.Rectangle | nil, color: Microsoft.Xna.Framework.Color, rotation: System.Single, origin: Microsoft.Xna.Framework.Vector2, scale: System.Single, effects: Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: System.Single)
---@overload fun(texture: Microsoft.Xna.Framework.Graphics.Texture2D, position?: Microsoft.Xna.Framework.Vector2 | nil, destinationRectangle?: Microsoft.Xna.Framework.Rectangle | nil, sourceRectangle?: Microsoft.Xna.Framework.Rectangle | nil, origin?: Microsoft.Xna.Framework.Vector2 | nil, rotation?: System.Single, scale?: Microsoft.Xna.Framework.Vector2 | nil, color?: Microsoft.Xna.Framework.Color | nil, effects?: Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth?: System.Single)
---@param texture Microsoft.Xna.Framework.Graphics.Texture2D
---@param position Microsoft.Xna.Framework.Vector2
---@param color Microsoft.Xna.Framework.Color
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.Draw(texture, position, color) end

---@package
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.FlushIfNeeded() end

---@overload fun(spriteFont: Microsoft.Xna.Framework.Graphics.SpriteFont, text: System.Text.StringBuilder, position: Microsoft.Xna.Framework.Vector2, color: Microsoft.Xna.Framework.Color)
---@overload fun(spriteFont: Microsoft.Xna.Framework.Graphics.SpriteFont, text: System.String, position: Microsoft.Xna.Framework.Vector2, color: Microsoft.Xna.Framework.Color, rotation: System.Single, origin: Microsoft.Xna.Framework.Vector2, scale: System.Single, effects: Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: System.Single)
---@overload fun(spriteFont: Microsoft.Xna.Framework.Graphics.SpriteFont, text: System.String, position: Microsoft.Xna.Framework.Vector2, color: Microsoft.Xna.Framework.Color, rotation: System.Single, origin: Microsoft.Xna.Framework.Vector2, scale: Microsoft.Xna.Framework.Vector2, effects: Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: System.Single)
---@overload fun(spriteFont: Microsoft.Xna.Framework.Graphics.SpriteFont, text: System.Text.StringBuilder, position: Microsoft.Xna.Framework.Vector2, color: Microsoft.Xna.Framework.Color, rotation: System.Single, origin: Microsoft.Xna.Framework.Vector2, scale: System.Single, effects: Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: System.Single)
---@overload fun(spriteFont: Microsoft.Xna.Framework.Graphics.SpriteFont, text: System.Text.StringBuilder, position: Microsoft.Xna.Framework.Vector2, color: Microsoft.Xna.Framework.Color, rotation: System.Single, origin: Microsoft.Xna.Framework.Vector2, scale: Microsoft.Xna.Framework.Vector2, effects: Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: System.Single)
---@param spriteFont Microsoft.Xna.Framework.Graphics.SpriteFont
---@param text System.String
---@param position Microsoft.Xna.Framework.Vector2
---@param color Microsoft.Xna.Framework.Color
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.DrawString(spriteFont, text, position, color) end

---@protected
---@param disposing System.Boolean
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.Dispose(disposing) end

---@param graphicsDevice Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@return Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.__new(graphicsDevice) end

---@class Microsoft.Xna.Framework.Graphics.Texture2D: Microsoft.Xna.Framework.Graphics.Texture
---@field package TexelWidth System.Single
---@field package TexelHeight System.Single
---@field Bounds Microsoft.Xna.Framework.Rectangle
---@field Width System.Int32
---@field Height System.Int32
---@field protected Shared System.Boolean
---@field protected Mipmap System.Boolean
---@field protected SampleDescription SharpDX.DXGI.SampleDescription
---@field package width System.Int32
---@field package height System.Int32
---@field package ArraySize System.Int32
---@field private _shared System.Boolean
---@field private _mipmap System.Boolean
---@field private _sampleDescription SharpDX.DXGI.SampleDescription
---@field private _cachedStagingTexture SharpDX.Direct3D11.Texture2D
---@field private imgfactory SharpDX.WIC.ImagingFactory
---@overload fun(graphicsDevice: Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: System.Int32, height: System.Int32): Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(graphicsDevice: Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: System.Int32, height: System.Int32, mipmap: System.Boolean, format: Microsoft.Xna.Framework.Graphics.SurfaceFormat): Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(graphicsDevice: Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: System.Int32, height: System.Int32, mipmap: System.Boolean, format: Microsoft.Xna.Framework.Graphics.SurfaceFormat, arraySize: System.Int32): Microsoft.Xna.Framework.Graphics.Texture2D
CS.Microsoft.Xna.Framework.Graphics.Texture2D = {}

---@nodiscard
---@param graphicsDevice Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param stream System.IO.Stream
---@return Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.FromStream(graphicsDevice, stream) end

---@nodiscard
---@param stream System.IO.Stream
---@return System.Byte[]
---@return System.Int32 # width
---@return System.Int32 # height
---@return System.Int32 # channels
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.TextureDataFromStream(stream) end

---@param stream System.IO.Stream
---@param width System.Int32
---@param height System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SaveAsJpeg(stream, width, height) end

---@param stream System.IO.Stream
---@param width System.Int32
---@param height System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SaveAsPng(stream, width, height) end

---@param textureStream System.IO.Stream
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.Reload(textureStream) end

---@private
---@param pixelHeight System.Int32
---@param pixelWidth System.Int32
---@param pixels System.Int32[]
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.ConvertToABGR(pixelHeight, pixelWidth, pixels) end

---@private
---@param width System.Int32
---@param height System.Int32
---@param mipmap System.Boolean
---@param format Microsoft.Xna.Framework.Graphics.SurfaceFormat
---@param type Microsoft.Xna.Framework.Graphics.Texture2D.SurfaceType
---@param shared System.Boolean
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformConstruct(width, height, mipmap, format, type, shared) end

---@protected
---@param disposing System.Boolean
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.Dispose(disposing) end

---@private
---@nodiscard
---@param arraySlice System.Int32
---@param level System.Int32
---@return System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CalculateSubresourceIndex(arraySlice, level) end

---@private
---@nodiscard
---@param graphicsDevice Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param stream System.IO.Stream
---@return Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformFromStream(graphicsDevice, stream) end

---@private
---@param stream System.IO.Stream
---@param width System.Int32
---@param height System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformSaveAsJpeg(stream, width, height) end

---@private
---@param pixelHeight System.Int32
---@param pixelWidth System.Int32
---@param pixels System.Byte[]
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.ConvertToRGBA(pixelHeight, pixelWidth, pixels) end

---@private
---@param stream System.IO.Stream
---@param width System.Int32
---@param height System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformSaveAsPng(stream, width, height) end

---@private
---@nodiscard
---@param bsource SharpDX.WIC.BitmapSource
---@param device Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@return SharpDX.Direct3D11.Texture2D
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CreateTex2DFromBitmap(bsource, device) end

---@private
---@nodiscard
---@param stream System.IO.Stream
---@return SharpDX.WIC.BitmapSource
---@return SharpDX.WIC.BitmapDecoder # decoder
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.LoadBitmap(stream) end

---@protected
---@nodiscard
---@return SharpDX.Direct3D11.Texture2DDescription
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetTexture2DDescription() end

---@package
---@nodiscard
---@return SharpDX.Direct3D11.Resource
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CreateTexture() end

---@protected
---@nodiscard
---@return SharpDX.Direct3D11.ShaderResourceView
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CreateShaderResourceView() end

---@protected
---@nodiscard
---@return SharpDX.DXGI.SampleDescription
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CreateSampleDescription() end

---@package
---@nodiscard
---@return SharpDX.DXGI.SampleDescription
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetTextureSampleDescription() end

---@private
---@param textureStream System.IO.Stream
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformReload(textureStream) end

---@generic T : System.ValueType
---@param generic0 userdata
---@param level System.Int32
---@param arraySlice System.Int32
---@param rect Microsoft.Xna.Framework.Rectangle | nil
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SetData(generic0, level, arraySlice, rect, data, startIndex, elementCount) end

---@generic T : System.ValueType
---@param generic0 userdata
---@param level System.Int32
---@param rect Microsoft.Xna.Framework.Rectangle | nil
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SetData(generic0, level, rect, data, startIndex, elementCount) end

---@generic T : System.ValueType
---@param generic0 userdata
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SetData(generic0, data, startIndex, elementCount) end

---@generic T : System.ValueType
---@param generic0 userdata
---@param data T[]
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SetData(generic0, data) end

---@generic T : System.ValueType
---@param generic0 userdata
---@param level System.Int32
---@param arraySlice System.Int32
---@param rect Microsoft.Xna.Framework.Rectangle | nil
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetData(generic0, level, arraySlice, rect, data, startIndex, elementCount) end

---@generic T : System.ValueType
---@param generic0 userdata
---@param level System.Int32
---@param rect Microsoft.Xna.Framework.Rectangle | nil
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetData(generic0, level, rect, data, startIndex, elementCount) end

---@generic T : System.ValueType
---@param generic0 userdata
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetData(generic0, data, startIndex, elementCount) end

---@generic T : System.ValueType
---@param generic0 userdata
---@param data T[]
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetData(generic0, data) end

---@private
---@generic T : System.ValueType
---@param generic0 userdata
---@param level System.Int32
---@param arraySlice System.Int32
---@param rect Microsoft.Xna.Framework.Rectangle | nil
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
---@return nil
---@return Microsoft.Xna.Framework.Rectangle # checkedRect
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.ValidateParams(generic0, level, arraySlice, rect, data, startIndex, elementCount) end

---@private
---@generic T : System.ValueType
---@param generic0 userdata
---@param level System.Int32
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformSetData(generic0, level, data, startIndex, elementCount) end

---@private
---@generic T : System.ValueType
---@param generic0 userdata
---@param level System.Int32
---@param arraySlice System.Int32
---@param rect Microsoft.Xna.Framework.Rectangle
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformSetData(generic0, level, arraySlice, rect, data, startIndex, elementCount) end

---@private
---@generic T : System.ValueType
---@param generic0 userdata
---@param level System.Int32
---@param arraySlice System.Int32
---@param rect Microsoft.Xna.Framework.Rectangle
---@param data T[]
---@param startIndex System.Int32
---@param elementCount System.Int32
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformGetData(generic0, level, arraySlice, rect, data, startIndex, elementCount) end

---@overload fun(graphicsDevice: Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: System.Int32, height: System.Int32, mipmap: System.Boolean, format: Microsoft.Xna.Framework.Graphics.SurfaceFormat): Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(graphicsDevice: Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: System.Int32, height: System.Int32, mipmap: System.Boolean, format: Microsoft.Xna.Framework.Graphics.SurfaceFormat, arraySize: System.Int32): Microsoft.Xna.Framework.Graphics.Texture2D
---@param graphicsDevice Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param width System.Int32
---@param height System.Int32
---@return Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.__new(graphicsDevice, width, height) end
