---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Sounds

---@class Barotrauma.Sounds.OggSound: Barotrauma.Sounds.Sound
---@field MaxStreamSamplePos System.Int64
---@field DurationSeconds System.Double | nil
---@field private streamReader NVorbis.VorbisReader
---@field private playbackAmplitude System.Collections.Generic.List<System.Single>
---@field private sampleBuffer System.Int16[]
---@field private muffleBuffer System.Int16[]
---@field private durationSeconds System.Double
---@field private streamFloatBuffer System.Single[]
---@field private AMPLITUDE_SAMPLE_COUNT System.Int32
---@overload fun(owner: Barotrauma.Sounds.SoundManager, filename: System.String, stream: System.Boolean, xElement: Barotrauma.ContentXElement): Barotrauma.Sounds.OggSound
CS.Barotrauma.Sounds.OggSound = {}

---@private
---@nodiscard
---@async
---@param reader NVorbis.VorbisReader
---@return System.Threading.Tasks.Task<Barotrauma.Sounds.OggSound.TaskResult>
function CS.Barotrauma.Sounds.OggSound.LoadSamples(reader) end

---@nodiscard
---@param playbackPos System.Int32
---@return System.Single
function CS.Barotrauma.Sounds.OggSound.GetAmplitudeAtPlaybackPos(playbackPos) end

---@nodiscard
---@param samplePos System.Int32
---@param buffer System.Int16[]
---@return System.Int32
function CS.Barotrauma.Sounds.OggSound.FillStreamBuffer(samplePos, buffer) end

---@private
---@param buffer System.Single[]
---@param sampleRate System.Int32
function CS.Barotrauma.Sounds.OggSound.MuffleBuffer(buffer, sampleRate) end

function CS.Barotrauma.Sounds.OggSound.InitializeAlBuffers() end

function CS.Barotrauma.Sounds.OggSound.FillAlBuffers() end

function CS.Barotrauma.Sounds.OggSound.Dispose() end

---@param owner Barotrauma.Sounds.SoundManager
---@param filename System.String
---@param stream System.Boolean
---@param xElement Barotrauma.ContentXElement
---@return Barotrauma.Sounds.OggSound
function CS.Barotrauma.Sounds.OggSound.__new(owner, filename, stream, xElement) end

---@class Barotrauma.Sounds.Sound: System.Object
---@field Disposed System.Boolean
---@field DurationSeconds System.Double | nil
---@field Loading System.Boolean
---@field SourcePoolIndex Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@field Buffers Barotrauma.Sounds.SoundBuffers
---@field ALFormat System.Int32
---@field SampleRate System.Int32
---@field protected disposed System.Boolean
---@field Owner Barotrauma.Sounds.SoundManager
---@field Filename System.String
---@field XElement Barotrauma.ContentXElement
---@field Stream System.Boolean
---@field StreamsReliably System.Boolean
---@field private sourcePoolIndex Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@field protected buffers Barotrauma.Sounds.SoundBuffers
---@field MaxSimultaneousInstances System.Int32
---@field BaseGain System.Single
---@field BaseNear System.Single
---@field BaseFar System.Single
---@field MuteBackgroundMusic System.Boolean
---@overload fun(owner: Barotrauma.Sounds.SoundManager, filename: System.String, stream: System.Boolean, streamsReliably: System.Boolean, xElement?: Barotrauma.ContentXElement, getFullPath?: System.Boolean): Barotrauma.Sounds.Sound
CS.Barotrauma.Sounds.Sound = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.Sounds.Sound.ToString() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Sounds.Sound.IsPlaying() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Sounds.Sound.LogWarningIfStillLoading() end

---@nodiscard
---@overload fun(gain: System.Single): Barotrauma.Sounds.SoundChannel
---@overload fun(gain: System.Single | nil, category: Barotrauma.Identifier): Barotrauma.Sounds.SoundChannel
---@overload fun(gain: System.Single, range: System.Single, position: Microsoft.Xna.Framework.Vector2, muffle?: System.Boolean): Barotrauma.Sounds.SoundChannel
---@overload fun(position: Microsoft.Xna.Framework.Vector3 | nil, gain: System.Single, freqMult?: System.Single, muffle?: System.Boolean): Barotrauma.Sounds.SoundChannel
---@overload fun(gain: System.Single, range: System.Single, freqMult: System.Single, position: Microsoft.Xna.Framework.Vector2, muffle?: System.Boolean): Barotrauma.Sounds.SoundChannel
---@return Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.Sound.Play() end

