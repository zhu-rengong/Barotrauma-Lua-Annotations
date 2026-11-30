---@meta

CS = {
    Barotrauma = {
        Abilities = {},
        CharacterEditor = {},
        IO = {},
        Items = {
            Components = {}
        },
        Lights = {},
        LuaCs = {
            Compatibility = {},
            Data = {},
            Events = {}
        },
        MapCreatures = {
            Behavior = {}
        },
        Media = {},
        Networking = {},
        Particles = {},
        PerkBehaviors = {},
        Plugins = {},
        RuinGeneration = {},
        Sounds = {},
        SpriteDeformations = {},
        Steam = {},
        Tutorials = {}
    },
    EventInput = {},
    FarseerPhysics = {
        Collision = {},
        Dynamics = {}
    },
    FluentResults = {
        LuaCs = {}
    },
    Microsoft = {
        Xna = {
            Framework = {
                Graphics = {},
                Input = {}
            }
        }
    },
    MoonSharp = {
        Interpreter = {
            Interop = {}
        }
    },
    Steamworks = {
        Ugc = {}
    },
    System = {
        Collections = {
            Concurrent = {},
            Generic = {},
            Immutable = {}
        },
        Net = {},
        Text = {},
        Xml = {
            Linq = {}
        }
    },
    Voronoi2 = {}
}

---@class CS.EventFacade<THandler>
---@field add fun(self: CS.EventFacade<THandler>, handler: THandler)
---@field remove fun(self: CS.EventFacade<THandler>, handler: THandler)
CS.EventFacade = {}

---@class CS.Concentus.Structs.OpusDecoder
CS.Concentus.Structs.OpusDecoder = {}

---@class CS.Concentus.Structs.OpusEncoder
CS.Concentus.Structs.OpusEncoder = {}

---@class CS.FarseerPhysics.BodyType
CS.FarseerPhysics.BodyType = {}

---@class CS.FarseerPhysics.Collision.EPAxisType
CS.FarseerPhysics.Collision.EPAxisType = {}

---@class CS.FarseerPhysics.Collision.IBroadPhase
CS.FarseerPhysics.Collision.IBroadPhase = {}

---@class CS.FarseerPhysics.Collision.ManifoldType
CS.FarseerPhysics.Collision.ManifoldType = {}

---@class CS.FarseerPhysics.Collision.PointState
CS.FarseerPhysics.Collision.PointState = {}

---@class CS.FarseerPhysics.Collision.Shapes.CircleShape
CS.FarseerPhysics.Collision.Shapes.CircleShape = {}

---@class CS.FarseerPhysics.Collision.Shapes.EdgeShape
CS.FarseerPhysics.Collision.Shapes.EdgeShape = {}

---@class CS.FarseerPhysics.Collision.Shapes.PolygonShape
CS.FarseerPhysics.Collision.Shapes.PolygonShape = {}

---@class CS.FarseerPhysics.Collision.Shapes.Shape
CS.FarseerPhysics.Collision.Shapes.Shape = {}

---@class CS.FarseerPhysics.Collision.TOIInput
CS.FarseerPhysics.Collision.TOIInput = {}

---@class CS.FarseerPhysics.Common.FixedArray2<T>
CS.FarseerPhysics.Common.FixedArray2 = {}

---@class CS.FarseerPhysics.Common.Path
CS.FarseerPhysics.Common.Path = {}

---@class CS.FarseerPhysics.Common.PhysicsLogic.ControllerFilter
CS.FarseerPhysics.Common.PhysicsLogic.ControllerFilter = {}

---@class CS.FarseerPhysics.Common.Sweep
CS.FarseerPhysics.Common.Sweep = {}

---@class CS.FarseerPhysics.Common.Transform
CS.FarseerPhysics.Common.Transform = {}

---@class CS.FarseerPhysics.Controllers.Controller
CS.FarseerPhysics.Controllers.Controller = {}

---@class CS.FarseerPhysics.Dynamics.Category
CS.FarseerPhysics.Dynamics.Category = {}

---@class CS.FarseerPhysics.Dynamics.ContactManager
CS.FarseerPhysics.Dynamics.ContactManager = {}

---@class CS.FarseerPhysics.Dynamics.Contacts.Contact
CS.FarseerPhysics.Dynamics.Contacts.Contact = {}

