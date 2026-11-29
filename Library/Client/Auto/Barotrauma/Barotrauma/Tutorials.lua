---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Tutorials

---@class Barotrauma.Tutorials.Tutorial: System.Object
---@field DisplayName Barotrauma.LocalizedString
---@field Description Barotrauma.LocalizedString
---@field Completed System.Boolean
---@field private SubmarinePath System.String
---@field private StartOutpostPath System.String
---@field private LevelSeed System.String
---@field private LevelParams System.String
---@field Paused System.Boolean
---@field Identifier Barotrauma.Identifier
---@field private completed System.Boolean
---@field TutorialPrefab Barotrauma.TutorialPrefab
---@field private eventPrefab Barotrauma.EventPrefab
---@field private tutorialCoroutine Barotrauma.CoroutineHandle
---@field private completedCoroutine Barotrauma.CoroutineHandle
---@field private character Barotrauma.Character
---@field private startOutpost Barotrauma.SubmarineInfo
---@field Icons System.Collections.Generic.List<System.ValueTuple<Barotrauma.Entity, Barotrauma.Identifier>>
---@field private SpawnPointType Barotrauma.SpawnType
---@field private FadeOutTime System.Single
---@field private WaitBeforeFade System.Single
---@overload fun(prefab: Barotrauma.TutorialPrefab): Barotrauma.Tutorials.Tutorial
CS.Barotrauma.Tutorials.Tutorial = {}

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Tutorials.Tutorial.Loading() end

function CS.Barotrauma.Tutorials.Tutorial.Start() end

function CS.Barotrauma.Tutorials.Tutorial.Update() end

---@private
---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Tutorials.Tutorial.Dead() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<Barotrauma.CoroutineStatus>
function CS.Barotrauma.Tutorials.Tutorial.UpdateState() end

function CS.Barotrauma.Tutorials.Tutorial.Complete() end

---@private
---@nodiscard
---@param button Barotrauma.GUIButton
---@param obj System.Object
---@return System.Boolean
function CS.Barotrauma.Tutorials.Tutorial.Restart(button, obj) end

function CS.Barotrauma.Tutorials.Tutorial.Stop() end

---@param prefab Barotrauma.TutorialPrefab
---@return Barotrauma.Tutorials.Tutorial
function CS.Barotrauma.Tutorials.Tutorial.__new(prefab) end
