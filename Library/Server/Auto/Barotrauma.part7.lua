---@meta

--- Auto-generated from LuaCsForBarotraumaPluginServer
--- Auto-generated from DedicatedServer
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.SwappableItem.ParameterOverride
---@field SubmarineType CS.Barotrauma.SubmarineType
---@field TargetComponent CS.Barotrauma.Identifier
---@field Values table<CS.Barotrauma.Identifier, string>
---@overload fun(SubmarineType: CS.Barotrauma.SubmarineType, TargetComponent: CS.Barotrauma.Identifier, Values: table<CS.Barotrauma.Identifier, string>): CS.Barotrauma.SwappableItem.ParameterOverride
CS.Barotrauma.SwappableItem.ParameterOverride = {}

---@class CS.Barotrauma.SwarmBehavior
---@field ActiveMembers fun(): CS.Barotrauma.AICharacter
---@field ForceActive boolean
---@field IsActive boolean
---@field IsEnoughMembers boolean
---@field Members CS.Barotrauma.AICharacter[]
---@field private ai CS.Barotrauma.EnemyAIController
---@field private cohesion number
---@field private maxDistFromCenter number
---@field private minDistFromClosest number
---@overload fun(element: CS.System.Xml.Linq.XElement, ai: CS.Barotrauma.EnemyAIController): CS.Barotrauma.SwarmBehavior
CS.Barotrauma.SwarmBehavior = {}

---@param swarm fun(): CS.Barotrauma.AICharacter
function CS.Barotrauma.SwarmBehavior.CreateSwarm(swarm) end

function CS.Barotrauma.SwarmBehavior.Refresh() end

---@param deltaTime number
function CS.Barotrauma.SwarmBehavior.UpdateSteering(deltaTime) end

---@class CS.Barotrauma.SwimParams: CS.Barotrauma.AnimationParams
---@field LegTorque number
---@field SteerTorque number
CS.Barotrauma.SwimParams = {}

---@enum CS.Barotrauma.TagAction.CharacterTeam
CS.Barotrauma.TagAction.CharacterTeam = {
    Any = 0,
    None = 1,
    Team1 = 2,
    Team2 = 4,
    FriendlyNPC = 8,
}

---@enum CS.Barotrauma.TagAction.SubType
CS.Barotrauma.TagAction.SubType = {
    Any = 0,
    Player = 1,
    Outpost = 2,
    Wreck = 4,
    BeaconStation = 8,
    AIControlled = 16,
    Enemy = 16,
    Ruin = 32,
}

---@class CS.Barotrauma.TagLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
--- Did we end up using the text in the default language (English) due to the text not being found in the selected language?
---@field UsingDefaultLanguageAsFallback boolean
---@field private loadedSuccessfully CS.Barotrauma.LocalizedString.LoadedSuccessfully
---@field private tags CS.Barotrauma.Identifier[]
---@field private usingDefaultLanguageAsFallback boolean
---@operator len: integer
---@overload fun(...: CS.Barotrauma.Identifier): CS.Barotrauma.TagLString
CS.Barotrauma.TagLString = {}

function CS.Barotrauma.TagLString.RetrieveValue() end

