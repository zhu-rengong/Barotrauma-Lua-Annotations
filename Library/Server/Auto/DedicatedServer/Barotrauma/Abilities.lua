---@meta
--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.Abilities

---@class Barotrauma.Abilities.AbilityCondition: System.Object
---@field AllowClientSimulation System.Boolean
---@field protected characterTalent Barotrauma.CharacterTalent
---@field protected character Barotrauma.Character
---@field protected invert System.Boolean
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityCondition
CS.Barotrauma.Abilities.AbilityCondition = {}

---@nodiscard
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject): System.Boolean
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityCondition.MatchesCondition() end

---@protected
---@nodiscard
---@param targetTypeStrings System.String[]
---@return System.Collections.Generic.List<Barotrauma.Abilities.AbilityCondition.TargetType>
function CS.Barotrauma.Abilities.AbilityCondition.ParseTargetTypes(targetTypeStrings) end

---@protected
---@nodiscard
---@param targetTypes System.Collections.Generic.IEnumerable<Barotrauma.Abilities.AbilityCondition.TargetType>
---@param targetCharacter Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityCondition.IsViableTarget(targetTypes, targetCharacter) end

---@private
---@nodiscard
---@param targetType Barotrauma.Abilities.AbilityCondition.TargetType
---@param targetCharacter Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityCondition.IsViableTarget(targetType, targetCharacter) end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityCondition
function CS.Barotrauma.Abilities.AbilityCondition.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionDataless: Barotrauma.Abilities.AbilityCondition
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionDataless
CS.Barotrauma.Abilities.AbilityConditionDataless = {}

---@protected
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionDataless.MatchesConditionSpecific() end

---@nodiscard
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject): System.Boolean
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionDataless.MatchesCondition() end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionDataless
function CS.Barotrauma.Abilities.AbilityConditionDataless.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionInFriendlySubmarine: Barotrauma.Abilities.AbilityConditionDataless
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionInFriendlySubmarine
CS.Barotrauma.Abilities.AbilityConditionInFriendlySubmarine = {}

---@protected
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionInFriendlySubmarine.MatchesConditionSpecific() end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionInFriendlySubmarine
function CS.Barotrauma.Abilities.AbilityConditionInFriendlySubmarine.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionNearbyCharacterCount: Barotrauma.Abilities.AbilityConditionDataless
---@field private distance System.Single
---@field private count System.Int32
---@field private targetTypes System.Collections.Immutable.ImmutableHashSet<Barotrauma.Abilities.AbilityCondition.TargetType>
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionNearbyCharacterCount
CS.Barotrauma.Abilities.AbilityConditionNearbyCharacterCount = {}

---@protected
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionNearbyCharacterCount.MatchesConditionSpecific() end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionNearbyCharacterCount
function CS.Barotrauma.Abilities.AbilityConditionNearbyCharacterCount.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionOnMission: Barotrauma.Abilities.AbilityConditionDataless
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionOnMission
CS.Barotrauma.Abilities.AbilityConditionOnMission = {}

---@protected
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionOnMission.MatchesConditionSpecific() end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionOnMission
function CS.Barotrauma.Abilities.AbilityConditionOnMission.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionCharacter: Barotrauma.Abilities.AbilityConditionData
---@field private targetTypes System.Collections.Generic.List<Barotrauma.Abilities.AbilityCondition.TargetType>
---@field private conditionals System.Collections.Generic.List<Barotrauma.PropertyConditional>
---@field private targetAbilityTarget System.Boolean
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionCharacter
CS.Barotrauma.Abilities.AbilityConditionCharacter = {}

---@nodiscard
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject): System.Boolean
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacter.MatchesCondition() end

---@protected
---@nodiscard
---@param abilityObject Barotrauma.Abilities.AbilityObject
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacter.MatchesConditionSpecific(abilityObject) end

---@protected
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacter.MatchesCharacter(character) end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionCharacter
function CS.Barotrauma.Abilities.AbilityConditionCharacter.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionCharacterNotLooted: Barotrauma.Abilities.AbilityConditionCharacter
---@field private identifier Barotrauma.Identifier
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionCharacterNotLooted
CS.Barotrauma.Abilities.AbilityConditionCharacterNotLooted = {}

---@protected
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacterNotLooted.MatchesCharacter(character) end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionCharacterNotLooted
function CS.Barotrauma.Abilities.AbilityConditionCharacterNotLooted.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionCharacterUnconcious: Barotrauma.Abilities.AbilityConditionCharacter
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionCharacterUnconcious
CS.Barotrauma.Abilities.AbilityConditionCharacterUnconcious = {}

