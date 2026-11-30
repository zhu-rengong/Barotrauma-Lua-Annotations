---@meta

--- Auto-generated from DedicatedServer
--- Namespace: Barotrauma.PerkBehaviors

---@class CS.Barotrauma.PerkBehaviors.GiveTalentPointPerk: CS.Barotrauma.PerkBehaviors.PerkBase
---@field Amount integer
---@overload fun(element: CS.Barotrauma.ContentXElement, prefab: CS.Barotrauma.DisembarkPerkPrefab): CS.Barotrauma.PerkBehaviors.GiveTalentPointPerk
CS.Barotrauma.PerkBehaviors.GiveTalentPointPerk = {}

---@param teamCharacters fun(): CS.Barotrauma.Character
---@param teamSubmarine CS.Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.GiveTalentPointPerk.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@class CS.Barotrauma.PerkBehaviors.PerkBase
--- Should the perk be applied to the place the team spawns in (e.g. the outpost in outpost combat missions) instead of the team's submarine? Makes sense for perks that give the crew something (like spawning items), but not for perks that modify the submarine (like item swaps or upgrades).
---@field AppliesToSpawnLocation boolean
---@field Name string
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field Simulation CS.Barotrauma.PerkBehaviors.PerkSimulation
---@field Prefab CS.Barotrauma.DisembarkPerkPrefab
CS.Barotrauma.PerkBehaviors.PerkBase = {}

---@param teamCharacters fun(): CS.Barotrauma.Character
---@param teamSubmarine CS.Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.PerkBase.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@param submarine CS.Barotrauma.SubmarineInfo
---@return boolean
function CS.Barotrauma.PerkBehaviors.PerkBase.CanApply(submarine) end

--- You might notice that this function is not virtual. It was at first, but there was a misunderstanding in design, so I turned it into a kill switch for all perks for now. If we ever want to add perks that do work when a submarine is present, this function can be made virtual again and set to true in the appropriate perks.
---@return boolean
function CS.Barotrauma.PerkBehaviors.PerkBase.CanApplyWithoutSubmarine() end

---@param element CS.Barotrauma.ContentXElement
---@param prefab CS.Barotrauma.DisembarkPerkPrefab
---@return boolean
---@return CS.Barotrauma.PerkBehaviors.PerkBase
function CS.Barotrauma.PerkBehaviors.PerkBase.TryLoadFromXml(element, prefab) end

---@enum CS.Barotrauma.PerkBehaviors.PerkSimulation
CS.Barotrauma.PerkBehaviors.PerkSimulation = {
    ServerOnly = 0,
    ServerAndClients = 1,
}

---@class CS.Barotrauma.PerkBehaviors.SpawnItemPerk: CS.Barotrauma.PerkBehaviors.PerkBase
--- Spawn the items where the crew spawns, so e.g. in outpost combat missions they're in the outpost instead of the (possibly far away) sub.
---@field AppliesToSpawnLocation boolean
---@field Identifier CS.Barotrauma.Identifier
---@field MinAmount integer
---@field PerPlayer number
--- When set to non-empty value, the perk will prioritize spawning items in containers with this tag or identifier over the item's primary and secondary preferred containers.
---@field PriorityContainerTag CS.Barotrauma.Identifier
---@field Simulation CS.Barotrauma.PerkBehaviors.PerkSimulation
---@field Tag CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement, prefab: CS.Barotrauma.DisembarkPerkPrefab): CS.Barotrauma.PerkBehaviors.SpawnItemPerk
CS.Barotrauma.PerkBehaviors.SpawnItemPerk = {}

---@param teamCharacters fun(): CS.Barotrauma.Character
---@param teamSubmarine CS.Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@private
---@param prefab CS.Barotrauma.ItemPrefab
---@param submarine CS.Barotrauma.Submarine
---@param priorityContainerTag CS.Barotrauma.Identifier
---@param fallbackContainerTag CS.Barotrauma.Identifier
---@return CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.FindSuitableContainers(prefab, submarine, priorityContainerTag, fallbackContainerTag) end

