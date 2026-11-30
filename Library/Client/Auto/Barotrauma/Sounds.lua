---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Sounds

--- Used to apply a bandpass-filter to a signal.
---@class CS.Barotrauma.Sounds.BandpassFilter: CS.Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: integer, frequency: number): CS.Barotrauma.Sounds.BandpassFilter
CS.Barotrauma.Sounds.BandpassFilter = {}

--- Calculates all coefficients.
---@protected
function CS.Barotrauma.Sounds.BandpassFilter.CalculateBiQuadCoefficients() end

--- Represents a biquad-filter.
---@class CS.Barotrauma.Sounds.BiQuad
--- The a0 value.
---@field protected A0 number
--- The a1 value.
---@field protected A1 number
--- The a2 value.
---@field protected A2 number
--- The b1 value.
---@field protected B1 number
--- The b2 value.
---@field protected B2 number
--- The z1 value.
---@field protected Z1 number
--- The z2 value.
---@field protected Z2 number
---@field protected _frequency number
--- The gain value in dB.
---@field protected _gainDB number
--- The q value.
---@field protected _q number
--- Gets the sample rate.
---@field protected _sampleRate integer
---@field protected DefaultGainDb number
---@field protected DefaultQ number
CS.Barotrauma.Sounds.BiQuad = {}

--- Calculates all coefficients.
---@protected
function CS.Barotrauma.Sounds.BiQuad.CalculateBiQuadCoefficients() end

--- Processes a single input sample and returns the result.
---@param input number
---@return number
---@overload fun(input: number[])
function CS.Barotrauma.Sounds.BiQuad.Process(input) end

--- Used to apply a highshelf-filter to a signal.
---@class CS.Barotrauma.Sounds.HighShelfFilter: CS.Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: integer, frequency: number, gainDB: number): CS.Barotrauma.Sounds.HighShelfFilter
CS.Barotrauma.Sounds.HighShelfFilter = {}

--- Calculates all coefficients.
---@protected
function CS.Barotrauma.Sounds.HighShelfFilter.CalculateBiQuadCoefficients() end

--- Used to apply a highpass-filter to a signal.
---@class CS.Barotrauma.Sounds.HighpassFilter: CS.Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: integer, frequency: number): CS.Barotrauma.Sounds.HighpassFilter
CS.Barotrauma.Sounds.HighpassFilter = {}

--- Calculates all coefficients.
---@protected
function CS.Barotrauma.Sounds.HighpassFilter.CalculateBiQuadCoefficients() end

--- Used to apply a lowshelf-filter to a signal.
---@class CS.Barotrauma.Sounds.LowShelfFilter: CS.Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: integer, frequency: number, gainDB: number): CS.Barotrauma.Sounds.LowShelfFilter
CS.Barotrauma.Sounds.LowShelfFilter = {}

--- Calculates all coefficients.
---@protected
function CS.Barotrauma.Sounds.LowShelfFilter.CalculateBiQuadCoefficients() end

--- Used to apply a lowpass-filter to a signal.
---@class CS.Barotrauma.Sounds.LowpassFilter: CS.Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: integer, frequency: number): CS.Barotrauma.Sounds.LowpassFilter
CS.Barotrauma.Sounds.LowpassFilter = {}

--- Calculates all coefficients.
---@protected
function CS.Barotrauma.Sounds.LowpassFilter.CalculateBiQuadCoefficients() end

--- Used to apply a notch-filter to a signal.
---@class CS.Barotrauma.Sounds.NotchFilter: CS.Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: integer, frequency: number): CS.Barotrauma.Sounds.NotchFilter
CS.Barotrauma.Sounds.NotchFilter = {}

--- Calculates all coefficients.
---@protected
function CS.Barotrauma.Sounds.NotchFilter.CalculateBiQuadCoefficients() end