---@protected
---@nodiscard
---@param character Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionCharacterUnconcious.MatchesCharacter(character) end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionCharacterUnconcious
function CS.Barotrauma.Abilities.AbilityConditionCharacterUnconcious.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionData: Barotrauma.Abilities.AbilityCondition
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionData
CS.Barotrauma.Abilities.AbilityConditionData = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
---@param expectedData System.Type
function CS.Barotrauma.Abilities.AbilityConditionData.LogAbilityConditionError(abilityObject, expectedData) end

---@protected
---@nodiscard
---@param abilityObject Barotrauma.Abilities.AbilityObject
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionData.MatchesConditionSpecific(abilityObject) end

---@nodiscard
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject): System.Boolean
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionData.MatchesCondition() end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionData
function CS.Barotrauma.Abilities.AbilityConditionData.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionInSubmarine: Barotrauma.Abilities.AbilityConditionData
---@field private submarineType Barotrauma.SubmarineType | nil
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionInSubmarine
CS.Barotrauma.Abilities.AbilityConditionInSubmarine = {}

---@protected
---@nodiscard
---@param abilityObject Barotrauma.Abilities.AbilityObject
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionInSubmarine.MatchesConditionSpecific(abilityObject) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionInSubmarine.MatchesCondition() end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionInSubmarine
function CS.Barotrauma.Abilities.AbilityConditionInSubmarine.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionItem: Barotrauma.Abilities.AbilityConditionData
---@field private identifiers System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@field private tags System.Collections.Immutable.ImmutableArray<Barotrauma.Identifier>
---@field private category Barotrauma.MapEntityCategory
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionItem
CS.Barotrauma.Abilities.AbilityConditionItem = {}

---@protected
---@nodiscard
---@param abilityObject Barotrauma.Abilities.AbilityObject
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionItem.MatchesConditionSpecific(abilityObject) end

---@nodiscard
---@param itemPrefab Barotrauma.ItemPrefab
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionItem.MatchesItem(itemPrefab) end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionItem
function CS.Barotrauma.Abilities.AbilityConditionItem.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.AbilityConditionMission: Barotrauma.Abilities.AbilityConditionData
---@field private missionType System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@field private isAffiliated System.Boolean
---@overload fun(characterTalent: Barotrauma.CharacterTalent, conditionElement: Barotrauma.ContentXElement): Barotrauma.Abilities.AbilityConditionMission
CS.Barotrauma.Abilities.AbilityConditionMission = {}

---@protected
---@nodiscard
---@param abilityObject Barotrauma.Abilities.AbilityObject
---@return System.Boolean
function CS.Barotrauma.Abilities.AbilityConditionMission.MatchesConditionSpecific(abilityObject) end

---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.AbilityConditionMission
function CS.Barotrauma.Abilities.AbilityConditionMission.__new(characterTalent, conditionElement) end

---@class Barotrauma.Abilities.IAbilityItemPrefab
---@field ItemPrefab Barotrauma.ItemPrefab
CS.Barotrauma.Abilities.IAbilityItemPrefab = {}

---@class Barotrauma.Abilities.IAbilityItem
---@field Item Barotrauma.Item
CS.Barotrauma.Abilities.IAbilityItem = {}

---@class Barotrauma.Abilities.IAbilityValue
---@field Value System.Single
CS.Barotrauma.Abilities.IAbilityValue = {}

---@class Barotrauma.Abilities.IAbilityMission
---@field Mission Barotrauma.Mission
CS.Barotrauma.Abilities.IAbilityMission = {}

---@class Barotrauma.Abilities.IAbilityCharacter
---@field Character Barotrauma.Character
CS.Barotrauma.Abilities.IAbilityCharacter = {}

---@class Barotrauma.Abilities.IAbilitySkillIdentifier
---@field SkillIdentifier Barotrauma.Identifier
CS.Barotrauma.Abilities.IAbilitySkillIdentifier = {}

---@class Barotrauma.Abilities.IAbilityAffliction
---@field Affliction Barotrauma.Affliction
CS.Barotrauma.Abilities.IAbilityAffliction = {}

---@class Barotrauma.Abilities.IAbilitySubmarine
---@field Submarine Barotrauma.Submarine
CS.Barotrauma.Abilities.IAbilitySubmarine = {}

---@class Barotrauma.Abilities.AbilityObject: System.Object
CS.Barotrauma.Abilities.AbilityObject = {}

---@class Barotrauma.Abilities.AbilityCharacter: Barotrauma.Abilities.AbilityObject, Barotrauma.Abilities.IAbilityCharacter
---@field Character Barotrauma.Character
---@overload fun(character: Barotrauma.Character): Barotrauma.Abilities.AbilityCharacter
CS.Barotrauma.Abilities.AbilityCharacter = {}

---@param character Barotrauma.Character
---@return Barotrauma.Abilities.AbilityCharacter
function CS.Barotrauma.Abilities.AbilityCharacter.__new(character) end