---@class CS.Barotrauma.TalentMigration
---@field private version CS.System.Version
---@field private migrationTemplates table<CS.Barotrauma.Identifier, fun(version: CS.System.Version, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.TalentMigration>
CS.Barotrauma.TalentMigration = {}

---@protected
---@param info CS.Barotrauma.CharacterInfo
function CS.Barotrauma.TalentMigration.Apply(info) end

---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.TalentMigration
function CS.Barotrauma.TalentMigration.FromXML(element) end

---@param savedVersion CS.System.Version
---@param info CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.TalentMigration.TryApply(savedVersion, info) end

---@alias CS.Barotrauma.TalentMigration.TalentMigrationCtor fun(version: CS.System.Version, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.TalentMigration

--- Migration that adds a missing permanent stat to the character.
---@class CS.Barotrauma.TalentMigrationAddStat: CS.Barotrauma.TalentMigration
---@field RemoveOnDeath boolean
---@field StatIdentifier CS.Barotrauma.Identifier
---@field StatType CS.Barotrauma.StatTypes
---@field Value number
---@overload fun(targetVersion: CS.System.Version, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.TalentMigrationAddStat
CS.Barotrauma.TalentMigrationAddStat = {}

---@protected
---@param info CS.Barotrauma.CharacterInfo
function CS.Barotrauma.TalentMigrationAddStat.Apply(info) end

--- Migration that updates permanent stat identifiers.
---@class CS.Barotrauma.TalentMigrationUpdateStatIdentifier: CS.Barotrauma.TalentMigration
---@field New CS.Barotrauma.Identifier
---@field Old CS.Barotrauma.Identifier
---@overload fun(targetVersion: CS.System.Version, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.TalentMigrationUpdateStatIdentifier
CS.Barotrauma.TalentMigrationUpdateStatIdentifier = {}

---@protected
---@param info CS.Barotrauma.CharacterInfo
function CS.Barotrauma.TalentMigrationUpdateStatIdentifier.Apply(info) end

---@class CS.Barotrauma.TalentOption
---@field TalentIdentifiers fun(): CS.Barotrauma.Identifier
--- How many talents can be unlocked in total
---@field MaxChosenTalents integer
--- How many talents need to be unlocked to consider this tree completed
---@field RequiredTalents integer
--- When specified the talent option will show talent with this identifier and clicking on it will expand the talent option to show the talents
---@field ShowCaseTalents table<CS.Barotrauma.Identifier, fun(): CS.Barotrauma.Identifier>
---@field private talentIdentifiers fun(): CS.Barotrauma.Identifier
---@overload fun(talentOptionsElement: CS.Barotrauma.ContentXElement, debugIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.TalentOption
CS.Barotrauma.TalentOption = {}

---@param talents fun(): CS.Barotrauma.Identifier
---@return integer
function CS.Barotrauma.TalentOption.CountMatchingTalents(talents) end

---@param character CS.Barotrauma.CharacterInfo
---@return boolean
---@overload fun(selectedTalents: (fun(): CS.Barotrauma.Identifier)): boolean
function CS.Barotrauma.TalentOption.HasEnoughTalents(character) end

---@param selectedTalents fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentOption.HasMaxTalents(selectedTalents) end

---@param selectedTalents fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentOption.HasSelectedTalent(selectedTalents) end

---@class CS.Barotrauma.TalentPrefab: CS.Barotrauma.PrefabWithUintIdentifier
---@field ConfigElement CS.Barotrauma.ContentXElement
---@field Description CS.Barotrauma.LocalizedString
---@field DisplayName CS.Barotrauma.LocalizedString
---@field OriginalName string
--- When set to false the AbilityEffects of multiple of the same talent will not be checked and only the first one.
---@field AbilityEffectsStackWithSameTalent boolean
---@field Icon CS.Barotrauma.Sprite
--- When set to true, this talent will not be visible in the "Extra Talents" panel if it is not part of the character's job talent tree.
---@field IsHiddenExtraTalent boolean
---@field Migrations fun(): CS.Barotrauma.TalentMigration
--- When set to a value the talent tooltip will display a text showing the current value of the stat and the max value. For example "Progress: 37/100".
---@field TrackedStat CS.Barotrauma.Option<CS.System.ValueTuple<CS.Barotrauma.Identifier, integer>>
---@field TalentPrefabs fun(): CS.Barotrauma.TalentPrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.TalentsFile): CS.Barotrauma.TalentPrefab
CS.Barotrauma.TalentPrefab = {}

function CS.Barotrauma.TalentPrefab.Dispose() end

---@class CS.Barotrauma.TalentResistanceIdentifier
---@field ResistanceIdentifier CS.Barotrauma.Identifier
---@field TalentIdentifier CS.Barotrauma.Identifier
---@overload fun(ResistanceIdentifier: CS.Barotrauma.Identifier, TalentIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.TalentResistanceIdentifier
CS.Barotrauma.TalentResistanceIdentifier = {}

---@class CS.Barotrauma.TalentStatIdentifier
---@field Save boolean
---@field Stat CS.Barotrauma.ItemTalentStats
---@field TalentIdentifier CS.Barotrauma.Identifier
---@field UniqueCharacterId CS.Barotrauma.Option<integer>
---@overload fun(Stat: CS.Barotrauma.ItemTalentStats, TalentIdentifier: CS.Barotrauma.Identifier, UniqueCharacterId: CS.Barotrauma.Option<integer>, Save: boolean): CS.Barotrauma.TalentStatIdentifier
CS.Barotrauma.TalentStatIdentifier = {}

--- Stackable identifiers feature a unique ID to allow multiple stats applied by the same talent from different characters to coexist.
---@param stat CS.Barotrauma.ItemTalentStats
---@param talentIdentifier CS.Barotrauma.Identifier
---@param characterId integer
---@return CS.Barotrauma.TalentStatIdentifier
function CS.Barotrauma.TalentStatIdentifier.CreateStackable(stat, talentIdentifier, characterId) end

--- Unstackable identifiers do not have a unique ID causing them to be identical to other stats applied by the same talent from different characters and thus only one of them will be applied. CharacterTalent) will always use the highest value for unstackable stats.
---@param stat CS.Barotrauma.ItemTalentStats
---@param talentIdentifier CS.Barotrauma.Identifier
---@param Save boolean
---@return CS.Barotrauma.TalentStatIdentifier
function CS.Barotrauma.TalentStatIdentifier.CreateUnstackable(stat, talentIdentifier, Save) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.TalentStatIdentifier.Serialize() end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Option<CS.Barotrauma.TalentStatIdentifier>
function CS.Barotrauma.TalentStatIdentifier.TryLoadFromXML(element) end

---@class CS.Barotrauma.TalentSubTree
---@field DisplayName CS.Barotrauma.LocalizedString
---@field Identifier CS.Barotrauma.Identifier
---@field AllTalentIdentifiers fun(): CS.Barotrauma.Identifier
---@field BlockedTrees fun(): CS.Barotrauma.Identifier
---@field RequiredTrees fun(): CS.Barotrauma.Identifier
---@field TalentOptionStages CS.Barotrauma.TalentOption[]
---@field Type CS.Barotrauma.TalentTreeType
---@overload fun(subTreeElement: CS.Barotrauma.ContentXElement): CS.Barotrauma.TalentSubTree
CS.Barotrauma.TalentSubTree = {}

---@param talents fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentSubTree.HasAnyTalent(talents) end

---@param talents fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentSubTree.HasEnoughTalents(talents) end

---@param talents fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentSubTree.HasMaxTalents(talents) end

---@class CS.Barotrauma.TalentTree: CS.Barotrauma.Prefab
---@field ConfigElement CS.Barotrauma.ContentXElement
--- Talent identifiers of all the talents in this tree
---@field AllTalentIdentifiers fun(): CS.Barotrauma.Identifier
---@field TalentSubTrees CS.Barotrauma.TalentSubTree[]
---@field JobTalentTrees fun(): CS.Barotrauma.TalentTree
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.TalentTreesFile): CS.Barotrauma.TalentTree
CS.Barotrauma.TalentTree = {}

---@param controlledCharacter CS.Barotrauma.Character
---@param selectedTalents fun(): CS.Barotrauma.Identifier
---@return CS.Barotrauma.Identifier[]
function CS.Barotrauma.TalentTree.CheckTalentSelection(controlledCharacter, selectedTalents) end

function CS.Barotrauma.TalentTree.Dispose() end

---@param character CS.Barotrauma.Character
---@param subTreeIdentifier CS.Barotrauma.Identifier
---@param index integer
---@param selectedTalents fun(): CS.Barotrauma.Identifier
---@return CS.Barotrauma.TalentTree.TalentStages
function CS.Barotrauma.TalentTree.GetTalentOptionStageState(character, subTreeIdentifier, index, selectedTalents) end

---@param character CS.Barotrauma.Character
---@param talentIdentifier CS.Barotrauma.Identifier
---@return boolean
---@overload fun(character: CS.Barotrauma.Character, talentIdentifier: CS.Barotrauma.Identifier, selectedTalents: (fun(): CS.Barotrauma.Identifier)): boolean
function CS.Barotrauma.TalentTree.IsViableTalentForCharacter(character, talentIdentifier) end

---@param talentIdentifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentTree.TalentIsInTree(talentIdentifier) end

---@param tree CS.Barotrauma.TalentTree
---@param targetTree CS.Barotrauma.TalentSubTree
---@param selectedTalents fun(): CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentTree.TalentTreeMeetsRequirements(tree, targetTree, selectedTalents) end

---@enum CS.Barotrauma.TalentTree.TalentStages
CS.Barotrauma.TalentTree.TalentStages = {
    Invalid = 0,
    Locked = 1,
    Unlocked = 2,
    Available = 3,
    Highlighted = 4,
}

---@enum CS.Barotrauma.TalentTreeType
CS.Barotrauma.TalentTreeType = {
    Specialization = 0,
    Primary = 1,
}

---@class CS.Barotrauma.TalentTreesFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.TalentTree>
---@field protected Prefabs fun(): CS.Barotrauma.TalentTree
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.TalentTreesFile
CS.Barotrauma.TalentTreesFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.TalentTree
function CS.Barotrauma.TalentTreesFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentTreesFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentTreesFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.TalentsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.TalentPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.TalentPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.TalentsFile
CS.Barotrauma.TalentsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.TalentPrefab
function CS.Barotrauma.TalentsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TalentsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.TestGameMode: CS.Barotrauma.GameMode
---@overload fun(preset: CS.Barotrauma.GameModePreset): CS.Barotrauma.TestGameMode
CS.Barotrauma.TestGameMode = {}

---@class CS.Barotrauma.TextFile: CS.Barotrauma.ContentFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.TextFile
CS.Barotrauma.TextFile = {}

function CS.Barotrauma.TextFile.LoadFile() end

function CS.Barotrauma.TextFile.Sort() end

function CS.Barotrauma.TextFile.UnloadFile() end

---@class CS.Barotrauma.TextManager
---@field AvailableLanguages fun(): CS.Barotrauma.LanguageIdentifier
---@field LanguageVersion integer
---@field DebugDraw boolean
---@field DefaultLanguage CS.Barotrauma.LanguageIdentifier
--- "Private Use Area" range of the Unicode character set. Inclusive. See:
---@field IconRange CS.Barotrauma.Range<integer>
---@field private SpeciallyHandledCategoriesCache table<string, CS.Barotrauma.TextManager.CachedCategory>
---@field private SpeciallyHandledCategoriesCacheSize integer
---@field SpeciallyHandledCharCategories CS.Barotrauma.TextManager.SpeciallyHandledCharCategory[]
---@field private SpeciallyHandledCharacterRanges table<CS.Barotrauma.TextManager.SpeciallyHandledCharCategory, CS.Barotrauma.Range<integer>[]>
---@field TextPacks table<CS.Barotrauma.LanguageIdentifier, CS.Barotrauma.TextPack[]>
---@field private cachedStrings table<CS.Barotrauma.Identifier, CS.System.WeakReference<CS.Barotrauma.TagLString>>
---@field private mutex any
---@field private nonCacheableTags fun(): CS.Barotrauma.Identifier
CS.Barotrauma.TextManager = {}

---@param punctuationSymbol string
---@param ... CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.AddPunctuation(punctuationSymbol, ...) end

---@private
---@param existingFlags CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
---@param categoryFlag CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
---@return boolean
function CS.Barotrauma.TextManager.AlreadyHasCategoryFlag(existingFlags, categoryFlag) end

---@param str CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.Capitalize(str) end

function CS.Barotrauma.TextManager.ClearCache() end

---@param description CS.Barotrauma.LocalizedString
---@param descriptionElement CS.System.Xml.Linq.XElement
---@param customTagReplacer fun(arg: string): string
---@return nil
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.ConstructDescription(description, descriptionElement, customTagReplacer) end

---@param tag string
---@return boolean
---@overload fun(tag: CS.Barotrauma.Identifier): boolean
---@overload fun(tag: CS.Barotrauma.Identifier, language: CS.Barotrauma.LanguageIdentifier): boolean
function CS.Barotrauma.TextManager.ContainsTag(tag) end

---@param amount integer
---@param includeCurrencySymbol? boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.FormatCurrency(amount, includeCurrencySymbol) end

---@param str string
---@return string
---@overload fun(message: string, ...: CS.System.ValueTuple<string, string>): string
function CS.Barotrauma.TextManager.FormatServerMessage(str) end

---@package
---@param charInfo CS.Barotrauma.CharacterInfo
---@param message string
---@param ... CS.System.ValueTuple<string, string>
---@return string
function CS.Barotrauma.TextManager.FormatServerMessageWithPronouns(charInfo, message, ...) end

---@param ... CS.Barotrauma.Identifier
---@return CS.Barotrauma.LocalizedString
---@overload fun(tag: CS.Barotrauma.Identifier): CS.Barotrauma.LocalizedString
---@overload fun(tag: string): CS.Barotrauma.LocalizedString
---@overload fun(...: string): CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.Get(...) end

---@param tag string
---@return fun(): string
---@overload fun(tag: CS.Barotrauma.Identifier): fun(): string
function CS.Barotrauma.TextManager.GetAll(tag) end

---@return fun(): CS.System.Collections.Generic.KeyValuePair<CS.Barotrauma.Identifier, string>
function CS.Barotrauma.TextManager.GetAllTagTextPairs() end

---@param tag CS.Barotrauma.Identifier
---@param ... any
---@return CS.Barotrauma.LocalizedString
---@overload fun(str: CS.Barotrauma.LocalizedString, ...: any): CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.GetFormatted(tag, ...) end

---@param serverMessage string
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.GetServerMessage(serverMessage) end

---@param text CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
---@overload fun(text: string): CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
function CS.Barotrauma.TextManager.GetSpeciallyHandledCategories(text) end

---@return fun(): string
function CS.Barotrauma.TextManager.GetTextFiles() end

---@private
---@param directory string
---@return fun(): string
function CS.Barotrauma.TextManager.GetTextFilesRecursive(directory) end

---@param languageIdentifier CS.Barotrauma.LanguageIdentifier
---@return string
function CS.Barotrauma.TextManager.GetTranslatedLanguageName(languageIdentifier) end

---@param tag string
---@param varName string
---@param value CS.Barotrauma.LocalizedString
---@param formatCapitals? CS.Barotrauma.FormatCapitals
---@return CS.Barotrauma.LocalizedString
---@overload fun(tag: CS.Barotrauma.Identifier, varName: CS.Barotrauma.Identifier, value: CS.Barotrauma.LocalizedString, formatCapitals?: CS.Barotrauma.FormatCapitals): CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.GetWithVariable(tag, varName, value, formatCapitals) end

---@param tag string
---@param ... CS.System.ValueTuple<string, string>
---@return CS.Barotrauma.LocalizedString
---@overload fun(tag: string, ...: CS.System.ValueTuple<string, CS.Barotrauma.LocalizedString>): CS.Barotrauma.LocalizedString
---@overload fun(tag: string, ...: CS.System.ValueTuple<string, CS.Barotrauma.LocalizedString, CS.Barotrauma.FormatCapitals>): CS.Barotrauma.LocalizedString
---@overload fun(tag: string, ...: CS.System.ValueTuple<string, string, CS.Barotrauma.FormatCapitals>): CS.Barotrauma.LocalizedString
---@overload fun(tag: CS.Barotrauma.Identifier, ...: CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.LocalizedString>): CS.Barotrauma.LocalizedString
---@overload fun(tag: CS.Barotrauma.Identifier, replacements: (fun(): CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.LocalizedString, CS.Barotrauma.FormatCapitals>)): CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.GetWithVariables(tag, ...) end

function CS.Barotrauma.TextManager.IncrementLanguageVersion() end

---@param text CS.Barotrauma.LocalizedString
---@return boolean
---@overload fun(text: string): boolean
function CS.Barotrauma.TextManager.IsCJK(text) end

---@param separator string
---@param parts string[]
---@param namePrefix? string
---@return string
function CS.Barotrauma.TextManager.JoinServerMessages(separator, parts, namePrefix) end

function CS.Barotrauma.TextManager.LanguageChanged() end

---@param str CS.Barotrauma.LocalizedString
---@param useColorHighlight? boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TextManager.ParseInputTypes(str, useColorHighlight) end

---@private
function CS.Barotrauma.TextManager.TrimSpeciallyHandledCategoriesCache() end

---@private
---@param ... CS.System.Text.Unicode.UnicodeRange
---@return CS.Barotrauma.Range<integer>[]
function CS.Barotrauma.TextManager.UnicodeToIntRanges(...) end

--- Check if the currently selected language is available, and switch to English if not
function CS.Barotrauma.TextManager.VerifyLanguageAvailable() end

---@class CS.Barotrauma.TextManager.CachedCategory
---@field Category CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
---@field LastAccessed number
---@overload fun(category: CS.Barotrauma.TextManager.SpeciallyHandledCharCategory): CS.Barotrauma.TextManager.CachedCategory
CS.Barotrauma.TextManager.CachedCategory = {}

---@enum CS.Barotrauma.TextManager.SpeciallyHandledCharCategory
CS.Barotrauma.TextManager.SpeciallyHandledCharCategory = {
    None = 0,
    CJK = 1,
    Cyrillic = 2,
    Japanese = 4,
    All = 7,
}

---@class CS.Barotrauma.TextPack
---@field Texts table<CS.Barotrauma.Identifier, CS.Barotrauma.TextPack.Text[]>
---@field ContentFile CS.Barotrauma.TextFile
---@field Language CS.Barotrauma.LanguageIdentifier
---@field NoWhitespace boolean
---@field TranslatedName string
---@field private texts table<CS.Barotrauma.Identifier, CS.Barotrauma.TextPack.Text[]>
---@overload fun(file: CS.Barotrauma.TextFile, mainElement: CS.Barotrauma.ContentXElement, language: CS.Barotrauma.LanguageIdentifier, load?: boolean): CS.Barotrauma.TextPack
CS.Barotrauma.TextPack = {}

---@param input string
---@return string
function CS.Barotrauma.TextPack.PerformXmlSymbolReplacements(input) end

function CS.Barotrauma.TextPack.Unload() end

function CS.Barotrauma.TextPack.VerifyLoaded() end

---@class CS.Barotrauma.TextPack.Text
---@field IsOverride boolean
---@field String string
---@field TextPack CS.Barotrauma.TextPack
---@overload fun(String: string, IsOverride: boolean, TextPack: CS.Barotrauma.TextPack): CS.Barotrauma.TextPack.Text
CS.Barotrauma.TextPack.Text = {}

---@class CS.Barotrauma.ToolBox
--- Returns the Barotrauma.dll assembly. Used with Boolean)
---@field BarotraumaAssembly CS.System.Reflection.Assembly
---@field private affectedCharacters fun(): string
---@field private cachedFileNames table<string, string>
---@field private cachedLines table<string, string[]>
---@field private mutex any
---@field private removeBBCodeRegex CS.System.Text.RegularExpressions.Regex
CS.Barotrauma.ToolBox = {}

--- Converts a byte array to a string of hex values.
---@param bytes integer[]
---@return string
function CS.Barotrauma.ToolBox.BytesToHexString(bytes) end

--- Cleans up a path by replacing backslashes with forward slashes, and corrects the casing of the path on non-Windows platforms. Recommended when loading a path from a file, to make sure that it is found on all platforms when attempting to open it.
---@param path string
---@return string
function CS.Barotrauma.ToolBox.CleanUpPath(path) end

--- Cleans up a path by replacing backslashes with forward slashes, and optionally corrects the casing of the path. Recommended when serializing paths to a human-readable file to force case correction on all platforms. Also useful when working with paths to files that currently don't exist, i.e. case cannot be corrected.
---@param path string
---@param correctFilenameCase? boolean
---@param directory? string
---@return string
function CS.Barotrauma.ToolBox.CleanUpPathCrossPlatform(path, correctFilenameCase, directory) end

--- Turn the object into a string and give it rich color based on the object type
---@param obj any
---@return string
function CS.Barotrauma.ToolBox.ColorizeObject(obj) end

--- Returns the cumulative percentage after repeatedly applying percentagePerStep every step. For example, with 0.25f: Step 1 = 25% Step 2 = 43.75% Step 3 = 57.8125%
---@param percentagePerStep number
---@param steps number
---@return number
function CS.Barotrauma.ToolBox.CompoundPercentage(percentagePerStep, steps) end

--- a method for changing inputtypes with old names to the new ones to ensure backwards compatibility with older subs
---@param inputType string
---@return string
function CS.Barotrauma.ToolBox.ConvertInputType(inputType) end

---@param filename string
---@param directory? string
---@return string
---@return boolean
function CS.Barotrauma.ToolBox.CorrectFilenameCase(filename, directory) end

---@param self CS.System.Net.IPEndPoint
---@param other CS.System.Net.IPEndPoint
---@return boolean
---@overload fun(self: CS.System.Net.IPAddress, other: CS.System.Net.IPAddress): boolean
function CS.Barotrauma.ToolBox.EquivalentTo(self, other) end

---@param str string
---@return string
function CS.Barotrauma.ToolBox.EscapeCharacters(str) end

--- Extends % and + characters to color tags in talent name tooltips to make them look nicer. This obviously does not work in languages like French where a non breaking space is used so it's just a a bit extra for the languages it works with.
---@param original string
---@return string
function CS.Barotrauma.ToolBox.ExtendColorToPercentageSigns(original) end

--- Reads a number of bits from the buffer and inserts them to a new NetBuffer instance
---@param originalBuffer CS.Barotrauma.Networking.IReadMessage
---@param numberOfBits integer
---@return CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.ToolBox.ExtractBits(originalBuffer, numberOfBits) end

--- Converts a float value between -1 and 1 to a 16-bit audio sample.
---@param value number
---@return integer
function CS.Barotrauma.ToolBox.FloatToShortAudioSample(value) end

---@param value integer
---@return string
function CS.Barotrauma.ToolBox.FormatCompactNumber(value) end

--- Returns closest point on a rectangle to a given point. If the point is inside the rectangle, the point itself is returned.
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param point CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ToolBox.GetClosestPointOnRectangle(rect, point) end

--- Returns either a green [x] or a red [o]
---@param isFinished boolean
---@param isRunning? boolean
---@return string
function CS.Barotrauma.ToolBox.GetDebugSymbol(isFinished, isRunning) end

---@param easing CS.Barotrauma.TransitionMode
---@param t number
---@return number
function CS.Barotrauma.ToolBox.GetEasing(easing, t) end

--- Converts a percentage value in the 0-1 range to a string representation in the format "x %" according to the grammar rules of the selected language
---@param v number
---@return string
function CS.Barotrauma.ToolBox.GetFormattedPercentage(v) end

---@param filePath string
---@param randSync? CS.Barotrauma.Rand.RandSync
---@return string
function CS.Barotrauma.ToolBox.GetRandomLine(filePath, randSync) end

---@param start CS.Microsoft.Xna.Framework.Vector2
---@param __end__ CS.Microsoft.Xna.Framework.Vector2
---@param knobLength? number
---@return CS.Barotrauma.SquareLine
function CS.Barotrauma.ToolBox.GetSquareLineBetweenPoints(start, __end__, knobLength) end

---@param center CS.Microsoft.Xna.Framework.Point
---@param size CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.ToolBox.GetWorldBounds(center, size) end

---@param id CS.Barotrauma.Identifier
---@return integer
function CS.Barotrauma.ToolBox.IdentifierToInt(id) end

---@param filename string
---@return boolean
function CS.Barotrauma.ToolBox.IsProperFilenameCase(filename) end

--- Calculates the minimum number of single-character edits (i.e. insertions, deletions or substitutions) required to change one string into the other
---@param s string
---@param t string
---@return integer
function CS.Barotrauma.ToolBox.LevenshteinDistance(s, t) end

---@param prefabs fun(): CS.Barotrauma.PrefabWithUintIdentifier
---@return integer[]
function CS.Barotrauma.ToolBox.PrefabCollectionToUintIdentifierArray(prefabs) end

---@param length integer
---@return string
function CS.Barotrauma.ToolBox.RandomSeed(length) end

---@param str string
---@return string
function CS.Barotrauma.ToolBox.RemoveBBCodeTags(str) end

---@param fileName string
---@return string
function CS.Barotrauma.ToolBox.RemoveInvalidFileNameChars(fileName) end

function CS.Barotrauma.ToolBox.RestartApplication() end

---@param color CS.Microsoft.Xna.Framework.Vector3
---@return CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.ToolBox.RgbToHLS(color) end

---@param seconds number
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ToolBox.SecondsToReadableTime(seconds) end

--- Converts a 16-bit audio sample to float value between -1 and 1.
---@param value integer
---@return number
function CS.Barotrauma.ToolBox.ShortAudioSampleToFloat(value) end

---@param command string
---@return string[]
function CS.Barotrauma.ToolBox.SplitCommand(command) end

---@param original CS.Barotrauma.Identifier
---@param match CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.ToolBox.StatIdentifierMatches(original, match) end

--- Convert the specified string to an integer using a deterministic formula. The same string always provides the same number, and different strings should generally provide a different number.
---@param str string
---@return integer
function CS.Barotrauma.ToolBox.StringToInt(str) end

---@param str string
---@return string
function CS.Barotrauma.ToolBox.UnescapeCharacters(str) end

--- Copies the values of the source to the destination. May not work, if the source is of higher inheritance class than the destination. Does not work with virtual properties.
---@generic T
---@param generic0 userdata
---@param source T
---@param destination T
---@param flags? CS.System.Reflection.BindingFlags
---@return T
function CS.Barotrauma.ToolBox.CopyValues(generic0, source, destination, flags) end

---@generic T
---@param generic0 userdata
---@param source T
---@param target T
---@param flags? CS.System.Reflection.BindingFlags
---@return T
function CS.Barotrauma.ToolBox.CopyValuesTo(generic0, source, target, flags) end

--- Returns a new instance of the class with all properties and fields copied.
---@generic T
---@param generic0 userdata
---@param source T
---@param flags? CS.System.Reflection.BindingFlags
---@return T
function CS.Barotrauma.ToolBox.CreateCopy(generic0, source, flags) end

---@generic T
---@param generic0 userdata
---@param objects fun(): T
---@param weightMethod fun(arg: T): number
---@param randSync CS.Barotrauma.Rand.RandSync
---@return T
---@overload fun(generic0: userdata, objects: (fun(): T), weightMethod: (fun(arg: T): number), random: CS.System.Random): T
---@overload fun(generic0: userdata, objects: T[], weights: number[], randSync: CS.Barotrauma.Rand.RandSync): T
---@overload fun(generic0: userdata, objects: T[], weights: number[], random: CS.System.Random): T
function CS.Barotrauma.ToolBox.SelectWeightedRandom(generic0, objects, weightMethod, randSync) end

---@generic T
---@param generic0 userdata
---@param list T[]
---@param from integer
---@param to integer
function CS.Barotrauma.ToolBox.SiftElement(generic0, list, from, to) end

---@generic T
---@param generic0 userdata
---@param o T
function CS.Barotrauma.ToolBox.ThrowIfNull(generic0, o) end

---@generic T
---@param generic0 userdata
---@param nodes fun(): T
---@param edges fun(): CS.System.ValueTuple<T, T>
---@return boolean
---@return T[]
function CS.Barotrauma.ToolBox.TryTopologicalSort(generic0, nodes, edges) end

---@generic T
---@param generic0 userdata
---@param Prefabs fun(): T
---@param uintIdentifiers fun(): integer
---@return T[]
function CS.Barotrauma.ToolBox.UintIdentifierArrayToPrefabCollection(generic0, Prefabs, uintIdentifiers) end

---@class CS.Barotrauma.TraitorEvent: CS.Barotrauma.ScriptedEvent
---@field protected NonActionChildElementNames fun(): CS.Barotrauma.Identifier
---@field Prefab CS.Barotrauma.TraitorEventPrefab
---@field SecondaryTraitors fun(): CS.Barotrauma.Networking.Client
---@field Traitor CS.Barotrauma.Networking.Client
---@field private codeWord CS.Barotrauma.LocalizedString
---@field private prefab CS.Barotrauma.TraitorEventPrefab
---@field private secondaryTraitors fun(): CS.Barotrauma.Networking.Client
---@field private traitor CS.Barotrauma.Networking.Client
---@field private nonActionChildElementNames fun(): CS.Barotrauma.Identifier
---@overload fun(prefab: CS.Barotrauma.TraitorEventPrefab, seed: integer): CS.Barotrauma.TraitorEvent
CS.Barotrauma.TraitorEvent = {}

---@protected
---@param parentSet CS.Barotrauma.EventSet
function CS.Barotrauma.TraitorEvent.InitEventSpecific(parentSet) end

---@param str CS.Barotrauma.LocalizedString
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TraitorEvent.ReplaceVariablesInEventText(str) end

---@param traitors fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.TraitorEvent.SetSecondaryTraitors(traitors) end

---@param traitor CS.Barotrauma.Networking.Client
function CS.Barotrauma.TraitorEvent.SetTraitor(traitor) end

---@return string
function CS.Barotrauma.TraitorEvent.ToString() end

---@class CS.Barotrauma.TraitorEventPrefab: CS.Barotrauma.EventPrefab
---@field HasLevelRequirements boolean
---@field HasMissionRequirements boolean
---@field HasReputationRequirements boolean
--- Does accusing a secondary traitor count as correctly identifying the traitor?
---@field AllowAccusingSecondaryTraitor boolean
---@field DangerLevel integer
--- Is this event chainable, i.e. does the same traitor get another, higher-lvl one if they complete this one successfully?
---@field IsChainable boolean
--- Minimum number of non-spectating human players on the server for the event to get selected.
---@field MinPlayerCount integer
--- Money penalty if the crew votes a wrong player as the traitor
---@field MoneyPenaltyForUnfoundedTraitorAccusation integer
--- An event of a lower danger level must have been completed on the previous round for this event to trigger. Defaults to false (no requirements)
---@field RequirePreviousDangerLevelCompleted boolean
--- An event with one of these tags must've been completed previously for this event to trigger.
---@field RequiredCompletedTags fun(): CS.Barotrauma.Identifier
--- An event of this danger level (or higher) must have been selected previously for this event to trigger. It does not matter whether the event was completed successfully or not. Defaults to one less than the DangerLevel of this event.
---@field RequiredPreviousDangerLevel integer
--- Number of players to assign as a "secondary traitor". If both this and SecondaryTraitorPercentage are defined, this is treated as a minimum number of secondary traitors.
---@field SecondaryTraitorAmount integer
--- Percentage of players to assign as a "secondary traitor".
---@field SecondaryTraitorPercentage number
---@field StealPercentageOfExperience number
---@field private levelRequirements CS.Barotrauma.TraitorEventPrefab.LevelRequirement[]
---@field private missionRequirements CS.Barotrauma.TraitorEventPrefab.MissionRequirement[]
---@field private reputationRequirements CS.Barotrauma.TraitorEventPrefab.ReputationRequirement[]
---@field MaxDangerLevel integer
---@field MinDangerLevel integer
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.RandomEventsFile, fallbackIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.TraitorEventPrefab
CS.Barotrauma.TraitorEventPrefab = {}

---@param level CS.Barotrauma.Level
---@return boolean
function CS.Barotrauma.TraitorEventPrefab.LevelRequirementsMet(level) end

---@param gameSession CS.Barotrauma.GameSession
---@return boolean
function CS.Barotrauma.TraitorEventPrefab.MissionRequirementsMet(gameSession) end

---@param campaign CS.Barotrauma.CampaignMode
---@return boolean
function CS.Barotrauma.TraitorEventPrefab.ReputationRequirementsMet(campaign) end

---@return string
function CS.Barotrauma.TraitorEventPrefab.ToString() end

---@class CS.Barotrauma.TraitorEventPrefab.LevelRequirement
---@field LocationTypes CS.Barotrauma.Identifier[]
---@field RequiredItemConditionals CS.Barotrauma.PropertyConditional[]
---@field private levelType CS.Barotrauma.TraitorEventPrefab.LevelRequirement.LevelType
---@field private minDifficulty number
---@field private minDifficultyInCampaign number
---@overload fun(element: CS.Barotrauma.ContentXElement, prefab: CS.Barotrauma.TraitorEventPrefab): CS.Barotrauma.TraitorEventPrefab.LevelRequirement
CS.Barotrauma.TraitorEventPrefab.LevelRequirement = {}

---@param level CS.Barotrauma.Level
---@return boolean
function CS.Barotrauma.TraitorEventPrefab.LevelRequirement.Match(level) end

---@enum CS.Barotrauma.TraitorEventPrefab.LevelRequirement.LevelType
CS.Barotrauma.TraitorEventPrefab.LevelRequirement.LevelType = {
    LocationConnection = 0,
    Outpost = 1,
    Any = 2,
}

---@class CS.Barotrauma.TraitorEventPrefab.MissionRequirement
---@field MissionIdentifier CS.Barotrauma.Identifier
---@field MissionTag CS.Barotrauma.Identifier
---@field MissionType CS.Barotrauma.Identifier
---@overload fun(element: CS.System.Xml.Linq.XElement, prefab: CS.Barotrauma.TraitorEventPrefab): CS.Barotrauma.TraitorEventPrefab.MissionRequirement
CS.Barotrauma.TraitorEventPrefab.MissionRequirement = {}

---@param mission CS.Barotrauma.Mission
---@return boolean
function CS.Barotrauma.TraitorEventPrefab.MissionRequirement.Match(mission) end

---@class CS.Barotrauma.TraitorEventPrefab.ReputationRequirement
---@field CompareToFaction CS.Barotrauma.Identifier
---@field CompareToValue number
---@field Faction CS.Barotrauma.Identifier
---@field Operator CS.Barotrauma.PropertyConditional.ComparisonOperatorType
---@overload fun(element: CS.System.Xml.Linq.XElement, prefab: CS.Barotrauma.TraitorEventPrefab): CS.Barotrauma.TraitorEventPrefab.ReputationRequirement
CS.Barotrauma.TraitorEventPrefab.ReputationRequirement = {}

---@param campaign CS.Barotrauma.CampaignMode
---@return boolean
function CS.Barotrauma.TraitorEventPrefab.ReputationRequirement.Match(campaign) end

---@class CS.Barotrauma.TraitorManager
---@field ActiveEvents fun(): CS.Barotrauma.TraitorManager.ActiveTraitorEvent
---@field Enabled boolean
---@field private activeEvents CS.Barotrauma.TraitorManager.ActiveTraitorEvent[]
---@field private eventManager CS.Barotrauma.EventManager
---@field private level CS.Barotrauma.Level
---@field private previousTraitorEvents CS.Barotrauma.TraitorManager.PreviousTraitorEvent[]
---@field private results CS.Barotrauma.TraitorManager.TraitorResults | nil
---@field private server CS.Barotrauma.Networking.GameServer
---@field private startTimer number
---@field private started boolean
---@field private MaxPreviousEventHistory integer
---@field private StartDelayMax integer
---@field private StartDelayMin integer
---@overload fun(server: CS.Barotrauma.Networking.GameServer): CS.Barotrauma.TraitorManager
CS.Barotrauma.TraitorManager = {}

---@private
---@param eventManager CS.Barotrauma.EventManager
---@param selectedPrefab CS.Barotrauma.TraitorEventPrefab
---@param traitor CS.Barotrauma.Networking.Client
function CS.Barotrauma.TraitorManager.CreateTraitorEvent(eventManager, selectedPrefab, traitor) end

function CS.Barotrauma.TraitorManager.EndRound() end

---@param traitorEventPrefab CS.Barotrauma.TraitorEventPrefab
function CS.Barotrauma.TraitorManager.ForceTraitorEvent(traitorEventPrefab) end

---@return CS.Barotrauma.Networking.Client
function CS.Barotrauma.TraitorManager.GetClientAccusedAsTraitor() end

---@return CS.Barotrauma.TraitorManager.TraitorResults | nil
function CS.Barotrauma.TraitorManager.GetEndResults() end

---@private
---@param condition fun(arg: CS.Barotrauma.TraitorManager.PreviousTraitorEvent): boolean
---@return integer | nil
function CS.Barotrauma.TraitorManager.GetRoundsSinceLastSelected(condition) end

---@private
---@param prefab CS.Barotrauma.TraitorEventPrefab
---@return number
function CS.Barotrauma.TraitorManager.GetTraitorEventPrefabCommonness(prefab) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return number
function CS.Barotrauma.TraitorManager.GetTraitorProbability(client) end

---@param eventManager CS.Barotrauma.EventManager
---@param level CS.Barotrauma.Level
function CS.Barotrauma.TraitorManager.Initialize(eventManager, level) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.TraitorManager.IsClientViableTraitor(client) end

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.TraitorManager.IsTraitor(character) end

---@param traitorManagerElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.TraitorManager.Load(traitorManagerElement) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.TraitorManager.Save() end

---@private
---@return CS.Barotrauma.Networking.Client
function CS.Barotrauma.TraitorManager.SelectRandomTraitor() end

---@private
---@param traitorEvent CS.Barotrauma.TraitorEvent
---@param mainTraitor CS.Barotrauma.Networking.Client
---@return fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.TraitorManager.SelectSecondaryTraitors(traitorEvent, mainTraitor) end

---@param ev CS.Barotrauma.TraitorEvent
function CS.Barotrauma.TraitorManager.SendCurrentState(ev) end

function CS.Barotrauma.TraitorManager.SkipStartDelay() end

---@private
---@param eventManager CS.Barotrauma.EventManager
---@param level CS.Barotrauma.Level
---@return boolean
function CS.Barotrauma.TraitorManager.TryCreateTraitorEvents(eventManager, level) end

---@param deltaTime number
function CS.Barotrauma.TraitorManager.Update(deltaTime) end

---@class CS.Barotrauma.TraitorManager.ActiveTraitorEvent
---@field Traitor CS.Barotrauma.Networking.Client
---@field TraitorEvent CS.Barotrauma.TraitorEvent
---@overload fun(Traitor: CS.Barotrauma.Networking.Client, TraitorEvent: CS.Barotrauma.TraitorEvent): CS.Barotrauma.TraitorManager.ActiveTraitorEvent
CS.Barotrauma.TraitorManager.ActiveTraitorEvent = {}

---@class CS.Barotrauma.TraitorManager.PreviousTraitorEvent
---@field State CS.Barotrauma.ScriptedEvent.State
---@field Traitor CS.Barotrauma.Networking.Client
---@field TraitorEvent CS.Barotrauma.TraitorEventPrefab
---@field private traitorAccountId CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>
---@field private traitorAddress CS.Barotrauma.Networking.Address
---@overload fun(traitorEvent: CS.Barotrauma.TraitorEventPrefab, state: CS.Barotrauma.ScriptedEvent.State, traitor: CS.Barotrauma.Networking.Client): CS.Barotrauma.TraitorManager.PreviousTraitorEvent
---@overload fun(traitorEvent: CS.Barotrauma.TraitorEventPrefab, state: CS.Barotrauma.ScriptedEvent.State, accountId: CS.Barotrauma.Option<CS.Barotrauma.Networking.AccountId>, address: CS.Barotrauma.Networking.Address): CS.Barotrauma.TraitorManager.PreviousTraitorEvent
CS.Barotrauma.TraitorManager.PreviousTraitorEvent = {}

---@param subElement CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.TraitorManager.PreviousTraitorEvent
function CS.Barotrauma.TraitorManager.PreviousTraitorEvent.Load(subElement) end

---@param parentElement CS.System.Xml.Linq.XElement
function CS.Barotrauma.TraitorManager.PreviousTraitorEvent.Save(parentElement) end

---@class CS.Barotrauma.TraitorManager.TraitorResults
---@field MoneyPenalty integer
---@field ObjectiveSuccessful boolean
---@field TraitorEventIdentifier CS.Barotrauma.Identifier
---@field VotedAsTraitorClientSessionId integer
---@field VotedCorrectTraitor boolean
---@overload fun(votedAsTraitor: CS.Barotrauma.Networking.Client, traitorEvent: CS.Barotrauma.TraitorEvent): CS.Barotrauma.TraitorManager.TraitorResults
CS.Barotrauma.TraitorManager.TraitorResults = {}

---@return CS.Barotrauma.Networking.Client
function CS.Barotrauma.TraitorManager.TraitorResults.GetTraitorClient() end

---@enum CS.Barotrauma.TransitionMode
CS.Barotrauma.TransitionMode = {
    Linear = 0,
    Smooth = 1,
    Smoother = 2,
    EaseIn = 3,
    EaseOut = 4,
    Exponential = 5,
}

--- Triggers another event (can also trigger things other than scripted events, for example monster events).
---@class CS.Barotrauma.TriggerEventAction: CS.Barotrauma.EventAction
---@field EventTag CS.Barotrauma.Identifier
---@field Identifier CS.Barotrauma.Identifier
---@field NextRound boolean
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.TriggerEventAction
CS.Barotrauma.TriggerEventAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.TriggerEventAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.TriggerEventAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.TriggerEventAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.TriggerEventAction.Update(deltaTime) end

---@class CS.Barotrauma.TrimLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private mode CS.Barotrauma.TrimLString.Mode
---@field private nestedStr CS.Barotrauma.LocalizedString
---@field private trimCharacters string[]
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString, mode: CS.Barotrauma.TrimLString.Mode, trimCharacters: string[]): CS.Barotrauma.TrimLString
CS.Barotrauma.TrimLString = {}

function CS.Barotrauma.TrimLString.RetrieveValue() end

---@enum CS.Barotrauma.TrimLString.Mode
CS.Barotrauma.TrimLString.Mode = {
    Start = 1,
    End = 2,
    Both = 3,
}

--- Removes any quotation characters from the beginning and end of the localized string, supports different quotation characters in other languages as well.
---@class CS.Barotrauma.TrimQuotesLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
--- While this could instead just get the unicode category for the character and check if it's a InitialQuotePunctuation or FinalQuotePunctuation, some unicode characters (specifically Low-high) seem to be incorrectly categorized. So I decided to just build this list of the characters the localization texts use as their main quotation marks. Single quotes, nested quotes (e.g. ‘ ’, ‚ ‘, 『 』) and title marks (e.g. 《 》) are intentionally left out: single quotes are mostly used as apostrophes (e.g. "can't", "l'homme"), which would make us trim the text at the wrong place.
---@field private QuoteCharacters fun(): string
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString): CS.Barotrauma.TrimQuotesLString
CS.Barotrauma.TrimQuotesLString = {}