---@protected
---@param inBuffer System.Single[]
---@param outBuffer System.Int16[]
---@param length System.Int32
function CS.Barotrauma.Sounds.Sound.CastBuffer(inBuffer, outBuffer, length) end

---@nodiscard
---@param samplePos System.Int32
---@param buffer System.Int16[]
---@return System.Int32
function CS.Barotrauma.Sounds.Sound.FillStreamBuffer(samplePos, buffer) end

---@nodiscard
---@param playbackPos System.Int32
---@return System.Single
function CS.Barotrauma.Sounds.Sound.GetAmplitudeAtPlaybackPos(playbackPos) end

function CS.Barotrauma.Sounds.Sound.InitializeAlBuffers() end

function CS.Barotrauma.Sounds.Sound.FillAlBuffers() end

function CS.Barotrauma.Sounds.Sound.DeleteAlBuffers() end

function CS.Barotrauma.Sounds.Sound.Dispose() end

---@param owner Barotrauma.Sounds.SoundManager
---@param filename System.String
---@param stream System.Boolean
---@param streamsReliably System.Boolean
---@param xElement? Barotrauma.ContentXElement
---@param getFullPath? System.Boolean
---@return Barotrauma.Sounds.Sound
function CS.Barotrauma.Sounds.Sound.__new(owner, filename, stream, streamsReliably, xElement, getFullPath) end

---@class Barotrauma.Sounds.SoundBuffers: System.Object
---@field BuffersGenerated System.Int32
---@field AlBuffer System.UInt32
---@field AlMuffledBuffer System.UInt32
---@field private sound Barotrauma.Sounds.Sound
---@field private bufferPool System.Collections.Generic.HashSet<System.UInt32>
---@field MaxBuffers System.Int32
---@overload fun(sound: Barotrauma.Sounds.Sound): Barotrauma.Sounds.SoundBuffers
CS.Barotrauma.Sounds.SoundBuffers = {}

function CS.Barotrauma.Sounds.SoundBuffers.Dispose() end

function CS.Barotrauma.Sounds.SoundBuffers.ClearPool() end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Sounds.SoundBuffers.RequestAlBuffers() end

---@param sound Barotrauma.Sounds.Sound
---@return Barotrauma.Sounds.SoundBuffers
function CS.Barotrauma.Sounds.SoundBuffers.__new(sound) end

---@class Barotrauma.Sounds.SoundSourcePool: System.Object
---@field ALSources System.UInt32[]
---@overload fun(sourceCount?: System.Int32): Barotrauma.Sounds.SoundSourcePool
CS.Barotrauma.Sounds.SoundSourcePool = {}

function CS.Barotrauma.Sounds.SoundSourcePool.Dispose() end

---@param sourceCount? System.Int32
---@return Barotrauma.Sounds.SoundSourcePool
function CS.Barotrauma.Sounds.SoundSourcePool.__new(sourceCount) end