---@class Barotrauma.Abilities.CharacterAbility: System.Object
---@field CharacterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@field CharacterTalent Barotrauma.CharacterTalent
---@field Character Barotrauma.Character
---@field RequiresAlive System.Boolean
---@field AllowClientSimulation System.Boolean
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field OnlyModifiesAbilityObject System.Boolean
---@field protected EffectDeltaTime System.Single
---@field private DefaultEffectTime System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbility
CS.Barotrauma.Abilities.CharacterAbility = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Abilities.CharacterAbility.IsViable() end

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbility.InitializeAbility(addingFirstTime) end

---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbility.UpdateCharacterAbility(conditionsMatched, timeSinceLastUpdate) end

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbility.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbility.ApplyAbilityEffect(abilityObject) end

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbility.ApplyEffect() end

---@protected
function CS.Barotrauma.Abilities.CharacterAbility.LogAbilityObjectMismatch() end

---@nodiscard
---@param abilityElement Barotrauma.ContentXElement
---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param errorMessages? System.Boolean
---@return Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbility.Load(abilityElement, characterAbilityGroup, errorMessages) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbility.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyForce: Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field private force System.Single
---@field private maxVelocity System.Single
---@field private afflictionIdentifier System.String
---@field private limbTypes System.Collections.Generic.HashSet<Barotrauma.LimbType>
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyForce
CS.Barotrauma.Abilities.CharacterAbilityApplyForce = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityApplyForce.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyForce
function CS.Barotrauma.Abilities.CharacterAbilityApplyForce.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyStatusEffects: Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field AllowClientSimulation System.Boolean
---@field protected statusEffects System.Collections.Generic.List<Barotrauma.StatusEffect>
---@field private applyToSelf System.Boolean
---@field private nearbyCharactersAppliesToSelf System.Boolean
---@field private nearbyCharactersAppliesToAllies System.Boolean
---@field private nearbyCharactersAppliesToEnemies System.Boolean
---@field private applyToSelected System.Boolean
---@field private targets System.Collections.Generic.List<Barotrauma.ISerializableEntity>
---@field private effectBeingApplied System.Boolean
---@field private setUser System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects = {}

---@protected
---@param targetCharacter Barotrauma.Character
---@param targetLimb? Barotrauma.Limb
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects.ApplyEffectSpecific(targetCharacter, targetLimb) end

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffects.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies: Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field AllowClientSimulation System.Boolean
---@field private allowSelf System.Boolean
---@field private maxDistance System.Single
---@field private inSameRoom System.Boolean
---@field private jobIdentifiers System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAllies.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship: Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field private invert System.Boolean
---@field private jobPrefabList System.Collections.Immutable.ImmutableHashSet<Barotrauma.JobPrefab>
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship.ApplyEffect() end

---@nodiscard
---@param character Barotrauma.Character
---@param jobList System.Collections.Generic.IReadOnlyCollection<Barotrauma.JobPrefab>
---@return Barotrauma.JobPrefab
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship.GetApprenticeJob(character, jobList) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToApprenticeship.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker: Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToAttacker.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter: Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter.ApplyEffect() end

---@private
---@nodiscard
---@param targetCharacter Barotrauma.Character
---@return System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter.IsViableTarget(targetCharacter) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToLastOrderedCharacter.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly: Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field protected squaredMaxDistance System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly: Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field AllowClientSimulation System.Boolean
---@field private squaredMaxDistance System.Single
---@field private allowDifferentSub System.Boolean
---@field private allowSelf System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly.ApplyEffect() end

---@private
---@param thisCharacter Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly.ApplyEffect(thisCharacter) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToRandomAlly.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans: Barotrauma.Abilities.CharacterAbilityApplyStatusEffects
---@field private maxDistance System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans
CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans
function CS.Barotrauma.Abilities.CharacterAbilityApplyStatusEffectToNonHumans.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill: Barotrauma.Abilities.CharacterAbility
---@field private skillIdentifier Barotrauma.Identifier
---@field private ignoreAbilitySkillGain System.Boolean
---@field private targetAllies System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill
CS.Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill
function CS.Barotrauma.Abilities.CharacterAbilityGainSimultaneousSkill.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveAffliction: Barotrauma.Abilities.CharacterAbility
---@field private afflictionId Barotrauma.Identifier
---@field private strength System.Single
---@field private multiplyStrengthBySkill Barotrauma.Identifier
---@field private setValue System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveAffliction
CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction = {}

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction.ApplyEffect() end

---@private
---@param character Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction.ApplyAfflictionToCharacter(character) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveAffliction
function CS.Barotrauma.Abilities.CharacterAbilityGiveAffliction.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveExperience: Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field private amount System.Int32
---@field private level System.Int32
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveExperience
CS.Barotrauma.Abilities.CharacterAbilityGiveExperience = {}