---@private
---@param c string
---@return boolean
function CS.Barotrauma.TrimQuotesLString.IsQuotation(c) end

function CS.Barotrauma.TrimQuotesLString.RetrieveValue() end

---@class CS.Barotrauma.TutorialPrefab: CS.Barotrauma.Prefab
---@field AllowCharacterSwitch boolean
---@field Banner CS.Barotrauma.Sprite
---@field DisableBotConversations boolean
---@field EndMessage CS.Barotrauma.TutorialPrefab.EndMessageInfo
---@field EventIdentifier CS.Barotrauma.Identifier
---@field LevelParams string
---@field LevelSeed string
---@field Order integer
---@field OutpostPath CS.Barotrauma.ContentPath
---@field StartingItemTags CS.Barotrauma.Identifier[]
---@field SubmarinePath CS.Barotrauma.ContentPath
---@field private tutorialCharacterElement CS.Barotrauma.ContentXElement
---@field Prefabs fun(): CS.Barotrauma.TutorialPrefab
---@overload fun(file: CS.Barotrauma.ContentFile, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.TutorialPrefab
CS.Barotrauma.TutorialPrefab = {}

function CS.Barotrauma.TutorialPrefab.Dispose() end

---@return CS.Barotrauma.CharacterInfo
function CS.Barotrauma.TutorialPrefab.GetTutorialCharacterInfo() end

---@class CS.Barotrauma.TutorialPrefab.EndMessageInfo
---@field EndType CS.Barotrauma.TutorialPrefab.EndType
---@field NextTutorialIdentifier CS.Barotrauma.Identifier
---@overload fun(EndType: CS.Barotrauma.TutorialPrefab.EndType, NextTutorialIdentifier: CS.Barotrauma.Identifier): CS.Barotrauma.TutorialPrefab.EndMessageInfo
CS.Barotrauma.TutorialPrefab.EndMessageInfo = {}

---@enum CS.Barotrauma.TutorialPrefab.EndType
CS.Barotrauma.TutorialPrefab.EndType = {
    None = 0,
    Continue = 1,
    Restart = 2,
}

---@class CS.Barotrauma.TutorialsFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.TutorialPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.TutorialPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.TutorialsFile
CS.Barotrauma.TutorialsFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.TutorialPrefab
function CS.Barotrauma.TutorialsFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TutorialsFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.TutorialsFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.UIStyleFile: CS.Barotrauma.OtherFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.UIStyleFile
CS.Barotrauma.UIStyleFile = {}

---@class CS.Barotrauma.UnhideSubmarineEncounterAction: CS.Barotrauma.EventAction
---@field private isFinished boolean
---@overload fun(parentEvent: CS.Barotrauma.ScriptedEvent, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.UnhideSubmarineEncounterAction
CS.Barotrauma.UnhideSubmarineEncounterAction = {}

---@param goTo string
---@return boolean
---@return string
function CS.Barotrauma.UnhideSubmarineEncounterAction.IsFinished(goTo) end

---@param shouldEndConversations? boolean
function CS.Barotrauma.UnhideSubmarineEncounterAction.Reset(shouldEndConversations) end

---@return string
function CS.Barotrauma.UnhideSubmarineEncounterAction.ToDebugString() end

---@param deltaTime number
function CS.Barotrauma.UnhideSubmarineEncounterAction.Update(deltaTime) end

---@class CS.Barotrauma.UnimplementedScreen: CS.Barotrauma.Screen
---@field Instance CS.Barotrauma.UnimplementedScreen
---@overload fun(): CS.Barotrauma.UnimplementedScreen
CS.Barotrauma.UnimplementedScreen = {}

function CS.Barotrauma.UnimplementedScreen.Select() end

---@class CS.Barotrauma.Upgrade
---@field Disposed boolean
---@field Identifier CS.Barotrauma.Identifier
---@field Level integer
---@field Prefab CS.Barotrauma.UpgradePrefab
---@field TargetComponents table<CS.Barotrauma.ISerializableEntity, CS.Barotrauma.PropertyReference[]>
---@field private TargetEntity CS.Barotrauma.ISerializableEntity
---@field private sourceElement CS.Barotrauma.ContentXElement
---@overload fun(targetEntity: CS.Barotrauma.ISerializableEntity, prefab: CS.Barotrauma.UpgradePrefab, level: integer, saveElement: CS.System.Xml.Linq.XContainer): CS.Barotrauma.Upgrade
CS.Barotrauma.Upgrade = {}

--- Applies the upgrade to the target item and components
function CS.Barotrauma.Upgrade.ApplyUpgrade() end

function CS.Barotrauma.Upgrade.Dispose() end

--- Find an item component matching the XML element
---@private
---@param item CS.Barotrauma.Item
---@param name string
---@return CS.Barotrauma.ISerializableEntity[]
function CS.Barotrauma.Upgrade.FindItemComponent(item, name) end

--- Finds saved properties in the XML element and resets properties that are not managed by the upgrade anymore to their default values
---@private
---@param saveElement CS.System.Xml.Linq.XContainer
function CS.Barotrauma.Upgrade.ResetNonAffectedProperties(saveElement) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Upgrade.Save(element) end

---@class CS.Barotrauma.UpgradeCategory: CS.Barotrauma.UpgradeContentPrefab
---@field IsWallUpgrade boolean
---@field ItemTags fun(): CS.Barotrauma.Identifier
---@field Name CS.Barotrauma.LocalizedString
---@field ShowInCustomizeTab boolean
---@field private mutex any
---@field private prefabsThatAllowUpgrades fun(): CS.Barotrauma.Identifier
---@field private selfItemTags fun(): CS.Barotrauma.Identifier
---@field Categories fun(): CS.Barotrauma.UpgradeCategory
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.UpgradeModulesFile): CS.Barotrauma.UpgradeCategory
CS.Barotrauma.UpgradeCategory = {}

---@param item CS.Barotrauma.MapEntity
---@param upgradePrefab CS.Barotrauma.UpgradePrefab
---@return boolean
function CS.Barotrauma.UpgradeCategory.CanBeApplied(item, upgradePrefab) end

function CS.Barotrauma.UpgradeCategory.DeterminePrefabsThatAllowUpgrades() end

function CS.Barotrauma.UpgradeCategory.Dispose() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.UpgradeCategory
function CS.Barotrauma.UpgradeCategory.Find(identifier) end

---@class CS.Barotrauma.UpgradeContentPrefab: CS.Barotrauma.Prefab
---@field PrefabsAndCategories fun(): CS.Barotrauma.UpgradeContentPrefab
CS.Barotrauma.UpgradeContentPrefab = {}

--- This class handles all upgrade logic. Storing, applying, checking and validation of upgrades.
---@class CS.Barotrauma.UpgradeManager
---@field private Metadata CS.Barotrauma.CampaignMetadata
---@field private Campaign CS.Barotrauma.CampaignMode
---@field OnUpgradesChanged CS.Barotrauma.NamedEvent<CS.Barotrauma.UpgradeManager>
---@field PendingUpgrades CS.Barotrauma.PurchasedUpgrade[]
---@field PurchasedItemSwaps CS.Barotrauma.PurchasedItemSwap[]
--- This is used by the client to notify the server which upgrades are yet to be paid for.
---@field PurchasedUpgrades CS.Barotrauma.PurchasedUpgrade[]
---@field private lastErrorSpeak CS.System.DateTime
---@field private lastUpgradeSpeak CS.System.DateTime
--- This is used by the client in multiplayer, acts like a secondary PendingUpgrades list but is not affected by server messages.
---@field private loadedUpgrades CS.Barotrauma.PurchasedUpgrade[]
--- This one toggles whether or not connected submarines get upgraded too. Could probably be removed, I just didn't like magic numbers.
---@field UpgradeAlsoConnectedSubs boolean
---@field private upgradedSubs fun(): CS.Barotrauma.Submarine
---@overload fun(campaign: CS.Barotrauma.CampaignMode): CS.Barotrauma.UpgradeManager
---@overload fun(campaign: CS.Barotrauma.CampaignMode, element: CS.System.Xml.Linq.XElement, isSingleplayer: boolean): CS.Barotrauma.UpgradeManager
CS.Barotrauma.UpgradeManager = {}

--- Used for purchasing upgrades from outside the upgrade store. Doesn't deduct the credit, adds the upgrade to the pending list and performs a level sanity check.
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param level integer
function CS.Barotrauma.UpgradeManager.AddUpgradeExternally(prefab, category, level) end

--- Applies all our pending upgrades to the submarine.
function CS.Barotrauma.UpgradeManager.ApplyUpgrades() end

--- Applies an upgrade on the submarine, should be called by ApplyUpgrades when the round starts.
---@private
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param submarine CS.Barotrauma.Submarine
---@param level? integer
---@param parentSub CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.UpgradeManager.BuyUpgrade(prefab, category, submarine, level, parentSub) end

---@return boolean
function CS.Barotrauma.UpgradeManager.CanUpgradeSub() end

--- Cancels the currently pending item swap, or uninstalls the item if there's no swap pending
---@param itemToRemove CS.Barotrauma.Item
---@param force boolean
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.UpgradeManager.CancelItemSwap(itemToRemove, force, client) end

---@param text string
---@param isSinglePlayer boolean
---@param character CS.Barotrauma.Character
function CS.Barotrauma.UpgradeManager.CreateUpgradeErrorMessage(text, isSinglePlayer, character) end

---@param msg string
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.UpgradeManager.DebugLog(msg, color) end

---@param item CS.Barotrauma.Item
---@param replacement CS.Barotrauma.ItemPrefab
---@return integer
function CS.Barotrauma.UpgradeManager.DetermineItemSwapCost(item, replacement) end

---@private
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@return CS.Barotrauma.PurchasedUpgrade
function CS.Barotrauma.UpgradeManager.FindMatchingUpgrade(prefab, category) end

---@private
---@param target CS.Barotrauma.ISerializableEntity
---@param prefab CS.Barotrauma.UpgradePrefab
---@param level integer
function CS.Barotrauma.UpgradeManager.FixUpgradeOnItem(target, prefab, level) end

---@private
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.UpgradeManager.FormatIdentifier(prefab, category) end

---@param item CS.Barotrauma.Item
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.UpgradeManager.GetLinkedItemsToSwap(item) end

--- Gets the level of the upgrade that is stored in the metadata. May be higher than the apparent level on the current sub if the player has switched to a lower-tier sub
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@return integer
function CS.Barotrauma.UpgradeManager.GetRealUpgradeLevel(prefab, category) end

--- Gets the level of the upgrade that is stored in the metadata. Takes into account the limits of the provided submarine.
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param info CS.Barotrauma.SubmarineInfo
---@return integer
function CS.Barotrauma.UpgradeManager.GetRealUpgradeLevelForSub(prefab, category, info) end

--- Gets the progress that is shown on the store interface. Includes values stored in the metadata and PendingUpgrades, and takes submarine tier and class restrictions into account
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param info CS.Barotrauma.SubmarineInfo
---@return integer
function CS.Barotrauma.UpgradeManager.GetUpgradeLevel(prefab, category, info) end

---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.UpgradeManager.HasPermissionToManageUpgrades(client) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param isSingleplayer? boolean
function CS.Barotrauma.UpgradeManager.LoadPendingUpgrades(element, isSingleplayer) end

---@param text string
---@param data table<string, any>
---@param e CS.System.Exception
function CS.Barotrauma.UpgradeManager.LogError(text, data, e) end

--- Purchases an item swap and handles logic for deducting the credit.
---@param itemToRemove CS.Barotrauma.Item
---@param itemToInstall CS.Barotrauma.ItemPrefab
---@param isNetworkMessage boolean
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.UpgradeManager.PurchaseItemSwap(itemToRemove, itemToInstall, isNetworkMessage, client) end

--- Validates that upgrade values stored in CampaignMetadata matches the values on the submarine and fixes any inconsistencies. Should be called after every round start right after ApplyUpgrades
function CS.Barotrauma.UpgradeManager.SanityCheckUpgrades() end

---@param parent CS.System.Xml.Linq.XElement
function CS.Barotrauma.UpgradeManager.Save(parent) end

---@private
---@param parent CS.System.Xml.Linq.XElement
---@param upgrades CS.Barotrauma.PurchasedUpgrade[]
function CS.Barotrauma.UpgradeManager.SavePendingUpgrades(parent, upgrades) end

---@param upgrades CS.Barotrauma.PurchasedUpgrade[]
function CS.Barotrauma.UpgradeManager.SetPendingUpgrades(upgrades) end

--- Stores the target upgrade level in the campaign metadata.
---@private
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param level integer
function CS.Barotrauma.UpgradeManager.SetUpgradeLevel(prefab, category, level) end

--- Purchases an upgrade and handles logic for deducting the credit.
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param force? boolean
---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.UpgradeManager.TryPurchaseUpgrade(prefab, category, force, client) end

--- Makes the NPC talk or if no NPC has been specified find the upgrade NPC and make it talk.
---@private
---@param text string
---@param isSinglePlayer boolean
---@param character CS.Barotrauma.Character
function CS.Barotrauma.UpgradeManager.UpgradeNPCSpeak(text, isSinglePlayer, character) end

---@class CS.Barotrauma.UpgradeMaxLevelMod
---@field private tierOrClass CS.Barotrauma.Either<CS.Barotrauma.SubmarineClass, integer>
---@field private type CS.Barotrauma.UpgradeMaxLevelMod.MaxLevelModType
---@field private value integer
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.UpgradeMaxLevelMod
CS.Barotrauma.UpgradeMaxLevelMod = {}

---@param subClass CS.Barotrauma.SubmarineClass
---@param subTier integer
---@return boolean
function CS.Barotrauma.UpgradeMaxLevelMod.AppliesTo(subClass, subTier) end

---@param level integer
---@return integer
function CS.Barotrauma.UpgradeMaxLevelMod.GetLevelAfter(level) end

---@enum CS.Barotrauma.UpgradeMaxLevelMod.MaxLevelModType
CS.Barotrauma.UpgradeMaxLevelMod.MaxLevelModType = {
    Invalid = 0,
    Increase = 1,
    Set = 2,
}

---@class CS.Barotrauma.UpgradeModulesFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.UpgradeContentPrefab>
---@field protected Prefabs fun(): CS.Barotrauma.UpgradeContentPrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.UpgradeModulesFile
CS.Barotrauma.UpgradeModulesFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.UpgradeContentPrefab
function CS.Barotrauma.UpgradeModulesFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.UpgradeModulesFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.UpgradeModulesFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.UpgradePrefab: CS.Barotrauma.UpgradeContentPrefab
---@field CrushDepthUpgradePrc integer
---@field Description CS.Barotrauma.LocalizedString
---@field HideInMenus boolean
---@field IncreaseOnTooltip number
---@field IncreaseWallHealthMaxLevel integer
---@field IsWallUpgrade boolean
---@field Name CS.Barotrauma.LocalizedString
---@field Price CS.Barotrauma.UpgradePrice
---@field SourceElement CS.Barotrauma.ContentXElement
---@field SuppressWarnings boolean
---@field TargetItems fun(): CS.Barotrauma.Identifier
---@field UpgradeCategories fun(): CS.Barotrauma.UpgradeCategory
---@field private isOverride boolean
---@field private targetProperties table<string, string[]>
--- Maximum upgrade level without taking submarine tier or class restrictions into account
---@field MaxLevel integer
---@field private MaxLevelsMods CS.Barotrauma.UpgradeMaxLevelMod[]
---@field ResourceCosts fun(): CS.Barotrauma.UpgradeResourceCost
---@field private upgradeCategoryIdentifiers fun(): CS.Barotrauma.Identifier
---@field CrushDepthDefaultUpgradePrc integer
---@field IncreaseWallHealthDefaultMaxLevel integer
---@field Prefabs fun(): CS.Barotrauma.UpgradePrefab
---@field private crushDepthUpgradePrc integer | nil
---@field private increaseWallHealthMaxLevel integer | nil
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.UpgradeModulesFile): CS.Barotrauma.UpgradePrefab
CS.Barotrauma.UpgradePrefab = {}

