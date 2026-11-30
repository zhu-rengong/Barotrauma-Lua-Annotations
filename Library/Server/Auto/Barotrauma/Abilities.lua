---@meta

--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.Abilities

---@class CS.Barotrauma.Abilities.AbilityCharacter: CS.Barotrauma.Abilities.AbilityObject
---@field Character CS.Barotrauma.Character
---@overload fun(character: CS.Barotrauma.Character): CS.Barotrauma.Abilities.AbilityCharacter
CS.Barotrauma.Abilities.AbilityCharacter = {}

---@class CS.Barotrauma.Abilities.AbilityCondition
---@field AllowClientSimulation boolean
---@field protected character CS.Barotrauma.Character
---@field protected characterTalent CS.Barotrauma.CharacterTalent
---@field protected invert boolean
CS.Barotrauma.Abilities.AbilityCondition = {}

---@protected
---@param targetTypes fun(): CS.Barotrauma.Abilities.AbilityCondition.TargetType
---@param targetCharacter CS.Barotrauma.Character
---@return boolean
---@overload fun(targetType: CS.Barotrauma.Abilities.AbilityCondition.TargetType, targetCharacter: CS.Barotrauma.Character): boolean
function CS.Barotrauma.Abilities.AbilityCondition.IsViableTarget(targetTypes, targetCharacter) end

---@return boolean
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject): boolean
function CS.Barotrauma.Abilities.AbilityCondition.MatchesCondition() end

---@protected
---@param targetTypeStrings string[]
---@return CS.Barotrauma.Abilities.AbilityCondition.TargetType[]
function CS.Barotrauma.Abilities.AbilityCondition.ParseTargetTypes(targetTypeStrings) end

---@enum CS.Barotrauma.Abilities.AbilityCondition.TargetType
CS.Barotrauma.Abilities.AbilityCondition.TargetType = {
    Any = 0,
    Enemy = 1,
    Ally = 2,
    NotSelf = 3,
    Alive = 4,
    Monster = 5,
    InFriendlySubmarine = 6,
}

---@enum CS.Barotrauma.Abilities.AbilityConditionAllyNearby.NearbyCharacterTruthy
CS.Barotrauma.Abilities.AbilityConditionAllyNearby.NearbyCharacterTruthy = {
    OneCharacterMatches = 0,
    NoCharacterMatches = 1,
}

---@class CS.Barotrauma.Abilities.AbilityConditionCharacter: CS.Barotrauma.Abilities.AbilityConditionData
---@field private conditionals CS.Barotrauma.PropertyConditional[]
--- If enabled, the conditional is checked on the target of the ability (e.g. the character that was killed if the effect type is OnKillCharacter). Defaults to true, except in the case of AbilityConditionHasPermanentStat, which by default targets the character who has the talent.
---@field private targetAbilityTarget boolean
---@field private targetTypes CS.Barotrauma.Abilities.AbilityCondition.TargetType[]
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionCharacter
CS.Barotrauma.Abilities.AbilityConditionCharacter = {}

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacter.MatchesCharacter(character) end

---@return boolean
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject): boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacter.MatchesCondition() end

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacter.MatchesConditionSpecific(abilityObject) end

---@class CS.Barotrauma.Abilities.AbilityConditionCharacterNotLooted: CS.Barotrauma.Abilities.AbilityConditionCharacter
---@field private identifier CS.Barotrauma.Identifier
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionCharacterNotLooted
CS.Barotrauma.Abilities.AbilityConditionCharacterNotLooted = {}

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacterNotLooted.MatchesCharacter(character) end

---@class CS.Barotrauma.Abilities.AbilityConditionCharacterUnconcious: CS.Barotrauma.Abilities.AbilityConditionCharacter
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionCharacterUnconcious
CS.Barotrauma.Abilities.AbilityConditionCharacterUnconcious = {}

---@protected
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacterUnconcious.MatchesCharacter(character) end