---@private
---@param prefab CS.Barotrauma.ItemPrefab
---@param amount integer
---@param containers CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers
---@param submarine CS.Barotrauma.Submarine
---@param spawnInCrates boolean
---@param showCargoIcon boolean
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SpawnInContainer(prefab, amount, containers, submarine, spawnInCrates, showCargoIcon) end

--- Spawns items in the submarine's containers.
---@param prefab CS.Barotrauma.ItemPrefab
---@param amount integer
---@param submarine CS.Barotrauma.Submarine
---@param priorityContainerTag CS.Barotrauma.Identifier
---@param fallbackContainerTag CS.Barotrauma.Identifier
---@param spawnInCrates boolean
---@param showCargoIcon boolean
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SpawnItem(prefab, amount, submarine, priorityContainerTag, fallbackContainerTag, spawnInCrates, showCargoIcon) end

---@private
---@param prefab CS.Barotrauma.ItemPrefab
---@param submarine CS.Barotrauma.Submarine
---@param amount integer
---@param showCargoIcon boolean
---@return fun(): CS.Barotrauma.Item
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SpawnItemInCrate(prefab, submarine, amount, showCargoIcon) end

---@class CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers
---@field FallbackContainers fun(): CS.Barotrauma.Items.Components.ItemContainer
---@field PreferredContainers fun(): CS.Barotrauma.Items.Components.ItemContainer
---@field PriorityContainers fun(): CS.Barotrauma.Items.Components.ItemContainer
---@field SecondaryContainers fun(): CS.Barotrauma.Items.Components.ItemContainer
---@overload fun(PriorityContainers: (fun(): CS.Barotrauma.Items.Components.ItemContainer), PreferredContainers: (fun(): CS.Barotrauma.Items.Components.ItemContainer), SecondaryContainers: (fun(): CS.Barotrauma.Items.Components.ItemContainer), FallbackContainers: (fun(): CS.Barotrauma.Items.Components.ItemContainer)): CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers
CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers = {}

---@return boolean
function CS.Barotrauma.PerkBehaviors.SpawnItemPerk.SuitableContainers.Any() end

---@class CS.Barotrauma.PerkBehaviors.SubItemSwapPerk: CS.Barotrauma.PerkBehaviors.PerkBase
---@field ReplacementItem CS.Barotrauma.Identifier
---@field Simulation CS.Barotrauma.PerkBehaviors.PerkSimulation
---@field TargetItem CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement, prefab: CS.Barotrauma.DisembarkPerkPrefab): CS.Barotrauma.PerkBehaviors.SubItemSwapPerk
CS.Barotrauma.PerkBehaviors.SubItemSwapPerk = {}

---@param teamCharacters fun(): CS.Barotrauma.Character
---@param teamSubmarine CS.Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.SubItemSwapPerk.ApplyOnRoundStart(teamCharacters, teamSubmarine) end

---@param submarine CS.Barotrauma.SubmarineInfo
---@return boolean
function CS.Barotrauma.PerkBehaviors.SubItemSwapPerk.CanApply(submarine) end

---@class CS.Barotrauma.PerkBehaviors.UpgradeSubmarinePerk: CS.Barotrauma.PerkBehaviors.PerkBase
---@field CategoryIdentifier CS.Barotrauma.Identifier
---@field Level integer
---@field Simulation CS.Barotrauma.PerkBehaviors.PerkSimulation
---@field UpgradeIdentifier CS.Barotrauma.Identifier
---@overload fun(element: CS.Barotrauma.ContentXElement, prefab: CS.Barotrauma.DisembarkPerkPrefab): CS.Barotrauma.PerkBehaviors.UpgradeSubmarinePerk
CS.Barotrauma.PerkBehaviors.UpgradeSubmarinePerk = {}

---@param teamCharacters fun(): CS.Barotrauma.Character
---@param teamSubmarine CS.Barotrauma.Submarine
function CS.Barotrauma.PerkBehaviors.UpgradeSubmarinePerk.ApplyOnRoundStart(teamCharacters, teamSubmarine) end