function CS.Barotrauma.UpgradePrefab.Dispose() end

---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.UpgradePrefab
function CS.Barotrauma.UpgradePrefab.Find(identifier) end

--- Returns the maximum upgrade level for the specified sub, taking tier and class restrictions into account
---@param info CS.Barotrauma.SubmarineInfo
---@return integer
function CS.Barotrauma.UpgradePrefab.GetMaxLevel(info) end

--- Returns the maximum upgrade level for the current sub, taking tier and class restrictions into account
---@return integer
function CS.Barotrauma.UpgradePrefab.GetMaxLevelForCurrentSub() end

---@param character CS.Barotrauma.Character
---@param currentLevel integer
---@return boolean
function CS.Barotrauma.UpgradePrefab.HasResourcesToUpgrade(character, currentLevel) end

---@param info CS.Barotrauma.SubmarineInfo
---@return boolean
function CS.Barotrauma.UpgradePrefab.IsApplicable(info) end

---@param item CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.UpgradePrefab.IsDisallowed(item) end

--- Parse a integer value from a string that is formatted like a percentage increase / decrease.
---@param value string
---@param attribute CS.Barotrauma.Identifier
---@param sourceElement CS.System.Xml.Linq.XElement
---@param suppressWarnings? boolean
---@return integer
function CS.Barotrauma.UpgradePrefab.ParsePercentage(value, attribute, sourceElement, suppressWarnings) end