---@class CS.FarseerPhysics.Dynamics.Contacts.ContactEdge
CS.FarseerPhysics.Dynamics.Contacts.ContactEdge = {}

---@class CS.FarseerPhysics.Dynamics.Contacts.ContactVelocityConstraint
CS.FarseerPhysics.Dynamics.Contacts.ContactVelocityConstraint = {}

---@class CS.FarseerPhysics.Dynamics.FixtureProxy
CS.FarseerPhysics.Dynamics.FixtureProxy = {}

---@class CS.FarseerPhysics.Dynamics.Island
CS.FarseerPhysics.Dynamics.Island = {}

---@class CS.FarseerPhysics.Dynamics.Joints.FixedMouseJoint
CS.FarseerPhysics.Dynamics.Joints.FixedMouseJoint = {}

---@class CS.FarseerPhysics.Dynamics.Joints.Joint
CS.FarseerPhysics.Dynamics.Joints.Joint = {}

---@class CS.FarseerPhysics.Dynamics.Joints.JointEdge
CS.FarseerPhysics.Dynamics.Joints.JointEdge = {}

---@class CS.FarseerPhysics.Dynamics.Joints.RevoluteJoint
CS.FarseerPhysics.Dynamics.Joints.RevoluteJoint = {}

---@class CS.FarseerPhysics.Dynamics.Joints.WeldJoint
CS.FarseerPhysics.Dynamics.Joints.WeldJoint = {}

---@class CS.FarseerPhysics.Dynamics.SolverIterations
CS.FarseerPhysics.Dynamics.SolverIterations = {}

---@class CS.FarseerPhysics.Dynamics.TimeStep
CS.FarseerPhysics.Dynamics.TimeStep = {}

---@class CS.FarseerPhysics.Fluids.FluidSystem2
CS.FarseerPhysics.Fluids.FluidSystem2 = {}

---@class CS.FluentResults.Error
CS.FluentResults.Error = {}

---@class CS.FluentResults.Result<TValue>
CS.FluentResults.Result = {}

---@class CS.HarmonyLib.CodeInstruction
CS.HarmonyLib.CodeInstruction = {}

---@class CS.HarmonyLib.Harmony
CS.HarmonyLib.Harmony = {}

---@class CS.Lidgren.Network.NetClient
CS.Lidgren.Network.NetClient = {}

---@class CS.Lidgren.Network.NetConnection
CS.Lidgren.Network.NetConnection = {}

---@class CS.Lidgren.Network.NetIncomingMessage
CS.Lidgren.Network.NetIncomingMessage = {}

---@class CS.Lidgren.Network.NetPeerConfiguration
CS.Lidgren.Network.NetPeerConfiguration = {}

---@class CS.Lidgren.Network.NetSendResult
CS.Lidgren.Network.NetSendResult = {}

---@class CS.LightInject.ILifetime
CS.LightInject.ILifetime = {}

---@class CS.LightInject.Scope
CS.LightInject.Scope = {}

---@class CS.LightInject.ServiceContainer
CS.LightInject.ServiceContainer = {}

---@class CS.Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions
CS.Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions = {}

---@class CS.Microsoft.CodeAnalysis.CSharp.CSharpParseOptions
CS.Microsoft.CodeAnalysis.CSharp.CSharpParseOptions = {}

---@class CS.Microsoft.CodeAnalysis.MetadataReference
CS.Microsoft.CodeAnalysis.MetadataReference = {}

---@class CS.Microsoft.CodeAnalysis.SyntaxTree
CS.Microsoft.CodeAnalysis.SyntaxTree = {}

---@class CS.Microsoft.Xna.Framework.FileDropEventArgs
CS.Microsoft.Xna.Framework.FileDropEventArgs = {}

---@class CS.Microsoft.Xna.Framework.Game
CS.Microsoft.Xna.Framework.Game = {}

---@class CS.Microsoft.Xna.Framework.GameTime
CS.Microsoft.Xna.Framework.GameTime = {}

---@class CS.Microsoft.Xna.Framework.GameWindow
CS.Microsoft.Xna.Framework.GameWindow = {}

---@class CS.Microsoft.Xna.Framework.Graphics.BasicEffect
CS.Microsoft.Xna.Framework.Graphics.BasicEffect = {}