---@class Barotrauma.Sounds.SoundChannel: System.Object
---@field Position Microsoft.Xna.Framework.Vector3 | nil
---@field Near System.Single
---@field Far System.Single
---@field Gain System.Single
---@field Looping System.Boolean
---@field FrequencyMultiplier System.Single
---@field FilledByNetwork System.Boolean
---@field Muffled System.Boolean
---@field CurrentAmplitude System.Single
---@field Category Barotrauma.Identifier
---@field Sound Barotrauma.Sounds.Sound
---@field ALSourceIndex System.Int32
---@field IsStream System.Boolean
---@field StreamSeekPos System.Int32
---@field MaxStreamSeekPos System.Int64
---@field IsPlaying System.Boolean
---@field FadingOutAndDisposing System.Boolean
---@field private streamShortBuffer System.Int16[]
---@field private debugName System.String
---@field private position Microsoft.Xna.Framework.Vector3 | nil
---@field private near System.Single
---@field private far System.Single
---@field private gain System.Single
---@field private looping System.Boolean
---@field frequencyMultiplier System.Single
---@field private decayTimer System.Int32
---@field private muffled System.Boolean
---@field private streamAmplitude System.Single
---@field private category Barotrauma.Identifier
---@field private streamSeekPos System.Int32
---@field private buffersToRequeue System.Int32
---@field private reachedEndSample System.Boolean
---@field private queueStartIndex System.Int32
---@field private streamBuffers System.UInt32[]
---@field private unqueuedBuffers System.UInt32[]
---@field private streamBufferAmplitudes System.Single[]
---@field MuteBackgroundMusic System.Boolean
---@field private mutex System.Object
---@field private STREAM_BUFFER_SIZE System.Int32
---@field StreamBufferCount System.Int32
---@field MinFrequencyMultiplier System.Single
---@field MaxFrequencyMultiplier System.Single
---@overload fun(sound: Barotrauma.Sounds.Sound, gain: System.Single, position: Microsoft.Xna.Framework.Vector3 | nil, freqMult: System.Single, near: System.Single, far: System.Single, category: Barotrauma.Identifier, muffle?: System.Boolean): Barotrauma.Sounds.SoundChannel
CS.Barotrauma.Sounds.SoundChannel = {}

---@nodiscard
---@return System.String
function CS.Barotrauma.Sounds.SoundChannel.ToString() end

function CS.Barotrauma.Sounds.SoundChannel.FadeOutAndDispose() end

function CS.Barotrauma.Sounds.SoundChannel.Dispose() end

function CS.Barotrauma.Sounds.SoundChannel.UpdateStream() end

---@param sound Barotrauma.Sounds.Sound
---@param gain System.Single
---@param position Microsoft.Xna.Framework.Vector3 | nil
---@param freqMult System.Single
---@param near System.Single
---@param far System.Single
---@param category Barotrauma.Identifier
---@param muffle? System.Boolean
---@return Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.SoundChannel.__new(sound, gain, position, freqMult, near, far, category, muffle) end

---@class Barotrauma.Sounds.BiQuad: System.Object
---@field protected A0 System.Double
---@field protected A1 System.Double
---@field protected A2 System.Double
---@field protected B1 System.Double
---@field protected B2 System.Double
---@field protected _q System.Double
---@field protected _gainDB System.Double
---@field protected Z1 System.Double
---@field protected Z2 System.Double
---@field protected _frequency System.Double
---@field protected _sampleRate System.Int32
---@field protected DefaultQ System.Double
---@field protected DefaultGainDb System.Double
CS.Barotrauma.Sounds.BiQuad = {}

---@nodiscard
---@overload fun(input: System.Single[])
---@param input System.Single
---@return System.Single
function CS.Barotrauma.Sounds.BiQuad.Process(input) end

---@protected
function CS.Barotrauma.Sounds.BiQuad.CalculateBiQuadCoefficients() end

---@class Barotrauma.Sounds.LowpassFilter: Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: System.Int32, frequency: System.Double): Barotrauma.Sounds.LowpassFilter
CS.Barotrauma.Sounds.LowpassFilter = {}

---@protected
function CS.Barotrauma.Sounds.LowpassFilter.CalculateBiQuadCoefficients() end

---@param sampleRate System.Int32
---@param frequency System.Double
---@return Barotrauma.Sounds.LowpassFilter
function CS.Barotrauma.Sounds.LowpassFilter.__new(sampleRate, frequency) end

---@class Barotrauma.Sounds.HighpassFilter: Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: System.Int32, frequency: System.Double): Barotrauma.Sounds.HighpassFilter
CS.Barotrauma.Sounds.HighpassFilter = {}

---@protected
function CS.Barotrauma.Sounds.HighpassFilter.CalculateBiQuadCoefficients() end

---@param sampleRate System.Int32
---@param frequency System.Double
---@return Barotrauma.Sounds.HighpassFilter
function CS.Barotrauma.Sounds.HighpassFilter.__new(sampleRate, frequency) end