---@private
---@param targetCharacter Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityGiveExperience.ApplyEffectSpecific(targetCharacter) end

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGiveExperience.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveExperience
function CS.Barotrauma.Abilities.CharacterAbilityGiveExperience.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveFlag: Barotrauma.Abilities.CharacterAbility
---@field private abilityFlag Barotrauma.AbilityFlags
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveFlag
CS.Barotrauma.Abilities.CharacterAbilityGiveFlag = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveFlag.InitializeAbility(addingFirstTime) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveFlag
function CS.Barotrauma.Abilities.CharacterAbilityGiveFlag.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveItemStat: Barotrauma.Abilities.CharacterAbility
---@field private stat Barotrauma.ItemTalentStats
---@field private value System.Single
---@field private stackable System.Boolean
---@field private save System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveItemStat
CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat = {}

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveItemStat
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStat.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags: Barotrauma.Abilities.CharacterAbility
---@field private stat Barotrauma.ItemTalentStats
---@field private value System.Single
---@field private tags System.Collections.Immutable.ImmutableHashSet<Barotrauma.Identifier>
---@field private stackable System.Boolean
---@field private save System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags
CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags.InitializeAbility(addingFirstTime) end

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags
function CS.Barotrauma.Abilities.CharacterAbilityGiveItemStatToTags.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveMoney: Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field private amount System.Int32
---@field private scalingStatIdentifier Barotrauma.Identifier
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveMoney
CS.Barotrauma.Abilities.CharacterAbilityGiveMoney = {}

---@private
---@param targetCharacter Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityGiveMoney.ApplyEffectSpecific(targetCharacter) end

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGiveMoney.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveMoney
function CS.Barotrauma.Abilities.CharacterAbilityGiveMoney.__new(characterAbilityGroup, abilityElement) end

---@enum Barotrauma.Abilities.PermanentStatPlaceholder
CS.Barotrauma.Abilities.PermanentStatPlaceholder = {
    None = 0,
    LocationName = 1,
    LocationIndex = 2,
}

---@class Barotrauma.Abilities.CharacterAbilityGivePermanentStat: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field private statIdentifier Barotrauma.Identifier
---@field private statType Barotrauma.StatTypes
---@field private value System.Single
---@field private maxValue System.Single
---@field private targetAllies System.Boolean
---@field private removeOnDeath System.Boolean
---@field private giveOnAddingFirstTime System.Boolean
---@field private setValue System.Boolean
---@field private placeholder Barotrauma.Abilities.PermanentStatPlaceholder
---@field private targetAbilityTarget System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGivePermanentStat
CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.InitializeAbility(addingFirstTime) end

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.ApplyEffect() end

---@private
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.ApplyEffectSpecific(abilityObject) end

---@nodiscard
---@param placeholder Barotrauma.Abilities.PermanentStatPlaceholder
---@param original Barotrauma.Identifier
---@return Barotrauma.Identifier
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.HandlePlaceholders(placeholder, original) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGivePermanentStat
function CS.Barotrauma.Abilities.CharacterAbilityGivePermanentStat.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveReputation: Barotrauma.Abilities.CharacterAbility
---@field private factionIdentifier Barotrauma.Identifier
---@field private amount System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveReputation
CS.Barotrauma.Abilities.CharacterAbilityGiveReputation = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityGiveReputation.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveReputation
function CS.Barotrauma.Abilities.CharacterAbilityGiveReputation.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveResistance: Barotrauma.Abilities.CharacterAbility
---@field private resistanceId Barotrauma.Identifier
---@field private multiplier System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveResistance
CS.Barotrauma.Abilities.CharacterAbilityGiveResistance = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveResistance.InitializeAbility(addingFirstTime) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveResistance
function CS.Barotrauma.Abilities.CharacterAbilityGiveResistance.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveStat: Barotrauma.Abilities.CharacterAbility
---@field private statType Barotrauma.StatTypes
---@field private value System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveStat
CS.Barotrauma.Abilities.CharacterAbilityGiveStat = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveStat.InitializeAbility(addingFirstTime) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveStat
function CS.Barotrauma.Abilities.CharacterAbilityGiveStat.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveTalentPoints: Barotrauma.Abilities.CharacterAbility
---@field private amount System.Int32
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveTalentPoints
CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPoints = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPoints.InitializeAbility(addingFirstTime) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveTalentPoints
function CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPoints.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies: Barotrauma.Abilities.CharacterAbility
---@field private amount System.Int32
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies
CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies.InitializeAbility(addingFirstTime) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies
function CS.Barotrauma.Abilities.CharacterAbilityGiveTalentPointsToAllies.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityIncreaseSkill: Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field private skillIdentifier Barotrauma.Identifier
---@field private skillIncrease System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityIncreaseSkill
CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill.ApplyEffect() end