---@class CS.Microsoft.Xna.Framework.Graphics.BlendState
CS.Microsoft.Xna.Framework.Graphics.BlendState = {}

---@class CS.Microsoft.Xna.Framework.Graphics.DepthStencilState
CS.Microsoft.Xna.Framework.Graphics.DepthStencilState = {}

---@class CS.Microsoft.Xna.Framework.Graphics.DynamicIndexBuffer
CS.Microsoft.Xna.Framework.Graphics.DynamicIndexBuffer = {}

---@class CS.Microsoft.Xna.Framework.Graphics.DynamicVertexBuffer
CS.Microsoft.Xna.Framework.Graphics.DynamicVertexBuffer = {}

---@class CS.Microsoft.Xna.Framework.Graphics.Effect
CS.Microsoft.Xna.Framework.Graphics.Effect = {}

---@class CS.Microsoft.Xna.Framework.Graphics.EffectParameter
CS.Microsoft.Xna.Framework.Graphics.EffectParameter = {}

---@class CS.Microsoft.Xna.Framework.Graphics.EffectPass
CS.Microsoft.Xna.Framework.Graphics.EffectPass = {}

---@class CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice = {}

---@class CS.Microsoft.Xna.Framework.Graphics.GraphicsProfile
CS.Microsoft.Xna.Framework.Graphics.GraphicsProfile = {}

---@class CS.Microsoft.Xna.Framework.Graphics.GraphicsResource
CS.Microsoft.Xna.Framework.Graphics.GraphicsResource = {}

---@class CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch
CS.Microsoft.Xna.Framework.Graphics.ISpriteBatch = {}

---@class CS.Microsoft.Xna.Framework.Graphics.IndexBuffer
CS.Microsoft.Xna.Framework.Graphics.IndexBuffer = {}

---@class CS.Microsoft.Xna.Framework.Graphics.RasterizerState
CS.Microsoft.Xna.Framework.Graphics.RasterizerState = {}

---@class CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D = {}

---@class CS.Microsoft.Xna.Framework.Graphics.SamplerState
CS.Microsoft.Xna.Framework.Graphics.SamplerState = {}

---@class CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams
CS.Microsoft.Xna.Framework.Graphics.SpriteBatch.EffectWithParams = {}

---@class CS.Microsoft.Xna.Framework.Graphics.SpriteBatcher
CS.Microsoft.Xna.Framework.Graphics.SpriteBatcher = {}

---@class CS.Microsoft.Xna.Framework.Graphics.SpriteFont
CS.Microsoft.Xna.Framework.Graphics.SpriteFont = {}

---@class CS.Microsoft.Xna.Framework.Graphics.SpriteSortMode
CS.Microsoft.Xna.Framework.Graphics.SpriteSortMode = {}

---@class CS.Microsoft.Xna.Framework.Graphics.SurfaceFormat
CS.Microsoft.Xna.Framework.Graphics.SurfaceFormat = {}

---@class CS.Microsoft.Xna.Framework.Graphics.Texture
CS.Microsoft.Xna.Framework.Graphics.Texture = {}

---@class CS.Microsoft.Xna.Framework.Graphics.Texture2D.SurfaceType
CS.Microsoft.Xna.Framework.Graphics.Texture2D.SurfaceType = {}

---@class CS.Microsoft.Xna.Framework.Graphics.VertexBuffer
CS.Microsoft.Xna.Framework.Graphics.VertexBuffer = {}

---@class CS.Microsoft.Xna.Framework.Graphics.VertexPositionColor
CS.Microsoft.Xna.Framework.Graphics.VertexPositionColor = {}

---@class CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture
CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture = {}

---@class CS.Microsoft.Xna.Framework.Graphics.VertexPositionTexture
CS.Microsoft.Xna.Framework.Graphics.VertexPositionTexture = {}

---@class CS.Microsoft.Xna.Framework.Graphics.Viewport
CS.Microsoft.Xna.Framework.Graphics.Viewport = {}

---@class CS.Microsoft.Xna.Framework.GraphicsDeviceManager
CS.Microsoft.Xna.Framework.GraphicsDeviceManager = {}

---@class CS.Microsoft.Xna.Framework.Input.KeyboardState
CS.Microsoft.Xna.Framework.Input.KeyboardState = {}