---@class Barotrauma.Sounds.BandpassFilter: Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: System.Int32, frequency: System.Double): Barotrauma.Sounds.BandpassFilter
CS.Barotrauma.Sounds.BandpassFilter = {}

---@protected
function CS.Barotrauma.Sounds.BandpassFilter.CalculateBiQuadCoefficients() end

---@param sampleRate System.Int32
---@param frequency System.Double
---@return Barotrauma.Sounds.BandpassFilter
function CS.Barotrauma.Sounds.BandpassFilter.__new(sampleRate, frequency) end

---@class Barotrauma.Sounds.NotchFilter: Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: System.Int32, frequency: System.Double): Barotrauma.Sounds.NotchFilter
CS.Barotrauma.Sounds.NotchFilter = {}

---@protected
function CS.Barotrauma.Sounds.NotchFilter.CalculateBiQuadCoefficients() end

---@param sampleRate System.Int32
---@param frequency System.Double
---@return Barotrauma.Sounds.NotchFilter
function CS.Barotrauma.Sounds.NotchFilter.__new(sampleRate, frequency) end

---@class Barotrauma.Sounds.LowShelfFilter: Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: System.Int32, frequency: System.Double, gainDB: System.Double): Barotrauma.Sounds.LowShelfFilter
CS.Barotrauma.Sounds.LowShelfFilter = {}

---@protected
function CS.Barotrauma.Sounds.LowShelfFilter.CalculateBiQuadCoefficients() end

---@param sampleRate System.Int32
---@param frequency System.Double
---@param gainDB System.Double
---@return Barotrauma.Sounds.LowShelfFilter
function CS.Barotrauma.Sounds.LowShelfFilter.__new(sampleRate, frequency, gainDB) end

---@class Barotrauma.Sounds.HighShelfFilter: Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: System.Int32, frequency: System.Double, gainDB: System.Double): Barotrauma.Sounds.HighShelfFilter
CS.Barotrauma.Sounds.HighShelfFilter = {}

---@protected
function CS.Barotrauma.Sounds.HighShelfFilter.CalculateBiQuadCoefficients() end

---@param sampleRate System.Int32
---@param frequency System.Double
---@param gainDB System.Double
---@return Barotrauma.Sounds.HighShelfFilter
function CS.Barotrauma.Sounds.HighShelfFilter.__new(sampleRate, frequency, gainDB) end

---@class Barotrauma.Sounds.PeakFilter: Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: System.Int32, frequency: System.Double, bandWidth: System.Double, peakGainDB: System.Double): Barotrauma.Sounds.PeakFilter
CS.Barotrauma.Sounds.PeakFilter = {}

---@protected
function CS.Barotrauma.Sounds.PeakFilter.CalculateBiQuadCoefficients() end

---@param sampleRate System.Int32
---@param frequency System.Double
---@param bandWidth System.Double
---@param peakGainDB System.Double
---@return Barotrauma.Sounds.PeakFilter
function CS.Barotrauma.Sounds.PeakFilter.__new(sampleRate, frequency, bandWidth, peakGainDB) end