---@param character CS.Barotrauma.Character
---@param currentLevel integer
---@return boolean
function CS.Barotrauma.UpgradePrefab.TryTakeResources(character, currentLevel) end

---@class CS.Barotrauma.UpgradePrice
---@field BasePrice integer
---@field IncreaseHigh integer
---@field IncreaseLow integer
---@overload fun(prefab: CS.Barotrauma.UpgradePrefab, element: CS.Barotrauma.ContentXElement): CS.Barotrauma.UpgradePrice
CS.Barotrauma.UpgradePrice = {}

---@param prefab CS.Barotrauma.UpgradePrefab
---@param level integer
---@param location CS.Barotrauma.Location
---@param characterList fun(): CS.Barotrauma.Character
---@return integer
function CS.Barotrauma.UpgradePrice.GetBuyPrice(prefab, level, location, characterList) end

---@class CS.Barotrauma.UpgradeResourceCost
---@field Amount integer
---@field TargetLevels CS.Barotrauma.Range<integer>
---@field private targetTags CS.Barotrauma.Identifier[]
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.UpgradeResourceCost
CS.Barotrauma.UpgradeResourceCost = {}

---@param currentLevel integer
---@return boolean
---@overload fun(newLevels: CS.Barotrauma.Range<integer>): boolean
function CS.Barotrauma.UpgradeResourceCost.AppliesForLevel(currentLevel) end

---@param resourceCosts fun(): CS.Barotrauma.UpgradeResourceCost
---@param level integer | nil
---@return CS.Barotrauma.ApplicableResourceCollection[]
function CS.Barotrauma.UpgradeResourceCost.GetApplicableResources(resourceCosts, level) end

---@param resourceCosts fun(): CS.Barotrauma.UpgradeResourceCost
---@param character CS.Barotrauma.Character
---@param currentLevel integer | nil
---@param availableResources fun(): CS.Barotrauma.Item
---@return boolean
function CS.Barotrauma.UpgradeResourceCost.HasResources(resourceCosts, character, currentLevel, availableResources) end

---@param item CS.Barotrauma.Item
---@return boolean
---@overload fun(item: CS.Barotrauma.ItemPrefab): boolean
function CS.Barotrauma.UpgradeResourceCost.MatchesItem(item) end

---@param resourceCosts fun(): CS.Barotrauma.UpgradeResourceCost
---@param character CS.Barotrauma.Character
---@param currentLevel integer | nil
---@return boolean
---@overload fun(resourceCosts: (fun(): CS.Barotrauma.UpgradeResourceCost), character: CS.Barotrauma.Character, currentLevel: (integer | nil)): boolean, fun(): CS.Barotrauma.ItemPrefab
function CS.Barotrauma.UpgradeResourceCost.TryTakeResources(resourceCosts, character, currentLevel) end

---@class CS.Barotrauma.UpperLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field private nestedStr CS.Barotrauma.LocalizedString
---@operator len: integer
---@overload fun(nestedStr: CS.Barotrauma.LocalizedString): CS.Barotrauma.UpperLString
CS.Barotrauma.UpperLString = {}

function CS.Barotrauma.UpperLString.RetrieveValue() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.UpperLString.ToUpper() end

---@enum CS.Barotrauma.VoiceMode
CS.Barotrauma.VoiceMode = {
    Disabled = 0,
    PushToTalk = 1,
    Activity = 2,
}

---@class CS.Barotrauma.VoipServerDecoder
---@field Amplitude number
--- When set to true the server will write VOIP into an audio file for debugging purposes. Useful if you're modifying this part of the code and want to be able to hear what the server "hears"
---@field DebugVoip boolean
---@field private DebugWriteTimer number
---@field private debugStoredSamples integer[][]
---@field private debugWriteTimerBacking number
---@field private decoder CS.Concentus.Structs.OpusDecoder
---@field private lastRetrievedBufferID integer
---@field private ownerClient CS.Barotrauma.Networking.Client
---@field private queue CS.Barotrauma.Networking.VoipQueue
---@field private shouldWriteDebugFile boolean
---@field private DebugWriteTimeout number
---@field private debugVoip boolean
---@overload fun(q: CS.Barotrauma.Networking.VoipQueue, owner: CS.Barotrauma.Networking.Client): CS.Barotrauma.VoipServerDecoder
CS.Barotrauma.VoipServerDecoder = {}

---@private
function CS.Barotrauma.VoipServerDecoder.ClearStoredDebugSamples() end

---@param deltaTime number
function CS.Barotrauma.VoipServerDecoder.DebugUpdate(deltaTime) end

---@private
---@param values integer[]
---@return number
function CS.Barotrauma.VoipServerDecoder.GetAmplitude(values) end

function CS.Barotrauma.VoipServerDecoder.OnNewVoiceReceived() end

---@private
---@param samples fun(): integer[]
---@param filename string
---@param sampleRate integer
---@param channels integer
function CS.Barotrauma.VoipServerDecoder.WriteSamplesToWaveFile(samples, filename, sampleRate, channels) end

---@class CS.Barotrauma.Voting
---@field private rejectedVoteCooldown CS.System.TimeSpan
---@field private rejectedVoteTimes table<CS.Barotrauma.Networking.Client, CS.System.ValueTuple<CS.Barotrauma.Networking.VoteType, CS.System.DateTime>>
---@field ActiveVote CS.Barotrauma.Voting.IVote
---@field private pendingVotes fun(): CS.Barotrauma.Voting.IVote
---@overload fun(): CS.Barotrauma.Voting
CS.Barotrauma.Voting = {}