---@class CS.Microsoft.Xna.Framework.Input.MouseState
CS.Microsoft.Xna.Framework.Input.MouseState = {}

---@class CS.Microsoft.Xna.Framework.Plane
CS.Microsoft.Xna.Framework.Plane = {}

---@class CS.Microsoft.Xna.Framework.Quaternion
CS.Microsoft.Xna.Framework.Quaternion = {}

---@class CS.Microsoft.Xna.Framework.RectangleF
CS.Microsoft.Xna.Framework.RectangleF = {}

---@class CS.Microsoft.Xna.Framework.TextEditingEventArgs
CS.Microsoft.Xna.Framework.TextEditingEventArgs = {}

---@class CS.Microsoft.Xna.Framework.TextInputEventArgs
CS.Microsoft.Xna.Framework.TextInputEventArgs = {}

---@class CS.Mono.Cecil.AssemblyNameReference
CS.Mono.Cecil.AssemblyNameReference = {}

---@class CS.Mono.Cecil.ModuleDefinition
CS.Mono.Cecil.ModuleDefinition = {}

---@class CS.MoonSharp.Interpreter.CoreModules
CS.MoonSharp.Interpreter.CoreModules = {}

---@class CS.MoonSharp.Interpreter.DataType
CS.MoonSharp.Interpreter.DataType = {}

---@class CS.MoonSharp.Interpreter.DynValue
CS.MoonSharp.Interpreter.DynValue = {}

---@class CS.MoonSharp.Interpreter.Interop.BasicDescriptors.MemberDescriptorAccess
CS.MoonSharp.Interpreter.Interop.BasicDescriptors.MemberDescriptorAccess = {}

---@class CS.MoonSharp.Interpreter.Loaders.ScriptLoaderBase
CS.MoonSharp.Interpreter.Loaders.ScriptLoaderBase = {}

---@class CS.MoonSharp.Interpreter.Platforms.PlatformAccessorBase
CS.MoonSharp.Interpreter.Platforms.PlatformAccessorBase = {}

---@class CS.MoonSharp.Interpreter.Platforms.StandardFileType
CS.MoonSharp.Interpreter.Platforms.StandardFileType = {}

---@class CS.MoonSharp.Interpreter.Script
CS.MoonSharp.Interpreter.Script = {}

---@class CS.MoonSharp.Interpreter.Table
CS.MoonSharp.Interpreter.Table = {}

---@class CS.NVorbis.VorbisReader
CS.NVorbis.VorbisReader = {}

---@class CS.OneOf.OneOf<T0, T1>
CS.OneOf.OneOf = {}

---@class CS.SharpDX.DXGI.SampleDescription
CS.SharpDX.DXGI.SampleDescription = {}

---@class CS.SharpDX.Direct3D11.Resource
CS.SharpDX.Direct3D11.Resource = {}

---@class CS.SharpDX.Direct3D11.ShaderResourceView
CS.SharpDX.Direct3D11.ShaderResourceView = {}

---@class CS.SharpDX.Direct3D11.Texture2D
CS.SharpDX.Direct3D11.Texture2D = {}

---@class CS.SharpDX.Direct3D11.Texture2DDescription
CS.SharpDX.Direct3D11.Texture2DDescription = {}

---@class CS.SharpDX.WIC.BitmapDecoder
CS.SharpDX.WIC.BitmapDecoder = {}

---@class CS.SharpDX.WIC.BitmapSource
CS.SharpDX.WIC.BitmapSource = {}

---@class CS.SharpDX.WIC.ImagingFactory
CS.SharpDX.WIC.ImagingFactory = {}

---@class CS.SharpFont.Face
CS.SharpFont.Face = {}

---@class CS.SharpFont.Library
CS.SharpFont.Library = {}

---@class CS.Sigil.Label
CS.Sigil.Label = {}

---@class CS.Sigil.Local
CS.Sigil.Local = {}

---@class CS.Sigil.NonGeneric.Emit
CS.Sigil.NonGeneric.Emit = {}

---@class CS.Steamworks.AppId
CS.Steamworks.AppId = {}

---@class CS.Steamworks.AuthResponse
CS.Steamworks.AuthResponse = {}

---@class CS.Steamworks.BeginAuthResult
CS.Steamworks.BeginAuthResult = {}