---@class Barotrauma.Sounds.SoundManager: System.Object
---@field Disabled System.Boolean
---@field LoadedSounds System.Collections.Generic.IReadOnlyList<Barotrauma.Sounds.Sound>
---@field CanDetectDisconnect System.Boolean
---@field Disconnected System.Boolean
---@field ListenerPosition Microsoft.Xna.Framework.Vector3
---@field ListenerTargetVector Microsoft.Xna.Framework.Vector3
---@field ListenerUpVector Microsoft.Xna.Framework.Vector3
---@field ListenerGain System.Single
---@field PlaybackAmplitude System.Single
---@field CompressionDynamicRangeGain System.Single
---@field VoipAttenuatedGain System.Single
---@field LoadedSoundCount System.Int32
---@field UniqueLoadedSoundCount System.Int32
---@field private alcDevice System.IntPtr
---@field private alcContext System.IntPtr
---@field private sourcePools Barotrauma.Sounds.SoundSourcePool[]
---@field private loadedSounds System.Collections.Generic.List<Barotrauma.Sounds.Sound>
---@field private playingChannels Barotrauma.Sounds.SoundChannel[][]
---@field private threadDeathMutex System.Object
---@field private updateChannelsThread System.Threading.Thread
---@field private listenerPosition Microsoft.Xna.Framework.Vector3
---@field private listenerOrientation System.Single[]
---@field private listenerGain System.Single
---@field private voipAttenuatedGain System.Single
---@field private lastAttenuationTime System.Double
---@field private categoryModifiers System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.Sounds.SoundManager.CategoryModifier>
---@field private needsUpdateChannels System.Boolean
---@field private updateChannelsMre System.Threading.ManualResetEvent
---@field SourceCount System.Int32
---@field VoiceSourceCount System.Int32
---@field SoundCategoryDefault Barotrauma.Identifier
---@field SoundCategoryUi Barotrauma.Identifier
---@field SoundCategoryWaterAmbience Barotrauma.Identifier
---@field SoundCategoryMusic Barotrauma.Identifier
---@field SoundCategoryVoip Barotrauma.Identifier
---@overload fun(): Barotrauma.Sounds.SoundManager
CS.Barotrauma.Sounds.SoundManager = {}

---@private
---@param deviceName System.String
function CS.Barotrauma.Sounds.SoundManager.SetAudioOutputDevice(deviceName) end

---@nodiscard
---@param deviceName System.String
---@return System.Boolean
function CS.Barotrauma.Sounds.SoundManager.InitializeAlcDevice(deviceName) end

---@nodiscard
---@overload fun(element: Barotrauma.ContentXElement, stream?: System.Boolean, overrideFilePath?: System.String): Barotrauma.Sounds.Sound
---@param filename System.String
---@param stream? System.Boolean
---@return Barotrauma.Sounds.Sound
function CS.Barotrauma.Sounds.SoundManager.LoadSound(filename, stream) end

---@nodiscard
---@param poolIndex Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@param ind System.Int32
---@return Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.SoundManager.GetSoundChannelFromIndex(poolIndex, ind) end

---@nodiscard
---@param poolIndex Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@param srcInd System.Int32
---@return System.UInt32
function CS.Barotrauma.Sounds.SoundManager.GetSourceFromIndex(poolIndex, srcInd) end

---@nodiscard
---@param newChannel Barotrauma.Sounds.SoundChannel
---@return System.Int32
function CS.Barotrauma.Sounds.SoundManager.AssignFreeSourceToChannel(newChannel) end

---@nodiscard
---@param sound Barotrauma.Sounds.Sound
---@return System.Boolean
function CS.Barotrauma.Sounds.SoundManager.IsPlaying(sound) end

---@nodiscard
---@param sound Barotrauma.Sounds.Sound
---@return System.Int32
function CS.Barotrauma.Sounds.SoundManager.CountPlayingInstances(sound) end

---@nodiscard
---@param sound Barotrauma.Sounds.Sound
---@return Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.SoundManager.GetChannelFromSound(sound) end

---@param sound Barotrauma.Sounds.Sound
function CS.Barotrauma.Sounds.SoundManager.KillChannels(sound) end

---@param sound Barotrauma.Sounds.Sound
function CS.Barotrauma.Sounds.SoundManager.RemoveSound(sound) end

---@param sound Barotrauma.Sounds.Sound
---@param pos System.Int32
function CS.Barotrauma.Sounds.SoundManager.MoveSoundToPosition(sound, pos) end

---@param category Barotrauma.Identifier
---@param gain System.Single
---@param index? System.Int32
function CS.Barotrauma.Sounds.SoundManager.SetCategoryGainMultiplier(category, gain, index) end

---@nodiscard
---@param category Barotrauma.Identifier
---@param index? System.Int32
---@return System.Single
function CS.Barotrauma.Sounds.SoundManager.GetCategoryGainMultiplier(category, index) end

---@param category Barotrauma.Identifier
---@param muffle System.Boolean
function CS.Barotrauma.Sounds.SoundManager.SetCategoryMuffle(category, muffle) end

---@nodiscard
---@param category Barotrauma.Identifier
---@return System.Boolean
function CS.Barotrauma.Sounds.SoundManager.GetCategoryMuffle(category) end

