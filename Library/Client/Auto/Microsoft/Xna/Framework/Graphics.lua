---@meta

--- Auto-generated from MonoGame.Framework.Windows.NetStandard
--- Namespace: Microsoft.Xna.Framework.Graphics

---@class CS.Microsoft.Xna.Framework.Graphics.SpriteBatch: CS.Microsoft.Xna.Framework.Graphics.GraphicsResource
---@field private _batcher CS.Microsoft.Xna.Framework.Graphics.SpriteBatcher
---@field private _beginCalled boolean
---@field private _blendState CS.Microsoft.Xna.Framework.Graphics.BlendState
---@field private _depthStencilState CS.Microsoft.Xna.Framework.Graphics.DepthStencilState
---@field private _effect CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams
---@field private _lastViewport CS.Microsoft.Xna.Framework.Graphics.Viewport
---@field private _matrix CS.Microsoft.Xna.Framework.Matrix | nil
---@field private _matrixTransform CS.Microsoft.Xna.Framework.Graphics.EffectParameter
---@field private _projection CS.Microsoft.Xna.Framework.Matrix
---@field private _rasterizerState CS.Microsoft.Xna.Framework.Graphics.RasterizerState
---@field private _samplerState CS.Microsoft.Xna.Framework.Graphics.SamplerState
---@field private _sortMode CS.Microsoft.Xna.Framework.Graphics.SpriteSortMode
---@field private _spriteEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field private _spritePass CS.Microsoft.Xna.Framework.Graphics.EffectPass
---@field private _tempRect CS.Microsoft.Xna.Framework.Rectangle
---@field private _texCoordBR CS.Microsoft.Xna.Framework.Vector2
---@field private _texCoordTL CS.Microsoft.Xna.Framework.Vector2
---@field package NeedsHalfPixelOffset boolean
---@overload fun(graphicsDevice: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice): CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
CS.Microsoft.Xna.Framework.Graphics.SpriteBatch = {}

---@param sortMode? CS.Microsoft.Xna.Framework.Graphics.SpriteSortMode
---@param blendState CS.Microsoft.Xna.Framework.Graphics.BlendState
---@param samplerState CS.Microsoft.Xna.Framework.Graphics.SamplerState
---@param depthStencilState CS.Microsoft.Xna.Framework.Graphics.DepthStencilState
---@param rasterizerState CS.Microsoft.Xna.Framework.Graphics.RasterizerState
---@param effect CS.Microsoft.Xna.Framework.Graphics.Effect
---@param transformMatrix CS.Microsoft.Xna.Framework.Matrix | nil
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.Begin(sortMode, blendState, samplerState, depthStencilState, rasterizerState, effect, transformMatrix) end

---@private
---@param texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(spriteFont: CS.Microsoft.Xna.Framework.Graphics.SpriteFont, text: string)
---@overload fun(spriteFont: CS.Microsoft.Xna.Framework.Graphics.SpriteFont, text: CS.System.Text.StringBuilder)
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.CheckValid(texture) end

---@protected
---@param disposing boolean
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.Dispose(disposing) end

---@param texture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, destinationRectangle: CS.Microsoft.Xna.Framework.Rectangle, color: CS.Microsoft.Xna.Framework.Color)
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, vertices: CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[], layerDepth: number, count: (integer | nil))
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, position: CS.Microsoft.Xna.Framework.Vector2, sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), color: CS.Microsoft.Xna.Framework.Color)
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, destinationRectangle: CS.Microsoft.Xna.Framework.Rectangle, sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), color: CS.Microsoft.Xna.Framework.Color)
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, destinationRectangle: CS.Microsoft.Xna.Framework.Rectangle, sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, effects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number)
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, position: CS.Microsoft.Xna.Framework.Vector2, sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, effects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number)
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, position: CS.Microsoft.Xna.Framework.Vector2, sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: number, effects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number)
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, position: (CS.Microsoft.Xna.Framework.Vector2 | nil), destinationRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), sourceRectangle: (CS.Microsoft.Xna.Framework.Rectangle | nil), origin: (CS.Microsoft.Xna.Framework.Vector2 | nil), rotation?: number, scale: (CS.Microsoft.Xna.Framework.Vector2 | nil), color: (CS.Microsoft.Xna.Framework.Color | nil), effects?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth?: number)
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.Draw(texture, position, color) end