---@class CS.Steamworks.Data.Image
CS.Steamworks.Data.Image = {}

---@class CS.Steamworks.Data.Lobby
CS.Steamworks.Data.Lobby = {}

---@class CS.Steamworks.Data.OutgoingPacket
CS.Steamworks.Data.OutgoingPacket = {}

---@class CS.Steamworks.Data.PublishedFileId
CS.Steamworks.Data.PublishedFileId = {}

---@class CS.Steamworks.Data.SteamUGCDetails_t
CS.Steamworks.Data.SteamUGCDetails_t = {}

---@class CS.Steamworks.Data.UgcAdditionalPreview
CS.Steamworks.Data.UgcAdditionalPreview = {}

---@class CS.Steamworks.Friend.FriendGameInfo
CS.Steamworks.Friend.FriendGameInfo = {}

---@class CS.Steamworks.FriendState
CS.Steamworks.FriendState = {}

---@class CS.Steamworks.ISteamGameServer
CS.Steamworks.ISteamGameServer = {}

---@class CS.Steamworks.ItemState
CS.Steamworks.ItemState = {}

---@class CS.Steamworks.P2PSessionError
CS.Steamworks.P2PSessionError = {}

---@class CS.Steamworks.Relationship
CS.Steamworks.Relationship = {}

---@class CS.Steamworks.Result
CS.Steamworks.Result = {}

---@class CS.Steamworks.SteamClass
CS.Steamworks.SteamClass = {}

---@class CS.Steamworks.SteamId
CS.Steamworks.SteamId = {}

---@class CS.Steamworks.SteamServerClass<T>
CS.Steamworks.SteamServerClass = {}

---@class CS.Steamworks.SteamServerInit
CS.Steamworks.SteamServerInit = {}

---@class CS.Steamworks.Ugc.Editor
CS.Steamworks.Ugc.Editor = {}

---@class CS.Steamworks.Ugc.UserItemVote
CS.Steamworks.Ugc.UserItemVote = {}

---@class CS.Steamworks.Ugc.Visibility
CS.Steamworks.Ugc.Visibility = {}

---@class CS.Steamworks.UserHasLicenseForAppResult
CS.Steamworks.UserHasLicenseForAppResult = {}

---@class CS.System.ArgumentException
CS.System.ArgumentException = {}

---@class CS.System.AttributeUsageAttribute
CS.System.AttributeUsageAttribute = {}

---@class CS.System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue<T>
CS.System.Collections.Concurrent.ConcurrentBag.WorkStealingQueue = {}

---@class CS.System.Collections.Concurrent.ConcurrentDictionary.Tables<TKey, TValue>
CS.System.Collections.Concurrent.ConcurrentDictionary.Tables = {}

---@class CS.System.Collections.Concurrent.ConcurrentQueueSegment<T>
CS.System.Collections.Concurrent.ConcurrentQueueSegment = {}

---@class CS.System.Collections.Generic.Dictionary.Entry<TKey, TValue>
CS.System.Collections.Generic.Dictionary.Entry = {}

---@class CS.System.Collections.Generic.HashSet.Entry<T>
CS.System.Collections.Generic.HashSet.Entry = {}

---@class CS.System.Collections.Generic.LinkedListNode<T>
CS.System.Collections.Generic.LinkedListNode = {}

---@class CS.System.Collections.ICollection
CS.System.Collections.ICollection = {}

---@class CS.System.Collections.IComparer
CS.System.Collections.IComparer = {}

---@class CS.System.Collections.IDictionaryEnumerator
CS.System.Collections.IDictionaryEnumerator = {}

---@class CS.System.Collections.IEqualityComparer
CS.System.Collections.IEqualityComparer = {}

---@class CS.System.Collections.Immutable.IBinaryTree
CS.System.Collections.Immutable.IBinaryTree = {}

---@class CS.System.Collections.Immutable.ImmutableDictionary.Comparers<TKey, TValue>
CS.System.Collections.Immutable.ImmutableDictionary.Comparers = {}

---@class CS.System.Collections.Immutable.ImmutableDictionary.MutationInput<TKey, TValue>
CS.System.Collections.Immutable.ImmutableDictionary.MutationInput = {}

---@class CS.System.Collections.Immutable.ImmutableHashSet.HashBucket<T>
CS.System.Collections.Immutable.ImmutableHashSet.HashBucket = {}