---@class CS.Barotrauma.Abilities.AbilityConditionData: CS.Barotrauma.Abilities.AbilityCondition
CS.Barotrauma.Abilities.AbilityConditionData = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
---@param expectedData CS.System.Type
function CS.Barotrauma.Abilities.AbilityConditionData.LogAbilityConditionError(abilityObject, expectedData) end

---@return boolean
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject): boolean
function CS.Barotrauma.Abilities.AbilityConditionData.MatchesCondition() end

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionData.MatchesConditionSpecific(abilityObject) end

---@class CS.Barotrauma.Abilities.AbilityConditionDataless: CS.Barotrauma.Abilities.AbilityCondition
CS.Barotrauma.Abilities.AbilityConditionDataless = {}

---@return boolean
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject): boolean
function CS.Barotrauma.Abilities.AbilityConditionDataless.MatchesCondition() end

---@protected
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionDataless.MatchesConditionSpecific() end

---@class CS.Barotrauma.Abilities.AbilityConditionInFriendlySubmarine: CS.Barotrauma.Abilities.AbilityConditionDataless
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionInFriendlySubmarine
CS.Barotrauma.Abilities.AbilityConditionInFriendlySubmarine = {}

---@protected
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionInFriendlySubmarine.MatchesConditionSpecific() end

---@class CS.Barotrauma.Abilities.AbilityConditionInSubmarine: CS.Barotrauma.Abilities.AbilityConditionData
---@field private submarineType CS.Barotrauma.SubmarineType | nil
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionInSubmarine
CS.Barotrauma.Abilities.AbilityConditionInSubmarine = {}

---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionInSubmarine.MatchesCondition() end

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionInSubmarine.MatchesConditionSpecific(abilityObject) end

---@class CS.Barotrauma.Abilities.AbilityConditionItem: CS.Barotrauma.Abilities.AbilityConditionData
---@field private category CS.Barotrauma.MapEntityCategory
---@field private identifiers CS.Barotrauma.Identifier[]
---@field private tags CS.Barotrauma.Identifier[]
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionItem
CS.Barotrauma.Abilities.AbilityConditionItem = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionItem.MatchesConditionSpecific(abilityObject) end

---@param itemPrefab CS.Barotrauma.ItemPrefab
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionItem.MatchesItem(itemPrefab) end

---@class CS.Barotrauma.Abilities.AbilityConditionMission: CS.Barotrauma.Abilities.AbilityConditionData
---@field private isAffiliated boolean
---@field private missionType fun(): CS.Barotrauma.Identifier
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionMission
CS.Barotrauma.Abilities.AbilityConditionMission = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionMission.MatchesConditionSpecific(abilityObject) end

---@class CS.Barotrauma.Abilities.AbilityConditionNearbyCharacterCount: CS.Barotrauma.Abilities.AbilityConditionDataless
---@field private count integer
---@field private distance number
---@field private targetTypes fun(): CS.Barotrauma.Abilities.AbilityCondition.TargetType
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionNearbyCharacterCount
CS.Barotrauma.Abilities.AbilityConditionNearbyCharacterCount = {}

---@protected
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionNearbyCharacterCount.MatchesConditionSpecific() end

---@class CS.Barotrauma.Abilities.AbilityConditionOnMission: CS.Barotrauma.Abilities.AbilityConditionDataless
---@overload fun(characterTalent: CS.Barotrauma.CharacterTalent, conditionElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.AbilityConditionOnMission
CS.Barotrauma.Abilities.AbilityConditionOnMission = {}

---@protected
---@return boolean
function CS.Barotrauma.Abilities.AbilityConditionOnMission.MatchesConditionSpecific() end

---@class CS.Barotrauma.Abilities.AbilityObject
CS.Barotrauma.Abilities.AbilityObject = {}

---@class CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field AppliesEffectOnIntervalUpdate boolean
---@field Character CS.Barotrauma.Character
---@field CharacterAbilityGroup CS.Barotrauma.Abilities.CharacterAbilityGroup
---@field CharacterTalent CS.Barotrauma.CharacterTalent
--- Used primarily for StatusEffects. Default to constant outside interval abilities.
---@field protected EffectDeltaTime number
--- Does the ability do nothing but modify the AbilityObject passed to it? Only these abilities are applied when previewing talents (see AbilityObject)).
---@field OnlyModifiesAbilityObject boolean
---@field RequiresAlive boolean
---@field private DefaultEffectTime number
CS.Barotrauma.Abilities.CharacterAbility = {}