---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Voting.CanVoteToEndRound(client) end

---@param client CS.Barotrauma.Networking.Client
---@return boolean
function CS.Barotrauma.Voting.CanVoteToStartRound(client) end

---@protected
---@param vote CS.Barotrauma.Voting.IVote
function CS.Barotrauma.Voting.RegisterRejectedVote(vote) end

---@param connectedClients fun(): CS.Barotrauma.Networking.Client
---@param resetKickVotes boolean
function CS.Barotrauma.Voting.ResetVotes(connectedClients, resetKickVotes) end

---@param inc CS.Barotrauma.Networking.IReadMessage
---@param sender CS.Barotrauma.Networking.Client
---@param dosProtection CS.Barotrauma.DoSProtection
function CS.Barotrauma.Voting.ServerRead(inc, sender, dosProtection) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.Voting.ServerWrite(msg) end

---@private
---@param sender CS.Barotrauma.Networking.Client
---@param voteType CS.Barotrauma.Networking.VoteType
---@return boolean
function CS.Barotrauma.Voting.ShouldRejectVote(sender, voteType) end

---@private
---@param vote CS.Barotrauma.Voting.IVote
function CS.Barotrauma.Voting.StartOrEnqueueVote(vote) end

---@private
---@param subInfo CS.Barotrauma.SubmarineInfo
---@param transferItems boolean
---@param voteType CS.Barotrauma.Networking.VoteType
---@param sender CS.Barotrauma.Networking.Client
function CS.Barotrauma.Voting.StartSubmarineVote(subInfo, transferItems, voteType, sender) end

---@param starter CS.Barotrauma.Networking.Client
---@param from CS.Barotrauma.Networking.Client
---@param transferAmount integer
---@param to CS.Barotrauma.Networking.Client
function CS.Barotrauma.Voting.StartTransferVote(starter, from, transferAmount, to) end

---@param passed boolean
function CS.Barotrauma.Voting.StopActiveVote(passed) end

---@param passed boolean
function CS.Barotrauma.Voting.StopMoneyTransferVote(passed) end

---@param passed boolean
function CS.Barotrauma.Voting.StopSubmarineVote(passed) end

---@param deltaTime number
function CS.Barotrauma.Voting.Update(deltaTime) end

---@private
---@generic T
---@param generic0 userdata
---@param voteType CS.Barotrauma.Networking.VoteType
---@param voters fun(): CS.Barotrauma.Networking.Client
---@return fun(): CS.System.Collections.Generic.KeyValuePair<T, integer>
function CS.Barotrauma.Voting.GetVoteCounts(generic0, voteType, voters) end

---@generic T
---@param generic0 userdata
---@param voteType CS.Barotrauma.Networking.VoteType
---@param voters fun(): CS.Barotrauma.Networking.Client
---@return T
---@overload fun(generic0: userdata, voteType: CS.Barotrauma.Networking.VoteType, voters: (fun(): CS.Barotrauma.Networking.Client)): T, integer
function CS.Barotrauma.Voting.HighestVoted(generic0, voteType, voters) end

---@class CS.Barotrauma.Voting.IVote
---@field State CS.Barotrauma.Voting.VoteState
---@field Timer number
---@field VoteStarter CS.Barotrauma.Networking.Client
---@field VoteType CS.Barotrauma.Networking.VoteType
CS.Barotrauma.Voting.IVote = {}

---@param voting CS.Barotrauma.Voting
---@param passed boolean
function CS.Barotrauma.Voting.IVote.Finish(voting, passed) end

---@class CS.Barotrauma.Voting.SubmarineVote
---@field State CS.Barotrauma.Voting.VoteState
---@field Timer number
---@field VoteStarter CS.Barotrauma.Networking.Client
---@field VoteType CS.Barotrauma.Networking.VoteType
---@field Sub CS.Barotrauma.SubmarineInfo
---@field TransferItems boolean
---@overload fun(starter: CS.Barotrauma.Networking.Client, subInfo: CS.Barotrauma.SubmarineInfo, transferItems: boolean, voteType: CS.Barotrauma.Networking.VoteType): CS.Barotrauma.Voting.SubmarineVote
CS.Barotrauma.Voting.SubmarineVote = {}

---@param voting CS.Barotrauma.Voting
---@param passed boolean
function CS.Barotrauma.Voting.SubmarineVote.Finish(voting, passed) end

---@enum CS.Barotrauma.Voting.VoteState
CS.Barotrauma.Voting.VoteState = {
    None = 0,
    Started = 1,
    Running = 2,
    Passed = 3,
    Failed = 4,
}

---@class CS.Barotrauma.WallSection
---@field OrderedToBeIgnored boolean
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field Submarine CS.Barotrauma.Submarine
---@field Wall CS.Barotrauma.Structure
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field WorldRect CS.Microsoft.Xna.Framework.Rectangle
---@field NoPhysicsBody boolean
---@field damage number
---@field gap CS.Barotrauma.Gap
---@field rect CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(rect: CS.Microsoft.Xna.Framework.Rectangle, wall: CS.Barotrauma.Structure, damage?: number): CS.Barotrauma.WallSection
CS.Barotrauma.WallSection = {}

---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.WallSection.IgnoreByAI(character) end

---@enum CS.Barotrauma.WallTargetingMethod
CS.Barotrauma.WallTargetingMethod = {
    Target = 1,
    Heading = 2,
    Steering = 4,
}