---@class CS.System.Collections.Immutable.ImmutableHashSet.MutationInput<T>
CS.System.Collections.Immutable.ImmutableHashSet.MutationInput = {}

---@class CS.System.Collections.Immutable.SortedInt32KeyNode<TValue>
CS.System.Collections.Immutable.SortedInt32KeyNode = {}

---@class CS.System.ConsoleCancelEventArgs
CS.System.ConsoleCancelEventArgs = {}

---@class CS.System.ConsoleColor
CS.System.ConsoleColor = {}

---@class CS.System.ConsoleKeyInfo
CS.System.ConsoleKeyInfo = {}

---@class CS.System.Currency
CS.System.Currency = {}

---@class CS.System.DateTime
CS.System.DateTime = {}

---@class CS.System.DateTimeKind
CS.System.DateTimeKind = {}

---@class CS.System.DateTimeOffset
CS.System.DateTimeOffset = {}

---@class CS.System.Decimal.DecCalc
CS.System.Decimal.DecCalc = {}

---@class CS.System.Diagnostics.Stopwatch
CS.System.Diagnostics.Stopwatch = {}

---@class CS.System.Enum
CS.System.Enum = {}

---@class CS.System.EventArgs
CS.System.EventArgs = {}

---@class CS.System.Exception.DispatchState
CS.System.Exception.DispatchState = {}

---@class CS.System.Exception.ExceptionMessageKind
CS.System.Exception.ExceptionMessageKind = {}

---@class CS.System.Globalization.CompareInfo
CS.System.Globalization.CompareInfo = {}

---@class CS.System.Globalization.CompareOptions
CS.System.Globalization.CompareOptions = {}

---@class CS.System.Globalization.CultureInfo
CS.System.Globalization.CultureInfo = {}

---@class CS.System.Globalization.NumberStyles
CS.System.Globalization.NumberStyles = {}

---@class CS.System.Globalization.TimeSpanStyles
CS.System.Globalization.TimeSpanStyles = {}

---@class CS.System.Globalization.UnicodeCategory
CS.System.Globalization.UnicodeCategory = {}

---@class CS.System.Guid
CS.System.Guid = {}

---@class CS.System.IDisposable
CS.System.IDisposable = {}

---@class CS.System.IFormatProvider
CS.System.IFormatProvider = {}

---@class CS.System.IO.FileAccess
CS.System.IO.FileAccess = {}

---@class CS.System.IO.FileMode
CS.System.IO.FileMode = {}

---@class CS.System.IO.FileShare
CS.System.IO.FileShare = {}

---@class CS.System.IO.FileStream
CS.System.IO.FileStream = {}

---@class CS.System.IO.FileSystemEventArgs
CS.System.IO.FileSystemEventArgs = {}

---@class CS.System.IO.FileSystemWatcher
CS.System.IO.FileSystemWatcher = {}

---@class CS.System.IO.MemoryStream
CS.System.IO.MemoryStream = {}

---@class CS.System.IO.SearchOption
CS.System.IO.SearchOption = {}

---@class CS.System.IO.SeekOrigin
CS.System.IO.SeekOrigin = {}

---@class CS.System.IO.Stream
CS.System.IO.Stream = {}

---@class CS.System.IO.TextReader
CS.System.IO.TextReader = {}

---@class CS.System.IO.TextWriter
CS.System.IO.TextWriter = {}

---@class CS.System.IRuntimeMethodInfo
CS.System.IRuntimeMethodInfo = {}

---@class CS.System.IntPtr
CS.System.IntPtr = {}

---@class CS.System.Lazy<T>
CS.System.Lazy = {}

---@class CS.System.MidpointRounding
CS.System.MidpointRounding = {}

---@class CS.System.ModuleHandle
CS.System.ModuleHandle = {}

---@class CS.System.Net.Http.HttpClient
CS.System.Net.Http.HttpClient = {}

---@class CS.System.Net.IPEndPoint
CS.System.Net.IPEndPoint = {}

---@class CS.System.Net.Sockets.AddressFamily
CS.System.Net.Sockets.AddressFamily = {}

---@class CS.System.Random
CS.System.Random = {}

---@class CS.System.Range
CS.System.Range = {}