---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbility.ApplyAbilityEffect(abilityObject) end

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbility.ApplyEffect() end

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbility.InitializeAbility(addingFirstTime) end

---@return boolean
function CS.Barotrauma.Abilities.CharacterAbility.IsViable() end

---@param abilityElement CS.Barotrauma.ContentXElement
---@param characterAbilityGroup CS.Barotrauma.Abilities.CharacterAbilityGroup
---@param errorMessages? boolean
---@return CS.Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbility.Load(abilityElement, characterAbilityGroup, errorMessages) end

---@protected
function CS.Barotrauma.Abilities.CharacterAbility.LogAbilityObjectMismatch() end

---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbility.UpdateCharacterAbility(conditionsMatched, timeSinceLastUpdate) end

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbility.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityAlienHoarder: CS.Barotrauma.Abilities.CharacterAbility
---@field private addedDamageMultiplierPerItem number
---@field private maxAddedDamageMultiplier number
---@field private tags string[]
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityAlienHoarder
CS.Barotrauma.Abilities.CharacterAbilityAlienHoarder = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityAlienHoarder.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyForce: CS.Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate boolean
---@field private afflictionIdentifier string
---@field private force number
---@field private limbTypes fun(): CS.Barotrauma.LimbType
---@field private maxVelocity number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyForce
CS.Barotrauma.Abilities.CharacterAbilityApplyForce = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityApplyForce.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans: CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field private maxDistance number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field AppliesEffectOnIntervalUpdate boolean
---@field private applyToSelected boolean
---@field private applyToSelf boolean
---@field private effectBeingApplied boolean
---@field private nearbyCharactersAppliesToAllies boolean
---@field private nearbyCharactersAppliesToEnemies boolean
---@field private nearbyCharactersAppliesToSelf boolean
--- Should the character who has the ability be marked as the "user" of the status effect? Means that e.g. enemies will consider damage from the effect to be coming from the character with the ability, and that the character will gain skills if the effect e.g. heals someone.
---@field private setUser boolean
---@field protected statusEffects CS.Barotrauma.StatusEffect[]
---@field private targets CS.Barotrauma.ISerializableEntity[]
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects.ApplyEffect() end

---@protected
---@param targetCharacter CS.Barotrauma.Character
---@param targetLimb CS.Barotrauma.Limb
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects.ApplyEffectSpecific(targetCharacter, targetLimb) end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies: CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field AllowClientSimulation boolean
---@field private allowSelf boolean
---@field private inSameRoom boolean
---@field private jobIdentifiers fun(): CS.Barotrauma.Identifier
---@field private maxDistance number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship: CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field private invert boolean
---@field private jobPrefabList fun(): CS.Barotrauma.JobPrefab
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship.ApplyEffect() end

---@param character CS.Barotrauma.Character
---@param jobList fun(): CS.Barotrauma.JobPrefab
---@return CS.Barotrauma.JobPrefab
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship.GetApprenticeJob(character, jobList) end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker: CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter: CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter.ApplyEffect() end