---@private
---@param character Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill.ApplyEffectSpecific(character) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityIncreaseSkill
function CS.Barotrauma.Abilities.CharacterAbilityIncreaseSkill.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityMarkAsLooted: Barotrauma.Abilities.CharacterAbility
---@field private identifier Barotrauma.Identifier
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityMarkAsLooted
CS.Barotrauma.Abilities.CharacterAbilityMarkAsLooted = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityMarkAsLooted.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityMarkAsLooted
function CS.Barotrauma.Abilities.CharacterAbilityMarkAsLooted.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyAffliction: Barotrauma.Abilities.CharacterAbility
---@field private afflictionIdentifiers Barotrauma.Identifier[]
---@field private replaceWith Barotrauma.Identifier
---@field private addedMultiplier System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyAffliction
CS.Barotrauma.Abilities.CharacterAbilityModifyAffliction = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityModifyAffliction.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyAffliction
function CS.Barotrauma.Abilities.CharacterAbilityModifyAffliction.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyAttackData: Barotrauma.Abilities.CharacterAbility
---@field private afflictions System.Collections.Generic.List<Barotrauma.Affliction>
---@field private addedDamageMultiplier System.Single
---@field private addedPenetration System.Single
---@field private implode System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyAttackData
CS.Barotrauma.Abilities.CharacterAbilityModifyAttackData = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityModifyAttackData.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyAttackData
function CS.Barotrauma.Abilities.CharacterAbilityModifyAttackData.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyFlag: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field private abilityFlag Barotrauma.AbilityFlags
---@field private lastState System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyFlag
CS.Barotrauma.Abilities.CharacterAbilityModifyFlag = {}

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityModifyFlag.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyFlag
function CS.Barotrauma.Abilities.CharacterAbilityModifyFlag.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyResistance: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field private resistanceId Barotrauma.Identifier
---@field private multiplier System.Single
---@field private lastState System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyResistance
CS.Barotrauma.Abilities.CharacterAbilityModifyResistance = {}