function CS.Barotrauma.Sounds.SoundManager.Update() end

function CS.Barotrauma.Sounds.SoundManager.ApplySettings() end

function CS.Barotrauma.Sounds.SoundManager.InitUpdateChannelThread() end

---@private
function CS.Barotrauma.Sounds.SoundManager.UpdateChannels() end

function CS.Barotrauma.Sounds.SoundManager.ForceStreamUpdate() end

---@private
function CS.Barotrauma.Sounds.SoundManager.ReloadSounds() end

---@private
---@param keepSounds System.Boolean
function CS.Barotrauma.Sounds.SoundManager.ReleaseResources(keepSounds) end

function CS.Barotrauma.Sounds.SoundManager.Dispose() end

function CS.Barotrauma.Sounds.SoundManager.TryRefreshDevice() end

---@return Barotrauma.Sounds.SoundManager
function CS.Barotrauma.Sounds.SoundManager.__new() end

---@class Barotrauma.Sounds.VideoSound: Barotrauma.Sounds.Sound
---@field DurationSeconds System.Double | nil
---@field private mutex System.Object
---@field private sampleQueue System.Collections.Generic.Queue<System.Int16[]>
---@field private soundChannel Barotrauma.Sounds.SoundChannel
---@field private video Barotrauma.Media.Video
---@overload fun(owner: Barotrauma.Sounds.SoundManager, filename: System.String, sampleRate: System.Int32, channelCount: System.Int32, vid: Barotrauma.Media.Video): Barotrauma.Sounds.VideoSound
CS.Barotrauma.Sounds.VideoSound = {}

---@nodiscard
---@param playbackPos System.Int32
---@return System.Single
function CS.Barotrauma.Sounds.VideoSound.GetAmplitudeAtPlaybackPos(playbackPos) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Sounds.VideoSound.IsPlaying() end

---@param buf System.Int16[]
function CS.Barotrauma.Sounds.VideoSound.Enqueue(buf) end

---@nodiscard
---@overload fun(gain: System.Single): Barotrauma.Sounds.SoundChannel
---@overload fun(gain: System.Single, range: System.Single, position: Microsoft.Xna.Framework.Vector2, muffle?: System.Boolean): Barotrauma.Sounds.SoundChannel
---@overload fun(position: Microsoft.Xna.Framework.Vector3 | nil, gain: System.Single, freqMult?: System.Single, muffle?: System.Boolean): Barotrauma.Sounds.SoundChannel
---@return Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.VideoSound.Play() end

---@nodiscard
---@param samplePos System.Int32
---@param buffer System.Int16[]
---@return System.Int32
function CS.Barotrauma.Sounds.VideoSound.FillStreamBuffer(samplePos, buffer) end

function CS.Barotrauma.Sounds.VideoSound.Dispose() end

---@param owner Barotrauma.Sounds.SoundManager
---@param filename System.String
---@param sampleRate System.Int32
---@param channelCount System.Int32
---@param vid Barotrauma.Media.Video
---@return Barotrauma.Sounds.VideoSound
function CS.Barotrauma.Sounds.VideoSound.__new(owner, filename, sampleRate, channelCount, vid) end

---@class Barotrauma.Sounds.VoipSound: Barotrauma.Sounds.Sound
---@field DurationSeconds System.Double | nil
---@field SourcePoolIndex Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@field IsPlaying System.Boolean
---@field Near System.Single
---@field Far System.Single
---@field Gain System.Single
---@field CurrentAmplitude System.Single
---@field private queue Barotrauma.Networking.VoipQueue
---@field private bufferID System.Int32
---@field private soundChannel Barotrauma.Sounds.SoundChannel
---@field private decoder Concentus.Structs.OpusDecoder
---@field UseRadioFilter System.Boolean
---@field UseMuffleFilter System.Boolean
---@field UsingRadio System.Boolean
---@field private muffleFilters Barotrauma.Sounds.BiQuad[]
---@field private radioFilters Barotrauma.Sounds.BiQuad[]
---@field private gain System.Single
---@field private client Barotrauma.Networking.Client
---@field private PostRadioFilterBoost System.Single
---@overload fun(targetClient: Barotrauma.Networking.Client, owner: Barotrauma.Sounds.SoundManager, q: Barotrauma.Networking.VoipQueue): Barotrauma.Sounds.VoipSound
CS.Barotrauma.Sounds.VoipSound = {}