---@class CS.Barotrauma.Wallet
--- Note that modifying the balance directly via this property does not trigger syncing the balance in multiplayer. Use Int32) or Int32) if the changes should be synced.
---@field Balance integer
---@field RewardDistribution integer
---@field Owner CS.Barotrauma.Option<CS.Barotrauma.Character>
---@field ShouldForceUpdate boolean
---@field private balance integer
---@field private rewardDistribution integer
---@field private transactions fun(): CS.Barotrauma.WalletChangedData
---@field private AttributeNameBalance string
---@field private AttributeNameRewardDistribution string
---@field Invalid CS.Barotrauma.Wallet
---@field LowerCaseSaveElementName string
---@field private SaveElementName string
---@overload fun(owner: CS.Barotrauma.Option<CS.Barotrauma.Character>): CS.Barotrauma.Wallet
---@overload fun(owner: CS.Barotrauma.Option<CS.Barotrauma.Character>, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Wallet
CS.Barotrauma.Wallet = {}

---@param price integer
---@return boolean
function CS.Barotrauma.Wallet.CanAfford(price) end

---@private
---@param value integer
---@return integer
function CS.Barotrauma.Wallet.ClampBalance(value) end

---@private
---@param value integer
---@return integer
function CS.Barotrauma.Wallet.ClampRewardDistribution(value) end

---@return CS.Barotrauma.WalletInfo
function CS.Barotrauma.Wallet.CreateWalletInfo() end

---@param price integer
function CS.Barotrauma.Wallet.Deduct(price) end

---@param id integer
---@return CS.Barotrauma.NetWalletTransaction
function CS.Barotrauma.Wallet.DequeueAndMergeTransactions(id) end

--- Forces the server to sync the state of the wallet regardless if the balance/reward has changed
function CS.Barotrauma.Wallet.ForceUpdate() end

---@return string
function CS.Barotrauma.Wallet.GetOwnerLogName() end

---@param amount integer
function CS.Barotrauma.Wallet.Give(amount) end

---@return boolean
function CS.Barotrauma.Wallet.HasTransactions() end

---@param price integer
function CS.Barotrauma.Wallet.Refund(price) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Wallet.Save() end

--- Sets how much salary the wallet owner should receive from mission rewards. Bank's salary determines the default salary for new characters.
---@param value integer
function CS.Barotrauma.Wallet.SetRewardDistribution(value) end

---@private
---@param balanceChanged CS.Barotrauma.Option<integer>
---@param rewardChanged CS.Barotrauma.Option<integer>
function CS.Barotrauma.Wallet.SettingsChanged(balanceChanged, rewardChanged) end

---@param price integer
---@return boolean
function CS.Barotrauma.Wallet.TryDeduct(price) end

--- Represents the difference in balance and salary when a wallet gets updated Not really used right now but could be used for notifications when receiving funds similar to how talents do it
---@class CS.Barotrauma.WalletChangedData
---@field BalanceChanged CS.Barotrauma.Option<integer>
---@field RewardDistributionChanged CS.Barotrauma.Option<integer>
---@overload fun(): CS.Barotrauma.WalletChangedData
CS.Barotrauma.WalletChangedData = {}

---@param other CS.Barotrauma.WalletChangedData
---@return CS.Barotrauma.WalletChangedData
function CS.Barotrauma.WalletChangedData.MergeInto(other) end

---@class CS.Barotrauma.WalletChangedEvent
---@field ChangedData CS.Barotrauma.WalletChangedData
---@field Info CS.Barotrauma.WalletInfo
---@field Owner CS.Barotrauma.Option<CS.Barotrauma.Character>
---@field Wallet CS.Barotrauma.Wallet
---@overload fun(wallet: CS.Barotrauma.Wallet, changedData: CS.Barotrauma.WalletChangedData, info: CS.Barotrauma.WalletInfo): CS.Barotrauma.WalletChangedEvent
CS.Barotrauma.WalletChangedEvent = {}

---@class CS.Barotrauma.WalletInfo
---@field Balance integer
---@field RewardDistribution integer
---@overload fun(): CS.Barotrauma.WalletInfo
CS.Barotrauma.WalletInfo = {}

---@class CS.Barotrauma.WayPoint: CS.Barotrauma.MapEntity
---@field AssignedJob CS.Barotrauma.JobPrefab
---@field ConnectedDoor CS.Barotrauma.Items.Components.Door
---@field ConnectedGap CS.Barotrauma.Gap
---@field CurrentHull CS.Barotrauma.Hull
---@field ExitPointSize CS.Microsoft.Xna.Framework.Point
---@field ExitPointWorldRect CS.Microsoft.Xna.Framework.Rectangle
---@field IdCardDesc string
---@field IdCardTags string[]
---@field IsInWater boolean
---@field IsTraversable boolean
---@field Name string
---@field OnLinksChanged fun(obj: CS.Barotrauma.WayPoint)
---@field SpawnType CS.Barotrauma.SpawnType
---@field Tags fun(): CS.Barotrauma.Identifier
---@field BlockingItems fun(): CS.Barotrauma.Item
---@field Cave CS.Barotrauma.Level.Cave
---@field Ladders CS.Barotrauma.Items.Components.Ladder
--- Connections to other waypoints that are currently obstructed (non-traversable)
---@field ObstructedConnections fun(): CS.Barotrauma.WayPoint
---@field Ruin CS.Barotrauma.RuinGeneration.Ruin
---@field Stairs CS.Barotrauma.Structure
---@field Tunnel CS.Barotrauma.Level.Tunnel
---@field private gapId integer
---@field private idCardTags string[]
---@field private ladderId integer
---@field private openGaps fun(): CS.Barotrauma.Gap
---@field protected spawnType CS.Barotrauma.SpawnType
---@field private tags fun(): CS.Barotrauma.Identifier
---@field LadderWaypointInterval number
---@field ShowSpawnPoints boolean
---@field ShowWayPoints boolean
--- How high above the floor the waypoint generator aims to place the waypoints.
---@field WayPointHeightFromFloor number
---@field WayPointList CS.Barotrauma.WayPoint[]
---@overload fun(prefab: CS.Barotrauma.MapEntityPrefab, rectangle: CS.Microsoft.Xna.Framework.Rectangle): CS.Barotrauma.WayPoint
---@overload fun(newRect: CS.Microsoft.Xna.Framework.Rectangle, submarine: CS.Barotrauma.Submarine): CS.Barotrauma.WayPoint
---@overload fun(position: CS.Microsoft.Xna.Framework.Vector2, spawnType: CS.Barotrauma.SpawnType, submarine: CS.Barotrauma.Submarine, gap: CS.Barotrauma.Gap): CS.Barotrauma.WayPoint
---@overload fun(type: CS.Barotrauma.WayPoint.Type, newRect: CS.Microsoft.Xna.Framework.Rectangle, submarine: CS.Barotrauma.Submarine, id?: integer): CS.Barotrauma.WayPoint
CS.Barotrauma.WayPoint = {}

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.WayPoint.Clone() end

---@param wayPoint2 CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.ConnectTo(wayPoint2) end

---@private
---@param dir integer
---@param horizontalSearch boolean
---@param tolerance CS.Microsoft.Xna.Framework.Vector2
---@param ignoredBody CS.FarseerPhysics.Dynamics.Body
---@param ignored fun(): CS.Barotrauma.WayPoint
---@param filter fun(arg: CS.Barotrauma.WayPoint): boolean
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.FindClosest(dir, horizontalSearch, tolerance, ignoredBody, ignored, filter) end

---@private
---@param waypointList fun(): CS.System.ValueTuple<CS.Barotrauma.WayPoint, integer>
---@param tolerance number
---@param ignoredBody CS.FarseerPhysics.Dynamics.Body
---@param ignored fun(): CS.Barotrauma.WayPoint
---@param filter fun(arg: CS.System.ValueTuple<CS.Barotrauma.WayPoint, integer>): boolean
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.FindClosestOutside(waypointList, tolerance, ignoredBody, ignored, filter) end

function CS.Barotrauma.WayPoint.FindHull() end

---@private
---@return CS.Barotrauma.Structure
function CS.Barotrauma.WayPoint.FindStairs() end

---@param submarine CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.WayPoint.GenerateSubWaypoints(submarine) end

---@param spawnType? CS.Barotrauma.SpawnType
---@param assignedJob CS.Barotrauma.JobPrefab
---@param sub CS.Barotrauma.Submarine
---@param useSyncedRand? boolean
---@param spawnPointTag string
---@param ignoreSubmarine? boolean
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.GetRandom(spawnType, assignedJob, sub, useSyncedRand, spawnPointTag, ignoreSubmarine) end

function CS.Barotrauma.WayPoint.InitializeLinks() end

---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.Load(element, submarine, idRemap) end

--- Only called by a Gap when the state changes. So in practice used like an event callback, although technically just a method (It would be cleaner to use an actual event in Gap.cs, but event registering and unregistering might cause an extra hassle)
---@param open boolean
---@param gap CS.Barotrauma.Gap
function CS.Barotrauma.WayPoint.OnGapStateChanged(open, gap) end

function CS.Barotrauma.WayPoint.OnMapLoaded() end

function CS.Barotrauma.WayPoint.Remove() end

---@param wayPoint2 CS.Barotrauma.WayPoint
function CS.Barotrauma.WayPoint.RemoveConnectionTo(wayPoint2) end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.WayPoint.Save(parentElement) end

---@param crew CS.Barotrauma.CharacterInfo[]
---@param submarine CS.Barotrauma.Submarine
---@return CS.Barotrauma.WayPoint[]
function CS.Barotrauma.WayPoint.SelectCrewSpawnPoints(crew, submarine) end

---@param crew CS.Barotrauma.CharacterInfo[]
---@param teamID CS.Barotrauma.CharacterTeamType
---@return CS.Barotrauma.WayPoint[]
function CS.Barotrauma.WayPoint.SelectOutpostSpawnPoints(crew, teamID) end

---@param disabled boolean
function CS.Barotrauma.WayPoint.SetDisabled(disabled) end

function CS.Barotrauma.WayPoint.ShallowRemove() end

---@return string
function CS.Barotrauma.WayPoint.ToString() end

--- Goes through every waypoint and re-checks which hull they are in
function CS.Barotrauma.WayPoint.UpdateHulls() end

---@enum CS.Barotrauma.WayPoint.Type
CS.Barotrauma.WayPoint.Type = {
    WayPoint = 0,
    SpawnPoint = 1,
}

---@class CS.Barotrauma.WearableSprite
---@field AlphaClipOtherWearables boolean
--- Tags or identifiers of items that can hide this one.
---@field CanBeHiddenByItem fun(): CS.Barotrauma.Identifier
---@field CanBeHiddenByOtherWearables boolean
---@field DepthLimb CS.Barotrauma.LimbType
---@field HideLimb boolean
---@field HideOtherWearables boolean
---@field HideWearablesOfType CS.Barotrauma.WearableType[]
---@field IgnoreLimbScale boolean
---@field IgnoreRagdollScale boolean
---@field IgnoreTextureScale boolean
---@field InheritLimbDepth boolean
---@field InheritOrigin boolean
--- Does the wearable inherit all the scalings of the wearer? Also the wearable's own scale is used!
---@field InheritScale boolean
---@field InheritSourceRect boolean
---@field IsActive boolean
--- The sprite is only drawn if these conditions are fulfilled.
---@field IsActiveConditionals CS.Barotrauma.PropertyConditional[]
---@field IsInitialized boolean
---@field LightComponent CS.Barotrauma.Items.Components.LightComponent
---@field LightComponents CS.Barotrauma.Items.Components.LightComponent[]
---@field Limb CS.Barotrauma.LimbType
---@field ObscureOtherWearables CS.Barotrauma.WearableSprite.ObscuringMode
--- None = Any/Not Defined -> no effect. Changing the gender forces re-initialization, because the textures can be different for male and female characters.
---@field Picker CS.Barotrauma.Character
---@field RelativeDepth number
---@field Rotation number
---@field Scale number
---@field SheetIndex CS.Microsoft.Xna.Framework.Point | nil
---@field Sound string
---@field SourceElement CS.Barotrauma.ContentXElement
---@field Sprite CS.Barotrauma.Sprite
---@field SpritePath string
---@field Type CS.Barotrauma.WearableType
---@field UnassignedSpritePath CS.Barotrauma.ContentPath
---@field Variant integer
---@field WearableComponent CS.Barotrauma.Items.Components.Wearable
---@field private _lightComponents CS.Barotrauma.Items.Components.LightComponent[]
---@field private _picker CS.Barotrauma.Character
---@field private _sprite CS.Barotrauma.Sprite
---@field private _wearableComponent CS.Barotrauma.Items.Components.Wearable
---@overload fun(subElement: CS.Barotrauma.ContentXElement, type: CS.Barotrauma.WearableType): CS.Barotrauma.WearableSprite
---@overload fun(subElement: CS.Barotrauma.ContentXElement, wearable: CS.Barotrauma.Items.Components.Wearable, variant?: integer): CS.Barotrauma.WearableSprite
CS.Barotrauma.WearableSprite = {}

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.WearableSprite.Equip(limb) end

---@param picker CS.Barotrauma.Character
function CS.Barotrauma.WearableSprite.Init(picker) end

---@param parseSpritePath boolean
function CS.Barotrauma.WearableSprite.ParsePath(parseSpritePath) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.WearableSprite.ParseSpritePath(element) end

function CS.Barotrauma.WearableSprite.Remove() end

---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.WearableSprite.Unequip(limb) end

function CS.Barotrauma.WearableSprite.UpdateIsActive() end

---@enum CS.Barotrauma.WearableSprite.ObscuringMode
CS.Barotrauma.WearableSprite.ObscuringMode = {
    None = 0,
    Hide = 1,
    AlphaClip = 2,
}

---@enum CS.Barotrauma.WearableType
CS.Barotrauma.WearableType = {
    Item = 0,
    Hair = 1,
    Beard = 2,
    Moustache = 3,
    FaceAttachment = 4,
    Husk = 5,
    Herpes = 6,
}

---@enum CS.Barotrauma.WindowMode
CS.Barotrauma.WindowMode = {
    Windowed = 0,
    Fullscreen = 1,
    BorderlessWindowed = 2,
}

---@enum CS.Barotrauma.WorldHostilityOption
CS.Barotrauma.WorldHostilityOption = {
    Low = 0,
    Medium = 1,
    High = 2,
    Hellish = 3,
}

---@class CS.Barotrauma.WreckAI: CS.Barotrauma.SubmarineTurretAI
---@field Config CS.Barotrauma.WreckAIConfig
---@field IsAlive boolean
---@field private IsClient boolean
---@field private MaxCellCount integer
---@field private MaxCellsInside integer
---@field private MaxCellsOutside integer
---@field private MaxCellsPerRoom integer
---@field private MinCellsInside integer
---@field private MinCellsOutside integer
---@field private MinCellsPerBrainRoom integer
---@field private MinWaterLevel number
---@field private brain CS.Barotrauma.Item
---@field private cellSpawnTimer number
---@field private destroyedOrgans CS.Barotrauma.Item[]
---@field private hulls CS.Barotrauma.Hull[]
---@field private initialCellsSpawned boolean
---@field private jammedDoors CS.Barotrauma.Items.Components.Door[]
---@field private populatedHulls CS.Barotrauma.Hull[]
---@field private protectiveCells CS.Barotrauma.Character[]
---@field private spawnOrgans CS.Barotrauma.Item[]
---@field private thalamusItems CS.Barotrauma.Item[]
---@field private thalamusStructures CS.Barotrauma.Structure[]
---@field private wayPoints CS.Barotrauma.WayPoint[]
---@overload fun(wreck: CS.Barotrauma.Submarine): CS.Barotrauma.WreckAI
CS.Barotrauma.WreckAI = {}

---@private
---@param minValue integer
---@param maxValue integer
---@return integer
function CS.Barotrauma.WreckAI.CalculateCellCount(minValue, maxValue) end

---@param wreck CS.Barotrauma.Submarine
---@return CS.Barotrauma.WreckAI
function CS.Barotrauma.WreckAI.Create(wreck) end

---@private
function CS.Barotrauma.WreckAI.GetConfig() end

---@param wreck CS.Barotrauma.Submarine
---@param wreckAI CS.Barotrauma.WreckAIConfig
---@param minSize CS.Microsoft.Xna.Framework.Point
---@param thalamusItems fun(): CS.Barotrauma.Item
---@return CS.System.ValueTuple<CS.Barotrauma.Hull, number>[]
function CS.Barotrauma.WreckAI.GetPotentialBrainRooms(wreck, wreckAI, minSize, thalamusItems) end

---@private
---@return number
function CS.Barotrauma.WreckAI.GetSpawnTime() end

---@private
---@param wreck CS.Barotrauma.Submarine
---@param tag CS.Barotrauma.Identifier
---@return fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.WreckAI.GetThalamusEntities(wreck, tag) end

---@private
---@param targetPos CS.Microsoft.Xna.Framework.Vector2
---@param minDist number
---@return boolean
function CS.Barotrauma.WreckAI.IsCloseEnough(targetPos, minDist) end

---@private
---@param entityPrefab CS.Barotrauma.MapEntityPrefab
---@return boolean
---@overload fun(entityPrefab: CS.Barotrauma.MapEntityPrefab, tag: CS.Barotrauma.Identifier): boolean
function CS.Barotrauma.WreckAI.IsThalamus(entityPrefab) end

function CS.Barotrauma.WreckAI.Kill() end

---@protected
function CS.Barotrauma.WreckAI.LoadAllTurrets() end

---@private
---@param character CS.Barotrauma.Character
---@param causeOfDeath CS.Barotrauma.CauseOfDeath
function CS.Barotrauma.WreckAI.OnCellDeath(character, causeOfDeath) end

function CS.Barotrauma.WreckAI.Remove() end

---@param wreck CS.Barotrauma.Submarine
function CS.Barotrauma.WreckAI.RemoveThalamusItems(wreck) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param client CS.Barotrauma.Networking.Client
---@param extraData CS.Barotrauma.Networking.NetEntityEvent.IData
function CS.Barotrauma.WreckAI.ServerEventWrite(msg, client, extraData) end

---@private
function CS.Barotrauma.WreckAI.SpawnInitialCells() end

---@private
---@param targetEntity CS.Barotrauma.ISpatialEntity
---@return boolean
---@return CS.Barotrauma.Character
function CS.Barotrauma.WreckAI.TrySpawnCell(targetEntity) end

---@param deltaTime number
function CS.Barotrauma.WreckAI.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.WreckAI.UpdateReinforcements(deltaTime) end

---@class CS.Barotrauma.WreckAIConfig: CS.Barotrauma.PrefabWithUintIdentifier
---@field AgentSpawnCountDifficultyMultiplier number
---@field AgentSpawnDelay number
---@field AgentSpawnDelayDifficultyMultiplier number
---@field AgentSpawnDelayRandomFactor number
---@field Brain string
---@field BrainRoomBackground string
---@field BrainRoomHorizontalWall string
---@field BrainRoomVerticalWall string
---@field DeadEntityColorFadeOutTime number
---@field DeadEntityColorMultiplier number
---@field DefensiveAgent CS.Barotrauma.Identifier
---@field Entity CS.Barotrauma.Identifier
---@field KillAgentsWhenEntityDies boolean
---@field MaxAgentCount integer
---@field MaxAgentsInside integer
---@field MaxAgentsOutside integer
---@field MaxAgentsPerRoom integer
---@field MinAgentsInside integer
---@field MinAgentsOutside integer
---@field MinAgentsPerBrainRoom integer
---@field MinWaterLevel number
---@field Name string
---@field OffensiveAgent string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Spawner CS.Barotrauma.Identifier
---@field ForbiddenAmmunition CS.Barotrauma.Identifier[]
---@field Prefabs fun(): CS.Barotrauma.WreckAIConfig
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.WreckAIConfigFile): CS.Barotrauma.WreckAIConfig
CS.Barotrauma.WreckAIConfig = {}

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.WreckAIConfig.DetermineIdentifier(element) end

function CS.Barotrauma.WreckAIConfig.Dispose() end

---@return CS.Barotrauma.WreckAIConfig
function CS.Barotrauma.WreckAIConfig.GetRandom() end

---@class CS.Barotrauma.WreckAIConfigFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.WreckAIConfig>
---@field protected Prefabs fun(): CS.Barotrauma.WreckAIConfig
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.WreckAIConfigFile
CS.Barotrauma.WreckAIConfigFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.WreckAIConfig
function CS.Barotrauma.WreckAIConfigFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.WreckAIConfigFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.WreckAIConfigFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.WreckFile: CS.Barotrauma.BaseSubFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.WreckFile
CS.Barotrauma.WreckFile = {}

---@class CS.Barotrauma.WreckInfo: CS.Barotrauma.ExtraSubmarineInfo
---@field WreckContainsThalamus CS.Barotrauma.WreckInfo.HasThalamus
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.WreckInfo
---@overload fun(original: CS.Barotrauma.WreckInfo): CS.Barotrauma.WreckInfo
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.WreckInfo
CS.Barotrauma.WreckInfo = {}

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.WreckInfo.TryDetermineThalamusIfUnknown(element) end

---@enum CS.Barotrauma.WreckInfo.HasThalamus
CS.Barotrauma.WreckInfo.HasThalamus = {
    Unknown = 0,
    Yes = 1,
    No = 2,
}

---@class CS.Barotrauma.WriteOnlyBitField
---@field private Buffer integer[]
---@field private disposed boolean
---@field private index integer
---@field private AmountOfBoolsInByte integer
---@overload fun(): CS.Barotrauma.WriteOnlyBitField
CS.Barotrauma.WriteOnlyBitField = {}

function CS.Barotrauma.WriteOnlyBitField.Dispose() end

---@private
function CS.Barotrauma.WriteOnlyBitField.ThrowIfDisposed() end

---@param b boolean
function CS.Barotrauma.WriteOnlyBitField.WriteBoolean(b) end

---@param value number
---@param min number
---@param max number
---@param numberOfBits integer
function CS.Barotrauma.WriteOnlyBitField.WriteFloat(value, min, max, numberOfBits) end

---@param value integer
---@param min integer
---@param max integer
function CS.Barotrauma.WriteOnlyBitField.WriteInteger(value, min, max) end

---@param msg CS.Barotrauma.Networking.IWriteMessage
function CS.Barotrauma.WriteOnlyBitField.WriteToMessage(msg) end