---@private
---@param targetCharacter CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter.IsViableTarget(targetCharacter) end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly: CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field protected squaredMaxDistance number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly: CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field AllowClientSimulation boolean
---@field private allowDifferentSub boolean
---@field private allowSelf boolean
---@field private squaredMaxDistance number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
---@overload fun(thisCharacter: CS.Barotrauma.Character)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityApprenticeship: CS.Barotrauma.Abilities.CharacterAbility
---@field private ignoreAbilitySkillGain boolean
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityApprenticeship
CS.Barotrauma.Abilities.CharacterAbilityApprenticeship = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityApprenticeship.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityAtmosMachine: CS.Barotrauma.Abilities.CharacterAbility
---@field private addedValue number
---@field private maxMultiplyCount integer
---@field private tags CS.Barotrauma.Identifier[]
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityAtmosMachine
CS.Barotrauma.Abilities.CharacterAbilityAtmosMachine = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityAtmosMachine.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityBountyHunter: CS.Barotrauma.Abilities.CharacterAbility
---@field private vitalityPercentage number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityBountyHunter
CS.Barotrauma.Abilities.CharacterAbilityBountyHunter = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityBountyHunter.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityByTheBook: CS.Barotrauma.Abilities.CharacterAbility
---@field private experienceAmount integer
---@field private max integer
---@field private moneyAmount integer
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityByTheBook
CS.Barotrauma.Abilities.CharacterAbilityByTheBook = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityByTheBook.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill: CS.Barotrauma.Abilities.CharacterAbility
---@field private ignoreAbilitySkillGain boolean
---@field private skillIdentifier CS.Barotrauma.Identifier
---@field private targetAllies boolean
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill
CS.Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction: CS.Barotrauma.Abilities.CharacterAbility
---@field private afflictionId CS.Barotrauma.Identifier
---@field private multiplyStrengthBySkill CS.Barotrauma.Identifier
---@field private setValue boolean
---@field private strength number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction
CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction = {}

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction.ApplyAfflictionToCharacter(character) end

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction.ApplyEffect() end

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveExperience: CS.Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate boolean
---@field private amount integer
---@field private level integer
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveExperience
CS.Barotrauma.Abilities.CharacterAbilityGiveExperience = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGiveExperience.ApplyEffect() end