---@class CS.System.ReadOnlyMemory<T>
CS.System.ReadOnlyMemory = {}

---@class CS.System.Reflection.Assembly
CS.System.Reflection.Assembly = {}

---@class CS.System.Reflection.AssemblyName
CS.System.Reflection.AssemblyName = {}

---@class CS.System.Reflection.Binder
CS.System.Reflection.Binder = {}

---@class CS.System.Reflection.BindingFlags
CS.System.Reflection.BindingFlags = {}

---@class CS.System.Reflection.CallingConventions
CS.System.Reflection.CallingConventions = {}

---@class CS.System.Reflection.ConstructorInfo
CS.System.Reflection.ConstructorInfo = {}

---@class CS.System.Reflection.CorElementType
CS.System.Reflection.CorElementType = {}

---@class CS.System.Reflection.Emit.ILGenerator
CS.System.Reflection.Emit.ILGenerator = {}

---@class CS.System.Reflection.Emit.ModuleBuilder
CS.System.Reflection.Emit.ModuleBuilder = {}

---@class CS.System.Reflection.EventInfo
CS.System.Reflection.EventInfo = {}

---@class CS.System.Reflection.FieldInfo
CS.System.Reflection.FieldInfo = {}

---@class CS.System.Reflection.GenericParameterAttributes
CS.System.Reflection.GenericParameterAttributes = {}

---@class CS.System.Reflection.InterfaceMapping
CS.System.Reflection.InterfaceMapping = {}

---@class CS.System.Reflection.MemberInfo
CS.System.Reflection.MemberInfo = {}

---@class CS.System.Reflection.MemberTypes
CS.System.Reflection.MemberTypes = {}

---@class CS.System.Reflection.MethodBase
CS.System.Reflection.MethodBase = {}

---@class CS.System.Reflection.MethodInfo
CS.System.Reflection.MethodInfo = {}

---@class CS.System.Reflection.Module
CS.System.Reflection.Module = {}

---@class CS.System.Reflection.ParameterInfo
CS.System.Reflection.ParameterInfo = {}

---@class CS.System.Reflection.ParameterModifier
CS.System.Reflection.ParameterModifier = {}

---@class CS.System.Reflection.PropertyInfo
CS.System.Reflection.PropertyInfo = {}

---@class CS.System.Reflection.TypeAttributes
CS.System.Reflection.TypeAttributes = {}

---@class CS.System.Runtime.CompilerServices.StrongBox<T>
CS.System.Runtime.CompilerServices.StrongBox = {}

---@class CS.System.Runtime.InteropServices.PosixSignalContext
CS.System.Runtime.InteropServices.PosixSignalContext = {}

---@class CS.System.Runtime.InteropServices.PosixSignalRegistration
CS.System.Runtime.InteropServices.PosixSignalRegistration = {}

---@class CS.System.Runtime.InteropServices.StructLayoutAttribute
CS.System.Runtime.InteropServices.StructLayoutAttribute = {}

---@class CS.System.Runtime.Loader.AssemblyDependencyResolver
CS.System.Runtime.Loader.AssemblyDependencyResolver = {}

---@class CS.System.Runtime.Loader.AssemblyLoadContext
CS.System.Runtime.Loader.AssemblyLoadContext = {}

---@class CS.System.Runtime.Serialization.SafeSerializationEventArgs
CS.System.Runtime.Serialization.SafeSerializationEventArgs = {}

---@class CS.System.Runtime.Serialization.SerializationInfo
CS.System.Runtime.Serialization.SerializationInfo = {}

---@class CS.System.Runtime.Serialization.StreamingContext
CS.System.Runtime.Serialization.StreamingContext = {}

---@class CS.System.RuntimeType
CS.System.RuntimeType = {}

---@class CS.System.RuntimeTypeHandle
CS.System.RuntimeTypeHandle = {}

---@class CS.System.StringComparison
CS.System.StringComparison = {}

---@class CS.System.StringSplitOptions
CS.System.StringSplitOptions = {}

---@class CS.System.Text.CompositeFormat
CS.System.Text.CompositeFormat = {}

---@class CS.System.Text.Encoding
CS.System.Text.Encoding = {}

---@class CS.System.Text.NormalizationForm
CS.System.Text.NormalizationForm = {}