---@class CS.Barotrauma.XMLExtensions
---@field private Converters table<CS.System.Type, fun(arg1: string, arg2: any): any>
---@field ReaderSettings CS.System.Xml.XmlReaderSettings
---@field private monoGameColors table<CS.Barotrauma.Identifier, CS.Microsoft.Xna.Framework.Color>
CS.Barotrauma.XMLExtensions = {}

---@deprecated
---@param color CS.Microsoft.Xna.Framework.Color
---@return string
function CS.Barotrauma.XMLExtensions.ColorToString(color) end

---@param element CS.System.Xml.Linq.XElement
---@param other CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.XMLExtensions.ComesAfter(element, other) end

---@param stream CS.System.IO.Stream
---@param baseUri? string
---@return CS.System.Xml.XmlReader
function CS.Barotrauma.XMLExtensions.CreateReader(stream, baseUri) end

--- Check if the given value equals to the default value of the property. Takes into account that certain default values (e.g. Vectors and other values that aren't compile-time constants) are defined as strings.
---@param defaultValue any
---@param value any
---@return boolean
function CS.Barotrauma.XMLExtensions.DefaultValueEquals(defaultValue, value) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@return boolean
function CS.Barotrauma.XMLExtensions.DoesAttributeReferenceFileNameAlone(element, name) end

---@param el CS.System.Xml.Linq.XElement
---@return string
function CS.Barotrauma.XMLExtensions.ElementInnerText(el) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.FirstElement(element) end

--- Returns all child elements, including grandchildren, that match the name using the provided comparison method.
---@param container CS.System.Xml.Linq.XContainer
---@param ... string
---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(container: CS.System.Xml.Linq.XContainer, name: string, comparisonMethod?: CS.System.StringComparison): fun(): CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.GetAllChildElements(container, ...) end

---@param element CS.System.Xml.Linq.XElement
---@param name CS.Barotrauma.Identifier
---@return CS.System.Xml.Linq.XAttribute
---@overload fun(element: CS.System.Xml.Linq.XElement, predicate: (fun(arg: CS.System.Xml.Linq.XAttribute): boolean)): CS.System.Xml.Linq.XAttribute
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, comparisonMethod?: CS.System.StringComparison): CS.System.Xml.Linq.XAttribute
function CS.Barotrauma.XMLExtensions.GetAttribute(element, name) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue boolean
---@return boolean
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: boolean): boolean
function CS.Barotrauma.XMLExtensions.GetAttributeBool(attribute, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@return CS.Microsoft.Xna.Framework.Color | nil
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: CS.Microsoft.Xna.Framework.Color): CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.XMLExtensions.GetAttributeColor(element, name) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Color[]
---@return CS.Microsoft.Xna.Framework.Color[]
function CS.Barotrauma.XMLExtensions.GetAttributeColorArray(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param contentPackage CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.ContentPath
function CS.Barotrauma.XMLExtensions.GetAttributeContentPath(element, name, contentPackage) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@return CS.Barotrauma.Option<CS.Barotrauma.SerializableDateTime>
function CS.Barotrauma.XMLExtensions.GetAttributeDateTime(element, name) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue number
---@return number
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: number): number
function CS.Barotrauma.XMLExtensions.GetAttributeDouble(attribute, defaultValue) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue number
---@return number
---@overload fun(element: CS.System.Xml.Linq.XElement, defaultValue: number, ...: string): number
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: number): number
function CS.Barotrauma.XMLExtensions.GetAttributeFloat(attribute, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue number[]
---@return number[]
function CS.Barotrauma.XMLExtensions.GetAttributeFloatArray(element, name, defaultValue) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@return CS.Barotrauma.Either<CS.Barotrauma.Identifier, number>
function CS.Barotrauma.XMLExtensions.GetAttributeFloatOrIdentifier(attribute) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue string
---@return CS.Barotrauma.Identifier
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: CS.Barotrauma.Identifier): CS.Barotrauma.Identifier
function CS.Barotrauma.XMLExtensions.GetAttributeIdentifier(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param defaultValue CS.Barotrauma.Identifier[]
---@param ... string
---@return CS.Barotrauma.Identifier[]
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: CS.Barotrauma.Identifier[], trim?: boolean): CS.Barotrauma.Identifier[]
function CS.Barotrauma.XMLExtensions.GetAttributeIdentifierArray(element, defaultValue, ...) end

---@param element CS.System.Xml.Linq.XElement
---@param key string
---@param defaultValue fun(): CS.Barotrauma.Identifier
---@param trim? boolean
---@return fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.XMLExtensions.GetAttributeIdentifierImmutableHashSet(element, key, defaultValue, trim) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue integer
---@return integer
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: integer): integer
function CS.Barotrauma.XMLExtensions.GetAttributeInt(attribute, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer[]
---@return integer[]
function CS.Barotrauma.XMLExtensions.GetAttributeIntArray(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param attributeName string
---@return number | nil
function CS.Barotrauma.XMLExtensions.GetAttributeNullableFloat(element, attributeName) end

---@param element CS.System.Xml.Linq.XElement
---@param attributeName string
---@return integer | nil
function CS.Barotrauma.XMLExtensions.GetAttributeNullableInt(element, attributeName) end

---@param attribute CS.System.Xml.Linq.XAttribute
---@return any
function CS.Barotrauma.XMLExtensions.GetAttributeObject(attribute) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Point
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.XMLExtensions.GetAttributePoint(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Barotrauma.Range<integer>
---@return CS.Barotrauma.Range<integer>
function CS.Barotrauma.XMLExtensions.GetAttributeRange(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.XMLExtensions.GetAttributeRect(element, name, defaultValue) end

---@private
---@param attribute CS.System.Xml.Linq.XAttribute
---@param defaultValue string
---@return string
---@overload fun(element: CS.System.Xml.Linq.XElement, name: string, defaultValue: string): string
function CS.Barotrauma.XMLExtensions.GetAttributeString(attribute, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue string[]
---@param trim? boolean
---@param convertToLowerInvariant? boolean
---@return string[]
function CS.Barotrauma.XMLExtensions.GetAttributeStringArray(element, name, defaultValue, trim, convertToLowerInvariant) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue string
---@return string
function CS.Barotrauma.XMLExtensions.GetAttributeStringUnrestricted(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer
---@return integer
function CS.Barotrauma.XMLExtensions.GetAttributeUInt(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer
---@return integer
function CS.Barotrauma.XMLExtensions.GetAttributeUInt16(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue string
---@return string
function CS.Barotrauma.XMLExtensions.GetAttributeUInt64(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer[]
---@return integer[]
function CS.Barotrauma.XMLExtensions.GetAttributeUIntArray(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue integer[]
---@return integer[]
function CS.Barotrauma.XMLExtensions.GetAttributeUshortArray(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.XMLExtensions.GetAttributeVector2(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Vector3
---@return CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.XMLExtensions.GetAttributeVector3(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.Microsoft.Xna.Framework.Vector4
---@return CS.Microsoft.Xna.Framework.Vector4
function CS.Barotrauma.XMLExtensions.GetAttributeVector4(element, name, defaultValue) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.System.Version
---@return CS.System.Version
function CS.Barotrauma.XMLExtensions.GetAttributeVersion(element, name, defaultValue) end

--- Returns the first child element that matches the name using the provided comparison method.
---@param container CS.System.Xml.Linq.XContainer
---@param name string
---@param comparisonMethod? CS.System.StringComparison
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.GetChildElement(container, name, comparisonMethod) end

--- Returns all child elements that match the name using the provided comparison method.
---@param container CS.System.Xml.Linq.XContainer
---@param ... string
---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(container: CS.System.Xml.Linq.XContainer, name: string, comparisonMethod?: CS.System.StringComparison): fun(): CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.GetChildElements(container, ...) end

--- Get the root element of the document, or the first child element of the root if it's an override element. Or in other words, the "rootmost element that actually contains some content".
---@param doc CS.System.Xml.Linq.XDocument
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.XMLExtensions.GetRootExcludingOverride(doc) end

---@param element CS.System.Xml.Linq.XElement
---@return boolean
function CS.Barotrauma.XMLExtensions.IsOverride(element) end

---@private
---@param attribute CS.System.Xml.Linq.XAttribute
---@param element CS.System.Xml.Linq.XElement
---@param e CS.System.Exception
function CS.Barotrauma.XMLExtensions.LogAttributeError(attribute, element, e) end

---@param elem CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
---@overload fun(attr: CS.System.Xml.Linq.XAttribute): CS.Barotrauma.Identifier
function CS.Barotrauma.XMLExtensions.NameAsIdentifier(elem) end

---@param stringColor string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.XMLExtensions.ParseColor(stringColor, errorMessages) end

---@param element CS.System.Xml.Linq.XObject
---@return string
function CS.Barotrauma.XMLExtensions.ParseContentPathFromUri(element) end

---@param stringArray string[]
---@return number[]
function CS.Barotrauma.XMLExtensions.ParseFloatArray(stringArray) end

---@param stringPoint string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Point
function CS.Barotrauma.XMLExtensions.ParsePoint(stringPoint, errorMessages) end

---@param rangeString string
---@return CS.Barotrauma.Range<integer>
function CS.Barotrauma.XMLExtensions.ParseRange(rangeString) end

---@param stringRect string
---@param requireSize boolean
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.XMLExtensions.ParseRect(stringRect, requireSize, errorMessages) end

---@param value string
---@return any
function CS.Barotrauma.XMLExtensions.ParseToObject(value) end

---@param stringVector2 string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.XMLExtensions.ParseVector2(stringVector2, errorMessages) end

---@param stringVector3 string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.XMLExtensions.ParseVector3(stringVector3, errorMessages) end

---@param stringVector4 string
---@param errorMessages? boolean
---@return CS.Microsoft.Xna.Framework.Vector4
function CS.Barotrauma.XMLExtensions.ParseVector4(stringVector4, errorMessages) end

---@param point CS.Microsoft.Xna.Framework.Point
---@return string
function CS.Barotrauma.XMLExtensions.PointToString(point) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@return string
function CS.Barotrauma.XMLExtensions.RectToString(rect) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param value any
function CS.Barotrauma.XMLExtensions.SetAttribute(element, name, value) end

--- Strips characters that are illegal in XML 1.0 from a string so it can be safely written to an XML attribute or element. Without this, an out-of-range control character (e.g. a client-supplied value containing 0x00–0x08/0x0B/0x0C/0x0E–0x1F, or a lone/broken surrogate) makes the XML writer throw ArgumentException when the document is saved, which aborts (and can crash) the save. Only characters XML forbids are removed; every XML-permitted Unicode character is preserved, including CJK, Cyrillic and emoji / other supplementary-plane characters (valid surrogate pairs are kept intact).
---@param str string
---@return string
---@overload fun(document: CS.System.Xml.Linq.XDocument)
---@overload fun(element: CS.System.Xml.Linq.XElement)
function CS.Barotrauma.XMLExtensions.StripInvalidCharacters(str) end

---@param color CS.Microsoft.Xna.Framework.Color
---@return string
function CS.Barotrauma.XMLExtensions.ToStringHex(color) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@return boolean
---@return integer
function CS.Barotrauma.XMLExtensions.TryGetAttributeInt(element, name) end

---@param stream CS.System.IO.Stream
---@return CS.System.Xml.Linq.XDocument
---@overload fun(path: CS.Barotrauma.ContentPath): CS.System.Xml.Linq.XDocument
---@overload fun(filePath: string): CS.System.Xml.Linq.XDocument
---@overload fun(filePath: string): CS.System.Xml.Linq.XDocument, CS.System.Exception
function CS.Barotrauma.XMLExtensions.TryLoadXml(stream) end

---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param value any
---@param comparisonMethod? CS.System.StringComparison
---@return boolean
function CS.Barotrauma.XMLExtensions.TrySetAttributeValue(element, name, value, comparisonMethod) end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.XMLExtensions.VariantOf(element) end

---@param vector CS.Microsoft.Xna.Framework.Vector2
---@return string
function CS.Barotrauma.XMLExtensions.Vector2ToString(vector) end

---@param vector CS.Microsoft.Xna.Framework.Vector3
---@param format? string
---@return string
function CS.Barotrauma.XMLExtensions.Vector3ToString(vector, format) end

---@param vector CS.Microsoft.Xna.Framework.Vector4
---@param format? string
---@return string
function CS.Barotrauma.XMLExtensions.Vector4ToString(vector, format) end

---@generic T
---@param generic0 userdata
---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue T
---@return T
function CS.Barotrauma.XMLExtensions.GetAttributeEnum(generic0, element, name, defaultValue) end

---@generic T
---@param generic0 userdata
---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue T[]
---@return T[]
function CS.Barotrauma.XMLExtensions.GetAttributeEnumArray(generic0, element, name, defaultValue) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.System.ValueTuple<T1, T2>
---@return CS.System.ValueTuple<T1, T2>
function CS.Barotrauma.XMLExtensions.GetAttributeTuple(generic0, generic1, element, name, defaultValue) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param element CS.System.Xml.Linq.XElement
---@param name string
---@param defaultValue CS.System.ValueTuple<T1, T2>[]
---@return CS.System.ValueTuple<T1, T2>[]
function CS.Barotrauma.XMLExtensions.GetAttributeTupleArray(generic0, generic1, element, name, defaultValue) end

---@generic T
---@param generic0 userdata
---@param value string
---@param defaultValue T
---@param attribute CS.System.Xml.Linq.XAttribute
---@return T
function CS.Barotrauma.XMLExtensions.ParseEnumValue(generic0, value, defaultValue, attribute) end

---@generic T1
---@generic T2
---@param generic0 userdata
---@param generic1 userdata
---@param strValue string
---@param defaultValue CS.System.ValueTuple<T1, T2>
---@return CS.System.ValueTuple<T1, T2>
function CS.Barotrauma.XMLExtensions.ParseTuple(generic0, generic1, strValue, defaultValue) end
