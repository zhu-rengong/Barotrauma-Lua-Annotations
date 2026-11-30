---@meta
--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.PerkBehaviors

---@class Barotrauma.PerkBehaviors.GiveTalentPointPerk: Barotrauma.PerkBehaviors.PerkBase, Barotrauma.ISerializableEntity
---@field Amount System.Int32
---@overload fun(element: Barotrauma.ContentXElement, prefab: Barotrauma.DisembarkPerkPrefab): Barotrauma.PerkBehaviors.GiveTalentPointPerk
CS.Barotrauma.PerkBehaviors.GiveTalentPointPerk = {}

---@param teamCharacters System.Collections.Generic.IReadOnlyCollection<Barotrauma.Character>
---@param teamSubmarine Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.GiveTalentPointPerk.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@param element Barotrauma.ContentXElement
---@param prefab Barotrauma.DisembarkPerkPrefab
---@return Barotrauma.PerkBehaviors.GiveTalentPointPerk
function CS.Barotrauma.PerkBehaviors.GiveTalentPointPerk.__new(element, prefab) end

---@enum Barotrauma.PerkBehaviors.PerkSimulation
CS.Barotrauma.PerkBehaviors.PerkSimulation = {
    ServerOnly = 0,
    ServerAndClients = 1,
}

---@class Barotrauma.PerkBehaviors.PerkBase: System.Object, Barotrauma.ISerializableEntity
---@field Name System.String
---@field SerializableProperties System.Collections.Generic.Dictionary<Barotrauma.Identifier, Barotrauma.SerializableProperty>
---@field Simulation Barotrauma.PerkBehaviors.PerkSimulation
---@field AppliesToSpawnLocation System.Boolean
---@field Prefab Barotrauma.DisembarkPerkPrefab
CS.Barotrauma.PerkBehaviors.PerkBase = {}

---@nodiscard
---@param submarine Barotrauma.SubmarineInfo
---@return System.Boolean
function CS.Barotrauma.PerkBehaviors.PerkBase.CanApply(submarine) end

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.PerkBehaviors.PerkBase.CanApplyWithoutSubmarine() end

---@param teamCharacters System.Collections.Generic.IReadOnlyCollection<Barotrauma.Character>
---@param teamSubmarine Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.PerkBase.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@nodiscard
---@param element Barotrauma.ContentXElement
---@param prefab Barotrauma.DisembarkPerkPrefab
---@return System.Boolean
---@return Barotrauma.PerkBehaviors.PerkBase # perk
function CS.Barotrauma.PerkBehaviors.PerkBase.TryLoadFromXml(element, prefab) end

---@class Barotrauma.PerkBehaviors.SpawnItemPerk: Barotrauma.PerkBehaviors.PerkBase, Barotrauma.ISerializableEntity
---@field Simulation Barotrauma.PerkBehaviors.PerkSimulation
---@field AppliesToSpawnLocation System.Boolean
---@field Identifier Barotrauma.Identifier
---@field Tag Barotrauma.Identifier
---@field MinAmount System.Int32
---@field PerPlayer System.Single
---@field PriorityContainerTag Barotrauma.Identifier
---@overload fun(element: Barotrauma.ContentXElement, prefab: Barotrauma.DisembarkPerkPrefab): Barotrauma.PerkBehaviors.SpawnItemPerk
CS.Barotrauma.PerkBehaviors.SpawnItemPerk = {}

---@param teamCharacters System.Collections.Generic.IReadOnlyCollection<Barotrauma.Character>
---@param teamSubmarine Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@nodiscard
---@param prefab Barotrauma.ItemPrefab
---@param amount System.Int32
---@param submarine Barotrauma.Submarine
---@param priorityContainerTag Barotrauma.Identifier
---@param fallbackContainerTag Barotrauma.Identifier
---@param spawnInCrates System.Boolean
---@param showCargoIcon System.Boolean
---@return System.Collections.Immutable.ImmutableArray<Barotrauma.Item>
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SpawnItem(prefab, amount, submarine, priorityContainerTag, fallbackContainerTag, spawnInCrates, showCargoIcon) end

---@private
---@nodiscard
---@param prefab Barotrauma.ItemPrefab
---@param submarine Barotrauma.Submarine
---@param priorityContainerTag Barotrauma.Identifier
---@param fallbackContainerTag Barotrauma.Identifier
---@return Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.FindSuitableContainers(prefab, submarine, priorityContainerTag, fallbackContainerTag) end

