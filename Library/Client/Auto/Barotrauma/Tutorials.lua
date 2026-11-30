---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.Tutorials

---@class CS.Barotrauma.Tutorials.Tutorial
---@field Completed boolean
---@field Description CS.Barotrauma.LocalizedString
---@field DisplayName CS.Barotrauma.LocalizedString
---@field private LevelParams string
---@field private LevelSeed string
---@field Paused boolean
---@field private StartOutpostPath string
---@field private SubmarinePath string
---@field Icons CS.System.ValueTuple<CS.Barotrauma.Entity, CS.Barotrauma.Identifier>[]
---@field Identifier CS.Barotrauma.Identifier
---@field TutorialPrefab CS.Barotrauma.TutorialPrefab
---@field private character CS.Barotrauma.Character
---@field private completed boolean
---@field private completedCoroutine CS.Barotrauma.CoroutineHandle
---@field private eventPrefab CS.Barotrauma.EventPrefab
---@field private startOutpost CS.Barotrauma.SubmarineInfo
---@field private tutorialCoroutine CS.Barotrauma.CoroutineHandle
---@field private FadeOutTime number
---@field private SpawnPointType CS.Barotrauma.SpawnType
---@field private WaitBeforeFade number
---@overload fun(prefab: CS.Barotrauma.TutorialPrefab): CS.Barotrauma.Tutorials.Tutorial
CS.Barotrauma.Tutorials.Tutorial = {}

function CS.Barotrauma.Tutorials.Tutorial.Complete() end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Tutorials.Tutorial.Dead() end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Tutorials.Tutorial.Loading() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.Tutorials.Tutorial.Restart(button, obj) end

function CS.Barotrauma.Tutorials.Tutorial.Start() end

function CS.Barotrauma.Tutorials.Tutorial.Stop() end

function CS.Barotrauma.Tutorials.Tutorial.Update() end

---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.Tutorials.Tutorial.UpdateState() end