---@class CS.Barotrauma.Sounds.OggSound: CS.Barotrauma.Sounds.Sound
---@field DurationSeconds number | nil
---@field MaxStreamSamplePos integer
---@field private durationSeconds number
---@field private muffleBuffer integer[]
---@field private playbackAmplitude number[]
---@field private sampleBuffer integer[]
---@field private streamFloatBuffer number[]
---@field private streamReader CS.NVorbis.VorbisReader
---@field private AMPLITUDE_SAMPLE_COUNT integer
---@overload fun(owner: CS.Barotrauma.Sounds.SoundManager, filename: string, stream: boolean, xElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Sounds.OggSound
CS.Barotrauma.Sounds.OggSound = {}

function CS.Barotrauma.Sounds.OggSound.Dispose() end

function CS.Barotrauma.Sounds.OggSound.FillAlBuffers() end

---@param samplePos integer
---@param buffer integer[]
---@return integer
function CS.Barotrauma.Sounds.OggSound.FillStreamBuffer(samplePos, buffer) end

---@param playbackPos integer
---@return number
function CS.Barotrauma.Sounds.OggSound.GetAmplitudeAtPlaybackPos(playbackPos) end

function CS.Barotrauma.Sounds.OggSound.InitializeAlBuffers() end

---@private
---@async
---@param reader CS.NVorbis.VorbisReader
---@return CS.System.Threading.Tasks.Task<CS.Barotrauma.Sounds.OggSound.TaskResult>
function CS.Barotrauma.Sounds.OggSound.LoadSamples(reader) end

---@private
---@param buffer number[]
---@param sampleRate integer
function CS.Barotrauma.Sounds.OggSound.MuffleBuffer(buffer, sampleRate) end

---@class CS.Barotrauma.Sounds.OggSound.TaskResult
---@field MuffleBuffer integer[]
---@field PlaybackAmplitude number[]
---@field SampleBuffer integer[]
---@overload fun(SampleBuffer: integer[], MuffleBuffer: integer[], PlaybackAmplitude: number[]): CS.Barotrauma.Sounds.OggSound.TaskResult
CS.Barotrauma.Sounds.OggSound.TaskResult = {}

--- Used to apply an peak-filter to a signal.
---@class CS.Barotrauma.Sounds.PeakFilter: CS.Barotrauma.Sounds.BiQuad
---@overload fun(sampleRate: integer, frequency: number, bandWidth: number, peakGainDB: number): CS.Barotrauma.Sounds.PeakFilter
CS.Barotrauma.Sounds.PeakFilter = {}

--- Calculates all coefficients.
---@protected
function CS.Barotrauma.Sounds.PeakFilter.CalculateBiQuadCoefficients() end

---@class CS.Barotrauma.Sounds.Sound
---@field ALFormat integer
---@field Buffers CS.Barotrauma.Sounds.SoundBuffers
---@field Disposed boolean
--- Length of the audio in seconds. Null if the length is unknown (e.g. a streaming audio source).
---@field DurationSeconds number | nil
---@field Loading boolean
---@field SampleRate integer
---@field SourcePoolIndex CS.Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@field BaseFar number
---@field BaseGain number
---@field BaseNear number
---@field Filename string
--- How many instances of the same sound clip can be playing at the same time
---@field MaxSimultaneousInstances integer
---@field MuteBackgroundMusic boolean
---@field Owner CS.Barotrauma.Sounds.SoundManager
---@field Stream boolean
---@field StreamsReliably boolean
---@field XElement CS.Barotrauma.ContentXElement
---@field protected buffers CS.Barotrauma.Sounds.SoundBuffers
---@field protected disposed boolean
---@field private sourcePoolIndex CS.Barotrauma.Sounds.SoundManager.SourcePoolIndex
CS.Barotrauma.Sounds.Sound = {}

---@protected
---@param inBuffer number[]
---@param outBuffer integer[]
---@param length integer
function CS.Barotrauma.Sounds.Sound.CastBuffer(inBuffer, outBuffer, length) end

function CS.Barotrauma.Sounds.Sound.DeleteAlBuffers() end

function CS.Barotrauma.Sounds.Sound.Dispose() end

function CS.Barotrauma.Sounds.Sound.FillAlBuffers() end

---@param samplePos integer
---@param buffer integer[]
---@return integer
function CS.Barotrauma.Sounds.Sound.FillStreamBuffer(samplePos, buffer) end

---@param playbackPos integer
---@return number
function CS.Barotrauma.Sounds.Sound.GetAmplitudeAtPlaybackPos(playbackPos) end

function CS.Barotrauma.Sounds.Sound.InitializeAlBuffers() end

---@return boolean
function CS.Barotrauma.Sounds.Sound.IsPlaying() end

---@return boolean
function CS.Barotrauma.Sounds.Sound.LogWarningIfStillLoading() end

---@return CS.Barotrauma.Sounds.SoundChannel
---@overload fun(gain: number): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(gain: (number | nil), category: CS.Barotrauma.Identifier): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(gain: number, range: number, position: CS.Microsoft.Xna.Framework.Vector2, muffle?: boolean): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(position: (CS.Microsoft.Xna.Framework.Vector3 | nil), gain: number, freqMult?: number, muffle?: boolean): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(gain: number, range: number, freqMult: number, position: CS.Microsoft.Xna.Framework.Vector2, muffle?: boolean): CS.Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.Sound.Play() end

---@return string
function CS.Barotrauma.Sounds.Sound.ToString() end

---@class CS.Barotrauma.Sounds.SoundBuffers
---@field AlBuffer integer
---@field AlMuffledBuffer integer
---@field BuffersGenerated integer
---@field private sound CS.Barotrauma.Sounds.Sound
---@field MaxBuffers integer
---@field private bufferPool fun(): integer
---@overload fun(sound: CS.Barotrauma.Sounds.Sound): CS.Barotrauma.Sounds.SoundBuffers
CS.Barotrauma.Sounds.SoundBuffers = {}

function CS.Barotrauma.Sounds.SoundBuffers.ClearPool() end

function CS.Barotrauma.Sounds.SoundBuffers.Dispose() end

---@return boolean
function CS.Barotrauma.Sounds.SoundBuffers.RequestAlBuffers() end

---@class CS.Barotrauma.Sounds.SoundChannel
---@field ALSourceIndex integer
---@field Category CS.Barotrauma.Identifier
---@field CurrentAmplitude number
---@field FadingOutAndDisposing boolean
---@field Far number
---@field FilledByNetwork boolean
---@field FrequencyMultiplier number
---@field Gain number
---@field IsPlaying boolean
---@field IsStream boolean
---@field Looping boolean
---@field MaxStreamSeekPos integer
---@field Muffled boolean
---@field Near number
---@field Position CS.Microsoft.Xna.Framework.Vector3 | nil
---@field Sound CS.Barotrauma.Sounds.Sound
---@field StreamSeekPos integer
---@field MuteBackgroundMusic boolean
---@field private buffersToRequeue integer
---@field private category CS.Barotrauma.Identifier
---@field private debugName string
---@field private decayTimer integer
---@field private far number
---@field frequencyMultiplier number
---@field private gain number
---@field private looping boolean
---@field private muffled boolean
---@field private mutex any
---@field private near number
---@field private position CS.Microsoft.Xna.Framework.Vector3 | nil
---@field private queueStartIndex integer
---@field private reachedEndSample boolean
---@field private streamAmplitude number
---@field private streamBufferAmplitudes number[]
---@field private streamBuffers integer[]
---@field private streamSeekPos integer
---@field private streamShortBuffer integer[]
---@field private unqueuedBuffers integer[]
---@field MaxFrequencyMultiplier number
---@field MinFrequencyMultiplier number
---@field private STREAM_BUFFER_SIZE integer
---@field StreamBufferCount integer
---@overload fun(sound: CS.Barotrauma.Sounds.Sound, gain: number, position: (CS.Microsoft.Xna.Framework.Vector3 | nil), freqMult: number, near: number, far: number, category: CS.Barotrauma.Identifier, muffle?: boolean): CS.Barotrauma.Sounds.SoundChannel
CS.Barotrauma.Sounds.SoundChannel = {}

function CS.Barotrauma.Sounds.SoundChannel.Dispose() end

function CS.Barotrauma.Sounds.SoundChannel.FadeOutAndDispose() end

---@return string
function CS.Barotrauma.Sounds.SoundChannel.ToString() end

function CS.Barotrauma.Sounds.SoundChannel.UpdateStream() end

---@class CS.Barotrauma.Sounds.SoundManager
---@field CanDetectDisconnect boolean
---@field CompressionDynamicRangeGain number
---@field Disabled boolean
---@field Disconnected boolean
---@field ListenerGain number
---@field ListenerPosition CS.Microsoft.Xna.Framework.Vector3
---@field ListenerTargetVector CS.Microsoft.Xna.Framework.Vector3
---@field ListenerUpVector CS.Microsoft.Xna.Framework.Vector3
---@field LoadedSoundCount integer
---@field LoadedSounds fun(): CS.Barotrauma.Sounds.Sound
---@field PlaybackAmplitude number
---@field UniqueLoadedSoundCount integer
---@field VoipAttenuatedGain number
---@field private alcContext CS.System.IntPtr
---@field private alcDevice CS.System.IntPtr
---@field private categoryModifiers table<CS.Barotrauma.Identifier, CS.Barotrauma.Sounds.SoundManager.CategoryModifier>
---@field private lastAttenuationTime number
---@field private listenerGain number
---@field private listenerOrientation number[]
---@field private listenerPosition CS.Microsoft.Xna.Framework.Vector3
---@field private loadedSounds CS.Barotrauma.Sounds.Sound[]
---@field private needsUpdateChannels boolean
---@field private playingChannels CS.Barotrauma.Sounds.SoundChannel[][]
---@field private sourcePools CS.Barotrauma.Sounds.SoundSourcePool[]
---@field private threadDeathMutex any
---@field private updateChannelsMre CS.System.Threading.ManualResetEvent
---@field private updateChannelsThread CS.System.Threading.Thread
---@field private voipAttenuatedGain number
---@field SoundCategoryDefault CS.Barotrauma.Identifier
---@field SoundCategoryMusic CS.Barotrauma.Identifier
---@field SoundCategoryUi CS.Barotrauma.Identifier
---@field SoundCategoryVoip CS.Barotrauma.Identifier
---@field SoundCategoryWaterAmbience CS.Barotrauma.Identifier
---@field SourceCount integer
---@field VoiceSourceCount integer
---@overload fun(): CS.Barotrauma.Sounds.SoundManager
CS.Barotrauma.Sounds.SoundManager = {}

function CS.Barotrauma.Sounds.SoundManager.ApplySettings() end

---@param newChannel CS.Barotrauma.Sounds.SoundChannel
---@return integer
function CS.Barotrauma.Sounds.SoundManager.AssignFreeSourceToChannel(newChannel) end

---@param sound CS.Barotrauma.Sounds.Sound
---@return integer
function CS.Barotrauma.Sounds.SoundManager.CountPlayingInstances(sound) end

function CS.Barotrauma.Sounds.SoundManager.Dispose() end

function CS.Barotrauma.Sounds.SoundManager.ForceStreamUpdate() end

---@param category CS.Barotrauma.Identifier
---@param index? integer
---@return number
function CS.Barotrauma.Sounds.SoundManager.GetCategoryGainMultiplier(category, index) end

---@param category CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Sounds.SoundManager.GetCategoryMuffle(category) end

---@param sound CS.Barotrauma.Sounds.Sound
---@return CS.Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.SoundManager.GetChannelFromSound(sound) end

---@param poolIndex CS.Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@param ind integer
---@return CS.Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.SoundManager.GetSoundChannelFromIndex(poolIndex, ind) end

---@param poolIndex CS.Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@param srcInd integer
---@return integer
function CS.Barotrauma.Sounds.SoundManager.GetSourceFromIndex(poolIndex, srcInd) end

--- Initializes the thread that handles streaming audio and fading out and disposing channels that are no longer needed.
function CS.Barotrauma.Sounds.SoundManager.InitUpdateChannelThread() end

---@param deviceName string
---@return boolean
function CS.Barotrauma.Sounds.SoundManager.InitializeAlcDevice(deviceName) end

---@param sound CS.Barotrauma.Sounds.Sound
---@return boolean
function CS.Barotrauma.Sounds.SoundManager.IsPlaying(sound) end

---@param sound CS.Barotrauma.Sounds.Sound
function CS.Barotrauma.Sounds.SoundManager.KillChannels(sound) end

---@param filename string
---@param stream? boolean
---@return CS.Barotrauma.Sounds.Sound
---@overload fun(element: CS.Barotrauma.ContentXElement, stream?: boolean, overrideFilePath: string): CS.Barotrauma.Sounds.Sound
function CS.Barotrauma.Sounds.SoundManager.LoadSound(filename, stream) end

---@param sound CS.Barotrauma.Sounds.Sound
---@param pos integer
function CS.Barotrauma.Sounds.SoundManager.MoveSoundToPosition(sound, pos) end

---@private
---@param keepSounds boolean
function CS.Barotrauma.Sounds.SoundManager.ReleaseResources(keepSounds) end

---@private
function CS.Barotrauma.Sounds.SoundManager.ReloadSounds() end

---@param sound CS.Barotrauma.Sounds.Sound
function CS.Barotrauma.Sounds.SoundManager.RemoveSound(sound) end

---@private
---@param deviceName string
function CS.Barotrauma.Sounds.SoundManager.SetAudioOutputDevice(deviceName) end

---@param category CS.Barotrauma.Identifier
---@param gain number
---@param index? integer
function CS.Barotrauma.Sounds.SoundManager.SetCategoryGainMultiplier(category, gain, index) end

---@param category CS.Barotrauma.Identifier
---@param muffle boolean
function CS.Barotrauma.Sounds.SoundManager.SetCategoryMuffle(category, muffle) end

function CS.Barotrauma.Sounds.SoundManager.TryRefreshDevice() end

function CS.Barotrauma.Sounds.SoundManager.Update() end

--- Handles streaming audio and fading out and disposing channels that are no longer needed.
---@private
function CS.Barotrauma.Sounds.SoundManager.UpdateChannels() end

---@class CS.Barotrauma.Sounds.SoundManager.CategoryModifier
---@field GainMultipliers number[]
---@field Muffle boolean
---@overload fun(gainMultiplierIndex: integer, gain: number, muffle: boolean): CS.Barotrauma.Sounds.SoundManager.CategoryModifier
CS.Barotrauma.Sounds.SoundManager.CategoryModifier = {}

---@param index integer
---@param gain number
function CS.Barotrauma.Sounds.SoundManager.CategoryModifier.SetGainMultiplier(index, gain) end

---@enum CS.Barotrauma.Sounds.SoundManager.SourcePoolIndex
CS.Barotrauma.Sounds.SoundManager.SourcePoolIndex = {
    Default = 0,
    Voice = 1,
}

---@class CS.Barotrauma.Sounds.SoundSourcePool
---@field ALSources integer[]
---@overload fun(sourceCount?: integer): CS.Barotrauma.Sounds.SoundSourcePool
CS.Barotrauma.Sounds.SoundSourcePool = {}

function CS.Barotrauma.Sounds.SoundSourcePool.Dispose() end

---@class CS.Barotrauma.Sounds.VideoSound: CS.Barotrauma.Sounds.Sound
---@field DurationSeconds number | nil
---@field private mutex any
---@field private sampleQueue fun(): integer[]
---@field private soundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private video CS.Barotrauma.Media.Video
---@overload fun(owner: CS.Barotrauma.Sounds.SoundManager, filename: string, sampleRate: integer, channelCount: integer, vid: CS.Barotrauma.Media.Video): CS.Barotrauma.Sounds.VideoSound
CS.Barotrauma.Sounds.VideoSound = {}

function CS.Barotrauma.Sounds.VideoSound.Dispose() end

---@param buf integer[]
function CS.Barotrauma.Sounds.VideoSound.Enqueue(buf) end

---@param samplePos integer
---@param buffer integer[]
---@return integer
function CS.Barotrauma.Sounds.VideoSound.FillStreamBuffer(samplePos, buffer) end

---@param playbackPos integer
---@return number
function CS.Barotrauma.Sounds.VideoSound.GetAmplitudeAtPlaybackPos(playbackPos) end

---@return boolean
function CS.Barotrauma.Sounds.VideoSound.IsPlaying() end

---@return CS.Barotrauma.Sounds.SoundChannel
---@overload fun(gain: number): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(gain: number, range: number, position: CS.Microsoft.Xna.Framework.Vector2, muffle?: boolean): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(position: (CS.Microsoft.Xna.Framework.Vector3 | nil), gain: number, freqMult?: number, muffle?: boolean): CS.Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.VideoSound.Play() end

---@class CS.Barotrauma.Sounds.VoipSound: CS.Barotrauma.Sounds.Sound
---@field CurrentAmplitude number
---@field DurationSeconds number | nil
---@field Far number
---@field Gain number
---@field IsPlaying boolean
---@field Near number
---@field SourcePoolIndex CS.Barotrauma.Sounds.SoundManager.SourcePoolIndex
---@field UseMuffleFilter boolean
---@field UseRadioFilter boolean
---@field UsingRadio boolean
---@field private bufferID integer
---@field private client CS.Barotrauma.Networking.Client
---@field private decoder CS.Concentus.Structs.OpusDecoder
---@field private gain number
---@field private muffleFilters CS.Barotrauma.Sounds.BiQuad[]
---@field private queue CS.Barotrauma.Networking.VoipQueue
---@field private radioFilters CS.Barotrauma.Sounds.BiQuad[]
---@field private soundChannel CS.Barotrauma.Sounds.SoundChannel
---@field private PostRadioFilterBoost number
---@overload fun(targetClient: CS.Barotrauma.Networking.Client, owner: CS.Barotrauma.Sounds.SoundManager, q: CS.Barotrauma.Networking.VoipQueue): CS.Barotrauma.Sounds.VoipSound
CS.Barotrauma.Sounds.VoipSound = {}

---@param buffer integer[]
---@param readSamples integer
function CS.Barotrauma.Sounds.VoipSound.ApplyFilters(buffer, readSamples) end

function CS.Barotrauma.Sounds.VoipSound.Dispose() end

---@param samplePos integer
---@param buffer integer[]
---@return integer
function CS.Barotrauma.Sounds.VoipSound.FillStreamBuffer(samplePos, buffer) end

---@param playbackPos integer
---@return number
function CS.Barotrauma.Sounds.VoipSound.GetAmplitudeAtPlaybackPos(playbackPos) end

---@return CS.Barotrauma.Sounds.SoundChannel
---@overload fun(gain: number): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(gain: number, range: number, position: CS.Microsoft.Xna.Framework.Vector2, muffle?: boolean): CS.Barotrauma.Sounds.SoundChannel
---@overload fun(position: (CS.Microsoft.Xna.Framework.Vector3 | nil), gain: number, freqMult?: number, muffle?: boolean): CS.Barotrauma.Sounds.SoundChannel
function CS.Barotrauma.Sounds.VoipSound.Play() end

---@param pos CS.Microsoft.Xna.Framework.Vector3 | nil
function CS.Barotrauma.Sounds.VoipSound.SetPosition(pos) end

---@param near number
---@param far number
function CS.Barotrauma.Sounds.VoipSound.SetRange(near, far) end