---@class CS.System.Text.RegularExpressions.Group
CS.System.Text.RegularExpressions.Group = {}

---@class CS.System.Text.RegularExpressions.Regex
CS.System.Text.RegularExpressions.Regex = {}

---@class CS.System.Text.Rune
CS.System.Text.Rune = {}

---@class CS.System.Text.StringBuilder.AppendInterpolatedStringHandler
CS.System.Text.StringBuilder.AppendInterpolatedStringHandler = {}

---@class CS.System.Text.StringBuilder.ChunkEnumerator
CS.System.Text.StringBuilder.ChunkEnumerator = {}

---@class CS.System.Text.TrimType
CS.System.Text.TrimType = {}

---@class CS.System.Text.Unicode.UnicodeRange
CS.System.Text.Unicode.UnicodeRange = {}

---@class CS.System.Threading.CancellationToken
CS.System.Threading.CancellationToken = {}

---@class CS.System.Threading.CancellationTokenSource
CS.System.Threading.CancellationTokenSource = {}

---@class CS.System.Threading.ManualResetEvent
CS.System.Threading.ManualResetEvent = {}

---@class CS.System.Threading.ReaderWriterLockSlim
CS.System.Threading.ReaderWriterLockSlim = {}

---@class CS.System.Threading.SemaphoreSlim
CS.System.Threading.SemaphoreSlim = {}

---@class CS.System.Threading.Tasks.Task<TResult>
CS.System.Threading.Tasks.Task = {}

---@class CS.System.Threading.Tasks.TaskCompletionSource<TResult>
CS.System.Threading.Tasks.TaskCompletionSource = {}

---@class CS.System.Threading.Thread
CS.System.Threading.Thread = {}

---@class CS.System.Threading.ThreadLocal<T>
CS.System.Threading.ThreadLocal = {}

---@class CS.System.Tuple<T1, T2>
CS.System.Tuple = {}

---@class CS.System.TypeCode
CS.System.TypeCode = {}

---@class CS.System.UIntPtr
CS.System.UIntPtr = {}

---@class CS.System.ValueTuple<T1, T2>
CS.System.ValueTuple = {}

---@class CS.System.Version
CS.System.Version = {}

---@class CS.System.WeakReference<T>
CS.System.WeakReference = {}

---@class CS.System.Xml.Linq.LoadOptions
CS.System.Xml.Linq.LoadOptions = {}

---@class CS.System.Xml.Linq.ReaderOptions
CS.System.Xml.Linq.ReaderOptions = {}

---@class CS.System.Xml.Linq.SaveOptions
CS.System.Xml.Linq.SaveOptions = {}

---@class CS.System.Xml.Linq.XDeclaration
CS.System.Xml.Linq.XDeclaration = {}

---@class CS.System.Xml.Linq.XDocumentType
CS.System.Xml.Linq.XDocumentType = {}

---@class CS.System.Xml.Linq.XElement.AsyncConstructionSentry
CS.System.Xml.Linq.XElement.AsyncConstructionSentry = {}

---@class CS.System.Xml.Linq.XNamespace
CS.System.Xml.Linq.XNamespace = {}

---@class CS.System.Xml.Linq.XNodeDocumentOrderComparer
CS.System.Xml.Linq.XNodeDocumentOrderComparer = {}

---@class CS.System.Xml.Linq.XNodeEqualityComparer
CS.System.Xml.Linq.XNodeEqualityComparer = {}

---@class CS.System.Xml.Linq.XObjectChangeEventArgs
CS.System.Xml.Linq.XObjectChangeEventArgs = {}

---@class CS.System.Xml.Linq.XStreamingElement
CS.System.Xml.Linq.XStreamingElement = {}

---@class CS.System.Xml.Schema.XmlSchema
CS.System.Xml.Schema.XmlSchema = {}

---@class CS.System.Xml.XmlNodeType
CS.System.Xml.XmlNodeType = {}

---@class CS.System.Xml.XmlReader
CS.System.Xml.XmlReader = {}

---@class CS.System.Xml.XmlReaderSettings
CS.System.Xml.XmlReaderSettings = {}

---@class CS.System.Xml.XmlWriter
CS.System.Xml.XmlWriter = {}

---@class CS.System.Xml.XmlWriterSettings
CS.System.Xml.XmlWriterSettings = {}