---@private
---@param targetCharacter CS.Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityGiveExperience.ApplyEffectSpecific(targetCharacter) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveFlag: CS.Barotrauma.Abilities.CharacterAbility
---@field private abilityFlag CS.Barotrauma.AbilityFlags
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveFlag
CS.Barotrauma.Abilities.CharacterAbilityGiveFlag = {}

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveFlag.InitializeAbility(addingFirstTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat: CS.Barotrauma.Abilities.CharacterAbility
---@field private save boolean
---@field private stackable boolean
---@field private stat CS.Barotrauma.ItemTalentStats
---@field private value number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat
CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat.ApplyEffect(abilityObject) end

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags: CS.Barotrauma.Abilities.CharacterAbility
---@field private save boolean
---@field private stackable boolean
---@field private stat CS.Barotrauma.ItemTalentStats
---@field private tags fun(): CS.Barotrauma.Identifier
---@field private value number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags
CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags.ApplyEffect() end

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags.InitializeAbility(addingFirstTime) end

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveMoney: CS.Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate boolean
---@field private amount integer
---@field private scalingStatIdentifier CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveMoney
CS.Barotrauma.Abilities.CharacterAbilityGiveMoney = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGiveMoney.ApplyEffect() end

---@private
---@param targetCharacter CS.Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityGiveMoney.ApplyEffectSpecific(targetCharacter) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field AppliesEffectOnIntervalUpdate boolean
---@field private giveOnAddingFirstTime boolean
---@field private maxValue number
---@field private placeholder CS.Barotrauma.Abilities.PermanentStatPlaceholder
---@field private removeOnDeath boolean
---@field private setValue boolean
---@field private statIdentifier CS.Barotrauma.Identifier
---@field private statType CS.Barotrauma.StatTypes
--- If enabled, the effect is applied on the target of the ability (e.g. the character that was killed if the effect type is OnKillCharacter). Defaults to false (= targets the character who has the talent).
---@field private targetAbilityTarget boolean
---@field private targetAllies boolean
---@field private value number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat
CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.ApplyEffect() end

---@private
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.ApplyEffectSpecific(abilityObject) end

---@param placeholder CS.Barotrauma.Abilities.PermanentStatPlaceholder
---@param original CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.HandlePlaceholders(placeholder, original) end

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.InitializeAbility(addingFirstTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveReputation: CS.Barotrauma.Abilities.CharacterAbility
---@field private amount number
---@field private factionIdentifier CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveReputation
CS.Barotrauma.Abilities.CharacterAbilityGiveReputation = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGiveReputation.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveResistance: CS.Barotrauma.Abilities.CharacterAbility
---@field private multiplier number
---@field private resistanceId CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveResistance
CS.Barotrauma.Abilities.CharacterAbilityGiveResistance = {}

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveResistance.InitializeAbility(addingFirstTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveStat: CS.Barotrauma.Abilities.CharacterAbility
---@field private statType CS.Barotrauma.StatTypes
---@field private value number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveStat
CS.Barotrauma.Abilities.CharacterAbilityGiveStat = {}

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveStat.InitializeAbility(addingFirstTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPoints: CS.Barotrauma.Abilities.CharacterAbility
---@field private amount integer
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPoints
CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPoints = {}

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPoints.InitializeAbility(addingFirstTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies: CS.Barotrauma.Abilities.CharacterAbility
---@field private amount integer
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies
CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies = {}

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies.InitializeAbility(addingFirstTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGroup
---@field Character CS.Barotrauma.Character
---@field CharacterTalent CS.Barotrauma.CharacterTalent
---@field IsActive boolean
---@field AbilityEffectType CS.Barotrauma.AbilityEffectType
---@field protected abilityConditions CS.Barotrauma.Abilities.AbilityCondition[]
--- List of abilities that are triggered by this group. Fallback abilities are triggered if the conditional fails
---@field protected characterAbilities CS.Barotrauma.Abilities.CharacterAbility[]
--- List of abilities that are triggered by this group. Fallback abilities are triggered if the conditional fails
---@field protected fallbackAbilities CS.Barotrauma.Abilities.CharacterAbility[]
---@field protected maxTriggerCount integer
---@field protected timesTriggered integer
CS.Barotrauma.Abilities.CharacterAbilityGroup = {}

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ActivateAbilityGroup(addingFirstTime) end

---@param characterAbility CS.Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbilityGroup.AddAbility(characterAbility) end

---@param characterAbility CS.Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbilityGroup.AddFallbackAbility(characterAbility) end

---@private
---@return boolean
function CS.Barotrauma.Abilities.CharacterAbilityGroup.CheckActivatingCondition() end

---@private
---@param abilityElement CS.Barotrauma.ContentXElement
---@param characterTalent CS.Barotrauma.CharacterTalent
---@return CS.Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ConstructAbility(abilityElement, characterTalent) end

---@private
---@param characterTalent CS.Barotrauma.CharacterTalent
---@param conditionElement CS.Barotrauma.ContentXElement
---@param errorMessages? boolean
---@return CS.Barotrauma.Abilities.AbilityCondition
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ConstructCondition(characterTalent, conditionElement, errorMessages) end

---@private
---@param abilityElements CS.Barotrauma.ContentXElement
function CS.Barotrauma.Abilities.CharacterAbilityGroup.LoadAbilities(abilityElements) end

---@param conditionElements CS.Barotrauma.ContentXElement
function CS.Barotrauma.Abilities.CharacterAbilityGroup.LoadConditions(conditionElements) end

---@private
---@param abilityElements CS.Barotrauma.ContentXElement
function CS.Barotrauma.Abilities.CharacterAbilityGroup.LoadFallbackAbilities(abilityElements) end

---@param characterTalent CS.Barotrauma.CharacterTalent
---@param afflictionElements CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.Affliction[]
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ParseAfflictions(characterTalent, afflictionElements) end

---@param flagTypeString string
---@param debugIdentifier string
---@return CS.Barotrauma.AbilityFlags
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ParseFlagType(flagTypeString, debugIdentifier) end

---@param statTypeString string
---@param debugIdentifier string
---@return CS.Barotrauma.StatTypes
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ParseStatType(statTypeString, debugIdentifier) end

---@param characterTalent CS.Barotrauma.CharacterTalent
---@param statusEffectElements CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.StatusEffect[]
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ParseStatusEffects(characterTalent, statusEffectElements) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGroupEffect: CS.Barotrauma.Abilities.CharacterAbilityGroup
---@field private IsOverTriggerCount boolean
---@overload fun(abilityEffectType: CS.Barotrauma.AbilityEffectType, characterTalent: CS.Barotrauma.CharacterTalent, abilityElementGroup: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGroupEffect
CS.Barotrauma.Abilities.CharacterAbilityGroupEffect = {}

---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGroupEffect.CheckAbilityGroup(abilityObject) end

---@private
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
---@return boolean
function CS.Barotrauma.Abilities.CharacterAbilityGroupEffect.IsApplicable(abilityObject) end

--- Same as AbilityObject), but without side effects: only the abilities that just modify the ability object are applied, and this doesn't count as a trigger.
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGroupEffect.PreviewAbilityGroup(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityGroupInterval: CS.Barotrauma.Abilities.CharacterAbilityGroup
---@field TimeSinceLastUpdate number
---@field private effectDelay number
---@field private effectDelayTimer number
---@field private interval number
---@overload fun(abilityEffectType: CS.Barotrauma.AbilityEffectType, characterTalent: CS.Barotrauma.CharacterTalent, abilityElementGroup: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityGroupInterval
CS.Barotrauma.Abilities.CharacterAbilityGroupInterval = {}

---@private
---@return boolean
function CS.Barotrauma.Abilities.CharacterAbilityGroupInterval.AllConditionsMatched() end

---@param deltaTime number
function CS.Barotrauma.Abilities.CharacterAbilityGroupInterval.UpdateAbilityGroup(deltaTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill: CS.Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate boolean
---@field private skillIdentifier CS.Barotrauma.Identifier
---@field private skillIncrease number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill
CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill.ApplyEffect() end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill.ApplyEffectSpecific(character) end

---@class CS.Barotrauma.Abilities.CharacterAbilityInsurancePolicy: CS.Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate boolean
---@field private moneyPerMission integer
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityInsurancePolicy
CS.Barotrauma.Abilities.CharacterAbilityInsurancePolicy = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityInsurancePolicy.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityMarkAsLooted: CS.Barotrauma.Abilities.CharacterAbility
---@field private identifier CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityMarkAsLooted
CS.Barotrauma.Abilities.CharacterAbilityMarkAsLooted = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityMarkAsLooted.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyAffliction: CS.Barotrauma.Abilities.CharacterAbility
---@field private addedMultiplier number
---@field private afflictionIdentifiers CS.Barotrauma.Identifier[]
---@field private replaceWith CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyAffliction
CS.Barotrauma.Abilities.CharacterAbilityModifyAffliction = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityModifyAffliction.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyAttackData: CS.Barotrauma.Abilities.CharacterAbility
---@field private addedDamageMultiplier number
---@field private addedPenetration number
---@field private afflictions CS.Barotrauma.Affliction[]
---@field private implode boolean
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyAttackData
CS.Barotrauma.Abilities.CharacterAbilityModifyAttackData = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityModifyAttackData.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyFlag: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field private abilityFlag CS.Barotrauma.AbilityFlags
---@field private lastState boolean
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyFlag
CS.Barotrauma.Abilities.CharacterAbilityModifyFlag = {}

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityModifyFlag.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyResistance: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field private lastState boolean
---@field private multiplier number
---@field private resistanceId CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyResistance
CS.Barotrauma.Abilities.CharacterAbilityModifyResistance = {}

---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityModifyResistance.UpdateCharacterAbility(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyStat: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field private lastState boolean
---@field private statType CS.Barotrauma.StatTypes
---@field private value number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyStat
CS.Barotrauma.Abilities.CharacterAbilityModifyStat = {}

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityModifyStat.InitializeAbility(addingFirstTime) end

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityModifyStat.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field private lastValue number
---@field private maxValue number
---@field private statType CS.Barotrauma.StatTypes
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding
CS.Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding = {}

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyStatToLevel: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field private lastValue number
---@field private maxLevel integer
---@field private statPerLevel number
---@field private statType CS.Barotrauma.StatTypes
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyStatToLevel
CS.Barotrauma.Abilities.CharacterAbilityModifyStatToLevel = {}

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToLevel.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyStatToSkill: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field private lastValue number
---@field private maxValue number
---@field private skillIdentifier CS.Barotrauma.Identifier
---@field private statType CS.Barotrauma.StatTypes
---@field private useAll boolean
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyStatToSkill
CS.Barotrauma.Abilities.CharacterAbilityModifyStatToSkill = {}

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToSkill.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityModifyValue: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field OnlyModifiesAbilityObject boolean
---@field private addedValue number
---@field private multiplyValue number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityModifyValue
CS.Barotrauma.Abilities.CharacterAbilityModifyValue = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityModifyValue.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityMultitasker: CS.Barotrauma.Abilities.CharacterAbility
---@field private lastSkillIdentifier CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityMultitasker
CS.Barotrauma.Abilities.CharacterAbilityMultitasker = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityMultitasker.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityPsychoClown: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field private afflictionIdentifier string
---@field private lastValue number
---@field private maxValue number
---@field private minValue number
---@field private statType CS.Barotrauma.StatTypes
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityPsychoClown
CS.Barotrauma.Abilities.CharacterAbilityPsychoClown = {}

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityPsychoClown.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityPutItem: CS.Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate boolean
---@field private amount integer
---@field private itemIdentifier CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityPutItem
CS.Barotrauma.Abilities.CharacterAbilityPutItem = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityPutItem.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction: CS.Barotrauma.Abilities.CharacterAbility
---@field private afflictionId CS.Barotrauma.Identifier
---@field private amount number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction
CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction.ApplyEffect() end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction.ApplyEffectToCharacter(character) end

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityRegenerateLoot: CS.Barotrauma.Abilities.CharacterAbility
---@field private openedContainers fun(): CS.Barotrauma.Item
--- Chance for the loot to be regenerated. We can't use AbilityConditionServerRandom for this, because it'd allow the player to reopen the container until the ability is executed successfully
---@field private randomChance number
--- Chance for an individual loot item to be generated.
---@field private randomChancePerItem number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityRegenerateLoot
CS.Barotrauma.Abilities.CharacterAbilityRegenerateLoot = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityRegenerateLoot.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient: CS.Barotrauma.Abilities.CharacterAbility
---@field private condition CS.Barotrauma.Abilities.AbilityConditionItem
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient
CS.Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction: CS.Barotrauma.Abilities.CharacterAbility
---@field private afflictionId CS.Barotrauma.Identifier
---@field private newAfflictionId CS.Barotrauma.Identifier
---@field private strengthMultiplier number
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction
CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction.ApplyEffect() end

---@protected
---@param conditionsMatched boolean
---@param timeSinceLastUpdate number
function CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@class CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field AppliesEffectOnIntervalUpdate boolean
---@field private statIdentifier CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat
CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat.ApplyEffect() end

---@private
function CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat.ApplyEffectSpecific() end

---@class CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt: CS.Barotrauma.Abilities.CharacterAbility
---@field private identifier CS.Barotrauma.Identifier
---@field private value integer
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt
CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt.ApplyEffect() end

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt.InitializeAbility(addingFirstTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer: CS.Barotrauma.Abilities.CharacterAbility
---@field private oncePerContainer boolean
---@field private openedContainers CS.Barotrauma.Item[]
---@field private randomChance number
---@field private statusEffects CS.Barotrauma.StatusEffect[]
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer
CS.Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer.ApplyEffect(abilityObject) end

---@class CS.Barotrauma.Abilities.CharacterAbilityTandemFire: CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly
---@field private tag CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityTandemFire
CS.Barotrauma.Abilities.CharacterAbilityTandemFire = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityTandemFire.ApplyEffect() end

---@class CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree
CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree = {}

---@protected
---@param abilityObject CS.Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree.ApplyEffect(abilityObject) end

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree.InitializeAbility(addingFirstTime) end

---@class CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine: CS.Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation boolean
---@field private giveOnAddingFirstTime boolean
---@field level integer
---@field private upgradeCategory CS.Barotrauma.UpgradeCategory
---@field private upgradePrefab CS.Barotrauma.UpgradePrefab
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine
CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine.ApplyEffect() end

---@private
function CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine.ApplyEffectSpecific() end

---@param addingFirstTime boolean
function CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine.InitializeAbility(addingFirstTime) end

--- Hardcoded ability for the "War Stories" talent. Spawns an item and sets the health multiplier to the target stat value. The item spawned should have a default health of 1 because we set the multiplier. This is because we already had existing Item.HealthMultiplier that gets synced and everything but not one for setting the max health directly to some value and I didn't want to add a new one just for this.
---@class CS.Barotrauma.Abilities.CharacterAbilityWarStories: CS.Barotrauma.Abilities.CharacterAbility
---@field private excellentQualityThreshold number
---@field private goodQualityThreshold number
---@field private masterworkQualityThreshold number
---@field private normalQualityThreshold number
---@field private prefab CS.Barotrauma.ItemPrefab
---@field private targetStat CS.Barotrauma.Identifier
---@overload fun(characterAbilityGroup: CS.Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.Abilities.CharacterAbilityWarStories
CS.Barotrauma.Abilities.CharacterAbilityWarStories = {}

---@protected
---@overload fun(abilityObject: CS.Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityWarStories.ApplyEffect() end

---@class CS.Barotrauma.Abilities.IAbilityAffliction
---@field Affliction CS.Barotrauma.Affliction
CS.Barotrauma.Abilities.IAbilityAffliction = {}

---@class CS.Barotrauma.Abilities.IAbilityCharacter
---@field Character CS.Barotrauma.Character
CS.Barotrauma.Abilities.IAbilityCharacter = {}

---@class CS.Barotrauma.Abilities.IAbilityItem
---@field Item CS.Barotrauma.Item
CS.Barotrauma.Abilities.IAbilityItem = {}

---@class CS.Barotrauma.Abilities.IAbilityItemPrefab
---@field ItemPrefab CS.Barotrauma.ItemPrefab
CS.Barotrauma.Abilities.IAbilityItemPrefab = {}

---@class CS.Barotrauma.Abilities.IAbilityMission
---@field Mission CS.Barotrauma.Mission
CS.Barotrauma.Abilities.IAbilityMission = {}

---@class CS.Barotrauma.Abilities.IAbilitySkillIdentifier
---@field SkillIdentifier CS.Barotrauma.Identifier
CS.Barotrauma.Abilities.IAbilitySkillIdentifier = {}

---@class CS.Barotrauma.Abilities.IAbilitySubmarine
---@field Submarine CS.Barotrauma.Submarine
CS.Barotrauma.Abilities.IAbilitySubmarine = {}

---@class CS.Barotrauma.Abilities.IAbilityValue
---@field Value number
CS.Barotrauma.Abilities.IAbilityValue = {}

---@enum CS.Barotrauma.Abilities.PermanentStatPlaceholder
CS.Barotrauma.Abilities.PermanentStatPlaceholder = {
    None = 0,
    LocationName = 1,
    LocationIndex = 2,
}