---@nodiscard
---@param playbackPos System.Int32
---@return System.Single
function CS.Barotrauma.Sounds.VoipSound.GetAmplitudeAtPlaybackPos(playbackPos) end

---@param pos Microsoft.Xna.Framework.Vector3 | nil
function CS.Barotrauma.Sounds.VoipSound.SetPosition(pos) end

---@param near System.Single
---@param far System.Single
function CS.Barotrauma.Sounds.VoipSound.SetRange(near, far) end

---@param buffer System.Int16[]
---@param readSamples System.Int32
function CS.Barotrauma.Sounds.VoipSound.ApplyFilters(buffer, readSamples) end

---@nodiscard
---@overload fun(gain: System.Single): Barotrauma.Sounds.SoundChannel
---@overload fun(gain: System.Single, range: System.Single, position: Microsoft.Xna.Framework.Vector2, muffle?: System.Boolean): Barotrauma.Sounds.SoundChannel
---@overload fun(position: Microsoft.Xna.Framework.Vector3 | nil, gain: System.Single, freqMult?: System.Single, muffle?: System.Boolean): Barotrauma.Sounds.SoundChannel
---@return Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.VoipSound.Play() end

---@nodiscard
---@param samplePos System.Int32
---@param buffer System.Int16[]
---@return System.Int32
function CS.Barotrauma.Sounds.VoipSound.FillStreamBuffer(samplePos, buffer) end

function CS.Barotrauma.Sounds.VoipSound.Dispose() end

---@param targetClient Barotrauma.Networking.Client
---@param owner Barotrauma.Sounds.SoundManager
---@param q Barotrauma.Networking.VoipQueue
---@return Barotrauma.Sounds.VoipSound
function CS.Barotrauma.Sounds.VoipSound.__new(targetClient, owner, q) end

---@class Barotrauma.Sounds.OggSound.TaskResult: System.ValueType
---@field SampleBuffer System.Int16[]
---@field MuffleBuffer System.Int16[]
---@field PlaybackAmplitude System.Collections.Generic.List<System.Single>
---@overload fun(SampleBuffer: System.Int16[], MuffleBuffer: System.Int16[], PlaybackAmplitude: System.Collections.Generic.List<System.Single>): Barotrauma.Sounds.OggSound.TaskResult
CS.Barotrauma.Sounds.OggSound.TaskResult = {}

---@param SampleBuffer System.Int16[]
---@param MuffleBuffer System.Int16[]
---@param PlaybackAmplitude System.Collections.Generic.List<System.Single>
---@return Barotrauma.Sounds.OggSound.TaskResult
function CS.Barotrauma.Sounds.OggSound.TaskResult.__new(SampleBuffer, MuffleBuffer, PlaybackAmplitude) end

---@enum Barotrauma.Sounds.SoundManager.SourcePoolIndex
CS.Barotrauma.Sounds.SoundManager.SourcePoolIndex = {
    Default = 0,
    Voice = 1,
}

---@class Barotrauma.Sounds.SoundManager.CategoryModifier: System.Object
---@field GainMultipliers System.Single[]
---@field Muffle System.Boolean
---@overload fun(gainMultiplierIndex: System.Int32, gain: System.Single, muffle: System.Boolean): Barotrauma.Sounds.SoundManager.CategoryModifier
CS.Barotrauma.Sounds.SoundManager.CategoryModifier = {}

---@param index System.Int32
---@param gain System.Single
function CS.Barotrauma.Sounds.SoundManager.CategoryModifier.SetGainMultiplier(index, gain) end

---@param gainMultiplierIndex System.Int32
---@param gain System.Single
---@param muffle System.Boolean
---@return Barotrauma.Sounds.SoundManager.CategoryModifier
function CS.Barotrauma.Sounds.SoundManager.CategoryModifier.__new(gainMultiplierIndex, gain, muffle) end