---@private
---@nodiscard
---@param prefab Barotrauma.ItemPrefab
---@param submarine Barotrauma.Submarine
---@param amount System.Int32
---@param showCargoIcon System.Boolean
---@return System.Collections.Generic.IEnumerable<Barotrauma.Item>
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SpawnItemInCrate(prefab, submarine, amount, showCargoIcon) end

---@private
---@nodiscard
---@param prefab Barotrauma.ItemPrefab
---@param amount System.Int32
---@param containers Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers
---@param submarine Barotrauma.Submarine
---@param spawnInCrates System.Boolean
---@param showCargoIcon System.Boolean
---@return System.Collections.Generic.IEnumerable<Barotrauma.Item>
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SpawnInContainer(prefab, amount, containers, submarine, spawnInCrates, showCargoIcon) end

---@param element Barotrauma.ContentXElement
---@param prefab Barotrauma.DisembarkPerkPrefab
---@return Barotrauma.PerkBehaviors.SpawnItemPerk
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.__new(element, prefab) end

---@class Barotrauma.PerkBehaviors.SubItemSwapPerk: Barotrauma.PerkBehaviors.PerkBase, Barotrauma.ISerializableEntity
---@field TargetItem Barotrauma.Identifier
---@field ReplacementItem Barotrauma.Identifier
---@field Simulation Barotrauma.PerkBehaviors.PerkSimulation
---@overload fun(element: Barotrauma.ContentXElement, prefab: Barotrauma.DisembarkPerkPrefab): Barotrauma.PerkBehaviors.SubItemSwapPerk
CS.Barotrauma.PerkBehaviors.SubItemSwapPerk = {}

---@nodiscard
---@param submarine Barotrauma.SubmarineInfo
---@return System.Boolean
function CS.Barotrauma.PerkBehaviors.SubItemSwapPerk.CanApply(submarine) end

---@param teamCharacters System.Collections.Generic.IReadOnlyCollection<Barotrauma.Character>
---@param teamSubmarine Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.SubItemSwapPerk.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@param element Barotrauma.ContentXElement
---@param prefab Barotrauma.DisembarkPerkPrefab
---@return Barotrauma.PerkBehaviors.SubItemSwapPerk
function CS.Barotrauma.PerkBehaviors.SubItemSwapPerk.__new(element, prefab) end

---@class Barotrauma.PerkBehaviors.UpgradeSubmarinePerk: Barotrauma.PerkBehaviors.PerkBase, Barotrauma.ISerializableEntity
---@field UpgradeIdentifier Barotrauma.Identifier
---@field CategoryIdentifier Barotrauma.Identifier
---@field Level System.Int32
---@field Simulation Barotrauma.PerkBehaviors.PerkSimulation
---@overload fun(element: Barotrauma.ContentXElement, prefab: Barotrauma.DisembarkPerkPrefab): Barotrauma.PerkBehaviors.UpgradeSubmarinePerk
CS.Barotrauma.PerkBehaviors.UpgradeSubmarinePerk = {}

---@param teamCharacters System.Collections.Generic.IReadOnlyCollection<Barotrauma.Character>
---@param teamSubmarine Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.UpgradeSubmarinePerk.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@param element Barotrauma.ContentXElement
---@param prefab Barotrauma.DisembarkPerkPrefab
---@return Barotrauma.PerkBehaviors.UpgradeSubmarinePerk
function CS.Barotrauma.PerkBehaviors.UpgradeSubmarinePerk.__new(element, prefab) end

---@class Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers: System.ValueType
---@field PriorityContainers System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>
---@field PreferredContainers System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>
---@field SecondaryContainers System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>
---@field FallbackContainers System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>
---@overload fun(PriorityContainers: System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>, PreferredContainers: System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>, SecondaryContainers: System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>, FallbackContainers: System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>): Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers
CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers = {}

---@nodiscard
---@return System.Boolean
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers.Any() end

---@param PriorityContainers System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>
---@param PreferredContainers System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>
---@param SecondaryContainers System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>
---@param FallbackContainers System.Collections.Generic.ICollection<Barotrauma.Items.Components.ItemContainer>
---@return Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers.__new(PriorityContainers, PreferredContainers, SecondaryContainers, FallbackContainers) end