---@param spriteFont CS.Microsoft.Xna.Framework.Graphics.SpriteFont
---@param text string
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param color CS.Microsoft.Xna.Framework.Color
---@overload fun(spriteFont: CS.Microsoft.Xna.Framework.Graphics.SpriteFont, text: CS.System.Text.StringBuilder, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color)
---@overload fun(spriteFont: CS.Microsoft.Xna.Framework.Graphics.SpriteFont, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: number, effects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number)
---@overload fun(spriteFont: CS.Microsoft.Xna.Framework.Graphics.SpriteFont, text: string, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, effects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number)
---@overload fun(spriteFont: CS.Microsoft.Xna.Framework.Graphics.SpriteFont, text: CS.System.Text.StringBuilder, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: number, effects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number)
---@overload fun(spriteFont: CS.Microsoft.Xna.Framework.Graphics.SpriteFont, text: CS.System.Text.StringBuilder, position: CS.Microsoft.Xna.Framework.Vector2, color: CS.Microsoft.Xna.Framework.Color, rotation: number, origin: CS.Microsoft.Xna.Framework.Vector2, scale: CS.Microsoft.Xna.Framework.Vector2, effects: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, layerDepth: number)
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.DrawString(spriteFont, text, position, color) end

function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.End() end

---@package
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.FlushIfNeeded() end

---@return CS.Microsoft.Xna.Framework.Graphics.Effect
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.GetCurrentEffect() end

---@private
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.Setup() end

---@param effectWithParams CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams
---@overload fun(effect: CS.Microsoft.Xna.Framework.Graphics.Effect, parameters: table<string, any>)
function CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.SwapEffect(effectWithParams) end

---@enum CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
CS.Microsoft.Xna.Framework.Graphics.SpriteEffects = {
    None = 0,
    FlipHorizontally = 1,
    FlipVertically = 2,
}

---@class CS.Microsoft.Xna.Framework.Graphics.Texture2D: CS.Microsoft.Xna.Framework.Graphics.Texture
---@field Bounds CS.Microsoft.Xna.Framework.Rectangle
---@field Height integer
---@field protected Mipmap boolean
---@field protected SampleDescription CS.SharpDX.DXGI.SampleDescription
---@field protected Shared boolean
---@field package TexelHeight number
---@field package TexelWidth number
---@field Width integer
---@field package ArraySize integer
---@field private _cachedStagingTexture CS.SharpDX.Direct3D11.Texture2D
---@field private _mipmap boolean
---@field private _sampleDescription CS.SharpDX.DXGI.SampleDescription
---@field private _shared boolean
---@field package height integer
---@field package width integer
---@field private imgfactory CS.SharpDX.WIC.ImagingFactory
---@overload fun(graphicsDevice: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: integer, height: integer): CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(graphicsDevice: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: integer, height: integer, mipmap: boolean, format: CS.Microsoft.Xna.Framework.Graphics.SurfaceFormat): CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(graphicsDevice: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: integer, height: integer, mipmap: boolean, format: CS.Microsoft.Xna.Framework.Graphics.SurfaceFormat, arraySize: integer): CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(graphicsDevice: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: integer, height: integer, mipmap: boolean, format: CS.Microsoft.Xna.Framework.Graphics.SurfaceFormat, type: CS.Microsoft.Xna.Framework.Graphics.Texture2D.SurfaceType): CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(graphicsDevice: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice, width: integer, height: integer, mipmap: boolean, format: CS.Microsoft.Xna.Framework.Graphics.SurfaceFormat, type: CS.Microsoft.Xna.Framework.Graphics.Texture2D.SurfaceType, shared: boolean, arraySize: integer): CS.Microsoft.Xna.Framework.Graphics.Texture2D
CS.Microsoft.Xna.Framework.Graphics.Texture2D = {}

---@private
---@param arraySlice integer
---@param level integer
---@return integer
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CalculateSubresourceIndex(arraySlice, level) end

---@private
---@param pixelHeight integer
---@param pixelWidth integer
---@param pixels integer[]
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.ConvertToABGR(pixelHeight, pixelWidth, pixels) end

---@private
---@param pixelHeight integer
---@param pixelWidth integer
---@param pixels integer[]
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.ConvertToRGBA(pixelHeight, pixelWidth, pixels) end

---@protected
---@return CS.SharpDX.DXGI.SampleDescription
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CreateSampleDescription() end

---@protected
---@return CS.SharpDX.Direct3D11.ShaderResourceView
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CreateShaderResourceView() end