---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityModifyResistance.UpdateCharacterAbility(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyResistance
function CS.Barotrauma.Abilities.CharacterAbilityModifyResistance.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyStat: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field private statType Barotrauma.StatTypes
---@field private value System.Single
---@field private lastState System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyStat
CS.Barotrauma.Abilities.CharacterAbilityModifyStat = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityModifyStat.InitializeAbility(addingFirstTime) end

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityModifyStat.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyStat
function CS.Barotrauma.Abilities.CharacterAbilityModifyStat.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field private statType Barotrauma.StatTypes
---@field private maxValue System.Single
---@field private lastValue System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding
CS.Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding = {}

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToFlooding.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyStatToLevel: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field private statType Barotrauma.StatTypes
---@field private statPerLevel System.Single
---@field private maxLevel System.Int32
---@field private lastValue System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyStatToLevel
CS.Barotrauma.Abilities.CharacterAbilityModifyStatToLevel = {}

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToLevel.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyStatToLevel
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToLevel.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyStatToSkill: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field private statType Barotrauma.StatTypes
---@field private maxValue System.Single
---@field private skillIdentifier Barotrauma.Identifier
---@field private useAll System.Boolean
---@field private lastValue System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyStatToSkill
CS.Barotrauma.Abilities.CharacterAbilityModifyStatToSkill = {}

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToSkill.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyStatToSkill
function CS.Barotrauma.Abilities.CharacterAbilityModifyStatToSkill.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityModifyValue: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field OnlyModifiesAbilityObject System.Boolean
---@field private addedValue System.Single
---@field private multiplyValue System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityModifyValue
CS.Barotrauma.Abilities.CharacterAbilityModifyValue = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityModifyValue.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityModifyValue
function CS.Barotrauma.Abilities.CharacterAbilityModifyValue.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityPutItem: Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field private itemIdentifier Barotrauma.Identifier
---@field private amount System.Int32
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityPutItem
CS.Barotrauma.Abilities.CharacterAbilityPutItem = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityPutItem.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityPutItem
function CS.Barotrauma.Abilities.CharacterAbilityPutItem.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityReduceAffliction: Barotrauma.Abilities.CharacterAbility
---@field private afflictionId Barotrauma.Identifier
---@field private amount System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityReduceAffliction
CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction.ApplyEffect() end

---@private
---@param character Barotrauma.Character
function CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction.ApplyEffectToCharacter(character) end

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityReduceAffliction
function CS.Barotrauma.Abilities.CharacterAbilityReduceAffliction.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient: Barotrauma.Abilities.CharacterAbility
---@field private condition Barotrauma.Abilities.AbilityConditionItem
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient
CS.Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient
function CS.Barotrauma.Abilities.CharacterAbilityRemoveRandomIngredient.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityReplaceAffliction: Barotrauma.Abilities.CharacterAbility
---@field private afflictionId Barotrauma.Identifier
---@field private newAfflictionId Barotrauma.Identifier
---@field private strengthMultiplier System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityReplaceAffliction
CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction.ApplyEffect() end

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityReplaceAffliction
function CS.Barotrauma.Abilities.CharacterAbilityReplaceAffliction.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityResetPermanentStat: Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field AllowClientSimulation System.Boolean
---@field private statIdentifier Barotrauma.Identifier
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityResetPermanentStat
CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat.ApplyEffect() end

---@private
function CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat.ApplyEffectSpecific() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityResetPermanentStat
function CS.Barotrauma.Abilities.CharacterAbilityResetPermanentStat.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilitySetMetadataInt: Barotrauma.Abilities.CharacterAbility
---@field private identifier Barotrauma.Identifier
---@field private value System.Int32
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilitySetMetadataInt
CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt.InitializeAbility(addingFirstTime) end

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilitySetMetadataInt
function CS.Barotrauma.Abilities.CharacterAbilitySetMetadataInt.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer: Barotrauma.Abilities.CharacterAbility
---@field private statusEffects System.Collections.Generic.List<Barotrauma.StatusEffect>
---@field private openedContainers System.Collections.Generic.List<Barotrauma.Item>
---@field private randomChance System.Single
---@field private oncePerContainer System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer
CS.Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer
function CS.Barotrauma.Abilities.CharacterAbilitySpawnItemsToContainer.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field private upgradePrefab Barotrauma.UpgradePrefab
---@field private upgradeCategory Barotrauma.UpgradeCategory
---@field level System.Int32
---@field private giveOnAddingFirstTime System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine
CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine.ApplyEffect() end

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine.InitializeAbility(addingFirstTime) end

---@private
function CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine.ApplyEffectSpecific() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine
function CS.Barotrauma.Abilities.CharacterAbilityUpgradeSubmarine.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityAlienHoarder: Barotrauma.Abilities.CharacterAbility
---@field private addedDamageMultiplierPerItem System.Single
---@field private maxAddedDamageMultiplier System.Single
---@field private tags System.String[]
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityAlienHoarder
CS.Barotrauma.Abilities.CharacterAbilityAlienHoarder = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityAlienHoarder.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityAlienHoarder
function CS.Barotrauma.Abilities.CharacterAbilityAlienHoarder.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityApprenticeship: Barotrauma.Abilities.CharacterAbility
---@field private ignoreAbilitySkillGain System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityApprenticeship
CS.Barotrauma.Abilities.CharacterAbilityApprenticeship = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityApprenticeship.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityApprenticeship
function CS.Barotrauma.Abilities.CharacterAbilityApprenticeship.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityAtmosMachine: Barotrauma.Abilities.CharacterAbility
---@field private addedValue System.Single
---@field private tags Barotrauma.Identifier[]
---@field private maxMultiplyCount System.Int32
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityAtmosMachine
CS.Barotrauma.Abilities.CharacterAbilityAtmosMachine = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityAtmosMachine.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityAtmosMachine
function CS.Barotrauma.Abilities.CharacterAbilityAtmosMachine.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityBountyHunter: Barotrauma.Abilities.CharacterAbility
---@field private vitalityPercentage System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityBountyHunter
CS.Barotrauma.Abilities.CharacterAbilityBountyHunter = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityBountyHunter.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityBountyHunter
function CS.Barotrauma.Abilities.CharacterAbilityBountyHunter.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityByTheBook: Barotrauma.Abilities.CharacterAbility
---@field private moneyAmount System.Int32
---@field private experienceAmount System.Int32
---@field private max System.Int32
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityByTheBook
CS.Barotrauma.Abilities.CharacterAbilityByTheBook = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityByTheBook.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityByTheBook
function CS.Barotrauma.Abilities.CharacterAbilityByTheBook.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityInsurancePolicy: Barotrauma.Abilities.CharacterAbility
---@field AppliesEffectOnIntervalUpdate System.Boolean
---@field private moneyPerMission System.Int32
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityInsurancePolicy
CS.Barotrauma.Abilities.CharacterAbilityInsurancePolicy = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityInsurancePolicy.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityInsurancePolicy
function CS.Barotrauma.Abilities.CharacterAbilityInsurancePolicy.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityMultitasker: Barotrauma.Abilities.CharacterAbility
---@field private lastSkillIdentifier Barotrauma.Identifier
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityMultitasker
CS.Barotrauma.Abilities.CharacterAbilityMultitasker = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityMultitasker.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityMultitasker
function CS.Barotrauma.Abilities.CharacterAbilityMultitasker.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityPsychoClown: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@field private statType Barotrauma.StatTypes
---@field private minValue System.Single
---@field private maxValue System.Single
---@field private afflictionIdentifier System.String
---@field private lastValue System.Single
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityPsychoClown
CS.Barotrauma.Abilities.CharacterAbilityPsychoClown = {}

---@protected
---@param conditionsMatched System.Boolean
---@param timeSinceLastUpdate System.Single
function CS.Barotrauma.Abilities.CharacterAbilityPsychoClown.VerifyState(conditionsMatched, timeSinceLastUpdate) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityPsychoClown
function CS.Barotrauma.Abilities.CharacterAbilityPsychoClown.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityRegenerateLoot: Barotrauma.Abilities.CharacterAbility
---@field private randomChance System.Single
---@field private randomChancePerItem System.Single
---@field private openedContainers System.Collections.Generic.HashSet<Barotrauma.Item>
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityRegenerateLoot
CS.Barotrauma.Abilities.CharacterAbilityRegenerateLoot = {}

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityRegenerateLoot.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityRegenerateLoot
function CS.Barotrauma.Abilities.CharacterAbilityRegenerateLoot.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityTandemFire: Barotrauma.Abilities.CharacterAbilityApplyStatusEffectsToNearestAlly
---@field private tag Barotrauma.Identifier
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityTandemFire
CS.Barotrauma.Abilities.CharacterAbilityTandemFire = {}

---@protected
function CS.Barotrauma.Abilities.CharacterAbilityTandemFire.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityTandemFire
function CS.Barotrauma.Abilities.CharacterAbilityTandemFire.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree: Barotrauma.Abilities.CharacterAbility
---@field AllowClientSimulation System.Boolean
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree
CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree.InitializeAbility(addingFirstTime) end

---@protected
---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree.ApplyEffect(abilityObject) end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree
function CS.Barotrauma.Abilities.CharacterAbilityUnlockApprenticeshipTalentTree.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityWarStories: Barotrauma.Abilities.CharacterAbility
---@field private targetStat Barotrauma.Identifier
---@field private normalQualityThreshold System.Single
---@field private goodQualityThreshold System.Single
---@field private excellentQualityThreshold System.Single
---@field private masterworkQualityThreshold System.Single
---@field private prefab Barotrauma.ItemPrefab
---@overload fun(characterAbilityGroup: Barotrauma.Abilities.CharacterAbilityGroup, abilityElement: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityWarStories
CS.Barotrauma.Abilities.CharacterAbilityWarStories = {}

---@protected
---@overload fun(abilityObject: Barotrauma.Abilities.AbilityObject)
function CS.Barotrauma.Abilities.CharacterAbilityWarStories.ApplyEffect() end

---@param characterAbilityGroup Barotrauma.Abilities.CharacterAbilityGroup
---@param abilityElement Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityWarStories
function CS.Barotrauma.Abilities.CharacterAbilityWarStories.__new(characterAbilityGroup, abilityElement) end

---@class Barotrauma.Abilities.CharacterAbilityGroup: System.Object
---@field CharacterTalent Barotrauma.CharacterTalent
---@field Character Barotrauma.Character
---@field IsActive System.Boolean
---@field AbilityEffectType Barotrauma.AbilityEffectType
---@field protected maxTriggerCount System.Int32
---@field protected timesTriggered System.Int32
---@field protected abilityConditions System.Collections.Generic.List<Barotrauma.Abilities.AbilityCondition>
---@field protected characterAbilities System.Collections.Generic.List<Barotrauma.Abilities.CharacterAbility>
---@field protected fallbackAbilities System.Collections.Generic.List<Barotrauma.Abilities.CharacterAbility>
---@overload fun(abilityEffectType: Barotrauma.AbilityEffectType, characterTalent: Barotrauma.CharacterTalent, abilityElementGroup: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGroup
CS.Barotrauma.Abilities.CharacterAbilityGroup = {}

---@param addingFirstTime System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ActivateAbilityGroup(addingFirstTime) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGroup.CheckActivatingCondition() end

---@param conditionElements Barotrauma.ContentXElement
function CS.Barotrauma.Abilities.CharacterAbilityGroup.LoadConditions(conditionElements) end

---@param characterAbility Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbilityGroup.AddAbility(characterAbility) end

---@param characterAbility Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbilityGroup.AddFallbackAbility(characterAbility) end

---@private
---@nodiscard
---@param characterTalent Barotrauma.CharacterTalent
---@param conditionElement Barotrauma.ContentXElement
---@param errorMessages? System.Boolean
---@return Barotrauma.Abilities.AbilityCondition
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ConstructCondition(characterTalent, conditionElement, errorMessages) end

---@private
---@param abilityElements Barotrauma.ContentXElement
function CS.Barotrauma.Abilities.CharacterAbilityGroup.LoadAbilities(abilityElements) end

---@private
---@param abilityElements Barotrauma.ContentXElement
function CS.Barotrauma.Abilities.CharacterAbilityGroup.LoadFallbackAbilities(abilityElements) end

---@private
---@nodiscard
---@param abilityElement Barotrauma.ContentXElement
---@param characterTalent Barotrauma.CharacterTalent
---@return Barotrauma.Abilities.CharacterAbility
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ConstructAbility(abilityElement, characterTalent) end

---@nodiscard
---@param characterTalent Barotrauma.CharacterTalent
---@param statusEffectElements Barotrauma.ContentXElement
---@return System.Collections.Generic.List<Barotrauma.StatusEffect>
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ParseStatusEffects(characterTalent, statusEffectElements) end

---@nodiscard
---@param statTypeString System.String
---@param debugIdentifier System.String
---@return Barotrauma.StatTypes
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ParseStatType(statTypeString, debugIdentifier) end

---@nodiscard
---@param characterTalent Barotrauma.CharacterTalent
---@param afflictionElements Barotrauma.ContentXElement
---@return System.Collections.Generic.List<Barotrauma.Affliction>
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ParseAfflictions(characterTalent, afflictionElements) end

---@nodiscard
---@param flagTypeString System.String
---@param debugIdentifier System.String
---@return Barotrauma.AbilityFlags
function CS.Barotrauma.Abilities.CharacterAbilityGroup.ParseFlagType(flagTypeString, debugIdentifier) end

---@param abilityEffectType Barotrauma.AbilityEffectType
---@param characterTalent Barotrauma.CharacterTalent
---@param abilityElementGroup Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGroup
function CS.Barotrauma.Abilities.CharacterAbilityGroup.__new(abilityEffectType, characterTalent, abilityElementGroup) end

---@class Barotrauma.Abilities.CharacterAbilityGroupEffect: Barotrauma.Abilities.CharacterAbilityGroup
---@field private IsOverTriggerCount System.Boolean
---@overload fun(abilityEffectType: Barotrauma.AbilityEffectType, characterTalent: Barotrauma.CharacterTalent, abilityElementGroup: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGroupEffect
CS.Barotrauma.Abilities.CharacterAbilityGroupEffect = {}

---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGroupEffect.CheckAbilityGroup(abilityObject) end

---@param abilityObject Barotrauma.Abilities.AbilityObject
function CS.Barotrauma.Abilities.CharacterAbilityGroupEffect.PreviewAbilityGroup(abilityObject) end

---@private
---@nodiscard
---@param abilityObject Barotrauma.Abilities.AbilityObject
---@return System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGroupEffect.IsApplicable(abilityObject) end

---@param abilityEffectType Barotrauma.AbilityEffectType
---@param characterTalent Barotrauma.CharacterTalent
---@param abilityElementGroup Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGroupEffect
function CS.Barotrauma.Abilities.CharacterAbilityGroupEffect.__new(abilityEffectType, characterTalent, abilityElementGroup) end

---@class Barotrauma.Abilities.CharacterAbilityGroupInterval: Barotrauma.Abilities.CharacterAbilityGroup
---@field TimeSinceLastUpdate System.Single
---@field private interval System.Single
---@field private effectDelay System.Single
---@field private effectDelayTimer System.Single
---@overload fun(abilityEffectType: Barotrauma.AbilityEffectType, characterTalent: Barotrauma.CharacterTalent, abilityElementGroup: Barotrauma.ContentXElement): Barotrauma.Abilities.CharacterAbilityGroupInterval
CS.Barotrauma.Abilities.CharacterAbilityGroupInterval = {}

---@param deltaTime System.Single
function CS.Barotrauma.Abilities.CharacterAbilityGroupInterval.UpdateAbilityGroup(deltaTime) end

---@private
---@nodiscard
---@return System.Boolean
function CS.Barotrauma.Abilities.CharacterAbilityGroupInterval.AllConditionsMatched() end

---@param abilityEffectType Barotrauma.AbilityEffectType
---@param characterTalent Barotrauma.CharacterTalent
---@param abilityElementGroup Barotrauma.ContentXElement
---@return Barotrauma.Abilities.CharacterAbilityGroupInterval
function CS.Barotrauma.Abilities.CharacterAbilityGroupInterval.__new(abilityEffectType, characterTalent, abilityElementGroup) end

---@enum Barotrauma.Abilities.AbilityCondition.TargetType
CS.Barotrauma.Abilities.AbilityCondition.TargetType = {
    Any = 0,
    Enemy = 1,
    Ally = 2,
    NotSelf = 3,
    Alive = 4,
    Monster = 5,
    InFriendlySubmarine = 6,
}

---@enum Barotrauma.Abilities.AbilityConditionAllyNearby.NearbyCharacterTruthy
CS.Barotrauma.Abilities.AbilityConditionAllyNearby.NearbyCharacterTruthy = {
    OneCharacterMatches = 0,
    NoCharacterMatches = 1,
}