---@private
---@param bsource CS.SharpDX.WIC.BitmapSource
---@param device CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@return CS.SharpDX.Direct3D11.Texture2D
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CreateTex2DFromBitmap(bsource, device) end

---@package
---@return CS.SharpDX.Direct3D11.Resource
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.CreateTexture() end

---@protected
---@param disposing boolean
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.Dispose(disposing) end

---@param graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param stream CS.System.IO.Stream
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.FromStream(graphicsDevice, stream) end

---@protected
---@return CS.SharpDX.Direct3D11.Texture2DDescription
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetTexture2DDescription() end

---@package
---@return CS.SharpDX.DXGI.SampleDescription
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetTextureSampleDescription() end

---@private
---@param stream CS.System.IO.Stream
---@return CS.SharpDX.WIC.BitmapSource
---@return CS.SharpDX.WIC.BitmapDecoder
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.LoadBitmap(stream) end

---@private
---@param width integer
---@param height integer
---@param mipmap boolean
---@param format CS.Microsoft.Xna.Framework.Graphics.SurfaceFormat
---@param type CS.Microsoft.Xna.Framework.Graphics.Texture2D.SurfaceType
---@param shared boolean
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformConstruct(width, height, mipmap, format, type, shared) end

---@private
---@param graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param stream CS.System.IO.Stream
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformFromStream(graphicsDevice, stream) end

---@private
---@param textureStream CS.System.IO.Stream
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformReload(textureStream) end

---@private
---@param stream CS.System.IO.Stream
---@param width integer
---@param height integer
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformSaveAsJpeg(stream, width, height) end

---@private
---@param stream CS.System.IO.Stream
---@param width integer
---@param height integer
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformSaveAsPng(stream, width, height) end

---@param textureStream CS.System.IO.Stream
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.Reload(textureStream) end

---@param stream CS.System.IO.Stream
---@param width integer
---@param height integer
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SaveAsJpeg(stream, width, height) end

---@param stream CS.System.IO.Stream
---@param width integer
---@param height integer
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SaveAsPng(stream, width, height) end

---@param stream CS.System.IO.Stream
---@return integer[]
---@return integer
---@return integer
---@return integer
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.TextureDataFromStream(stream) end

---@generic T
---@param generic0 userdata
---@param data T[]
---@overload fun(generic0: userdata, data: T[], startIndex: integer, elementCount: integer)
---@overload fun(generic0: userdata, level: integer, rect: (CS.Microsoft.Xna.Framework.Rectangle | nil), data: T[], startIndex: integer, elementCount: integer)
---@overload fun(generic0: userdata, level: integer, arraySlice: integer, rect: (CS.Microsoft.Xna.Framework.Rectangle | nil), data: T[], startIndex: integer, elementCount: integer)
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.GetData(generic0, data) end

---@private
---@generic T
---@param generic0 userdata
---@param level integer
---@param arraySlice integer
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param data T[]
---@param startIndex integer
---@param elementCount integer
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformGetData(generic0, level, arraySlice, rect, data, startIndex, elementCount) end

---@private
---@generic T
---@param generic0 userdata
---@param level integer
---@param data T[]
---@param startIndex integer
---@param elementCount integer
---@overload fun(generic0: userdata, level: integer, arraySlice: integer, rect: CS.Microsoft.Xna.Framework.Rectangle, data: T[], startIndex: integer, elementCount: integer)
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.PlatformSetData(generic0, level, data, startIndex, elementCount) end

---@generic T
---@param generic0 userdata
---@param data T[]
---@overload fun(generic0: userdata, data: T[], startIndex: integer, elementCount: integer)
---@overload fun(generic0: userdata, level: integer, rect: (CS.Microsoft.Xna.Framework.Rectangle | nil), data: T[], startIndex: integer, elementCount: integer)
---@overload fun(generic0: userdata, level: integer, arraySlice: integer, rect: (CS.Microsoft.Xna.Framework.Rectangle | nil), data: T[], startIndex: integer, elementCount: integer)
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.SetData(generic0, data) end

---@private
---@generic T
---@param generic0 userdata
---@param level integer
---@param arraySlice integer
---@param rect CS.Microsoft.Xna.Framework.Rectangle | nil
---@param data T[]
---@param startIndex integer
---@param elementCount integer
---@return nil
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Microsoft.Xna.Framework.Graphics.Texture2D.ValidateParams(generic0, level, arraySlice, rect, data, startIndex, elementCount) end
