---@meta

--- Auto-generated from LuaCsForBarotraumaPluginClient
--- Auto-generated from Barotrauma
--- Auto-generated from BarotraumaCore
--- Namespace: Barotrauma

---@class CS.Barotrauma.SteeringPath
---@field Cost number
---@field CurrentIndex integer
---@field CurrentNode CS.Barotrauma.WayPoint
---@field Finished boolean
---@field HasOutdoorsNodes boolean
---@field IsAtEndNode boolean
---@field NextNode CS.Barotrauma.WayPoint
---@field Nodes CS.Barotrauma.WayPoint[]
---@field PrevNode CS.Barotrauma.WayPoint
---@field TotalLength number
---@field Unreachable boolean
---@field private currentIndex integer
---@field private nodeDistances number[]
---@field private nodes CS.Barotrauma.WayPoint[]
---@field private totalLength number | nil
---@overload fun(unreachable?: boolean): CS.Barotrauma.SteeringPath
CS.Barotrauma.SteeringPath = {}

---@param node CS.Barotrauma.WayPoint
function CS.Barotrauma.SteeringPath.AddNode(node) end

---@private
function CS.Barotrauma.SteeringPath.CalculateTotalLength() end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param minDistance? number
---@return CS.Barotrauma.WayPoint
function CS.Barotrauma.SteeringPath.CheckProgress(worldPosition, minDistance) end

function CS.Barotrauma.SteeringPath.ClearPath() end

---@param startIndex integer | nil
---@param endIndex integer | nil
---@return number
function CS.Barotrauma.SteeringPath.GetLength(startIndex, endIndex) end

function CS.Barotrauma.SteeringPath.SkipToNextNode() end

---@param nodeIndex integer
function CS.Barotrauma.SteeringPath.SkipToNode(nodeIndex) end

---@class CS.Barotrauma.Store
---@field private ActiveShoppingCrateList CS.Barotrauma.GUIListBox
---@field private ActiveStore CS.Barotrauma.Location.StoreInfo
---@field private Balance integer
---@field private CargoManager CS.Barotrauma.CargoManager
---@field private CurrentLocation CS.Barotrauma.Location
---@field private HasBuyPermissions boolean
---@field private HasSellInventoryPermissions boolean
---@field private HasSellSubPermissions boolean
---@field private IsBuying boolean
---@field private OwnedItems table<CS.Barotrauma.ItemPrefab, CS.Barotrauma.Store.ItemQuantity>
--- The merchant whose store was last selected, so the store can be selected again when the location's stores are replaced (see RefreshActiveStore).
---@field private activeMerchant CS.Barotrauma.Character
---@field private activeTab CS.Barotrauma.Store.StoreTab
---@field private buyTotal integer
---@field private campaignUI CS.Barotrauma.CampaignUI
---@field private categoryButtonContainer CS.Barotrauma.GUILayoutGroup
---@field private clearAllButton CS.Barotrauma.GUIButton
---@field private confirmButton CS.Barotrauma.GUIButton
---@field private deliveryPrompt CS.Barotrauma.GUIMessageBox
---@field private hadBuyPermissions boolean
---@field private hadSellInventoryPermissions boolean
---@field private hadSellSubPermissions boolean
---@field private itemCategoryButtons CS.Barotrauma.GUIButton[]
---@field private itemsToSell CS.Barotrauma.PurchasedItem[]
---@field private itemsToSellFromSub CS.Barotrauma.PurchasedItem[]
---@field private needsBuyingRefresh boolean
---@field private needsItemsToSellFromSubRefresh boolean
---@field private needsItemsToSellRefresh boolean
---@field private needsRefresh boolean
---@field private needsSellingFromSubRefresh boolean
---@field private needsSellingRefresh boolean
---@field private ownedItemsUpdateTimer number
---@field private parentComponent CS.Barotrauma.GUIComponent
---@field private playerBalanceElement CS.Barotrauma.CampaignUI.PlayerBalanceElement | nil
---@field private prevBalance integer
---@field private prevDailySpecialCount integer
---@field private prevRequestedGoodsCount integer
---@field private prevSubRequestedGoodsCount integer
---@field private relevantBalanceName CS.Barotrauma.GUITextBlock
---@field private reputationEffectBlock CS.Barotrauma.GUITextBlock
---@field private resolutionWhenCreated CS.Microsoft.Xna.Framework.Point
---@field private searchBox CS.Barotrauma.GUITextBox
---@field private selectedItemCategory CS.Barotrauma.MapEntityCategory | nil
---@field private sellFromSubTotal integer
---@field private sellTotal integer
---@field private sellableItemsFromSubUpdateTimer number
---@field private shoppingCrateBuyList CS.Barotrauma.GUIListBox
---@field private shoppingCrateSellFromSubList CS.Barotrauma.GUIListBox
---@field private shoppingCrateSellList CS.Barotrauma.GUIListBox
---@field private shoppingCrateTotal CS.Barotrauma.GUITextBlock
---@field private sortingDropDown CS.Barotrauma.GUIDropDown
---@field private storeBuyList CS.Barotrauma.GUIListBox
--- Can be null when there are no deals at the current location
---@field private storeDailySpecialsGroup CS.Barotrauma.GUILayoutGroup
---@field private storeNameBlock CS.Barotrauma.GUITextBlock
--- Can be null when there are no deals at the current location
---@field private storeRequestedGoodGroup CS.Barotrauma.GUILayoutGroup
--- Can be null when there are no deals at the current location
---@field private storeRequestedSubGoodGroup CS.Barotrauma.GUILayoutGroup
---@field private storeSellFromSubList CS.Barotrauma.GUIListBox
---@field private storeSellList CS.Barotrauma.GUIListBox
---@field private storeSpecialColor CS.Microsoft.Xna.Framework.Color
---@field private storeTabButtons CS.Barotrauma.GUIButton[]
---@field private suppressBuySell boolean
---@field private tabLists table<CS.Barotrauma.Store.StoreTab, CS.Barotrauma.GUIListBox>
---@field private tabSortingMethods table<CS.Barotrauma.Store.StoreTab, CS.Barotrauma.Store.SortingMethod>
---@field private updateStopwatch CS.System.Diagnostics.Stopwatch
---@field private timerUpdateInterval number
---@overload fun(campaignUI: CS.Barotrauma.CampaignUI, parentComponent: CS.Barotrauma.GUIComponent): CS.Barotrauma.Store
CS.Barotrauma.Store = {}

---@private
---@param item CS.Barotrauma.PurchasedItem
---@param quantity? integer
---@return boolean
function CS.Barotrauma.Store.AddToShoppingCrate(item, quantity) end

---@private
---@return boolean
function CS.Barotrauma.Store.BuyItems() end

---@private
---@param tab CS.Barotrauma.Store.StoreTab
function CS.Barotrauma.Store.ChangeStoreTab(tab) end

---@private
---@param item CS.Barotrauma.PurchasedItem
---@return boolean
function CS.Barotrauma.Store.ClearFromShoppingCrate(item) end

---@private
---@param parentList CS.Barotrauma.GUIListBox
---@param elementCount integer
---@return CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.Store.CreateDealsGroup(parentList, elementCount) end

---@private
---@param pi CS.Barotrauma.PurchasedItem
---@param parentComponent CS.Barotrauma.GUIComponent
---@param containingTab CS.Barotrauma.Store.StoreTab
---@param forceDisable? boolean
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Store.CreateItemFrame(pi, parentComponent, containingTab, forceDisable) end

---@private
---@param mode CS.Barotrauma.Store.StoreTab
---@param quantity integer
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Store.CreateQuantityLabelText(mode, quantity) end

---@private
function CS.Barotrauma.Store.CreateUI() end

---@private
---@overload fun(category: (CS.Barotrauma.MapEntityCategory | nil), filter: string)
function CS.Barotrauma.Store.FilterStoreItems() end

---@private
---@param itemPrefab CS.Barotrauma.ItemPrefab
---@param mode CS.Barotrauma.Store.StoreTab
---@return integer
function CS.Barotrauma.Store.GetMaxAvailable(itemPrefab, mode) end

---@private
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.Store.GetMerchantBalanceText() end

---@private
---@param priceInfo CS.Barotrauma.PriceInfo
---@param faction CS.Barotrauma.Identifier
---@return number
function CS.Barotrauma.Store.GetReputationRequirement(priceInfo, faction) end

--- Which faction's reputation the item's reputation requirement is checked against? The merchant's or the location's faction if the requirement is for those, otherwise the item's own faction at the location (eg. a secondary faction selling their items in the outpost, see PriceInfo)).
---@private
---@param priceInfo CS.Barotrauma.PriceInfo
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.Store.GetReputationRequirementFaction(priceInfo) end

---@private
---@return boolean
function CS.Barotrauma.Store.HasActiveTabPermissions() end

---@private
---@param tab CS.Barotrauma.Store.StoreTab
---@return boolean
function CS.Barotrauma.Store.HasPermissionToUseTab(tab) end

---@private
---@param tab CS.Barotrauma.Store.StoreTab
---@return boolean
function CS.Barotrauma.Store.HasTabPermissions(tab) end

---@private
---@param tab CS.Barotrauma.Store.StoreTab
---@return boolean
function CS.Barotrauma.Store.HavePermissionsChanged(tab) end

---@private
---@param item CS.Barotrauma.PurchasedItem
---@param quantity integer
---@return boolean
function CS.Barotrauma.Store.ModifyBuyQuantity(item, quantity) end

---@private
---@param item CS.Barotrauma.PurchasedItem
---@param quantity integer
---@return boolean
function CS.Barotrauma.Store.ModifySellFromSubQuantity(item, quantity) end

---@private
---@param item CS.Barotrauma.PurchasedItem
---@param quantity integer
---@return boolean
function CS.Barotrauma.Store.ModifySellQuantity(item, quantity) end

function CS.Barotrauma.Store.OnDeselected() end

---@param updateOwned? boolean
function CS.Barotrauma.Store.Refresh(updateOwned) end

--- Find the active store again after the location's stores have been replaced (eg. by the server), so the UI doesn't keep using the old one.
function CS.Barotrauma.Store.RefreshActiveStore() end

---@private
---@param updateOwned? boolean
function CS.Barotrauma.Store.RefreshBuying(updateOwned) end

function CS.Barotrauma.Store.RefreshItemsToSell() end

function CS.Barotrauma.Store.RefreshItemsToSellFromSub() end

---@private
---@param updateOwned? boolean
function CS.Barotrauma.Store.RefreshSelling(updateOwned) end

---@private
---@param updateOwned? boolean
---@param updateItemsToSellFromSub? boolean
function CS.Barotrauma.Store.RefreshSellingFromSub(updateOwned, updateItemsToSellFromSub) end

---@private
function CS.Barotrauma.Store.RefreshShoppingCrateBuyList() end

---@private
---@param items fun(): CS.Barotrauma.PurchasedItem
---@param listBox CS.Barotrauma.GUIListBox
---@param tab CS.Barotrauma.Store.StoreTab
function CS.Barotrauma.Store.RefreshShoppingCrateList(items, listBox, tab) end

---@private
function CS.Barotrauma.Store.RefreshShoppingCrateSellFromSubList() end

---@private
function CS.Barotrauma.Store.RefreshShoppingCrateSellList() end

---@private
function CS.Barotrauma.Store.RefreshStoreBuyList() end

---@private
function CS.Barotrauma.Store.RefreshStoreSellFromSubList() end

---@private
function CS.Barotrauma.Store.RefreshStoreSellList() end

---@private
---@param priceInfo CS.Barotrauma.PriceInfo
---@param faction CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Store.ReputationRequirementsMet(priceInfo, faction) end

---@param merchant CS.Barotrauma.Character
function CS.Barotrauma.Store.SelectStore(merchant) end

---@private
---@return boolean
function CS.Barotrauma.Store.SellItems() end

---@private
function CS.Barotrauma.Store.SetClearAllButtonStatus() end

---@private
function CS.Barotrauma.Store.SetConfirmButtonBehavior() end

---@private
function CS.Barotrauma.Store.SetConfirmButtonStatus() end

---@private
---@param itemFrame CS.Barotrauma.GUIComponent
---@param enabled boolean
function CS.Barotrauma.Store.SetItemFrameStatus(itemFrame, enabled) end

---@private
---@param itemComponent CS.Barotrauma.GUIComponent
---@param ownedLabel CS.Barotrauma.GUITextBlock
function CS.Barotrauma.Store.SetOwnedText(itemComponent, ownedLabel) end

---@private
---@param itemFrame CS.Barotrauma.GUIComponent
---@param buying boolean
function CS.Barotrauma.Store.SetPriceGetters(itemFrame, buying) end

---@private
---@param mode CS.Barotrauma.Store.StoreTab
---@param itemFrame CS.Barotrauma.GUIComponent
function CS.Barotrauma.Store.SetQuantityLabelText(mode, itemFrame) end

---@private
function CS.Barotrauma.Store.SetShoppingCrateTotalText() end

---@private
---@param sortingMethod CS.Barotrauma.Store.SortingMethod
function CS.Barotrauma.Store.SortActiveTabItems(sortingMethod) end

---@private
---@param tab CS.Barotrauma.Store.StoreTab
---@overload fun(list: CS.Barotrauma.GUIListBox, sortingMethod: CS.Barotrauma.Store.SortingMethod)
---@overload fun(tab: CS.Barotrauma.Store.StoreTab, sortingMethod: CS.Barotrauma.Store.SortingMethod)
function CS.Barotrauma.Store.SortItems(tab) end

---@param deltaTime number
function CS.Barotrauma.Store.Update(deltaTime) end

---@private
function CS.Barotrauma.Store.UpdateCategoryButtons() end

---@private
---@param prevLocation CS.Barotrauma.Location
---@param newLocation CS.Barotrauma.Location
function CS.Barotrauma.Store.UpdateLocation(prevLocation, newLocation) end

---@private
function CS.Barotrauma.Store.UpdateOwnedItems() end

---@private
function CS.Barotrauma.Store.UpdatePermissions() end

---@class CS.Barotrauma.Store.ItemQuantity
---@field AllNonEmpty boolean
---@field NonEmpty integer
---@field Total integer
---@overload fun(total: integer, areNonEmpty?: boolean): CS.Barotrauma.Store.ItemQuantity
CS.Barotrauma.Store.ItemQuantity = {}

---@param amount integer
---@param areNonEmpty boolean
function CS.Barotrauma.Store.ItemQuantity.Add(amount, areNonEmpty) end

---@enum CS.Barotrauma.Store.SortingMethod
CS.Barotrauma.Store.SortingMethod = {
    AlphabeticalAsc = 0,
    AlphabeticalDesc = 1,
    PriceAsc = 2,
    PriceDesc = 3,
    CategoryAsc = 4,
}

---@enum CS.Barotrauma.Store.StoreTab
CS.Barotrauma.Store.StoreTab = {
    Buy = 0,
    Sell = 1,
    SellSub = 2,
}

---@class CS.Barotrauma.Strikethrough
--- The color of the strike. Defaults to the text color.
---@field Color CS.Microsoft.Xna.Framework.Color | nil
--- The length (in pixels) that the strike extends beyond the text boundaries.
---@field Expand number
--- The thickness of the strike.
---@field Thickness number
---@overload fun(Color: (CS.Microsoft.Xna.Framework.Color | nil), Thickness?: number, Expand?: number): CS.Barotrauma.Strikethrough
CS.Barotrauma.Strikethrough = {}

---@param sb CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param lineHeight number
---@param textColor CS.Microsoft.Xna.Framework.Color
---@param lineStart CS.Microsoft.Xna.Framework.Vector2
---@param lineEnd CS.Microsoft.Xna.Framework.Vector2
---@return nil
---@return number
---@overload fun(sb: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, lineHeight: number, textColor: CS.Microsoft.Xna.Framework.Color, advanceUnit: CS.Microsoft.Xna.Framework.Vector2, lineStart: CS.Microsoft.Xna.Framework.Vector2, lineEnd: CS.Microsoft.Xna.Framework.Vector2): nil, number
function CS.Barotrauma.Strikethrough.Draw(sb, lineHeight, textColor, lineStart, lineEnd) end

---@class CS.Barotrauma.StripRichTagsLString: CS.Barotrauma.LocalizedString
---@field Loaded boolean
---@field UsingDefaultLanguageAsFallback boolean
---@field RichStr CS.Barotrauma.RichString
---@operator len: integer
---@overload fun(richStr: CS.Barotrauma.RichString): CS.Barotrauma.StripRichTagsLString
CS.Barotrauma.StripRichTagsLString = {}

function CS.Barotrauma.StripRichTagsLString.RetrieveValue() end

---@class CS.Barotrauma.Structure: CS.Barotrauma.MapEntity
---@field Bodies CS.FarseerPhysics.Dynamics.Body[]
---@field BodyHeight number
--- Offset of the physics body from the center of the structure. Takes flipping into account.
---@field BodyOffset CS.Microsoft.Xna.Framework.Vector2
--- In radians, takes flipping into account
---@field BodyRotation number
---@field BodyWidth number
---@field CastShadow boolean
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field CrushDepth number
--- Unscaled rect
---@field DefaultRect CS.Microsoft.Xna.Framework.Rectangle
---@field protected DirectionUnit CS.Microsoft.Xna.Framework.Vector2
--- Note that changing the value mid-round will not have an effect: this is only intended for disabling the collisions on a structure in the sub editor.
---@field DisableCollision boolean
---@field DrawBelowWater boolean
---@field DrawDamageEffect boolean
---@field DrawOverWater boolean
---@field DropShadowOffset CS.Microsoft.Xna.Framework.Vector2
---@field HasBody boolean
---@field HasDamage boolean
---@field Health number
---@field Indestructible boolean
---@field IsHorizontal boolean
---@field IsPlatform boolean
---@field MaxHealth number
---@field Name string
---@field NoAITarget boolean
---@field Prefab CS.Barotrauma.StructurePrefab
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field Rotation number
---@field Scale number
---@field ScaleWhenTextureOffsetSet number
---@field SectionCount integer
---@field Sections CS.Barotrauma.WallSection[]
---@field SelectableInEditor boolean
---@field SerializableProperties table<CS.Barotrauma.Identifier, CS.Barotrauma.SerializableProperty>
---@field SpecialTag string
---@field Sprite CS.Barotrauma.Sprite
---@field SpriteColor CS.Microsoft.Xna.Framework.Color
---@field StairDirection CS.Barotrauma.Direction
---@field Tags fun(): CS.Barotrauma.Identifier
---@field TextureOffset CS.Microsoft.Xna.Framework.Vector2
---@field TextureScale CS.Microsoft.Xna.Framework.Vector2
---@field UseDropShadow boolean
---@field Lights CS.Barotrauma.Lights.LightSource[]
---@field OnHealthChanged fun(attacker: CS.Barotrauma.Character, damage: number)
---@field SpriteEffects CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@field private bodyDimensions table<CS.FarseerPhysics.Dynamics.Body, CS.Microsoft.Xna.Framework.Vector2>
---@field private convexHulls CS.Barotrauma.Lights.ConvexHull[]
---@field private crushDepth number
---@field private defaultRect CS.Microsoft.Xna.Framework.Rectangle
---@field private maxHealth number | nil
---@field private scale number
---@field private spriteAnimState table<CS.Barotrauma.DecorativeSprite, CS.Barotrauma.DecorativeSprite.State>
---@field protected spriteColor CS.Microsoft.Xna.Framework.Color
---@field protected textureOffset CS.Microsoft.Xna.Framework.Vector2
---@field protected textureScale CS.Microsoft.Xna.Framework.Vector2
---@field private BigGapThreshold number
--- How open the gap on a fully broken wall section is.
---@field LargeGapOpenness number
---@field private LeakThreshold number
---@field ShowStructures boolean
---@field ShowWalls boolean
--- How open the gap on a partially broken wall section is at most (when it's below BigGapThreshold, after which it lerps up to LargeGapOpenness).
---@field SmallGapOpenness number
---@field WallList CS.Barotrauma.Structure[]
---@field WallSectionSize integer
---@field private explosionOnBroken CS.Barotrauma.Explosion
---@overload fun(rectangle: CS.Microsoft.Xna.Framework.Rectangle, sp: CS.Barotrauma.StructurePrefab, submarine: CS.Barotrauma.Submarine, id?: integer, element: CS.System.Xml.Linq.XElement): CS.Barotrauma.Structure
CS.Barotrauma.Structure = {}

---@param sectionIndex integer
---@param damage number
---@param attacker CS.Barotrauma.Character
---@param emitParticles? boolean
---@param createWallDamageProjectiles? boolean
---@overload fun(attacker: CS.Barotrauma.Character, worldPosition: CS.Microsoft.Xna.Framework.Vector2, attack: CS.Barotrauma.Attack, impulseDirection: CS.Microsoft.Xna.Framework.Vector2, deltaTime: number, playSound?: boolean): CS.Barotrauma.AttackResult
function CS.Barotrauma.Structure.AddDamage(sectionIndex, damage, attacker, emitParticles, createWallDamageProjectiles) end

---@param upgrade CS.Barotrauma.Upgrade
---@param createNetworkEvent? boolean
---@return boolean
function CS.Barotrauma.Structure.AddUpgrade(upgrade, createNetworkEvent) end

---@return boolean
function CS.Barotrauma.Structure.AllSectionBodiesDisabled() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Structure.ClientEventRead(msg, sendingTime) end

---@return CS.Barotrauma.MapEntity
function CS.Barotrauma.Structure.Clone() end

---@private
---@param conditional CS.Barotrauma.PropertyConditional
---@return boolean
function CS.Barotrauma.Structure.ConditionalMatches(conditional) end

---@private
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@param rotation number
function CS.Barotrauma.Structure.CreateConvexHull(position, size, rotation) end

---@param inGame? boolean
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.Structure.CreateEditingHUD(inGame) end

---@private
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param createConvexHull boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Structure.CreateRectBody(rect, createConvexHull) end

---@private
function CS.Barotrauma.Structure.CreateSections() end

---@private
function CS.Barotrauma.Structure.CreateStairBodies() end

---@private
---@param gap CS.Barotrauma.Gap
---@param attacker CS.Barotrauma.Character
---@param createProjectiles boolean
function CS.Barotrauma.Structure.CreateWallDamageExplosion(gap, attacker, createProjectiles) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing boolean
---@param back? boolean
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, editing: boolean, back?: boolean, damageEffect: CS.Microsoft.Xna.Framework.Graphics.Effect)
function CS.Barotrauma.Structure.Draw(spriteBatch, editing, back) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param damageEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@param editing boolean
function CS.Barotrauma.Structure.DrawDamage(spriteBatch, damageEffect, editing) end

---@param name string
---@param identifier CS.Barotrauma.Identifier
---@return CS.Barotrauma.StructurePrefab
function CS.Barotrauma.Structure.FindPrefab(name, identifier) end

---@param displayPos CS.Microsoft.Xna.Framework.Vector2
---@param world? boolean
---@param clamp? boolean
---@return integer
function CS.Barotrauma.Structure.FindSectionIndex(displayPos, world, clamp) end

---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.Structure.FlipX(relativeToSub, force) end

---@param relativeToSub boolean
---@param force? boolean
function CS.Barotrauma.Structure.FlipY(relativeToSub, force) end

---@private
---@param mergedSections CS.Barotrauma.WallSection[]
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Structure.GenerateMergedRect(mergedSections) end

--- Checks if there's a structure items can be attached to at the given position and returns it.
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@return CS.Barotrauma.Structure
function CS.Barotrauma.Structure.GetAttachTarget(worldPosition) end

---@return number
function CS.Barotrauma.Structure.GetDrawDepth() end

---@private
---@return number
function CS.Barotrauma.Structure.GetRealDepth() end

---@param sectionIndex integer
---@return CS.Barotrauma.WallSection
function CS.Barotrauma.Structure.GetSection(sectionIndex) end

---@return CS.Barotrauma.Quad2D
function CS.Barotrauma.Structure.GetTransformedQuad() end

---@private
function CS.Barotrauma.Structure.InitProjSpecific() end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@return boolean
function CS.Barotrauma.Structure.IsMouseOn(position) end

---@param worldView CS.Microsoft.Xna.Framework.Rectangle
---@return boolean
function CS.Barotrauma.Structure.IsVisible(worldView) end

---@param element CS.Barotrauma.ContentXElement
---@param submarine CS.Barotrauma.Submarine
---@param idRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.Structure
function CS.Barotrauma.Structure.Load(element, submarine, idRemap) end

---@param amount CS.Microsoft.Xna.Framework.Vector2
---@param ignoreContacts? boolean
function CS.Barotrauma.Structure.Move(amount, ignoreContacts) end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
function CS.Barotrauma.Structure.OnImpactProjSpecific(f1, f2, contact) end

function CS.Barotrauma.Structure.OnMapLoaded() end

---@private
---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.Structure.OnWallCollision(f1, f2, contact) end

function CS.Barotrauma.Structure.Remove() end

function CS.Barotrauma.Structure.Reset() end

---@param parentElement CS.System.Xml.Linq.XElement
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.Structure.Save(parentElement) end

---@param sectionIndex integer
---@return boolean
function CS.Barotrauma.Structure.SectionBodyDisabled(sectionIndex) end

---@param sectionIndex integer
---@return number
function CS.Barotrauma.Structure.SectionDamage(sectionIndex) end

--- Sections that are leaking have a gap placed on them
---@param sectionIndex integer
---@return boolean
function CS.Barotrauma.Structure.SectionIsLeaking(sectionIndex) end

---@param sectionIndex integer
---@return boolean
function CS.Barotrauma.Structure.SectionIsLeakingFromOutside(sectionIndex) end

---@param sectionIndex integer
---@return integer
function CS.Barotrauma.Structure.SectionLength(sectionIndex) end

---@param sectionIndex integer
---@param world? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Structure.SectionPosition(sectionIndex, world) end

---@param collisionCategory CS.FarseerPhysics.Dynamics.Category
function CS.Barotrauma.Structure.SetCollisionCategory(collisionCategory) end

---@param sectionIndex integer
---@param damage number
---@param attacker CS.Barotrauma.Character
---@param createNetworkEvent? boolean
---@param isNetworkEvent? boolean
---@param createExplosionEffect? boolean
---@param createWallDamageProjectiles? boolean
function CS.Barotrauma.Structure.SetDamage(sectionIndex, damage, attacker, createNetworkEvent, isNetworkEvent, createExplosionEffect, createWallDamageProjectiles) end

---@param disabled boolean
function CS.Barotrauma.Structure.SetDisabled(disabled) end

---@private
function CS.Barotrauma.Structure.SetLightTextureOffset() end

function CS.Barotrauma.Structure.ShallowRemove() end

---@return string
function CS.Barotrauma.Structure.ToString() end

---@param deltaTime number
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Structure.Update(deltaTime, cam) end

---@param cam CS.Barotrauma.Camera
---@param deltaTime number
function CS.Barotrauma.Structure.UpdateEditing(cam, deltaTime) end

---@private
function CS.Barotrauma.Structure.UpdateSections() end

---@param deltaTime number
function CS.Barotrauma.Structure.UpdateSpriteStates(deltaTime) end

---@param targetSize CS.Microsoft.Xna.Framework.Vector2
---@param originalTextureOffset CS.Microsoft.Xna.Framework.Vector2
---@param submarineInfo CS.Barotrauma.SubmarineInfo
---@param sourceRect CS.Microsoft.Xna.Framework.Rectangle
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@param flippedX boolean
---@param flippedY boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Structure.UpgradeTextureOffset(targetSize, originalTextureOffset, submarineInfo, sourceRect, scale, flippedX, flippedY) end

---@class CS.Barotrauma.StructureFile: CS.Barotrauma.GenericPrefabFile<CS.Barotrauma.StructurePrefab>
---@field protected Prefabs fun(): CS.Barotrauma.StructurePrefab
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.StructureFile
CS.Barotrauma.StructureFile = {}

---@protected
---@param element CS.Barotrauma.ContentXElement
---@return CS.Barotrauma.StructurePrefab
function CS.Barotrauma.StructureFile.CreatePrefab(element) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StructureFile.MatchesPlural(identifier) end

---@protected
---@param identifier CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.StructureFile.MatchesSingular(identifier) end

---@class CS.Barotrauma.StructurePrefab: CS.Barotrauma.MapEntityPrefab
---@field Aliases fun(): string
---@field AllowAttachItems boolean
---@field AllowRotatingInEditor boolean
---@field AllowedLinks fun(): CS.Barotrauma.Identifier
---@field Body boolean
---@field BodyHeight number
---@field BodyOffset CS.Microsoft.Xna.Framework.Vector2
---@field BodyRotation number
---@field BodyWidth number
---@field CanSpriteFlipX boolean
---@field CanSpriteFlipY boolean
---@field CastShadow boolean
---@field Category CS.Barotrauma.MapEntityCategory
---@field DamageParticle string
---@field DamageSound string
---@field Health number
---@field IndestructibleInOutposts boolean
---@field MinHealth number
---@field Name CS.Barotrauma.LocalizedString
---@field NoAITarget boolean
---@field OriginalName string
---@field Platform boolean
---@field ScaledSize CS.Microsoft.Xna.Framework.Vector2
---@field Size CS.Microsoft.Xna.Framework.Vector2
---@field Sprite CS.Barotrauma.Sprite
---@field StairAngle number
---@field StairDirection CS.Barotrauma.Direction
---@field Tags fun(): CS.Barotrauma.Identifier
---@field TextureScale CS.Microsoft.Xna.Framework.Vector2
---@field BackgroundSprite CS.Barotrauma.Sprite
---@field BackgroundSpriteColor CS.Microsoft.Xna.Framework.Color
---@field ConfigElement CS.Barotrauma.ContentXElement
---@field DecorativeSpriteGroups table<integer, CS.Barotrauma.DecorativeSprite[]>
---@field DecorativeSprites CS.Barotrauma.DecorativeSprite[]
--- If null, the orientation is determined automatically based on the dimensions of the structure instances
---@field IsHorizontal boolean | nil
---@field private health number
---@field protected textureScale CS.Microsoft.Xna.Framework.Vector2
---@field Prefabs fun(): CS.Barotrauma.StructurePrefab
---@overload fun(element: CS.Barotrauma.ContentXElement, file: CS.Barotrauma.StructureFile): CS.Barotrauma.StructurePrefab
CS.Barotrauma.StructurePrefab = {}

---@protected
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.StructurePrefab.CreateInstance(rect) end

---@protected
---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.StructurePrefab.DetermineIdentifier(element) end

function CS.Barotrauma.StructurePrefab.Dispose() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, placeRect: CS.Microsoft.Xna.Framework.Rectangle, scale?: number, rotation?: number, spriteEffects?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects)
function CS.Barotrauma.StructurePrefab.DrawPlacing(spriteBatch, cam) end

---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.StructurePrefab.UpdatePlacing(cam) end

---@class CS.Barotrauma.SubEditorScreen: CS.Barotrauma.EditorScreen
---@field BulkItemBufferInUse any
---@field Cam CS.Barotrauma.Camera
---@field DrawCharacterInventory boolean
---@field private MainSub CS.Barotrauma.Submarine
---@field private MaxAutoSaves integer
---@field ShowThalamus boolean
---@field ToggleEntityMenuButton CS.Barotrauma.GUIButton
---@field private TransformWidget CS.Barotrauma.Widget
---@field TransformWidgetSelected boolean
---@field WiringMode boolean
---@field EntityMenu CS.Barotrauma.GUIComponent
---@field private MeasurePositionStart CS.Microsoft.Xna.Framework.Vector2
--- Currently opened hand-held item container like crates
---@field private OpenedItem CS.Barotrauma.Item
---@field TopPanel CS.Barotrauma.GUIComponent
---@field private allEntityList CS.Barotrauma.GUIListBox
---@field private backedUpSubInfo CS.Barotrauma.SubmarineInfo
---@field private cam CS.Barotrauma.Camera
---@field private camTargetFocus CS.Microsoft.Xna.Framework.Vector2
---@field private categorizedEntityList CS.Barotrauma.GUIListBox
---@field private defaultModeTickBox CS.Barotrauma.GUITickBox
---@field private defaultPreviewImageSize CS.Microsoft.Xna.Framework.Point
---@field private descriptionBox CS.Barotrauma.GUITextBox
---@field private dummyCharacter CS.Barotrauma.Character
---@field private editorSelectedTime CS.Barotrauma.Option<CS.System.DateTime>
---@field private entityCategoryButtons CS.Barotrauma.GUIButton[]
---@field entityCountPanel CS.Barotrauma.GUIComponent
---@field private entityFilterBox CS.Barotrauma.GUITextBox
---@field private entityMenuOpen boolean
---@field private entityMenuOpenState number
---@field private hiddenSubCategories table<string, boolean>
---@field private hullVolumeFrame CS.Barotrauma.GUIFrame
---@field private lastFilter string
---@field private layerList CS.Barotrauma.GUIListBox
---@field private layerPanel CS.Barotrauma.GUIFrame
---@field private layerSpecificButtons CS.Barotrauma.GUIButton[]
---@field private lightingEnabled boolean
---@field private linkedSubBox CS.Barotrauma.GUIDropDown
---@field private loadFrame CS.Barotrauma.GUIComponent
---@field private lockMode boolean
---@field private mode CS.Barotrauma.SubEditorScreen.Mode
---@field private nameBox CS.Barotrauma.GUITextBox
--- When opening an item we save the location of it so we can teleport the dummy character there
---@field private oldItemPosition CS.Microsoft.Xna.Framework.Vector2
---@field private oldWidgetWorldPos CS.Microsoft.Xna.Framework.Vector2
---@field private prevSelectedLayer string
---@field private previewImage CS.Barotrauma.GUIImage
---@field private previewImageButtonHolder CS.Barotrauma.GUILayoutGroup
---@field private previouslyUsedList CS.Barotrauma.GUIListBox
---@field private previouslyUsedPanel CS.Barotrauma.GUIFrame
---@field private publishedWorkshopItemIds fun(): string
---@field private rotateToolToggle CS.Barotrauma.GUITickBox
---@field private saveAssemblyFrame CS.Barotrauma.GUIFrame
---@field private saveFrame CS.Barotrauma.GUIComponent
---@field private scaleToolToggle CS.Barotrauma.GUITickBox
---@field private screenResolution CS.Microsoft.Xna.Framework.Point
---@field private selectedCategory CS.Barotrauma.MapEntityCategory | nil
---@field private selectedCategoryButton CS.Barotrauma.GUIButton
---@field private selectedCategoryText CS.Barotrauma.GUITextBlock
---@field showEntitiesPanel CS.Barotrauma.GUIComponent
---@field private showEntitiesTickBoxes CS.Barotrauma.GUITickBox[]
---@field private snapToGridFrame CS.Barotrauma.GUIFrame
---@field private subNameLabel CS.Barotrauma.GUITextBlock
---@field private submarineDescriptionCharacterCount CS.Barotrauma.GUITextBlock
---@field private submarineNameCharacterCount CS.Barotrauma.GUITextBlock
---@field private toggleEntityListBind CS.Barotrauma.KeyOrMouse
---@field private toggleEntityMenuButton CS.Barotrauma.GUIButton
---@field private transformCommand CS.Barotrauma.TransformToolCommand
---@field private transformWidget CS.Barotrauma.Widget
---@field private undoBufferDisclaimer CS.Barotrauma.GUIFrame
---@field private undoBufferList CS.Barotrauma.GUIListBox
---@field private undoBufferPanel CS.Barotrauma.GUIFrame
---@field private visibilityButton CS.Barotrauma.GUIButton
---@field private wasSelectedBefore boolean
---@field private wiringModeTickBox CS.Barotrauma.GUITickBox
---@field private wiringToolPanel CS.Barotrauma.GUIFrame
---@field AutoSaveInfo CS.System.Xml.Linq.XDocument
---@field package BulkItemBuffer CS.Barotrauma.AddOrDeleteCommand[]
--- Global undo/redo state for the sub editor and a selector index for it Command
---@field Commands CS.Barotrauma.Command[]
--- Prefab used for dragging from the item catalog into inventories SpriteBatch)
---@field DraggedItemPrefab CS.Barotrauma.MapEntityPrefab
---@field ImageManager CS.Barotrauma.EditorImageManager
---@field ItemAddMutex any
---@field ItemRemoveMutex any
---@field private Layers table<string, CS.Barotrauma.SubEditorScreen.LayerData>
---@field MaxItems integer
---@field MaxLights integer
---@field MaxShadowCastingLights integer
---@field MaxStructures integer
---@field MaxWalls integer
---@field MouseDragStart CS.Microsoft.Xna.Framework.Vector2
---@field private PreviouslyUsedCount integer
---@field private RotationSnapIncrement number
---@field private ScaleSnapIncrement number
---@field ShouldDrawGrid boolean
---@field SkipInventorySlotUpdate boolean
---@field SuppressedWarnings CS.Barotrauma.SubEditorScreen.WarningType[]
---@field private TransformWidgetOffset number
---@field TransparentWiringMode boolean
---@field private autoSaveInfoPath string
---@field private autoSaveLabel CS.Barotrauma.GUIComponent
---@field private autoSavePath string
---@field private bulkItemBufferinUse any
---@field private commandIndex integer
---@field private gridBaseColor CS.Microsoft.Xna.Framework.Color
---@field private isAutoSaving boolean
---@overload fun(): CS.Barotrauma.SubEditorScreen
CS.Barotrauma.SubEditorScreen = {}

---@private
---@param mapEntityPrefab CS.Barotrauma.MapEntityPrefab
function CS.Barotrauma.SubEditorScreen.AddPreviouslyUsed(mapEntityPrefab) end

function CS.Barotrauma.SubEditorScreen.AddToGUIUpdateList() end

---@private
---@param info CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubEditorScreen.AskLoadDLCSub(info) end

---@private
---@param info CS.Barotrauma.SubmarineInfo
---@param pkg CS.Barotrauma.ContentPackage
function CS.Barotrauma.SubEditorScreen.AskLoadPublishedSub(info, pkg) end

---@private
---@param info CS.Barotrauma.SubmarineInfo
---@param header CS.Barotrauma.LocalizedString
---@param desc CS.Barotrauma.LocalizedString
function CS.Barotrauma.SubEditorScreen.AskLoadSub(info, header, desc) end

---@private
---@param info CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubEditorScreen.AskLoadSubscribedSub(info) end

---@private
---@param info CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubEditorScreen.AskLoadVanillaSub(info) end

function CS.Barotrauma.SubEditorScreen.AutoHull() end

--- Saves the current main sub into a temporary file outside of the Submarines/ folder
---@private
function CS.Barotrauma.SubEditorScreen.AutoSave() end

--- Coroutine that waits 5 minutes and then runs itself recursively again to save the submarine into a temporary file
---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.SubEditorScreen.AutoSaveCoroutine() end

---@private
---@param textBox CS.Barotrauma.GUITextBox
---@param text string
---@return boolean
function CS.Barotrauma.SubEditorScreen.ChangeMissionTags(textBox, text) end

---@private
---@param textBox CS.Barotrauma.GUITextBox
---@param text string
function CS.Barotrauma.SubEditorScreen.ChangeSubDescription(textBox, text) end

---@private
---@param textBox CS.Barotrauma.GUITextBox
---@param text string
---@return boolean
function CS.Barotrauma.SubEditorScreen.ChangeSubName(textBox, text) end

function CS.Barotrauma.SubEditorScreen.ClearBackedUpSubInfo() end

---@private
function CS.Barotrauma.SubEditorScreen.ClearFilter() end

---@private
function CS.Barotrauma.SubEditorScreen.ClearLayers() end

---@private
function CS.Barotrauma.SubEditorScreen.ClearUndoBuffer() end

--- Close the currently opened item
---@private
function CS.Barotrauma.SubEditorScreen.CloseItem() end

---@private
function CS.Barotrauma.SubEditorScreen.CommitBulkItemBuffer() end

---@private
function CS.Barotrauma.SubEditorScreen.CreateContextMenu() end

---@private
function CS.Barotrauma.SubEditorScreen.CreateDummyCharacter() end

---@private
---@param ep CS.Barotrauma.MapEntityPrefab
---@param entitiesPerRow integer
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.SubEditorScreen.CreateEntityElement(ep, entitiesPerRow, parent) end

---@private
---@param width integer
---@param height integer
---@param stream CS.System.IO.Stream
function CS.Barotrauma.SubEditorScreen.CreateImage(width, height, stream) end

---@private
function CS.Barotrauma.SubEditorScreen.CreateLoadScreen() end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param missionTags fun(): CS.Barotrauma.Identifier
---@param onEnterPressed fun(textBox: CS.Barotrauma.GUITextBox, text: string): boolean
---@return CS.Barotrauma.GUITextBox
function CS.Barotrauma.SubEditorScreen.CreateMissionTagsUI(parent, missionTags, onEnterPressed) end

---@private
---@param name string
---@param content CS.Barotrauma.MapEntity[]
function CS.Barotrauma.SubEditorScreen.CreateNewLayer(name, content) end

---@param originalColor CS.Microsoft.Xna.Framework.Color
---@param property CS.Barotrauma.SerializableProperty
---@param entity CS.Barotrauma.ISerializableEntity
---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.SubEditorScreen.CreatePropertyColorPicker(originalColor, property, entity) end

---@private
function CS.Barotrauma.SubEditorScreen.CreateSaveAssemblyScreen() end

---@private
---@param quickSave? boolean
function CS.Barotrauma.SubEditorScreen.CreateSaveScreen(quickSave) end

---@private
function CS.Barotrauma.SubEditorScreen.CreateUI() end

---@param offset CS.Microsoft.Xna.Framework.Point
---@param onWireSelected fun(component: CS.Barotrauma.GUIComponent, obj: any): boolean
---@return CS.Barotrauma.GUIFrame
function CS.Barotrauma.SubEditorScreen.CreateWiringPanel(offset, onWireSelected) end

---@protected
function CS.Barotrauma.SubEditorScreen.DeselectEditorSpecific() end

---@param type CS.Barotrauma.SubmarineType
---@return CS.System.Type
function CS.Barotrauma.SubEditorScreen.DetermineSubFileType(type) end

---@private
function CS.Barotrauma.SubEditorScreen.DisplayAutoSavePrompt() end

--- This is called when the game should draw itself.
---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.SubEditorScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, cam: CS.Barotrauma.Camera, sizeX: number, sizeY: number, zoomTreshold: boolean)
function CS.Barotrauma.SubEditorScreen.DrawGrid(spriteBatch) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param cam CS.Barotrauma.Camera
---@param playableAreaSize number
---@param color CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.SubEditorScreen.DrawOutOfBoundsArea(spriteBatch, cam, playableAreaSize, color) end

---@private
---@param entities fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.SubEditorScreen.EntityAddedOrDeleted(entities) end

---@private
---@param filter string
function CS.Barotrauma.SubEditorScreen.FilterEntities(filter) end

---@private
---@param subList CS.Barotrauma.GUIListBox
---@param filter string
function CS.Barotrauma.SubEditorScreen.FilterSubs(subList, filter) end

---@private
---@return boolean
function CS.Barotrauma.SubEditorScreen.GenerateWaypoints() end

---@param entity CS.Barotrauma.MapEntity
---@return fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.SubEditorScreen.GetEntitiesInSameLayer(entity) end

---@private
---@param subInfo CS.Barotrauma.SubmarineInfo
---@return CS.Barotrauma.ExtraSubmarineInfo
function CS.Barotrauma.SubEditorScreen.GetExtraSubmarineInfo(subInfo) end

---@private
---@return fun(): CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubEditorScreen.GetLoadableSubs() end

---@private
---@param sub CS.Barotrauma.SubmarineInfo
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.SubEditorScreen.GetLocalPackageThatOwnsSub(sub) end

---@private
---@param sub CS.Barotrauma.SubmarineInfo
---@param packages fun(): CS.Barotrauma.ContentPackage
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.SubEditorScreen.GetPackageThatOwnsSub(sub, packages) end

---@private
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.SubEditorScreen.GetSelectedHullVolume() end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubEditorScreen.GetSelectionCenter() end

---@private
---@return string
function CS.Barotrauma.SubEditorScreen.GetSubDescription() end

---@private
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.SubEditorScreen.GetTotalHullVolume() end

---@private
---@param sub CS.Barotrauma.SubmarineInfo
---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.SubEditorScreen.GetWorkshopPackageThatOwnsSub(sub) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.SubEditorScreen.HitLoadSubButton(button, obj) end

---@private
---@param sub CS.Barotrauma.SubmarineInfo
---@return boolean
function CS.Barotrauma.SubEditorScreen.IsDLCSub(sub) end

---@param entity CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.SubEditorScreen.IsLayerLinked(entity) end

---@param entity CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.SubEditorScreen.IsLayerVisible(entity) end

--- GUI.MouseOn doesn't get updated while holding primary mouse and we need it to
---@return boolean
function CS.Barotrauma.SubEditorScreen.IsMouseOnEditorGUI() end

---@return boolean
function CS.Barotrauma.SubEditorScreen.IsSubEditor() end

---@param subcategory string
---@return boolean
function CS.Barotrauma.SubEditorScreen.IsSubcategoryHidden(subcategory) end

---@private
---@param sub CS.Barotrauma.SubmarineInfo
---@return boolean
function CS.Barotrauma.SubEditorScreen.IsVanillaSub(sub) end

---@return boolean
function CS.Barotrauma.SubEditorScreen.IsWiringMode() end

--- Recovers the auto saved submarine AutoSave
---@private
---@param userData any
function CS.Barotrauma.SubEditorScreen.LoadAutoSave(userData) end

--- Loads an item assembly and only returns items which are not inside other inventories. This is to prevent us from trying to place for example Oxygen Tanks inside an inventory when it's already inside a diving suit.
---@private
---@param assemblyPrefab CS.Barotrauma.ItemAssemblyPrefab
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.SubEditorScreen.LoadItemAssemblyInventorySafe(assemblyPrefab) end

---@param info CS.Barotrauma.SubmarineInfo
---@param checkIdConflicts? boolean
function CS.Barotrauma.SubEditorScreen.LoadSub(info, checkIdConflicts) end

---@private
---@param layer string
---@param content CS.Barotrauma.MapEntity[]
function CS.Barotrauma.SubEditorScreen.MoveToLayer(layer, content) end

---@param filePath string
---@param extension string
function CS.Barotrauma.SubEditorScreen.OnFileDropped(filePath, extension) end

---@private
---@param entityCategory CS.Barotrauma.MapEntityCategory | nil
function CS.Barotrauma.SubEditorScreen.OpenEntityMenu(entityCategory) end

--- Tries to open an item in the submarine editor using the dummy character
---@private
---@param item CS.Barotrauma.Item
function CS.Barotrauma.SubEditorScreen.OpenItem(item) end

---@private
---@param sub CS.Barotrauma.SubmarineInfo
---@param package CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.SubEditorScreen.PackageOwnsSub(sub, package) end

---@private
---@param text string
---@param pos CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.SubEditorScreen.PasteAssembly(text, pos) end

function CS.Barotrauma.SubEditorScreen.ReconstructLayers() end

---@private
---@param amount integer
function CS.Barotrauma.SubEditorScreen.Redo(amount) end

---@private
---@param p CS.Barotrauma.ContentPackage
function CS.Barotrauma.SubEditorScreen.ReloadModifiedPackage(p) end

---@private
function CS.Barotrauma.SubEditorScreen.RemoveDummyCharacter() end

---@private
---@param original string
---@param newName string
function CS.Barotrauma.SubEditorScreen.RenameLayer(original, newName) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.SubEditorScreen.SaveAssembly(button, obj) end

---@param width integer
---@param height integer
---@param filePath string
function CS.Barotrauma.SubEditorScreen.SaveScreenShot(width, height, filePath) end

---@private
---@param packageToSaveTo CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.SubEditorScreen.SaveSub(packageToSaveTo) end

---@private
---@param name string
---@param packageToSaveTo CS.Barotrauma.ContentPackage
---@return boolean
function CS.Barotrauma.SubEditorScreen.SaveSubToFile(name, packageToSaveTo) end

---@overload fun(enableAutoSave?: boolean, useBackupSubmarineInfo?: boolean)
function CS.Barotrauma.SubEditorScreen.Select() end

---@private
---@param selected CS.Barotrauma.GUIComponent
---@param userData any
---@return boolean
function CS.Barotrauma.SubEditorScreen.SelectLinkedSub(selected, userData) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param obj any
---@return boolean
function CS.Barotrauma.SubEditorScreen.SelectPrefab(component, obj) end

---@private
---@param component CS.Barotrauma.GUIComponent
---@param userData any
---@return boolean
function CS.Barotrauma.SubEditorScreen.SelectWire(component, userData) end

---@private
---@param layerName string
---@param isVisible boolean
function CS.Barotrauma.SubEditorScreen.SetLayerVisibility(layerName, isVisible) end

---@param newMode CS.Barotrauma.SubEditorScreen.Mode
function CS.Barotrauma.SubEditorScreen.SetMode(newMode) end

--- Selects the matching tickbox in the "show entities" panel, which also toggles the visibility on (e.g. "hull", "waypoint").
---@param tickBoxUserData string
function CS.Barotrauma.SubEditorScreen.ShowEntityType(tickBoxUserData) end

---@private
function CS.Barotrauma.SubEditorScreen.SnapToGrid() end

---@param command CS.Barotrauma.Command
function CS.Barotrauma.SubEditorScreen.StoreCommand(command) end

--- Teleports the dummy character to the specified position
---@private
---@param pos CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubEditorScreen.TeleportDummyCharacter(pos) end

---@private
---@param button CS.Barotrauma.GUIButton
---@param obj any
---@return boolean
function CS.Barotrauma.SubEditorScreen.TestSubmarine(button, obj) end

---@private
---@param sub CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubEditorScreen.TryDeleteSub(sub) end

---@private
---@param amount integer
function CS.Barotrauma.SubEditorScreen.Undo(amount) end

--- Allows the game to run logic such as updating the world, checking for collisions, gathering input, and playing audio.
---@param deltaTime number
function CS.Barotrauma.SubEditorScreen.Update(deltaTime) end

---@private
function CS.Barotrauma.SubEditorScreen.UpdateEntityList() end

---@private
function CS.Barotrauma.SubEditorScreen.UpdateLayerPanel() end

function CS.Barotrauma.SubEditorScreen.UpdateUndoHistoryPanel() end

---@class CS.Barotrauma.SubEditorScreen.LayerData
---@field IsGrouped boolean
---@field IsVisible boolean
---@overload fun(IsVisible?: boolean, IsGrouped?: boolean): CS.Barotrauma.SubEditorScreen.LayerData
CS.Barotrauma.SubEditorScreen.LayerData = {}

---@enum CS.Barotrauma.SubEditorScreen.Mode
CS.Barotrauma.SubEditorScreen.Mode = {
    Default = 0,
    Wiring = 1,
}

---@class CS.Barotrauma.SubEditorScreen.TransformData
---@field LightRanges table<CS.Barotrauma.Items.Components.LightComponent, number>
---@field Pos CS.Microsoft.Xna.Framework.Vector2
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field RotationRad number
---@field Scale number
---@field TexOffset CS.Microsoft.Xna.Framework.Vector2 | nil
---@field TextScales table<CS.Barotrauma.Items.Components.ItemLabel, number>
---@field TurretLimits table<CS.Barotrauma.Items.Components.Turret, CS.Microsoft.Xna.Framework.Vector2>
---@field Wires table<CS.Barotrauma.Items.Components.Wire, CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2[], number>>
---@overload fun(Scale: number, RotationRad: number, Pos: CS.Microsoft.Xna.Framework.Vector2, Rect: CS.Microsoft.Xna.Framework.Rectangle, TexOffset: (CS.Microsoft.Xna.Framework.Vector2 | nil), Wires: table<CS.Barotrauma.Items.Components.Wire, CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2[], number>>, TextScales: table<CS.Barotrauma.Items.Components.ItemLabel, number>, LightRanges: table<CS.Barotrauma.Items.Components.LightComponent, number>, TurretLimits: table<CS.Barotrauma.Items.Components.Turret, CS.Microsoft.Xna.Framework.Vector2>): CS.Barotrauma.SubEditorScreen.TransformData
CS.Barotrauma.SubEditorScreen.TransformData = {}

---@enum CS.Barotrauma.SubEditorScreen.WarningType
CS.Barotrauma.SubEditorScreen.WarningType = {
    NoWaypoints = 0,
    NoHulls = 1,
    DisconnectedVents = 2,
    NoHumanSpawnpoints = 3,
    NoCargoSpawnpoints = 4,
    NoBallastTag = 5,
    NonLinkedGaps = 6,
    NoHiddenContainers = 7,
    InsufficientFreeConnectionsWarning = 8,
    StructureCount = 9,
    WallCount = 10,
    ItemCount = 11,
    LightCount = 12,
    ShadowCastingLightCount = 13,
    WaterInHulls = 14,
    LowOxygenOutputWarning = 15,
    TooLargeForEndGame = 16,
    NotEnoughContainers = 17,
    NoSuitableBrainRooms = 18,
    WaypointInLayer = 19,
    DisconnectedWaypointNetworks = 20,
}

---@class CS.Barotrauma.Submarine: CS.Barotrauma.Entity
--- In PvP, the sub of the second player; in sub vs sub missions, the enemy sub.
---@field AnotherMainSub CS.Barotrauma.Submarine
--- Is the sub at the depth where cosmetic effects (e.g. camera shake) start to appear due to the pressure?
---@field AtCosmeticDamageDepth boolean
--- Is the sub at the depth where it starts to take damage to appear due to the pressure?
---@field AtDamageDepth boolean
---@field AtEitherExit boolean
---@field AtEndExit boolean
---@field AtStartExit boolean
--- Extents of the solid items/structures (ones with a physics body) and hulls
---@field Borders CS.Microsoft.Xna.Framework.Rectangle
---@field DockedTo fun(): CS.Barotrauma.Submarine
---@field DrawPosition CS.Microsoft.Xna.Framework.Vector2
---@field ExitPoints fun(): CS.Barotrauma.WayPoint
---@field FlippedX boolean
---@field GodMode boolean
---@field HiddenSubPosition CS.Microsoft.Xna.Framework.Vector2
---@field HullVertices CS.Microsoft.Xna.Framework.Vector2[]
--- Tags that were present in the id cards initially spawning in the sub (e.g. tags of pre-placed id cards in a wreck or abandoned outpost).
---@field IDCardTagsOriginallyInSub fun(): CS.Barotrauma.Identifier
---@field IdOffset integer
---@field ImmuneToBallastFlora boolean
---@field Info CS.Barotrauma.SubmarineInfo
--- Is the submarine above the upper boundary of the level ("outside bounds", where the submarine shouldn't be able to get to normally)? E.g. respawn shuttles are moved above the level when they despawn.
---@field IsAboveLevel boolean
---@field IsRespawnShuttle boolean
---@field LastPickedFixture CS.FarseerPhysics.Dynamics.Fixture
---@field LastPickedFraction number
---@field LastPickedNormal CS.Microsoft.Xna.Framework.Vector2
---@field LastPickedPosition CS.Microsoft.Xna.Framework.Vector2
---@field Loaded CS.Barotrauma.Submarine[]
---@field Loading boolean
--- Note that this can be null in some situations, e.g. editors and missions that don't load a submarine.
---@field MainSub CS.Barotrauma.Submarine
---@field private OutdoorNodes CS.Barotrauma.PathNode[]
---@field PhysicsBody CS.Barotrauma.PhysicsBody
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field RealWorldCrushDepth number
--- How deep down the sub is from the surface of Europa in meters (affected by level type, does not correspond to "actual" coordinate systems)
---@field RealWorldDepth number
--- If enabled, items in this sub that require an id card only accept id cards whose SubmarineSpecificID matches this sub's SubmarineSpecificIDTag, even if the item only requires the generic "idcard" identifier. Not saved, needs to be set at runtime (e.g. by a mission) on both the server and clients.
---@field RequireSubmarineSpecificIdCards boolean
---@field SimPosition CS.Microsoft.Xna.Framework.Vector2
---@field SubBody CS.Barotrauma.SubmarineBody
---@field SubmarineSpecificIDTag integer
---@field TeamID CS.Barotrauma.CharacterTeamType
---@field TurretAI CS.Barotrauma.SubmarineTurretAI
---@field Unloading boolean
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@field VisibleBorders CS.Microsoft.Xna.Framework.Rectangle
---@field VisibleEntities fun(): CS.Barotrauma.MapEntity
---@field WorldPosition CS.Microsoft.Xna.Framework.Vector2
---@field WreckAI CS.Barotrauma.WreckAI
--- Can be used by mods to allow selling items or using them as materials for upgrades from subs other than the main sub.
---@field AllowSellingItems boolean
---@field ConnectedDockingPorts table<CS.Barotrauma.Submarine, CS.Barotrauma.Items.Components.DockingPort>
---@field Faction CS.Barotrauma.Identifier
---@field ForcedOutpostModuleWayPoints CS.Barotrauma.WayPoint[]
---@field OutpostModules CS.Barotrauma.PlacedModule[]
---@field ShowSonarMarker boolean
---@field private ballastFloraTimer number
---@field private connectedSubs fun(): CS.Barotrauma.Submarine
---@field private entityGrid CS.Barotrauma.EntityGrid
---@field private exitPoints CS.Barotrauma.WayPoint[]
---@field private flippedX boolean
---@field private idCardTagsOriginallyInSub fun(): CS.Barotrauma.Identifier
---@field private layerPositionModifiers table<CS.Barotrauma.Identifier, CS.Barotrauma.Submarine.LayerPositionModifier>
---@field private networkUpdateTimer number
---@field private obstructedNodes table<CS.Barotrauma.Submarine, fun(): CS.Barotrauma.PathNode>
---@field private outdoorNodes CS.Barotrauma.PathNode[]
---@field private prevPosition CS.Microsoft.Xna.Framework.Vector2
---@field private realWorldCrushDepth number | nil
---@field private subBody CS.Barotrauma.SubmarineBody
---@field private submarineSpecificIDTag integer | nil
---@field private upgradeEventIdentifier CS.Barotrauma.Identifier
--- Interval at which we force culled entites to be updated, regardless if the camera has moved
---@field private CullInterval number
--- Margin applied around the view area when culling entities (i.e. entities that are this far outside the view are still considered visible)
---@field private CullMargin integer
--- Update entity culling when any corner of the view has moved more than this
---@field private CullMoveThreshold integer
---@field DamageEffectCutoff number
---@field GridSize CS.Microsoft.Xna.Framework.Vector2
---@field HiddenSubStartPosition CS.Microsoft.Xna.Framework.Vector2
---@field LockX boolean
---@field LockY boolean
---@field MainSubs CS.Barotrauma.Submarine[]
---@field private bodies CS.FarseerPhysics.Dynamics.Body[]
---@field private bodyDist table<CS.FarseerPhysics.Dynamics.Body, number>
---@field private checkSubmarineBorders fun(): CS.Barotrauma.Submarine
---@field private depthSortedDamageable CS.Barotrauma.Structure[]
---@field private lastPickedFixture CS.FarseerPhysics.Dynamics.Fixture
---@field private lastPickedFraction number
---@field private lastPickedNormal CS.Microsoft.Xna.Framework.Vector2
---@field private lastPickedPosition CS.Microsoft.Xna.Framework.Vector2
---@field private loaded CS.Barotrauma.Submarine[]
---@field private prevCullArea CS.Microsoft.Xna.Framework.Rectangle
---@field private prevCullTime number
---@field private visibleEntities CS.Barotrauma.MapEntity[]
---@field private visibleSubs fun(): CS.Barotrauma.Submarine
---@overload fun(info: CS.Barotrauma.SubmarineInfo, showErrorMessages?: boolean, loadEntities: (fun(arg: CS.Barotrauma.Submarine): CS.Barotrauma.MapEntity[]), linkedRemap: CS.Barotrauma.IdRemap): CS.Barotrauma.Submarine
CS.Barotrauma.Submarine = {}

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.AbsRect(pos, size) end

---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param size CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.RectangleF
function CS.Barotrauma.Submarine.AbsRectF(pos, size) end

---@param force CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.ApplyForce(force) end

---@param identifier CS.Barotrauma.Identifier
---@param deltaTime number
---@param probability number
function CS.Barotrauma.Submarine.AttemptBallastFloraInfection(identifier, deltaTime, probability) end

---@return integer
function CS.Barotrauma.Submarine.CalculateBasePrice() end

---@param onlyHulls? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.CalculateDimensions(onlyHulls) end

---@param sub CS.Barotrauma.Submarine
---@param dockedSub CS.Barotrauma.Submarine
---@return CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.Submarine.CalculateDockOffset(sub, dockedSub) end

---@private
---@param fixture CS.FarseerPhysics.Dynamics.Fixture
---@param ignoredBodies fun(): CS.FarseerPhysics.Dynamics.Body
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category | nil
---@param ignoreSensors? boolean
---@param customPredicate fun(obj: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@return boolean
function CS.Barotrauma.Submarine.CheckFixtureCollision(fixture, ignoredBodies, collisionCategory, ignoreSensors, customPredicate) end

function CS.Barotrauma.Submarine.CheckForErrors() end

---@return boolean
function CS.Barotrauma.Submarine.CheckFuel() end

---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param ignoreLevel? boolean
---@param ignoreSubs? boolean
---@param ignoreSensors? boolean
---@param ignoreDisabledWalls? boolean
---@param ignoreBranches? boolean
---@param blocksVisibilityPredicate fun(obj: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Submarine.CheckVisibility(rayStart, rayEnd, ignoreLevel, ignoreSubs, ignoreSensors, ignoreDisabledWalls, ignoreBranches, blocksVisibilityPredicate) end

function CS.Barotrauma.Submarine.CleanUpStaticReferences() end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Submarine.ClientEventRead(msg, sendingTime) end

---@param msg CS.Barotrauma.Networking.IReadMessage
---@param sendingTime number
function CS.Barotrauma.Submarine.ClientReadPosition(msg, sendingTime) end

---@param mainHull CS.Barotrauma.Hull
---@param linkedHulls fun(): CS.Barotrauma.Hull
---@param parent CS.Barotrauma.GUIComponent
---@param worldBorders CS.Microsoft.Xna.Framework.Rectangle
---@return CS.Barotrauma.Items.Components.MiniMapHullData
function CS.Barotrauma.Submarine.ConstructLinkedHulls(mainHull, linkedHulls, parent, worldBorders) end

---@deprecated
---@param parent CS.Barotrauma.GUIComponent
---@param pointsOfInterest fun(): CS.Barotrauma.Entity
---@param ignoreOutpost? boolean
function CS.Barotrauma.Submarine.CreateMiniMap(parent, pointsOfInterest, ignoreOutpost) end

--- Creates an AI that operates all the turrets on a sub, same as Thalamus but only operates the turrets.
---@return boolean
function CS.Barotrauma.Submarine.CreateTurretAI() end

---@return boolean
function CS.Barotrauma.Submarine.CreateWreckAI() end

---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.Submarine.CullEntities(cam) end

---@protected
---@param id integer
---@param submarine CS.Barotrauma.Submarine
---@return integer
function CS.Barotrauma.Submarine.DetermineID(id, submarine) end

--- Permanently disables obstructed waypoints obstructed by the level.
---@overload fun(otherSub: CS.Barotrauma.Submarine)
function CS.Barotrauma.Submarine.DisableObstructedWayPoints() end

function CS.Barotrauma.Submarine.DisableWreckAI() end

function CS.Barotrauma.Submarine.Dispose() end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
function CS.Barotrauma.Submarine.Draw(spriteBatch, editing) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
---@param predicate fun(obj: CS.Barotrauma.MapEntity): boolean
function CS.Barotrauma.Submarine.DrawBack(spriteBatch, editing, predicate) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param damageEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@param editing? boolean
---@param predicate fun(obj: CS.Barotrauma.MapEntity): boolean
function CS.Barotrauma.Submarine.DrawDamageable(spriteBatch, damageEffect, editing, predicate) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
---@param predicate fun(obj: CS.Barotrauma.MapEntity): boolean
function CS.Barotrauma.Submarine.DrawFront(spriteBatch, editing, predicate) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param gridCells integer
---@param gridCenter CS.Microsoft.Xna.Framework.Vector2
---@param roundedGridCenter CS.Microsoft.Xna.Framework.Vector2
---@param alpha? number
---@param color CS.Microsoft.Xna.Framework.Color | nil
function CS.Barotrauma.Submarine.DrawGrid(spriteBatch, gridCells, gridCenter, roundedGridCenter, alpha, color) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param editing? boolean
---@param predicate fun(obj: CS.Barotrauma.MapEntity): boolean
---@param depth? number
function CS.Barotrauma.Submarine.DrawPaintedColors(spriteBatch, editing, predicate, depth) end

---@param factionIdentifier CS.Barotrauma.Identifier
function CS.Barotrauma.Submarine.EnableFactionSpecificEntities(factionIdentifier) end

function CS.Barotrauma.Submarine.EnableMaintainPosition() end

--- Only affects temporarily disabled waypoints.
---@param otherSub CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.EnableObstructedWaypoints(otherSub) end

---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param ignoreOutposts? boolean
---@param ignoreOutsideLevel? boolean
---@param ignoreRespawnShuttle? boolean
---@param teamType CS.Barotrauma.CharacterTeamType | nil
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.FindClosest(worldPosition, ignoreOutposts, ignoreOutsideLevel, ignoreRespawnShuttle, teamType) end

---@param item CS.Barotrauma.Item
---@param onlyPrimary boolean
---@param checkTransferConditions? boolean
---@param allowConnectedSubs? boolean
---@return CS.Barotrauma.Item
function CS.Barotrauma.Submarine.FindContainerFor(item, onlyPrimary, checkTransferConditions, allowConnectedSubs) end

--- Finds the sub whose world borders contain the position.
---@param worldPosition CS.Microsoft.Xna.Framework.Vector2
---@param inflate? number
---@param excludedSub CS.Barotrauma.Submarine
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.FindContaining(worldPosition, inflate, excludedSub) end

--- Finds the sub whose borders contain the position. Note that this method uses the "actual" position of the sub outside the level: only use this if the position is in a submarine's local coordinate space!
---@param position CS.Microsoft.Xna.Framework.Vector2
---@param inflate? number
---@param excludedSub CS.Barotrauma.Submarine
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.FindContainingInLocalCoordinates(position, inflate, excludedSub) end

---@param spawnPos CS.Microsoft.Xna.Framework.Vector2
---@param submarineSize CS.Microsoft.Xna.Framework.Point | nil
---@param subDockingPortOffset? number
---@param verticalMoveDir? integer
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.FindSpawnPos(spawnPos, submarineSize, subDockingPortOffset, verticalMoveDir) end

---@param parents CS.Barotrauma.Submarine[]
function CS.Barotrauma.Submarine.FlipX(parents) end

---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.Submarine.ForceRemoveFromVisibleEntities(entity) end

function CS.Barotrauma.Submarine.ForceVisibilityRecheck() end

--- Finds the waypoints that belong to this sub but are outside it (= the "circle of waypoints" going around the sub/outpost), and generates path nodes for them. Used for checking when the paths become obstructed by e.g. an outpost the sub is docked to.
function CS.Barotrauma.Submarine.GenerateOutdoorNodes() end

---@param submarineElement CS.System.Xml.Linq.XElement
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.GetBorders(submarineElement) end

---@return CS.System.ValueTuple<CS.Barotrauma.Items.Components.ItemContainer, integer>[]
function CS.Barotrauma.Submarine.GetCargoContainers() end

--- Returns a list of all submarines that are connected to this one via docking ports, including this sub.
---@return fun(): CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.GetConnectedSubs() end

---@private
---@param subs fun(): CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.GetConnectedSubsRecursive(subs) end

--- Returns a rect that contains the borders of this sub and all subs docked to it, excluding outposts
---@param allowDifferentTeam? boolean
---@param ignoreOutposts? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.GetDockedBorders(allowDifferentTeam, ignoreOutposts) end

---@private
---@param allowDifferentTeam boolean
---@param ignoreOutposts? boolean
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.Submarine.GetDockedBordersRecursive(allowDifferentTeam, ignoreOutposts) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.Gap[]
function CS.Barotrauma.Submarine.GetGaps(alsoFromConnectedSubs) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.Hull[]
function CS.Barotrauma.Submarine.GetHulls(alsoFromConnectedSubs) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.Submarine.GetItems(alsoFromConnectedSubs) end

---@param layer CS.Barotrauma.Identifier
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.GetLayerVelocity(layer) end

---@return integer
function CS.Barotrauma.Submarine.GetLightCount() end

---@param from CS.Barotrauma.ISpatialEntity
---@param to CS.Barotrauma.ISpatialEntity
---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2 | nil
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(targetSimPos: CS.Microsoft.Xna.Framework.Vector2, fromSub: CS.Barotrauma.Submarine, toSub: CS.Barotrauma.Submarine): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.GetRelativeSimPosition(from, to, targetWorldPos) end

---@param targetWorldPos CS.Microsoft.Xna.Framework.Vector2
---@param fromSub CS.Barotrauma.Submarine
---@param toSub CS.Barotrauma.Submarine
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.GetRelativeSimPositionFromWorldPosition(targetWorldPos, fromSub, toSub) end

---@return integer
function CS.Barotrauma.Submarine.GetShadowCastingLightCount() end

---@param teamPerks CS.Barotrauma.DisembarkPerkPrefab[]
---@return CS.Barotrauma.PerkBehaviors.SubItemSwapPerk[]
function CS.Barotrauma.Submarine.GetSubItemSwapPerksFromTeamPerks(teamPerks) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.Structure[]
function CS.Barotrauma.Submarine.GetWalls(alsoFromConnectedSubs) end

---@param alsoFromConnectedSubs boolean
---@return CS.Barotrauma.WayPoint[]
function CS.Barotrauma.Submarine.GetWaypoints(alsoFromConnectedSubs) end

---@private
---@return boolean
function CS.Barotrauma.Submarine.HasDisconnectedWaypointNetworks() end

---@private
---@param outpost CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Submarine.IsAtOutpostExit(outpost) end

--- Returns true if the sub is same as the other, or connected to it via docking ports.
---@param otherSub CS.Barotrauma.Submarine
---@return boolean
function CS.Barotrauma.Submarine.IsConnectedTo(otherSub) end

---@param entity CS.Barotrauma.MapEntity
---@param includingConnectedSubs boolean
---@param allowDifferentTeam? boolean
---@param allowDifferentType? boolean
---@return boolean
function CS.Barotrauma.Submarine.IsEntityFoundOnThisSub(entity, includingConnectedSubs, allowDifferentTeam, allowDifferentType) end

--- Would the entity be written to the XML when this submarine is saved using XElement)?
---@param e CS.Barotrauma.MapEntity
---@return boolean
function CS.Barotrauma.Submarine.IsEntitySavedWithSubmarine(e) end

---@param body CS.FarseerPhysics.Dynamics.Body
---@return number
function CS.Barotrauma.Submarine.LastPickedBodyDist(body) end

---@param layer CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Submarine.LayerExists(layer) end

---@param layer CS.Barotrauma.Identifier
---@return boolean
function CS.Barotrauma.Submarine.LayerExistsInAnySub(layer) end

---@param info CS.Barotrauma.SubmarineInfo
---@param unloadPrevious boolean
---@param linkedRemap CS.Barotrauma.IdRemap
---@return CS.Barotrauma.Submarine
function CS.Barotrauma.Submarine.Load(info, unloadPrevious, linkedRemap) end

function CS.Barotrauma.Submarine.MakeWreck() end

---@param cam CS.Barotrauma.Camera
---@param sub CS.Barotrauma.Submarine
---@param mousePos CS.Microsoft.Xna.Framework.Vector2 | nil
---@param round? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.MouseToWorldGrid(cam, sub, mousePos, round) end

function CS.Barotrauma.Submarine.NeutralizeBallast() end

---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param ignoredBodies fun(): CS.FarseerPhysics.Dynamics.Body
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category | nil
---@param ignoreSensors? boolean
---@param customPredicate fun(obj: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@param allowInsideFixture? boolean
---@return fun(): CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Submarine.PickBodies(rayStart, rayEnd, ignoredBodies, collisionCategory, ignoreSensors, customPredicate, allowInsideFixture) end

---@param rayStart CS.Microsoft.Xna.Framework.Vector2
---@param rayEnd CS.Microsoft.Xna.Framework.Vector2
---@param ignoredBodies fun(): CS.FarseerPhysics.Dynamics.Body
---@param collisionCategory CS.FarseerPhysics.Dynamics.Category | nil
---@param ignoreSensors? boolean
---@param customPredicate fun(obj: CS.FarseerPhysics.Dynamics.Fixture): boolean
---@param allowInsideFixture? boolean
---@return CS.FarseerPhysics.Dynamics.Body
function CS.Barotrauma.Submarine.PickBody(rayStart, rayEnd, ignoredBodies, collisionCategory, ignoreSensors, customPredicate, allowInsideFixture) end

---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param pos CS.Microsoft.Xna.Framework.Vector2
---@param inclusive? boolean
---@return boolean
function CS.Barotrauma.Submarine.RectContains(rect, pos, inclusive) end

---@param rect1 CS.Microsoft.Xna.Framework.Rectangle
---@param rect2 CS.Microsoft.Xna.Framework.Rectangle
---@param inclusive? boolean
---@return boolean
---@overload fun(rect1: CS.Microsoft.Xna.Framework.RectangleF, rect2: CS.Microsoft.Xna.Framework.RectangleF, inclusive?: boolean): boolean
function CS.Barotrauma.Submarine.RectsOverlap(rect1, rect2, inclusive) end

function CS.Barotrauma.Submarine.RefreshConnectedSubs() end

function CS.Barotrauma.Submarine.RefreshOutdoorNodes() end

function CS.Barotrauma.Submarine.Remove() end

---@param moveAmount CS.Microsoft.Xna.Framework.Vector2
---@param entities fun(): CS.Barotrauma.MapEntity
function CS.Barotrauma.Submarine.RepositionEntities(moveAmount, entities) end

--- Resets the cached crush depth calculated by the RealWorldCrushDepth getter. Call this to force it to be recalculated when it's next accessed.
function CS.Barotrauma.Submarine.ResetCachedCrushDepth() end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.Submarine.SaveToXElement(element) end

---@param realWorldCrushDepth number
function CS.Barotrauma.Submarine.SetCrushDepth(realWorldCrushDepth) end

---@param layer CS.Barotrauma.Identifier
---@param enabled boolean
---@param entities fun(): CS.Barotrauma.MapEntity
---@overload fun(layer: CS.Barotrauma.Identifier, enabled: boolean, shakeAmount?: number, acceleration: CS.Microsoft.Xna.Framework.Vector2, sendNetworkEvent?: boolean)
function CS.Barotrauma.Submarine.SetLayerEnabled(layer, enabled, entities) end

--- Set the team of the outpost and all parts connected to it (e.g. elevators, the docking port extension) to specified value
---@param outpost CS.Barotrauma.Submarine
---@param team CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.Submarine.SetOutpostTeam(outpost, team) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param checkd CS.Barotrauma.Submarine[]
---@param forceUndockFromStaticSubmarines? boolean
function CS.Barotrauma.Submarine.SetPosition(position, checkd, forceUndockFromStaticSubmarines) end

---@param position CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.SetPrevTransform(position) end

---@return string
function CS.Barotrauma.Submarine.ToString() end

---@param amount CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.Translate(amount) end

---@param filePath string
---@param previewImage CS.System.IO.MemoryStream
---@return boolean
function CS.Barotrauma.Submarine.TrySaveAs(filePath, previewImage) end

function CS.Barotrauma.Submarine.Unload() end

---@param deltaTime number
function CS.Barotrauma.Submarine.Update(deltaTime) end

---@param interpolate? boolean
function CS.Barotrauma.Submarine.UpdateTransform(interpolate) end

---@param position CS.Microsoft.Xna.Framework.Vector2
---@param sub CS.Barotrauma.Submarine
---@param round? boolean
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Submarine.VectorToWorldGrid(position, sub, round) end

---@generic T
---@param generic0 userdata
---@param includingConnectedSubs boolean
---@param list T[]
---@return T[]
---@overload fun(generic0: userdata, includingConnectedSubs: boolean, list: (fun(): T)): fun(): T
function CS.Barotrauma.Submarine.GetEntities(generic0, includingConnectedSubs, list) end

---@class CS.Barotrauma.Submarine.LayerPositionModifier
---@field Acceleration CS.Microsoft.Xna.Framework.Vector2
---@field AppliedOffset CS.Microsoft.Xna.Framework.Point
---@field CachedEntities CS.Barotrauma.MapEntity[]
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field ShakeAmount number
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@overload fun(CachedEntities: CS.Barotrauma.MapEntity[], AppliedOffset: CS.Microsoft.Xna.Framework.Point, Position: CS.Microsoft.Xna.Framework.Vector2, ShakeAmount: number, Acceleration: CS.Microsoft.Xna.Framework.Vector2, Velocity: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.Submarine.LayerPositionModifier
CS.Barotrauma.Submarine.LayerPositionModifier = {}

---@class CS.Barotrauma.SubmarineBody
--- Extents of the solid items/structures (ones with a physics body) and hulls. Also used as the dimensions of the submarine. Not suitable for culling: see VisibleBorders (client-only) for that.
---@field Borders CS.Microsoft.Xna.Framework.Rectangle
---@field HullVertices CS.Microsoft.Xna.Framework.Vector2[]
---@field Position CS.Microsoft.Xna.Framework.Vector2
---@field PositionBuffer CS.Barotrauma.PosInfo[]
---@field Submarine CS.Barotrauma.Submarine
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
--- Extents of everything drawn as a part of the submarine, used for culling. Unlike Borders, includes structures without a collider and the parts of item sprites that extend beyond the items (e.g. turret barrels).
---@field VisibleBorders CS.Microsoft.Xna.Framework.Rectangle
---@field Body CS.Barotrauma.PhysicsBody
---@field private damageSoundTimer number
---@field private depthDamageTimer number
---@field private forceUpwardsTimer number
---@field private impactQueue fun(): CS.Barotrauma.SubmarineBody.Impact
---@field private levelContacts CS.FarseerPhysics.Dynamics.Contacts.Contact[]
---@field private positionBuffer CS.Barotrauma.PosInfo[]
---@field private submarine CS.Barotrauma.Submarine
---@field CollidesWith CS.FarseerPhysics.Dynamics.Category
--- Camera shake and sounds start playing 500 meters before crush depth
---@field CosmeticDamageEffectThreshold number
---@field private ForceUpwardsDelay number
---@field private Friction number
---@field private HorizontalDrag number
---@field private ImpactDamageMultiplier number
---@field private MaxCollisionImpact number
---@field private MaxDrag number
---@field private MinCollisionImpact number
---@field private MinImpactLimbMass number
---@field NeutralBallastPercentage number
---@field private Restitution number
---@field private VerticalDrag number
---@overload fun(sub: CS.Barotrauma.Submarine, showErrorMessages?: boolean): CS.Barotrauma.SubmarineBody
CS.Barotrauma.SubmarineBody = {}

---@param force CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.ApplyForce(force) end

---@private
---@param impact number
---@param direction CS.Microsoft.Xna.Framework.Vector2
---@param impactPos CS.Microsoft.Xna.Framework.Vector2
---@param applyDamage? boolean
function CS.Barotrauma.SubmarineBody.ApplyImpact(impact, direction, impactPos, applyDamage) end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.CalculateBuoyancy() end

---@private
---@param minExtents CS.Microsoft.Xna.Framework.Vector2
---@param maxExtents CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.CalculateVisibleBorders(minExtents, maxExtents) end

---@private
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@param character CS.Barotrauma.Character
---@return boolean
function CS.Barotrauma.SubmarineBody.CheckCharacterCollision(contact, character) end

---@private
---@param deltaTime number
function CS.Barotrauma.SubmarineBody.ClientUpdatePosition(deltaTime) end

--- Moves away any character that is inside the bounding box of the sub (but not inside the sub)
---@private
---@param subTranslation CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.DisplaceCharacters(subTranslation) end

function CS.Barotrauma.SubmarineBody.FlipX() end

---@private
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.SubmarineBody.GenerateConvexHull() end

---@private
---@param body CS.Barotrauma.PhysicsBody
---@return fun(): CS.FarseerPhysics.Dynamics.Contacts.Contact
function CS.Barotrauma.SubmarineBody.GetLevelContacts(body) end

---@private
---@param impact CS.Barotrauma.SubmarineBody.Impact
---@param cell CS.Voronoi2.VoronoiCell
function CS.Barotrauma.SubmarineBody.HandleLevelCollision(impact, cell) end

---@private
---@param impact CS.Barotrauma.SubmarineBody.Impact
function CS.Barotrauma.SubmarineBody.HandleLevelCollisionProjSpecific(impact) end

---@private
---@param collision CS.Barotrauma.SubmarineBody.Impact
---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.SubmarineBody.HandleLimbCollision(collision, limb) end

---@private
---@param impact CS.Barotrauma.SubmarineBody.Impact
---@param otherSub CS.Barotrauma.Submarine
function CS.Barotrauma.SubmarineBody.HandleSubCollision(impact, otherSub) end

---@param f1 CS.FarseerPhysics.Dynamics.Fixture
---@param f2 CS.FarseerPhysics.Dynamics.Fixture
---@param contact CS.FarseerPhysics.Dynamics.Contacts.Contact
---@return boolean
function CS.Barotrauma.SubmarineBody.OnCollision(f1, f2, contact) end

---@private
---@param impactSimPos CS.Microsoft.Xna.Framework.Vector2
---@param impact number
---@param soundTag string
---@param hitStructure CS.Barotrauma.Structure
function CS.Barotrauma.SubmarineBody.PlayDamageSound(impactSimPos, impact, soundTag, hitStructure) end

---@private
---@param damagedStructures table<CS.Barotrauma.Structure, number>
---@param impactSimPos CS.Microsoft.Xna.Framework.Vector2
---@param impact number
---@param soundTag string
function CS.Barotrauma.SubmarineBody.PlayDamageSounds(damagedStructures, impactSimPos, impact, soundTag) end

function CS.Barotrauma.SubmarineBody.Remove() end

---@param position CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineBody.SetPosition(position) end

---@param deltaTime number
function CS.Barotrauma.SubmarineBody.Update(deltaTime) end

---@private
---@param deltaTime number
function CS.Barotrauma.SubmarineBody.UpdateDepthDamage(deltaTime) end

---@class CS.Barotrauma.SubmarineBody.Impact
---@field ImpactPos CS.Microsoft.Xna.Framework.Vector2
---@field Normal CS.Microsoft.Xna.Framework.Vector2
---@field Target CS.FarseerPhysics.Dynamics.Fixture
---@field Velocity CS.Microsoft.Xna.Framework.Vector2
---@overload fun(f1: CS.FarseerPhysics.Dynamics.Fixture, f2: CS.FarseerPhysics.Dynamics.Fixture, contact: CS.FarseerPhysics.Dynamics.Contacts.Contact): CS.Barotrauma.SubmarineBody.Impact
CS.Barotrauma.SubmarineBody.Impact = {}

---@enum CS.Barotrauma.SubmarineClass
CS.Barotrauma.SubmarineClass = {
    Undefined = 0,
    Scout = 1,
    Attack = 2,
    Transport = 3,
}

---@class CS.Barotrauma.SubmarineEncounterMission: CS.Barotrauma.Mission
---@field DisallowExploreOutsideOutpost boolean
---@field DisplayAsCompleted boolean
---@field DisplayAsFailed boolean
--- Names of layers that should be enabled in the mission submarine. Can be used to create e.g. non-faction-specific layers for pirate missions.
---@field EnableLayers fun(): CS.Barotrauma.Identifier
---@field Faction CS.Barotrauma.Identifier
---@field MissionSub CS.Barotrauma.Submarine
---@field MissionSubInfo CS.Barotrauma.SubmarineInfo
---@field SonarLabels fun(): CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Microsoft.Xna.Framework.Vector2>
--- Similar to DisallowMissionsOfSameType, but this doesn't prevent the mission from unlocking in the same level, only from spawning the submarine if a mission of the same type already spawned one (= i.e. can be used to make sure there's only one extra sub in the level).
---@field DisallowSubSpawnWithMissionsOfSameType boolean
---@field EncounterType CS.Barotrauma.EncounterType
--- Makes the submarine start hidden until an event uses UnhideSubmarineEncounterAction
---@field ShouldSubmarineStartHidden boolean
---@field Team CS.Barotrauma.CharacterTeamType
--- The condition that must be met for the mission to succeed.
---@field WinCondition CS.Barotrauma.Mission.MissionResultCondition
---@field private addedMissionDifficultyPerPlayer number
---@field private boardingDuration number
---@field private cargoContainersInSub CS.Barotrauma.Items.Components.ItemContainer[]
---@field private characterTypeConfig CS.Barotrauma.ContentXElement
---@field private currentBoardingState CS.Barotrauma.SubmarineEncounterMission.BoardingState
--- If enabled, the crew will turn hostile if you attempt to board their sub.
---@field private denyBoarding boolean
--- When set, the difficulty of the mission (= the selected sub and enemies) is based on the difficulty of the furthest level the player has explored.
---@field private difficultyBasedOnFurthestExploredLevel boolean
---@field private factionIdentifier CS.Barotrauma.Identifier
---@field private inSonarRange boolean
---@field private itemConfig CS.Barotrauma.ContentXElement
--- List of items that should infinitely respawn
---@field private itemSpawnsToRepeat CS.System.ValueTuple<CS.Barotrauma.Item, CS.Barotrauma.Items.Components.ItemContainer>[]
---@field private itemsSpawned boolean
---@field private lastSighting CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private levelData CS.Barotrauma.LevelData
---@field private maxForcedDifficulty number
---@field private minForcedDifficulty number
---@field private missionDifficulty number
---@field private patrolPositions CS.Microsoft.Xna.Framework.Vector2[]
---@field private shipCommandManager CS.Barotrauma.ShipCommandManager
---@field private shouldFlipSub boolean
---@field private sonarMarkerBehavior CS.Barotrauma.SubmarineEncounterMission.SonarBehavior
---@field private spawnPos CS.Microsoft.Xna.Framework.Vector2
---@field private spawnedItems CS.System.ValueTuple<CS.Barotrauma.ContentXElement, CS.Barotrauma.ContentXElement, CS.Barotrauma.Item>[]
--- Delay before the submarine crew starts acting (more specifically, delay before ShipCommandManager is enabled and starts giving tasks for the crew).
---@field private startDelay number
---@field private startTimer number
---@field private subCurrentlyHidden boolean
---@field private subSpawnDisallowed boolean
--- Reward defined in the enemy submarine file. Used if the reward is not defined in the XML of the mission.
---@field private submarineBasedReward integer
---@field private submarineSightingUpdateTimer number
--- If enabled, only the NPC crew's ID cards work inside the submarine.
---@field private submarineSpecificIdCards boolean
---@field private submarineTypeConfig CS.Barotrauma.ContentXElement
---@field private submarineWallModifierConfig CS.Barotrauma.ContentXElement
---@field private totalReputationGainFromAttackingMonster number
---@field private waitForClientsTimer number
--- Is the ShipCommandManager waiting to be enabled (due to startDelay, or clients still loading the round in MP)?
---@field private waitingToStart boolean
---@field private CompletedState integer
---@field private InitialState integer
---@field private MaxDifficulty number
--- Max time to wait for all clients to finish loading the round in MP before the crew starts acting.
---@field private MaxWaitForClientsToLoad number
---@field private RandomnessModifier number
---@field private ShipRandomnessModifier number
---@field private SubmarineFoundState integer
---@field private SubmarineSightingUpdateFrequency number
---@overload fun(prefab: CS.Barotrauma.MissionPrefab, locations: CS.Barotrauma.Location[], sub: CS.Barotrauma.Submarine): CS.Barotrauma.SubmarineEncounterMission
CS.Barotrauma.SubmarineEncounterMission = {}

---@param attackedCharacter CS.Barotrauma.Character
---@param attacker CS.Barotrauma.Character
---@param attackResult CS.Barotrauma.AttackResult
function CS.Barotrauma.SubmarineEncounterMission.CharacterAttacked(attackedCharacter, attacker, attackResult) end

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.SubmarineEncounterMission.ClientReadInitial(msg) end

---@private
---@return nil
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.SubmarineEncounterMission.CreateMissionPositions() end

---@protected
---@param transitionType CS.Barotrauma.CampaignMode.TransitionType
---@return boolean
function CS.Barotrauma.SubmarineEncounterMission.DetermineCompleted(transitionType) end

---@private
---@param item CS.Barotrauma.Item
function CS.Barotrauma.SubmarineEncounterMission.DisallowStealingIfNeeded(item) end

---@protected
---@param completed boolean
function CS.Barotrauma.SubmarineEncounterMission.EndMissionSpecific(completed) end

---@param sub CS.Barotrauma.Submarine
---@return number
function CS.Barotrauma.SubmarineEncounterMission.GetBaseReward(sub) end

---@private
---@param minAmount integer
---@param maxAmount integer
---@param levelDifficulty number
---@param rand CS.System.Random
---@return integer
function CS.Barotrauma.SubmarineEncounterMission.GetDifficultyModifiedAmount(minAmount, maxAmount, levelDifficulty, rand) end

---@private
---@param preferredDifficulty number
---@param levelDifficulty number
---@param randomnessModifier number
---@param rand CS.System.Random
---@return number
function CS.Barotrauma.SubmarineEncounterMission.GetDifficultyModifiedValue(preferredDifficulty, levelDifficulty, randomnessModifier, rand) end

---@private
---@param parentElement CS.System.Xml.Linq.XElement
---@param levelDifficulty number
---@param randomnessModifier number
---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.SubmarineEncounterMission.GetRandomDifficultyModifiedElement(parentElement, levelDifficulty, randomnessModifier) end

--- Have all the connected clients finished loading the round?
---@private
---@param deltaTime number
---@return boolean
function CS.Barotrauma.SubmarineEncounterMission.HaveClientsLoaded(deltaTime) end

---@private
function CS.Barotrauma.SubmarineEncounterMission.InitCrew() end

---@private
---@param commander CS.Barotrauma.HumanAIController
function CS.Barotrauma.SubmarineEncounterMission.InitShipCommandManager(commander) end

---@private
function CS.Barotrauma.SubmarineEncounterMission.InitSubmarine() end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parentElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.SubmarineEncounterMission.LoadItem(element, parentElement) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@param parentElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.SubmarineEncounterMission.LoadItemsRecursive(element, parentElement) end

---@private
---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubmarineEncounterMission.LoadSubmarineInfo() end

---@protected
---@param level CS.Barotrauma.Level
function CS.Barotrauma.SubmarineEncounterMission.StartMissionSpecific(level) end

---@param structure CS.Barotrauma.Structure
---@param damageAmount number
---@param attacker CS.Barotrauma.Character
function CS.Barotrauma.SubmarineEncounterMission.StructureDamaged(structure, damageAmount, attacker) end

---@param data CS.Barotrauma.LevelData
---@return boolean
function CS.Barotrauma.SubmarineEncounterMission.TryLoadSubmarine(data) end

function CS.Barotrauma.SubmarineEncounterMission.UnhideSubmarine() end

---@private
---@param deltaTime number
function CS.Barotrauma.SubmarineEncounterMission.UpdateBoardingChecks(deltaTime) end

---@protected
---@param deltaTime number
function CS.Barotrauma.SubmarineEncounterMission.UpdateMissionSpecific(deltaTime) end

---@private
function CS.Barotrauma.SubmarineEncounterMission.UpdateRepeatedItemSpawns() end

---@enum CS.Barotrauma.SubmarineEncounterMission.BoardingState
CS.Barotrauma.SubmarineEncounterMission.BoardingState = {
    None = 0,
    FirstWarningGiven = 1,
    SecondWarningGiven = 2,
    TurnHostile = 3,
}

---@enum CS.Barotrauma.SubmarineEncounterMission.SonarBehavior
CS.Barotrauma.SubmarineEncounterMission.SonarBehavior = {
    Hide = 0,
    Approximate = 1,
    Accurate = 2,
}

---@class CS.Barotrauma.SubmarineFile: CS.Barotrauma.BaseSubFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.SubmarineFile
CS.Barotrauma.SubmarineFile = {}

---@class CS.Barotrauma.SubmarineInfo
---@field AISubmarineInfo CS.Barotrauma.AISubmarineInfo
---@field AllowPreviewImage boolean
---@field BeaconStationInfo CS.Barotrauma.BeaconStationInfo
---@field CalculatingHash boolean
---@field CargoCapacity integer
---@field Description CS.Barotrauma.LocalizedString
---@field Dimensions CS.Microsoft.Xna.Framework.Vector2
---@field DisplayName CS.Barotrauma.LocalizedString
--- A random int that gets assigned when saving the sub. Used in mp campaign to verify that sub files match
---@field EqualityCheckVal integer
---@field FilePath string
---@field GameVersion CS.System.Version
---@field GetExtraSubmarineInfo CS.Barotrauma.ExtraSubmarineInfo
---@field InitialSuppliesSpawned boolean
---@field IsAIControlled boolean
---@field IsBeacon boolean
---@field IsCampaignCompatible boolean
---@field IsCampaignCompatibleIgnoreClass boolean
---@field IsFileCorrupted boolean
---@field IsManuallyOutfitted boolean
---@field IsOutpost boolean
---@field IsOutpostModule boolean
---@field IsPlayer boolean
---@field IsRuin boolean
---@field IsWreck boolean
--- Names of layers that get automatically hidden when loading the sub
---@field LayersHiddenByDefault fun(): CS.Barotrauma.Identifier
---@field LeftBehindSubDockingPortOccupied boolean
--- Note: Refreshed for loaded submarines when they are saved, when they are loaded, and on round end. If you need to refresh it, please use Submarine.CheckFuel() method!
---@field LowFuel boolean
---@field MD5Hash CS.Barotrauma.Md5Hash
--- Minimum reputation required for the faction that's selling the sub to buy this submarine.
---@field MinReputationToBuy integer
---@field Name string
---@field NoItems boolean
---@field OutpostGenerationParams CS.Barotrauma.OutpostGenerationParams
---@field OutpostModuleInfo CS.Barotrauma.OutpostModuleInfo
---@field OutpostTags fun(): CS.Barotrauma.Identifier
---@field Price integer
---@field RequiredContentPackagesInstalled boolean
---@field SaveToRemoteStorage boolean
---@field SavedSubmarines fun(): CS.Barotrauma.SubmarineInfo
--- Ruin modules are of type SubmarineType.OutpostModule, until the ruin generator (or the test game mode) sets them as ruins. This is a helper workaround check intended to be used only in the context of the sub editor and the test game mode, where ruins aren't generated.
---@field ShouldBeRuin boolean
--- Identifiers of the factions whose outposts this submarine can be sold in. If empty, can be sold in outposts belonging to any faction.
---@field SoldByFaction fun(): CS.Barotrauma.Identifier
---@field SubmarineElement CS.System.Xml.Linq.XElement
---@field SubmarinePathsWithRemoteStorage fun(): string
---@field SubsLeftBehind boolean
---@field Tags CS.Barotrauma.SubmarineTag
---@field Tier integer
---@field TriggerOutpostMissionEvents fun(): CS.Barotrauma.Identifier
---@field Type CS.Barotrauma.SubmarineType
---@field WreckInfo CS.Barotrauma.WreckInfo
---@field BlockedDockingPortIDs integer[]
---@field IsFromRemoteStorage boolean
---@field LastModifiedTime CS.System.DateTime
--- When enabled, the SubmarineElement until it is accessed.
---@field LazyLoad boolean
---@field LeftBehindDockingPortIDs integer[]
--- NPCs present in the current outpost, grouped by their identifier or tag.
---@field OutpostNPCs table<CS.Barotrauma.Identifier, CS.Barotrauma.Character[]>
---@field PreviewImage CS.Barotrauma.Sprite
---@field RecommendedCrewExperience CS.Barotrauma.SubmarineInfo.CrewExperienceLevel
---@field RecommendedCrewSizeMax integer
---@field RecommendedCrewSizeMin integer
---@field RequiredContentPackages fun(): string
---@field SubmarineClass CS.Barotrauma.SubmarineClass
---@field private hash CS.Barotrauma.Md5Hash
---@field private hashTask CS.System.Threading.Tasks.Task
---@field private requiredContentPackagesInstalled boolean | nil
---@field private soldByFaction fun(): CS.Barotrauma.Identifier
---@field private submarineElement CS.System.Xml.Linq.XElement
---@field private subsLeftBehind boolean | nil
---@field HighestTier integer
---@field MaxDescriptionLength integer
---@field MaxNameLength integer
---@field private savedSubmarines CS.Barotrauma.SubmarineInfo[]
---@overload fun(): CS.Barotrauma.SubmarineInfo
---@overload fun(sub: CS.Barotrauma.Submarine): CS.Barotrauma.SubmarineInfo
---@overload fun(original: CS.Barotrauma.SubmarineInfo): CS.Barotrauma.SubmarineInfo
---@overload fun(filePath: string, hash?: string, element: CS.System.Xml.Linq.XElement, tryLoad?: boolean, lazyLoad?: boolean): CS.Barotrauma.SubmarineInfo
CS.Barotrauma.SubmarineInfo = {}

--- Adds the NPC to the OutpostNPCs dictionary, using the NPC's prefab identifiers and tags and the "outpostnpc" tag as keys.
---@param npc CS.Barotrauma.Character
function CS.Barotrauma.SubmarineInfo.AddOutpostNPC(npc) end

---@param npc CS.Barotrauma.Character
---@param idOrTag CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineInfo.AddOutpostNPCIdentifierOrTag(npc, idOrTag) end

---@param tag CS.Barotrauma.SubmarineTag
function CS.Barotrauma.SubmarineInfo.AddTag(tag) end

---@param subInfo CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubmarineInfo.AddToSavedSubs(subInfo) end

---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SubmarineInfo.CheckSubsLeftBehind(element) end

---@param idOrTag CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineInfo.ClearOutpostNPCIdentifierOrTag(idOrTag) end

---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.SubmarineInfo.CreatePreviewWindow(parent) end

---@param parent CS.Barotrauma.GUIListBox
---@param font CS.Barotrauma.GUIFont
---@param includeTitle? boolean
---@param includeClass? boolean
---@param includeDescription? boolean
---@param includeCrushDepth? boolean
function CS.Barotrauma.SubmarineInfo.CreateSpecsWindow(parent, font, includeTitle, includeClass, includeDescription, includeCrushDepth) end

function CS.Barotrauma.SubmarineInfo.Dispose() end

---@return CS.Barotrauma.ContentPackage
function CS.Barotrauma.SubmarineInfo.FindPackage() end

---@param price integer
---@return integer
function CS.Barotrauma.SubmarineInfo.GetDefaultTier(price) end

---@return fun(): CS.Barotrauma.Character
function CS.Barotrauma.SubmarineInfo.GetOutpostNPCs() end

---@param location CS.Barotrauma.Location
---@param characterList fun(): CS.Barotrauma.Character
---@return integer
function CS.Barotrauma.SubmarineInfo.GetPrice(location, characterList) end

---@private
---@return number
---@overload fun(subInfo: CS.Barotrauma.SubmarineInfo, pendingSubInfo: CS.Barotrauma.SubmarineInfo.PendingSubInfo): number, CS.Barotrauma.SubmarineInfo.PendingSubInfo
function CS.Barotrauma.SubmarineInfo.GetSubCrushDepth() end

---@param tag CS.Barotrauma.SubmarineTag
---@return boolean
function CS.Barotrauma.SubmarineInfo.HasTag(tag) end

---@private
function CS.Barotrauma.SubmarineInfo.Init() end

---@private
function CS.Barotrauma.SubmarineInfo.InitProjectSpecific() end

---@private
function CS.Barotrauma.SubmarineInfo.InvalidateEventTargetCache() end

--- Calculated from SubmarineElement. Can be used when the sub hasn't been loaded and we can't access RealWorldCrushDepth.
---@return boolean
---@return number
function CS.Barotrauma.SubmarineInfo.IsCrushDepthDefinedInStructures() end

---@return boolean
function CS.Barotrauma.SubmarineInfo.IsVanillaSubmarine() end

function CS.Barotrauma.SubmarineInfo.OnNPCsChanged() end

---@param file string
---@return CS.System.Xml.Linq.XDocument
---@overload fun(file: string): CS.System.Xml.Linq.XDocument, CS.System.Exception
function CS.Barotrauma.SubmarineInfo.OpenFile(file) end

---@param filePath string
function CS.Barotrauma.SubmarineInfo.RefreshSavedSub(filePath) end

function CS.Barotrauma.SubmarineInfo.RefreshSavedSubs() end

function CS.Barotrauma.SubmarineInfo.Reload() end

---@param npc CS.Barotrauma.Character
---@param idOrTag CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineInfo.RemoveOutpostNPCIdentifierOrTag(npc, idOrTag) end

---@param filePath string
function CS.Barotrauma.SubmarineInfo.RemoveSavedSub(filePath) end

---@param tag CS.Barotrauma.SubmarineTag
function CS.Barotrauma.SubmarineInfo.RemoveTag(tag) end

---@param filePath string
---@param previewImage CS.System.IO.MemoryStream
function CS.Barotrauma.SubmarineInfo.SaveAs(filePath, previewImage) end

---@param factionIdentifiers fun(): CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineInfo.SetSoldByFaction(factionIdentifiers) end

---@param doc CS.System.Xml.Linq.XDocument
function CS.Barotrauma.SubmarineInfo.StartHashDocTask(doc) end

---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.SubmarineInfo.SufficientReputationToBuyFrom(location) end

---@return string
function CS.Barotrauma.SubmarineInfo.ToString() end

function CS.Barotrauma.SubmarineInfo.UnloadSubmarineElement() end

---@enum CS.Barotrauma.SubmarineInfo.CrewExperienceLevel
CS.Barotrauma.SubmarineInfo.CrewExperienceLevel = {
    Unknown = 0,
    CrewExperienceLow = 1,
    CrewExperienceMid = 2,
    CrewExperienceHigh = 3,
}

---@class CS.Barotrauma.SubmarineInfo.PendingSubInfo
---@field PendingSub CS.Barotrauma.SubmarineInfo
---@field RealWorldCrushDepth number
---@field StructuresDefineRealWorldCrushDepth boolean
---@overload fun(PendingSub: CS.Barotrauma.SubmarineInfo, StructuresDefineRealWorldCrushDepth?: boolean, RealWorldCrushDepth?: number): CS.Barotrauma.SubmarineInfo.PendingSubInfo
CS.Barotrauma.SubmarineInfo.PendingSubInfo = {}

---@class CS.Barotrauma.SubmarinePreview
--- The bounds of the sprites drawn on the preview (i.e. the bounds of the entities in the submarine - in world coordinates, not pixels on the texture).
---@field Bounds CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>
---@field private backgroundColor CS.Microsoft.Xna.Framework.Color
---@field private camera CS.Barotrauma.Camera
---@field private defaultZoom number
---@field private doNotDrawPredicate fun(obj: CS.Barotrauma.Identifier): boolean
---@field private doors CS.Barotrauma.SubmarinePreview.Door[]
--- Should the indicators around e.g. hulls and doors be included in the preview?
---@field private drawEntityIndicators boolean
---@field private hideFactionSpecificEntities boolean
---@field private hullCollections CS.Barotrauma.SubmarinePreview.HullCollection[]
---@field private isDisposed boolean
---@field private loadTask CS.System.Threading.Tasks.Task
---@field private previewFrame CS.Barotrauma.GUIFrame
---@field private previewMeshesGenerated boolean
---@field private spriteRecorder CS.Barotrauma.SpriteRecorder
---@field private submarineInfo CS.Barotrauma.SubmarineInfo
---@field private instance CS.Barotrauma.SubmarinePreview
---@field private isGeneratingTexture boolean
---@field private pendingTextureGenerations fun(): fun()
---@overload fun(subInfo: CS.Barotrauma.SubmarineInfo, showSubmarineSpecs?: boolean): CS.Barotrauma.SubmarinePreview
CS.Barotrauma.SubmarinePreview = {}

function CS.Barotrauma.SubmarinePreview.AddToGUIUpdateList() end

---@private
---@param prefab CS.Barotrauma.ItemPrefab
---@param rect CS.Microsoft.Xna.Framework.Rectangle
---@param color CS.Microsoft.Xna.Framework.Color
---@param scale number
---@param rotationRad number
---@param depth number
---@return nil
---@return boolean
function CS.Barotrauma.SubmarinePreview.BakeItemComponents(prefab, rect, color, scale, rotationRad, depth) end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SubmarinePreview.BakeMapEntity(element) end

---@private
---@param element CS.System.Xml.Linq.XElement
function CS.Barotrauma.SubmarinePreview.BakeWireNodes(element) end

function CS.Barotrauma.SubmarinePreview.Close() end

---@param submarineInfo CS.Barotrauma.SubmarineInfo
---@param showSubmarineSpecs? boolean
function CS.Barotrauma.SubmarinePreview.Create(submarineInfo, showSubmarineSpecs) end

function CS.Barotrauma.SubmarinePreview.Dispose() end

---@private
---@param component CS.System.Xml.Linq.XElement
---@param ids fun(): integer
function CS.Barotrauma.SubmarinePreview.ExtractConnectionPanelLinks(component, ids) end

---@private
---@param component CS.System.Xml.Linq.XElement
---@param ids fun(): integer
function CS.Barotrauma.SubmarinePreview.ExtractItemContainerIds(component, ids) end

---@async
---@return CS.System.Threading.Tasks.Task
function CS.Barotrauma.SubmarinePreview.GeneratePreviewMeshes() end

---@private
---@async
---@return CS.System.Threading.Tasks.Task
function CS.Barotrauma.SubmarinePreview.GeneratePreviewMeshesInternal() end

---@param subInfo CS.Barotrauma.SubmarineInfo
---@param doNotDrawPredicate fun(obj: CS.Barotrauma.Identifier): boolean
---@param size CS.Microsoft.Xna.Framework.Point
---@param onFinished fun(obj: CS.Barotrauma.SubmarinePreview.SubmarineTexture)
---@param hideFactionSpecificEntities? boolean
function CS.Barotrauma.SubmarinePreview.GenerateTexture(subInfo, doNotDrawPredicate, size, onFinished, hideFactionSpecificEntities) end

---@private
---@async
---@param preview CS.Barotrauma.SubmarinePreview
---@param texture CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@param onFinished fun(obj: CS.Barotrauma.SubmarinePreview.SubmarineTexture)
---@return CS.System.Threading.Tasks.Task
function CS.Barotrauma.SubmarinePreview.GenerateTextureInternal(preview, texture, onFinished) end

--- Checks the DecorativeSprite's IsActiveConditionals. Since we have no real item instance to check against, we only do some simple checks with the item's condition here, and assume other kinds of conditionals aren't met.
---@private
---@param decorativeSprite CS.Barotrauma.DecorativeSprite
---@param condition number
---@param maxCondition number
---@return boolean
function CS.Barotrauma.SubmarinePreview.IsDecorativeSpriteActiveInPreview(decorativeSprite, condition, maxCondition) end

---@private
function CS.Barotrauma.SubmarinePreview.OnTextureGenerationFinished() end

---@private
---@param prefabConfigElement CS.System.Xml.Linq.XElement
---@param scale number
---@return nil
---@return number
function CS.Barotrauma.SubmarinePreview.ParseUpgrades(prefabConfigElement, scale) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param scissorRectangle CS.Microsoft.Xna.Framework.Rectangle
---@param component CS.Barotrauma.GUIComponent
function CS.Barotrauma.SubmarinePreview.RenderSubmarine(spriteBatch, scissorRectangle, component) end

---@private
function CS.Barotrauma.SubmarinePreview.StartNextTextureGeneration() end

---@private
---@param subInfo CS.Barotrauma.SubmarineInfo
---@param doNotDrawPredicate fun(obj: CS.Barotrauma.Identifier): boolean
---@param size CS.Microsoft.Xna.Framework.Point
---@param onFinished fun(obj: CS.Barotrauma.SubmarinePreview.SubmarineTexture)
---@param hideFactionSpecificEntities boolean
function CS.Barotrauma.SubmarinePreview.StartTextureGeneration(subInfo, doNotDrawPredicate, size, onFinished, hideFactionSpecificEntities) end

---@class CS.Barotrauma.SubmarinePreview.Door
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(rect: CS.Microsoft.Xna.Framework.Rectangle): CS.Barotrauma.SubmarinePreview.Door
CS.Barotrauma.SubmarinePreview.Door = {}

---@class CS.Barotrauma.SubmarinePreview.HullCollection
---@field Hulls CS.Barotrauma.SubmarinePreview.LoadedHull[]
---@field Name CS.Barotrauma.LocalizedString
---@field Rects CS.Microsoft.Xna.Framework.Rectangle[]
---@overload fun(hull: CS.Barotrauma.SubmarinePreview.LoadedHull): CS.Barotrauma.SubmarinePreview.HullCollection
CS.Barotrauma.SubmarinePreview.HullCollection = {}

---@param hull CS.Barotrauma.SubmarinePreview.LoadedHull
function CS.Barotrauma.SubmarinePreview.HullCollection.AddHull(hull) end

---@private
---@param hullId integer
---@return boolean
function CS.Barotrauma.SubmarinePreview.HullCollection.Contains(hullId) end

---@param other CS.Barotrauma.SubmarinePreview.HullCollection
---@return boolean
function CS.Barotrauma.SubmarinePreview.HullCollection.IsLinkedTo(other) end

---@class CS.Barotrauma.SubmarinePreview.LoadedHull
---@field ID integer
---@field LinkedHulls integer[]
---@field NameIdentifier CS.Barotrauma.Identifier
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.SubmarinePreview.LoadedHull
CS.Barotrauma.SubmarinePreview.LoadedHull = {}

---@class CS.Barotrauma.SubmarinePreview.SubmarineTexture
---@field Bounds CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>
---@field Texture2D CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@overload fun(texture: CS.Microsoft.Xna.Framework.Graphics.Texture2D, bounds: CS.System.ValueTuple<CS.Microsoft.Xna.Framework.Vector2, CS.Microsoft.Xna.Framework.Vector2>): CS.Barotrauma.SubmarinePreview.SubmarineTexture
CS.Barotrauma.SubmarinePreview.SubmarineTexture = {}

---@class CS.Barotrauma.SubmarineSelection
---@field private IsSelectedSubCurrentSub boolean
---@field private TransferItemsOnSwitch boolean
---@field GuiFrame CS.Barotrauma.GUIFrame
---@field private browseLeftButton CS.Barotrauma.GUIButton
---@field private browseRightButton CS.Barotrauma.GUIButton
---@field private closeAction fun()
---@field private confirmButton CS.Barotrauma.GUIButton
---@field private confirmButtonAlt CS.Barotrauma.GUIButton
---@field private createdForResolution CS.Microsoft.Xna.Framework.Point
---@field private currencyName CS.Barotrauma.LocalizedString
---@field private currentPage integer
---@field private descriptionTextBlock CS.Barotrauma.GUITextBlock
---@field private initialized boolean
---@field private itemTransferInfoBlock CS.Barotrauma.GUITextBlock
---@field private listBackground CS.Barotrauma.GUIImage
---@field private messageBoxOptions CS.Barotrauma.LocalizedString[]
---@field private missingPreviewText CS.Barotrauma.LocalizedString
---@field private pageCount integer
---@field private pageIndicator CS.Barotrauma.Sprite
---@field private pageIndicatorHolder CS.Barotrauma.GUIFrame
---@field private pageIndicators CS.Barotrauma.GUIImage[]
---@field private parent CS.Barotrauma.RectTransform
---@field private playerBalanceElement CS.Barotrauma.CampaignUI.PlayerBalanceElement | nil
---@field private purchaseAndSwitchText CS.Barotrauma.LocalizedString
---@field private purchaseOnlyText CS.Barotrauma.LocalizedString
---@field private purchaseService boolean
---@field private selectedSubText CS.Barotrauma.LocalizedString
---@field private selectedSubmarine CS.Barotrauma.SubmarineInfo
---@field private selectedSubmarineIndicator CS.Barotrauma.GUICustomComponent
---@field private selectionIndicatorThickness integer
---@field private specsFrame CS.Barotrauma.GUIListBox
---@field private submarineControlsGroup CS.Barotrauma.GUILayoutGroup
---@field private submarineDisplays CS.Barotrauma.SubmarineSelection.SubmarineDisplayContent[]
---@field private submarineHorizontalGroup CS.Barotrauma.GUILayoutGroup
---@field private subsToShow CS.Barotrauma.SubmarineInfo[]
---@field private switchText CS.Barotrauma.LocalizedString
---@field private transferItemsOnSwitch boolean
---@field private transferItemsTickBox CS.Barotrauma.GUITickBox
---@field private transferService boolean
---@field ContentRefreshRequired boolean
---@field private indicatorColor CS.Microsoft.Xna.Framework.Color
---@field private submarinesPerPage integer
---@overload fun(transfer: boolean, closeAction: (fun()), parent: CS.Barotrauma.RectTransform): CS.Barotrauma.SubmarineSelection
CS.Barotrauma.SubmarineSelection = {}

---@private
---@param pageChangeDirection integer
function CS.Barotrauma.SubmarineSelection.ChangePage(pageChangeDirection) end

---@private
function CS.Barotrauma.SubmarineSelection.CreateGUI() end

---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubmarineSelection.CurrentOrPendingSubmarine() end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param area CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.SubmarineSelection.DrawSubmarineIndicator(spriteBatch, area) end

---@private
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.SubmarineSelection.GetItemTransferText() end

---@private
---@return CS.System.ValueTuple<CS.Barotrauma.LocalizedString, CS.Barotrauma.LocalizedString>
function CS.Barotrauma.SubmarineSelection.GetItemTransferWarningText() end

---@private
---@param info CS.Barotrauma.SubmarineInfo
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.SubmarineSelection.GetPreviewImage(info) end

---@private
---@param index integer
---@return CS.Barotrauma.SubmarineInfo
function CS.Barotrauma.SubmarineSelection.GetSubToDisplay(index) end

---@private
function CS.Barotrauma.SubmarineSelection.Initialize() end

---@param updateSubs boolean
---@param setTransferOptionToTrue? boolean
function CS.Barotrauma.SubmarineSelection.RefreshSubmarineDisplay(updateSubs, setTransferOptionToTrue) end

---@private
---@param info CS.Barotrauma.SubmarineInfo
---@param display CS.Barotrauma.SubmarineSelection.SubmarineDisplayContent
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.SubmarineSelection.SelectOwnSubmarineWithDelay(info, display) end

---@private
---@param index integer
---@param direction integer
---@overload fun(info: CS.Barotrauma.SubmarineInfo, backgroundRect: CS.Microsoft.Xna.Framework.Rectangle)
function CS.Barotrauma.SubmarineSelection.SelectSubmarine(index, direction) end

---@private
---@param state boolean
function CS.Barotrauma.SubmarineSelection.SetConfirmButtonState(state) end

---@private
---@param purchaseOnly boolean
function CS.Barotrauma.SubmarineSelection.ShowBuyPrompt(purchaseOnly) end

---@private
function CS.Barotrauma.SubmarineSelection.ShowTransferPrompt() end

function CS.Barotrauma.SubmarineSelection.Update() end

---@private
function CS.Barotrauma.SubmarineSelection.UpdateItemTransferInfoFrame() end

---@private
function CS.Barotrauma.SubmarineSelection.UpdatePaging() end

---@private
function CS.Barotrauma.SubmarineSelection.UpdateSubmarines() end

---@class CS.Barotrauma.SubmarineSelection.SubmarineDisplayContent
---@field Background CS.Barotrauma.GUIFrame
---@field DisplayedSubmarine CS.Barotrauma.SubmarineInfo
---@field InsufficientRepWarning CS.Barotrauma.GUITextBlock
---@field MiddleTextBlock CS.Barotrauma.GUITextBlock
---@field PreviewButton CS.Barotrauma.GUIButton
---@field SelectSubmarineButton CS.Barotrauma.GUIButton
---@field SubmarineClass CS.Barotrauma.GUITextBlock
---@field SubmarineFee CS.Barotrauma.GUITextBlock
---@field SubmarineImage CS.Barotrauma.GUIImage
---@field SubmarineName CS.Barotrauma.GUITextBlock
---@field SubmarineTier CS.Barotrauma.GUITextBlock
---@overload fun(): CS.Barotrauma.SubmarineSelection.SubmarineDisplayContent
CS.Barotrauma.SubmarineSelection.SubmarineDisplayContent = {}

---@enum CS.Barotrauma.SubmarineTag
CS.Barotrauma.SubmarineTag = {
    Shuttle = 1,
    HideInMenus = 2,
}

---@class CS.Barotrauma.SubmarineTurretAI
---@field Submarine CS.Barotrauma.Submarine
---@field FriendlyTag CS.Barotrauma.Identifier
---@field protected turrets CS.Barotrauma.Items.Components.Turret[]
---@overload fun(submarine: CS.Barotrauma.Submarine, friendlyTag: CS.Barotrauma.Identifier): CS.Barotrauma.SubmarineTurretAI
CS.Barotrauma.SubmarineTurretAI = {}

---@protected
function CS.Barotrauma.SubmarineTurretAI.LoadAllTurrets() end

---@protected
---@param turret CS.Barotrauma.Items.Components.Turret
---@param ammoFilter fun(arg: CS.Barotrauma.ItemPrefab): boolean
function CS.Barotrauma.SubmarineTurretAI.LoadTurret(turret, ammoFilter) end

---@protected
---@param deltaTime number
---@param friendlyTag CS.Barotrauma.Identifier
function CS.Barotrauma.SubmarineTurretAI.OperateTurrets(deltaTime, friendlyTag) end

---@param deltaTime number
function CS.Barotrauma.SubmarineTurretAI.Update(deltaTime) end

---@enum CS.Barotrauma.SubmarineType
CS.Barotrauma.SubmarineType = {
    Player = 0,
    Outpost = 1,
    OutpostModule = 2,
    Wreck = 3,
    BeaconStation = 4,
    AIControlled = 5,
    Ruin = 6,
}

---@class CS.Barotrauma.Success<TSuccess, TFailure>: CS.Barotrauma.Result<TSuccess, TFailure>
---@field IsSuccess boolean
---@field Value TSuccess
---@overload fun(value: TSuccess): CS.Barotrauma.Success<TSuccess, TFailure>
CS.Barotrauma.Success = {}

---@class CS.Barotrauma.SwappableItem
---@field BasePrice integer
---@field ParameterOverrides CS.Barotrauma.SwappableItem.ParameterOverride[]
--- Types of submarines this item cannot be installed in through swapping (e.g. blockedsubmarinetypes="Player"). Does not affect items that are already placed in the submarine.
---@field BlockedSubmarineTypes fun(): CS.Barotrauma.SubmarineType
---@field CanBeBought boolean
---@field ConnectedItemsToSwap CS.System.ValueTuple<CS.Barotrauma.Identifier, CS.Barotrauma.Identifier>[]
---@field ReplacementOnUninstall CS.Barotrauma.Identifier
--- When multiple are factions are given, any of them will do. So e.g. requiredfactions="coalition,separatists" would make the item available on both. "None" can be used to make the item available in outposts belonging to no faction.
---@field RequiredFactions fun(): CS.Barotrauma.Identifier
---@field SchematicSprite CS.Barotrauma.Sprite
---@field SpawnWithId string
---@field SwapIdentifier CS.Barotrauma.Identifier
---@field SwapOrigin CS.Microsoft.Xna.Framework.Vector2
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.SwappableItem
CS.Barotrauma.SwappableItem = {}

---@param location CS.Barotrauma.Location
---@return integer
function CS.Barotrauma.SwappableItem.GetPrice(location) end

---@param requiredSwapIdentifier CS.Barotrauma.Identifier | nil
---@param itemReplacementOnUninstall CS.Barotrauma.Identifier | nil
---@param location CS.Barotrauma.Location
---@return boolean
function CS.Barotrauma.SwappableItem.IsAvailableForSwapping(requiredSwapIdentifier, itemReplacementOnUninstall, location) end

---@private
---@param element CS.Barotrauma.ContentXElement
---@return boolean
---@return CS.Barotrauma.SwappableItem.ParameterOverride
function CS.Barotrauma.SwappableItem.TryParseParameterOverride(element) end

---@class CS.Barotrauma.SwappableItem.ParameterOverride
---@field SubmarineType CS.Barotrauma.SubmarineType
---@field TargetComponent CS.Barotrauma.Identifier
---@field Values table<CS.Barotrauma.Identifier, string>
---@overload fun(SubmarineType: CS.Barotrauma.SubmarineType, TargetComponent: CS.Barotrauma.Identifier, Values: table<CS.Barotrauma.Identifier, string>): CS.Barotrauma.SwappableItem.ParameterOverride
CS.Barotrauma.SwappableItem.ParameterOverride = {}

---@class CS.Barotrauma.Swarm
---@field Cohesion number
---@field MaxDistance number
---@field Members CS.Barotrauma.BackgroundCreature[]
---@overload fun(members: CS.Barotrauma.BackgroundCreature[], maxDistance: number, cohesion: number): CS.Barotrauma.Swarm
CS.Barotrauma.Swarm = {}

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Swarm.AvgVelocity() end

---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.Swarm.MidPoint() end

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

---@class CS.Barotrauma.TabMenu
---@field SelectedTab CS.Barotrauma.TabMenu.InfoFrameTab
---@field private characterColumnWidth integer
---@field private contentFrame CS.Barotrauma.GUIFrame
---@field private crew fun(): CS.Barotrauma.Character
---@field private crewListArray CS.Barotrauma.GUIListBox[]
---@field private deathColumnWidth integer
---@field private eventLogNotification CS.Barotrauma.GUIImage
---@field private infoFrame CS.Barotrauma.GUIFrame
---@field private infoFrameHolder CS.Barotrauma.GUIFrame
---@field private isSending boolean
---@field private isTransferMenuOpen boolean
---@field private jobColumnWidth integer
---@field private killColumnWidth integer
---@field private linkedGUIList CS.Barotrauma.TabMenu.LinkedGUI[]
---@field private logList CS.Barotrauma.GUIListBox
---@field private pingColumnWidth integer
---@field private registeredEvents fun(): CS.Barotrauma.Identifier
---@field private sizeMultiplier number
---@field private tabButtons CS.Barotrauma.GUIButton[]
---@field private talentMenu CS.Barotrauma.TalentMenu
---@field private talentPointNotification CS.Barotrauma.GUIImage
---@field private teamIDs CS.Barotrauma.CharacterTeamType[]
---@field private transferMenu CS.Barotrauma.GUIComponent
---@field private transferMenuButton CS.Barotrauma.GUIButton
---@field private transferMenuOpenState number
---@field private transferMenuStateCompleted boolean
---@field private walletColumnWidth integer
---@field private CharacterColumnWidthPercentage number
---@field private DeathColumnWidthPercentage number
---@field private JobColumnWidthPercentage number
---@field private KillColumnWidthPercentage number
---@field OwnCharacterBGColor CS.Microsoft.Xna.Framework.Color
---@field PendingChanges boolean
---@field PendingChangesFrame CS.Barotrauma.GUIFrame
---@field private PingColumnWidthPercentage number
---@field private WalletColumnWidthPercentage number
---@field private disconnectedIcon CS.Barotrauma.UISprite
---@field private inLobbyString string
---@field private initialized boolean
---@field private moderatorIcon CS.Barotrauma.Sprite
---@field private ownerIcon CS.Barotrauma.Sprite
---@field private spectateIcon CS.Barotrauma.UISprite
---@field private storedMessages CS.System.ValueTuple<string, CS.Barotrauma.Networking.PlayerConnectionChangeType>[]
---@overload fun(): CS.Barotrauma.TabMenu
CS.Barotrauma.TabMenu = {}

---@private
---@param line string
---@param type CS.Barotrauma.Networking.PlayerConnectionChangeType
function CS.Barotrauma.TabMenu.AddLineToLog(line, type) end

function CS.Barotrauma.TabMenu.AddToGUIUpdateList() end

---@private
---@param frame CS.Barotrauma.GUIFrame
---@param client CS.Barotrauma.Networking.Client
---@param permissionIcon CS.Barotrauma.Sprite
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.TabMenu.CreateClientInfoFrame(frame, client, permissionIcon) end

---@private
---@param crewFrame CS.Barotrauma.GUIFrame
function CS.Barotrauma.TabMenu.CreateCrewListFrame(crewFrame) end

---@private
---@param selectedTab CS.Barotrauma.TabMenu.InfoFrameTab
function CS.Barotrauma.TabMenu.CreateInfoFrame(selectedTab) end

---@private
---@param infoFrame CS.Barotrauma.GUIFrame
function CS.Barotrauma.TabMenu.CreateMissionInfo(infoFrame) end

---@private
---@param character CS.Barotrauma.Character
---@param client CS.Barotrauma.Networking.Client
---@param teamID integer
---@param justCharacterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.TabMenu.CreateMultiPlayerCharacterElement(character, client, teamID, justCharacterInfo) end

---@private
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.TabMenu.CreateMultiPlayerClientElement(client) end

---@private
---@param refresh boolean
function CS.Barotrauma.TabMenu.CreateMultiPlayerList(refresh) end

---@private
---@param headerFrame CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.TabMenu.CreateMultiPlayerListContentHolder(headerFrame) end

---@private
---@param crewFrame CS.Barotrauma.GUIFrame
function CS.Barotrauma.TabMenu.CreateMultiPlayerLogContent(crewFrame) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@param paddedFrame CS.Barotrauma.GUILayoutGroup
---@return nil
---@return CS.Barotrauma.GUIImage
function CS.Barotrauma.TabMenu.CreateNameWithPermissionIcon(client, paddedFrame) end

---@private
---@param character CS.Barotrauma.Character
---@param i integer
function CS.Barotrauma.TabMenu.CreateSinglePlayerCharacterElement(character, i) end

---@private
---@param refresh boolean
function CS.Barotrauma.TabMenu.CreateSinglePlayerList(refresh) end

---@private
---@param headerFrame CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.TabMenu.CreateSinglePlayerListContentHolder(headerFrame) end

---@param character CS.Barotrauma.Character
---@param info CS.Barotrauma.CharacterInfo
---@param parent CS.Barotrauma.GUIListBox
function CS.Barotrauma.TabMenu.CreateSkillList(character, info, parent) end

---@private
---@param infoFrame CS.Barotrauma.GUIFrame
---@param sub CS.Barotrauma.Submarine
function CS.Barotrauma.TabMenu.CreateSubmarineInfo(infoFrame, sub) end

---@private
---@param character CS.Barotrauma.Character
---@param paddedFrame CS.Barotrauma.GUILayoutGroup
function CS.Barotrauma.TabMenu.CreateWalletCrewFrame(character, paddedFrame) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param character CS.Barotrauma.Character
---@param campaign CS.Barotrauma.MultiPlayerCampaign
function CS.Barotrauma.TabMenu.CreateWalletFrame(parent, character, campaign) end

---@param parent CS.Barotrauma.GUIComponent
---@param relativeSize CS.Microsoft.Xna.Framework.Vector2
---@param frameStyle string
---@return CS.Barotrauma.GUIComponent
function CS.Barotrauma.TabMenu.CreateWorldStepCounter(parent, relativeSize, frameStyle) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param area CS.Microsoft.Xna.Framework.Rectangle
---@param client CS.Barotrauma.Networking.Client
function CS.Barotrauma.TabMenu.DrawClientJobIcon(spriteBatch, area, client) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param area CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.TabMenu.DrawDisconnectedIcon(spriteBatch, area) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return CS.Barotrauma.Sprite
function CS.Barotrauma.TabMenu.GetPermissionIcon(client) end

---@private
---@param client CS.Barotrauma.Networking.Client
---@return integer
function CS.Barotrauma.TabMenu.GetTeamIndex(client) end

function CS.Barotrauma.TabMenu.Initialize() end

function CS.Barotrauma.TabMenu.OnClose() end

---@param character CS.Barotrauma.Character
function CS.Barotrauma.TabMenu.OnExperienceChanged(character) end

function CS.Barotrauma.TabMenu.OnRoundEnded() end

---@private
function CS.Barotrauma.TabMenu.RemoveCurrentElements() end

---@private
function CS.Barotrauma.TabMenu.ResetRewardDistributions() end

---@private
---@param scroll number
---@param step number
---@return integer
function CS.Barotrauma.TabMenu.RoundRewardDistribution(scroll, step) end

--- Select an element from CrewListFrame
---@private
---@param userData any
---@param crewList CS.Barotrauma.GUIComponent
---@return boolean
function CS.Barotrauma.TabMenu.SelectElement(userData, crewList) end

---@param selectedTab CS.Barotrauma.TabMenu.InfoFrameTab
function CS.Barotrauma.TabMenu.SelectInfoFrameTab(selectedTab) end

---@private
---@param character CS.Barotrauma.Option<CS.Barotrauma.Character>
---@param newValue integer
function CS.Barotrauma.TabMenu.SetRewardDistribution(character, newValue) end

---@param message CS.Barotrauma.Networking.ChatMessage
function CS.Barotrauma.TabMenu.StorePlayerConnectionChangeMessage(message) end

---@param deltaTime number
function CS.Barotrauma.TabMenu.Update(deltaTime) end

---@enum CS.Barotrauma.TabMenu.InfoFrameTab
CS.Barotrauma.TabMenu.InfoFrameTab = {
    Crew = 0,
    Mission = 1,
    Reputation = 2,
    Submarine = 3,
    Talents = 4,
}

---@class CS.Barotrauma.TabMenu.LinkedGUI
---@field Client CS.Barotrauma.Networking.Client
---@field private character CS.Barotrauma.Character
---@field private currentPing integer
---@field private frame CS.Barotrauma.GUIFrame
---@field private permissionIcon CS.Barotrauma.GUIImage
---@field private textBlock CS.Barotrauma.GUITextBlock
---@field private wasCharacterAlive boolean
---@field private lowPingThreshold integer
---@field private mediumPingThreshold integer
---@overload fun(character: CS.Barotrauma.Character, frame: CS.Barotrauma.GUIFrame, textBlock: CS.Barotrauma.GUITextBlock): CS.Barotrauma.TabMenu.LinkedGUI
---@overload fun(client: CS.Barotrauma.Networking.Client, frame: CS.Barotrauma.GUIFrame, textBlock: CS.Barotrauma.GUITextBlock, permissionIcon: CS.Barotrauma.GUIImage): CS.Barotrauma.TabMenu.LinkedGUI
CS.Barotrauma.TabMenu.LinkedGUI = {}

---@private
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.TabMenu.LinkedGUI.GetPingColor() end

---@return boolean
function CS.Barotrauma.TabMenu.LinkedGUI.HasCharacterDied() end

---@return boolean
function CS.Barotrauma.TabMenu.LinkedGUI.HasMultiplayerCharacterChanged() end

---@param parent CS.Barotrauma.GUIFrame
function CS.Barotrauma.TabMenu.LinkedGUI.Remove(parent) end

---@param icon CS.Barotrauma.Sprite
function CS.Barotrauma.TabMenu.LinkedGUI.TryPermissionIconRefresh(icon) end

function CS.Barotrauma.TabMenu.LinkedGUI.TryPingRefresh() end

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

---@class CS.Barotrauma.TalentButton
---@field IconComponent CS.Barotrauma.GUIComponent
---@field Identifier CS.Barotrauma.Identifier
---@field Prefab CS.Barotrauma.TalentPrefab
---@overload fun(IconComponent: CS.Barotrauma.GUIComponent, Prefab: CS.Barotrauma.TalentPrefab): CS.Barotrauma.TalentButton
CS.Barotrauma.TalentButton = {}

---@class CS.Barotrauma.TalentCornerIcon
---@field BackgroundComponent CS.Barotrauma.GUIFrame
---@field GlowComponent CS.Barotrauma.GUIFrame
---@field IconComponent CS.Barotrauma.GUIImage
---@field Index integer
---@field TalentTree CS.Barotrauma.Identifier
---@overload fun(TalentTree: CS.Barotrauma.Identifier, Index: integer, IconComponent: CS.Barotrauma.GUIImage, BackgroundComponent: CS.Barotrauma.GUIFrame, GlowComponent: CS.Barotrauma.GUIFrame): CS.Barotrauma.TalentCornerIcon
CS.Barotrauma.TalentCornerIcon = {}

---@class CS.Barotrauma.TalentMenu
---@field private character CS.Barotrauma.Character
---@field private characterInfo CS.Barotrauma.CharacterInfo
---@field private experienceBar CS.Barotrauma.GUIProgressBar
---@field private experienceText CS.Barotrauma.GUITextBlock
---@field private nameBlock CS.Barotrauma.GUITextBlock
---@field private renameButton CS.Barotrauma.GUIButton
---@field private selectedTalents fun(): CS.Barotrauma.Identifier
---@field private showCaseClosureQueue fun(): CS.Barotrauma.Identifier
---@field private showCaseTalentFrames fun(): CS.Barotrauma.GUIComponent
---@field private skillLayout CS.Barotrauma.GUILayoutGroup
---@field private skillListBox CS.Barotrauma.GUIListBox
---@field private startAnimation fun(start: CS.Microsoft.Xna.Framework.RectangleF, end: CS.Microsoft.Xna.Framework.RectangleF, duration: number)
---@field private talentApplyButton CS.Barotrauma.GUIButton
---@field private talentButtons fun(): CS.Barotrauma.TalentButton
---@field private talentCornerIcons fun(): CS.Barotrauma.TalentCornerIcon
---@field private talentMainArea CS.Barotrauma.GUIComponent
---@field private talentPointText CS.Barotrauma.GUITextBlock
---@field private talentResetButton CS.Barotrauma.GUIButton
---@field private talentShowCaseButtons fun(): CS.Barotrauma.TalentShowCaseButton
---@field ManageBotTalentsButtonUserData string
---@field private availableColor CS.Microsoft.Xna.Framework.Color
---@field private lockedColor CS.Microsoft.Xna.Framework.Color
---@field private pressedColor CS.Microsoft.Xna.Framework.Color
---@field private refundText CS.Barotrauma.LocalizedString
---@field private resetText CS.Barotrauma.LocalizedString
---@field private talentStageStyles table<CS.Barotrauma.TalentTree.TalentStages, CS.Barotrauma.TalentTreeStyle>
---@field private unlockedColor CS.Microsoft.Xna.Framework.Color
---@field private unselectableColor CS.Microsoft.Xna.Framework.Color
---@field private unselectedColor CS.Microsoft.Xna.Framework.Color
---@overload fun(): CS.Barotrauma.TalentMenu
CS.Barotrauma.TalentMenu = {}

---@private
---@param guiButton CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.TalentMenu.ApplyTalentSelection(guiButton, userData) end

---@private
---@param controlledCharacter CS.Barotrauma.Character
function CS.Barotrauma.TalentMenu.ApplyTalents(controlledCharacter) end

---@param targetInfo CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.TalentMenu.CanManageTalents(targetInfo) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param info CS.Barotrauma.CharacterInfo
function CS.Barotrauma.TalentMenu.CreateFooter(parent, info) end

---@param parent CS.Barotrauma.GUIFrame
---@param characterInfo CS.Barotrauma.CharacterInfo
function CS.Barotrauma.TalentMenu.CreateGUI(parent, characterInfo) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param content CS.Barotrauma.GUIComponent
function CS.Barotrauma.TalentMenu.CreateMultiplayerCharacterSettings(parent, content) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@return fun(start: CS.Microsoft.Xna.Framework.RectangleF, end: CS.Microsoft.Xna.Framework.RectangleF, duration: number)
function CS.Barotrauma.TalentMenu.CreatePopupAnimationHandler(parent) end

---@private
function CS.Barotrauma.TalentMenu.CreateRenamePopup() end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param info CS.Barotrauma.CharacterInfo
function CS.Barotrauma.TalentMenu.CreateStatPanel(parent, info) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param info CS.Barotrauma.CharacterInfo
---@param tree CS.Barotrauma.TalentTree
function CS.Barotrauma.TalentMenu.CreateTalentMenu(parent, info, tree) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param subTree CS.Barotrauma.TalentSubTree
---@param index integer
---@param talentOption CS.Barotrauma.TalentOption
---@param info CS.Barotrauma.CharacterInfo
---@param specializationCount integer
function CS.Barotrauma.TalentMenu.CreateTalentOption(parent, subTree, index, talentOption, info, specializationCount) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.TalentMenu.CreateTalentResetPopup(parent) end

---@private
---@param talent CS.Barotrauma.TalentPrefab
---@param character CS.Barotrauma.CharacterInfo
---@return CS.Barotrauma.RichString
function CS.Barotrauma.TalentMenu.GetTalentTooltip(talent, character) end

---@private
---@param info CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.TalentMenu.IsOnSameTeam(info) end

---@private
---@param info CS.Barotrauma.CharacterInfo
---@return boolean
function CS.Barotrauma.TalentMenu.IsOwnCharacter(info) end

---@private
---@return boolean
function CS.Barotrauma.TalentMenu.IsSpectatingInMultiplayer() end

---@private
---@param guiButton CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.TalentMenu.ResetTalentSelection(guiButton, userData) end

function CS.Barotrauma.TalentMenu.Update() end

function CS.Barotrauma.TalentMenu.UpdateTalentInfo() end

---@alias CS.Barotrauma.TalentMenu.StartAnimation fun(start: CS.Microsoft.Xna.Framework.RectangleF, end: CS.Microsoft.Xna.Framework.RectangleF, duration: number)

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
---@field ColorOverride CS.Barotrauma.Option<CS.Microsoft.Xna.Framework.Color>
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

---@class CS.Barotrauma.TalentShowCaseButton
---@field Buttons fun(): CS.Barotrauma.TalentButton
---@field IconComponent CS.Barotrauma.GUIComponent
---@overload fun(Buttons: (fun(): CS.Barotrauma.TalentButton), IconComponent: CS.Barotrauma.GUIComponent): CS.Barotrauma.TalentShowCaseButton
CS.Barotrauma.TalentShowCaseButton = {}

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

---@class CS.Barotrauma.TalentTreeStyle
---@field Color CS.Microsoft.Xna.Framework.Color
---@field ComponentStyle CS.Barotrauma.GUIComponentStyle
---@overload fun(componentStyle: string, color: CS.Microsoft.Xna.Framework.Color): CS.Barotrauma.TalentTreeStyle
CS.Barotrauma.TalentTreeStyle = {}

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
---@field BackgroundParams CS.Barotrauma.LevelGenerationParams
---@field OnRoundEnd fun()
---@field OutpostParams CS.Barotrauma.OutpostGenerationParams
---@field OutpostType CS.Barotrauma.LocationType
---@field SpawnOutpost boolean
---@field TriggeredEvent CS.Barotrauma.EventPrefab
---@field WaterParticleOffset CS.Microsoft.Xna.Framework.Vector2
---@field private createEventButton CS.Barotrauma.GUIButton
---@field private scriptedEvent CS.Barotrauma.Event[]
---@overload fun(preset: CS.Barotrauma.GameModePreset): CS.Barotrauma.TestGameMode
CS.Barotrauma.TestGameMode = {}

---@protected
function CS.Barotrauma.TestGameMode.AddToGUIUpdateListGameModeSpecific() end

---@param transitionType? CS.Barotrauma.CampaignMode.TransitionType
function CS.Barotrauma.TestGameMode.End(transitionType) end

---@private
---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.TestGameMode.GenerateOutpost(submarine) end

function CS.Barotrauma.TestGameMode.Start() end

---@protected
---@param deltaTime number
function CS.Barotrauma.TestGameMode.UpdateGameModeSpecific(deltaTime) end

---@class CS.Barotrauma.TestScreen: CS.Barotrauma.EditorScreen
---@field Cam CS.Barotrauma.Camera
---@field TabMenu CS.Barotrauma.TabMenu
---@field private miniMapItem CS.Barotrauma.Item
---@field BlueprintEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field dummyCharacter CS.Barotrauma.Character
---@overload fun(): CS.Barotrauma.TestScreen
CS.Barotrauma.TestScreen = {}

function CS.Barotrauma.TestScreen.AddToGUIUpdateList() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.TestScreen.Draw(deltaTime, graphics, spriteBatch) end

function CS.Barotrauma.TestScreen.Select() end

---@param deltaTime number
function CS.Barotrauma.TestScreen.Update(deltaTime) end

---@alias CS.Barotrauma.TextBoxEvent fun(sender: CS.Barotrauma.GUITextBox, key: CS.Microsoft.Xna.Framework.Input.Keys)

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

--- Based on http://jakepoz.com/jake_poznanski__background_load_xna.html
---@class CS.Barotrauma.TextureLoader
---@field PlaceHolderTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field private _graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@field private cancelAll boolean
CS.Barotrauma.TextureLoader = {}

function CS.Barotrauma.TextureLoader.CancelAll() end

---@private
---@param data integer[]
---@param width integer
---@param height integer
---@return integer[]
function CS.Barotrauma.TextureLoader.CompressDxt5(data, width, height) end

---@private
---@param data integer[]
---@param inputOffset integer
---@param width integer
---@param output integer[]
---@param outputOffset integer
function CS.Barotrauma.TextureLoader.CompressDxt5Block(data, inputOffset, width, output, outputOffset) end

---@param path string
---@param compress? boolean
---@param mipmap? boolean
---@param contentPackage CS.Barotrauma.ContentPackage
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.TextureLoader.FromFile(path, compress, mipmap, contentPackage) end

---@param stream CS.System.IO.Stream
---@param path string
---@param compress? boolean
---@param mipmap? boolean
---@param contentPackage CS.Barotrauma.ContentPackage
---@param handleExceptions? boolean
---@return CS.Microsoft.Xna.Framework.Graphics.Texture2D
function CS.Barotrauma.TextureLoader.FromStream(stream, path, compress, mipmap, contentPackage, handleExceptions) end

---@param graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param needsBmp? boolean
function CS.Barotrauma.TextureLoader.Init(graphicsDevice, needsBmp) end

---@class CS.Barotrauma.ToolBox
--- Returns the Barotrauma.dll assembly. Used with Boolean)
---@field BarotraumaAssembly CS.System.Reflection.Assembly
---@field private affectedCharacters fun(): string
---@field private cachedFileNames table<string, string>
---@field private cachedLines table<string, string[]>
---@field private mutex any
---@field private removeBBCodeRegex CS.System.Text.RegularExpressions.Regex
CS.Barotrauma.ToolBox = {}

---@param sourceColor CS.Microsoft.Xna.Framework.Color
---@param color CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.ToolBox.Add(sourceColor, color) end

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

---@param text string
---@param start integer
---@param length integer
---@param color CS.Microsoft.Xna.Framework.Color
---@return string
function CS.Barotrauma.ToolBox.ColorSectionOfString(text, start, length, color) end

--- Turn the object into a string and give it rich color based on the object type
---@param obj any
---@return string
function CS.Barotrauma.ToolBox.ColorizeObject(obj) end

---@param rectangles fun(): CS.Microsoft.Xna.Framework.RectangleF
---@return CS.Microsoft.Xna.Framework.Vector2[][]
function CS.Barotrauma.ToolBox.CombineRectanglesIntoShape(rectangles) end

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

--- Width of the widest part of the text that can't be wrapped, ie. the longest word. Considers both whitespace and CJK characters for break points.
---@param text string
---@param font CS.Barotrauma.GUIFont
---@return number
function CS.Barotrauma.ToolBox.GetLongestWordWidth(text, font) end

---@param verticess CS.Microsoft.Xna.Framework.Vector2[]
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ToolBox.GetPolygonBoundingBoxSize(verticess) end

---@param poly CS.Microsoft.Xna.Framework.Vector2[]
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ToolBox.GetPolygonCentroid(poly) end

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

---@param t number
---@param ... CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.ToolBox.GradientLerp(t, ...) end

---@param hls CS.Microsoft.Xna.Framework.Vector3
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.ToolBox.HLSToRGB(hls) end

--- Converts a string of hex values to a byte array.
---@param raw string
---@return integer[]
function CS.Barotrauma.ToolBox.HexStringToBytes(raw) end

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

---@param str CS.Barotrauma.LocalizedString
---@param font CS.Barotrauma.GUIFont
---@param maxWidth integer
---@return CS.Barotrauma.LocalizedString
---@overload fun(str: string, font: CS.Barotrauma.GUIFont, maxWidth: integer): CS.Barotrauma.LocalizedString
---@overload fun(str: string, font: CS.Barotrauma.ScalableFont, maxWidth: integer): string
function CS.Barotrauma.ToolBox.LimitString(str, font, maxWidth) end

--- Removes lines on a multi-line string until it fits within the specified height and adds "..." to the end if the string is too long. Doesn't really do anything if the string is only one line, should mostly be used with WrappedText.
---@param block CS.Barotrauma.GUITextBlock
---@param maxHeight integer
---@param setTooltip boolean
function CS.Barotrauma.ToolBox.LimitStringHeight(block, maxHeight, setTooltip) end

---@param filename string
function CS.Barotrauma.ToolBox.OpenFileWithShell(filename) end

---@param parent CS.Barotrauma.RectTransform
---@param padding number
---@return CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.ToolBox.PaddingSizeParentRelative(parent, padding) end

--- Checks if point is inside of a polygon
---@param point CS.Microsoft.Xna.Framework.Vector2
---@param verts CS.Microsoft.Xna.Framework.Vector2[]
---@param checkBoundingBox? boolean
---@return boolean
function CS.Barotrauma.ToolBox.PointIntersectsWithPolygon(point, verts, checkBoundingBox) end

---@param prefabs fun(): CS.Barotrauma.PrefabWithUintIdentifier
---@return integer[]
function CS.Barotrauma.ToolBox.PrefabCollectionToUintIdentifierArray(prefabs) end

---@private
---@param q1 number
---@param q2 number
---@param hue number
---@return number
function CS.Barotrauma.ToolBox.QqhToRgb(q1, q2, hue) end

--- Convert a RGB value into a HSV value.
---@param color CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.ToolBox.RGBToHSV(color) end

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

---@param color CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Vector3
---@overload fun(color: CS.Microsoft.Xna.Framework.Vector3): CS.Microsoft.Xna.Framework.Vector3
function CS.Barotrauma.ToolBox.RgbToHLS(color) end

---@param vertices CS.Microsoft.Xna.Framework.Vector2[]
---@param scale CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.ToolBox.ScalePolygon(vertices, scale) end

---@param seconds number
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.ToolBox.SecondsToReadableTime(seconds) end

--- Converts a 16-bit audio sample to float value between -1 and 1.
---@param value integer
---@return number
function CS.Barotrauma.ToolBox.ShortAudioSampleToFloat(value) end

---@param rects fun(): CS.Microsoft.Xna.Framework.RectangleF
---@param treshold? integer
---@return CS.Microsoft.Xna.Framework.RectangleF[]
function CS.Barotrauma.ToolBox.SnapRectangles(rects, treshold) end

---@param points CS.Microsoft.Xna.Framework.Vector2[]
---@param treshold? integer
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.ToolBox.SnapVertices(points, treshold) end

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

---@param sourceColor CS.Microsoft.Xna.Framework.Color
---@param color CS.Microsoft.Xna.Framework.Color
---@return CS.Microsoft.Xna.Framework.Color
function CS.Barotrauma.ToolBox.Subtract(sourceColor, color) end

---@param str string
---@return string
function CS.Barotrauma.ToolBox.UnescapeCharacters(str) end

---@param a CS.System.Version
---@param b CS.System.Version
---@return boolean
function CS.Barotrauma.ToolBox.VersionNewerIgnoreRevision(a, b) end

---@param text CS.Barotrauma.LocalizedString
---@param lineLength number
---@param font CS.Barotrauma.GUIFont
---@param textScale? number
---@return CS.Barotrauma.LocalizedString
---@overload fun(text: string, lineLength: number, font: CS.Barotrauma.ScalableFont, textScale?: number): string
function CS.Barotrauma.ToolBox.WrapText(text, lineLength, font, textScale) end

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
---@overload fun(): CS.Barotrauma.TraitorManager
CS.Barotrauma.TraitorManager = {}

---@param msg CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.TraitorManager.ClientRead(msg) end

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

--- A command for setting and reverting a MapEntity rectangle SubEditorScreen MapEntity
---@class CS.Barotrauma.TransformCommand: CS.Barotrauma.Command
---@field private NewData CS.Microsoft.Xna.Framework.Rectangle[]
---@field private OldData CS.Microsoft.Xna.Framework.Rectangle[]
---@field private Receivers CS.Barotrauma.MapEntity[]
---@field private Resized boolean
---@overload fun(receivers: CS.Barotrauma.MapEntity[], newData: CS.Microsoft.Xna.Framework.Rectangle[], oldData: CS.Microsoft.Xna.Framework.Rectangle[], resized: boolean): CS.Barotrauma.TransformCommand
CS.Barotrauma.TransformCommand = {}

function CS.Barotrauma.TransformCommand.Cleanup() end

function CS.Barotrauma.TransformCommand.Execute() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TransformCommand.GetDescription() end

---@private
---@param rects fun(): CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.TransformCommand.SetRects(rects) end

function CS.Barotrauma.TransformCommand.UnExecute() end

--- A command for applying changes from the TransformWidget.
---@class CS.Barotrauma.TransformToolCommand: CS.Barotrauma.Command
---@field MaxScale number
---@field MinScale number
---@field Pivot CS.Microsoft.Xna.Framework.Vector2
---@field RotationRad number | nil
---@field ScaleMult number | nil
---@field private originalData table<CS.Barotrauma.MapEntity, CS.Barotrauma.SubEditorScreen.TransformData>
---@field private wirePivot CS.Microsoft.Xna.Framework.Vector2
---@overload fun(data: table<CS.Barotrauma.MapEntity, CS.Barotrauma.SubEditorScreen.TransformData>, pivot: CS.Microsoft.Xna.Framework.Vector2): CS.Barotrauma.TransformToolCommand
CS.Barotrauma.TransformToolCommand = {}

function CS.Barotrauma.TransformToolCommand.Cleanup() end

function CS.Barotrauma.TransformToolCommand.Execute() end

---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.TransformToolCommand.GetDescription() end

function CS.Barotrauma.TransformToolCommand.UnExecute() end

---@private
---@param rotationRad number
---@param scaleMult number
function CS.Barotrauma.TransformToolCommand.UpdateTransforms(rotationRad, scaleMult) end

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

---@class CS.Barotrauma.UISprite
---@field CrossFadeIn boolean
---@field CrossFadeOut boolean
---@field MaintainAspectRatio boolean
---@field MaintainBorderAspectRatio boolean
--- The size of fixed area around the slice area
---@field NonSliceSize CS.Microsoft.Xna.Framework.Point
---@field Slice boolean
---@field Slices CS.Microsoft.Xna.Framework.Rectangle[]
---@field Sprite CS.Barotrauma.Sprite
---@field Tile boolean
---@field TransitionMode CS.Barotrauma.TransitionMode
--- How much the borders of a sliced sprite are allowed to scale You may for example want to prevent a 1-pixel border from scaling down (and disappearing) on small resolutions
---@field private maxBorderScale number
--- How much the borders of a sliced sprite are allowed to scale You may for example want to prevent a 1-pixel border from scaling down (and disappearing) on small resolutions
---@field private minBorderScale number
---@overload fun(element: CS.Barotrauma.ContentXElement): CS.Barotrauma.UISprite
CS.Barotrauma.UISprite = {}

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.RectangleF
---@param color CS.Microsoft.Xna.Framework.Color
---@param spriteEffects? CS.Microsoft.Xna.Framework.Graphics.SpriteEffects
---@param uvOffset CS.Microsoft.Xna.Framework.Vector2 | nil
---@overload fun(spriteBatch: CS.Microsoft.Xna.Framework.Graphics.SpriteBatch, rect: CS.Microsoft.Xna.Framework.Rectangle, color: CS.Microsoft.Xna.Framework.Color, spriteEffects?: CS.Microsoft.Xna.Framework.Graphics.SpriteEffects, uvOffset: (CS.Microsoft.Xna.Framework.Vector2 | nil))
function CS.Barotrauma.UISprite.Draw(spriteBatch, rect, color, spriteEffects, uvOffset) end

--- Get the scale of the sliced sprite's borders when it's draw inside an area of a specific size
---@param drawSize CS.Microsoft.Xna.Framework.Point
---@return number
function CS.Barotrauma.UISprite.GetSliceBorderScale(drawSize) end

---@class CS.Barotrauma.UIStyleFile: CS.Barotrauma.HashlessFile
---@overload fun(contentPackage: CS.Barotrauma.ContentPackage, path: CS.Barotrauma.ContentPath): CS.Barotrauma.UIStyleFile
CS.Barotrauma.UIStyleFile = {}

function CS.Barotrauma.UIStyleFile.LoadFile() end

---@param parentElement CS.Barotrauma.ContentXElement
---@param overriding boolean
function CS.Barotrauma.UIStyleFile.LoadFromXElement(parentElement, overriding) end

function CS.Barotrauma.UIStyleFile.Sort() end

function CS.Barotrauma.UIStyleFile.UnloadFile() end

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
---@param force? boolean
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
---@field Sprite CS.Barotrauma.Sprite
---@field SuppressWarnings boolean
---@field TargetItems fun(): CS.Barotrauma.Identifier
---@field UpgradeCategories fun(): CS.Barotrauma.UpgradeCategory
---@field private isOverride boolean
---@field private targetProperties table<string, string[]>
---@field DecorativeSprites CS.Barotrauma.DecorativeSprite[]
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

---@class CS.Barotrauma.UpgradeStore
---@field private Campaign CS.Barotrauma.CampaignMode
---@field private HasPermission boolean
---@field private PlayerBalance integer
---@field private customizeTabOpen boolean
---@field HoveredEntity CS.Barotrauma.MapEntity
---@field ItemInfoFrame CS.Barotrauma.GUIFrame
---@field private activeItemSwapSlideDown CS.Barotrauma.Item
---@field private applicableCategories CS.Barotrauma.UpgradeCategory[]
---@field private campaignUI CS.Barotrauma.CampaignUI
---@field private categoryButtonLayout CS.Barotrauma.GUILayoutGroup
---@field private currectConfirmation CS.Barotrauma.GUIMessageBox
---@field private currentStoreLayout CS.Barotrauma.GUIListBox
---@field private currentUpgradeCategory CS.Barotrauma.UpgradeCategory
---@field private drawnSubmarine CS.Barotrauma.Submarine
---@field private highlightWalls boolean
---@field private itemPreviews table<CS.Barotrauma.Item, CS.Barotrauma.GUIComponent>
---@field private mainStoreLayout CS.Barotrauma.GUILayoutGroup
---@field private needsRefresh boolean
---@field private playerBalanceElement CS.Barotrauma.CampaignUI.PlayerBalanceElement | nil
---@field private screenResolution CS.Microsoft.Xna.Framework.Point
---@field private selectedUpgradeCategoryLayout CS.Barotrauma.GUIComponent
---@field private selectedUpgradeTab CS.Barotrauma.UpgradeStore.UpgradeTab
---@field private storeLayout CS.Barotrauma.GUILayoutGroup
---@field private subHullVertices CS.Microsoft.Xna.Framework.Vector2[][]
---@field private subPreviewFrame CS.Barotrauma.GUIFrame
---@field private submarineInfoFrame CS.Barotrauma.GUILayoutGroup
---@field private submarinePreviewComponent CS.Barotrauma.GUICustomComponent
---@field private submarineWalls CS.Barotrauma.Structure[]
---@field private topHeaderLayout CS.Barotrauma.GUILayoutGroup
--- While set to true any call to RefreshUpgradeList will cause the buy button to be disabled and to not update the prices. This is to prevent us from buying another upgrade before the server has given us the new prices and causing potential syncing issues.
---@field WaitForServerUpdate boolean
---@field private characterList fun(): CS.Barotrauma.Character
---@field private previewWhite CS.Microsoft.Xna.Framework.Color
---@overload fun(campaignUI: CS.Barotrauma.CampaignUI, parent: CS.Barotrauma.GUIComponent): CS.Barotrauma.UpgradeStore
CS.Barotrauma.UpgradeStore = {}

---@private
function CS.Barotrauma.UpgradeStore.CreateCustomizeTab() end

--- Creates vertices for the submarine border that we use to draw it and check mouse collision
---@private
---@param sub CS.Barotrauma.Submarine
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.UpgradeStore.CreateHullBorderVerticies(sub, parent) end

---@private
---@param entity CS.Barotrauma.MapEntity
function CS.Barotrauma.UpgradeStore.CreateItemTooltip(entity) end

---@param list CS.Barotrauma.GUIListBox
---@param resourceCosts fun(): CS.Barotrauma.UpgradeResourceCost
---@param targetLevel integer | nil
---@param clearList? boolean
function CS.Barotrauma.UpgradeStore.CreateMaterialCostsElement(list, resourceCosts, targetLevel, clearList) end

---@private
---@param parent CS.Barotrauma.GUIComponent
---@param title CS.Barotrauma.LocalizedString
---@param imageStyle string
---@param price integer
---@param onPressed fun(button: CS.Barotrauma.GUIButton, obj: any): boolean
---@param isDisabled boolean
---@param onHover fun(arg: boolean): boolean
---@param disableElement? boolean
function CS.Barotrauma.UpgradeStore.CreateRepairEntry(parent, title, imageStyle, price, onPressed, isDisabled, onHover, disableElement) end

---@private
function CS.Barotrauma.UpgradeStore.CreateRepairsTab() end

---@private
---@param submarine CS.Barotrauma.Submarine
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.UpgradeStore.CreateSubmarinePreview(submarine, parent) end

---@private
---@param parent CS.Barotrauma.GUIListBox
---@param category CS.Barotrauma.UpgradeCategory
---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.UpgradeStore.CreateSwappableItemList(parent, category, submarine) end

---@private
---@param parent CS.Barotrauma.GUIListBox
---@param item CS.Barotrauma.Item
function CS.Barotrauma.UpgradeStore.CreateSwappableItemSlideDown(parent, item) end

---@param rectTransform CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIListBox
function CS.Barotrauma.UpgradeStore.CreateSwappableList(rectTransform) end

---@private
---@param parent CS.Barotrauma.GUIComponent
function CS.Barotrauma.UpgradeStore.CreateUI(parent) end

---@param rectTransform CS.Barotrauma.RectTransform
---@return CS.Barotrauma.GUIListBox
function CS.Barotrauma.UpgradeStore.CreateUpgradeCategoryList(rectTransform) end

---@private
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param parent CS.Barotrauma.GUIComponent
---@param submarine CS.Barotrauma.Submarine
---@param itemsOnSubmarine CS.Barotrauma.Item[]
---@overload fun(parent: CS.Barotrauma.RectTransform, sprite: CS.Barotrauma.Sprite, contentPackage: CS.Barotrauma.ContentPackage, title: CS.Barotrauma.LocalizedString, body: CS.Barotrauma.LocalizedString, price: integer, userData: any, addBuyButton?: boolean, addProgressBar?: boolean, buttonStyle?: string, upgradePrefab: CS.Barotrauma.UpgradePrefab, currentLevel?: integer): CS.Barotrauma.UpgradeStore.UpgradeFrame
function CS.Barotrauma.UpgradeStore.CreateUpgradeEntry(prefab, category, parent, submarine, itemsOnSubmarine) end

---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param campaign CS.Barotrauma.CampaignMode
---@param rectTransform CS.Barotrauma.RectTransform
---@param addBuyButton? boolean
---@return CS.Barotrauma.UpgradeStore.UpgradeFrame
function CS.Barotrauma.UpgradeStore.CreateUpgradeFrame(prefab, category, campaign, rectTransform, addBuyButton) end

---@private
---@param parent CS.Barotrauma.GUIListBox
---@param category CS.Barotrauma.UpgradeCategory
---@param prefabs CS.Barotrauma.UpgradePrefab[]
---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.UpgradeStore.CreateUpgradePrefabList(parent, category, prefabs, submarine) end

---@private
function CS.Barotrauma.UpgradeStore.CreateUpgradeTab() end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param component CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.UpgradeStore.DrawItemSwapPreview(spriteBatch, component) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param component CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.UpgradeStore.DrawSubmarine(spriteBatch, component) end

---@param drawnSubmarine CS.Barotrauma.Submarine
---@return fun(): CS.Barotrauma.UpgradeCategory
function CS.Barotrauma.UpgradeStore.GetApplicableCategories(drawnSubmarine) end

--- Gets all "points of interest" GUIFrames on the upgrade preview interface that match the corresponding upgrade category.
---@private
---@param category CS.Barotrauma.UpgradeCategory
---@return CS.Barotrauma.GUIComponent[]
function CS.Barotrauma.UpgradeStore.GetFrames(category) end

---@private
---@return CS.Barotrauma.Item[]
function CS.Barotrauma.UpgradeStore.GetSubItems() end

---@private
---@param category CS.Barotrauma.UpgradeCategory
---@param subItems CS.Barotrauma.Item[]
---@return boolean
---@overload fun(category: CS.Barotrauma.UpgradeCategory, item: CS.Barotrauma.Item): boolean
function CS.Barotrauma.UpgradeStore.HasSwappableItems(category, subItems) end

---@private
function CS.Barotrauma.UpgradeStore.RefreshAll() end

---@private
function CS.Barotrauma.UpgradeStore.RefreshCustomizeList() end

---@private
function CS.Barotrauma.UpgradeStore.RefreshUpgradeList() end

---@param refreshUpgrades? boolean
function CS.Barotrauma.UpgradeStore.RequestRefresh(refreshUpgrades) end

---@private
---@param predicate fun(obj: CS.Barotrauma.UpgradeStore.CategoryData): boolean
---@param playSelectSound? CS.Barotrauma.GUIListBox.PlaySelectSound
function CS.Barotrauma.UpgradeStore.ScrollToCategory(predicate, playSelectSound) end

---@private
---@param item CS.Barotrauma.Item
function CS.Barotrauma.UpgradeStore.ScrollToCustomizeElement(item) end

---@private
---@param item CS.Barotrauma.Item
function CS.Barotrauma.UpgradeStore.SelectCustomizeItem(item) end

---@private
---@param tab CS.Barotrauma.UpgradeStore.UpgradeTab
function CS.Barotrauma.UpgradeStore.SelectTab(tab) end

---@private
---@param prefabs CS.Barotrauma.UpgradePrefab[]
---@param category CS.Barotrauma.UpgradeCategory
---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.UpgradeStore.SelectUpgradeCategory(prefabs, category, submarine) end

---@private
---@param item CS.Barotrauma.Item
---@param itemNameLabel CS.Barotrauma.GUITextBlock
function CS.Barotrauma.UpgradeStore.SetSwapItemName(item, itemNameLabel) end

---@private
---@param prefabs CS.Barotrauma.UpgradePrefab[]
---@param category CS.Barotrauma.UpgradeCategory
---@param submarine CS.Barotrauma.Submarine
function CS.Barotrauma.UpgradeStore.TrySelectCategory(prefabs, category, submarine) end

---@private
---@param indicators CS.Barotrauma.GUIComponent
---@param parent CS.Barotrauma.GUIComponent
---@param prefabs CS.Barotrauma.UpgradePrefab[]
---@param category CS.Barotrauma.UpgradeCategory
---@param campaign CS.Barotrauma.CampaignMode
---@param drawnSubmarine CS.Barotrauma.Submarine
---@param applicableCategories fun(): CS.Barotrauma.UpgradeCategory
function CS.Barotrauma.UpgradeStore.UpdateCategoryIndicators(indicators, parent, prefabs, category, campaign, drawnSubmarine, applicableCategories) end

---@param categoryList CS.Barotrauma.GUIListBox
---@param campaign CS.Barotrauma.CampaignMode
---@param drawnSubmarine CS.Barotrauma.Submarine
---@param applicableCategories fun(): CS.Barotrauma.UpgradeCategory
function CS.Barotrauma.UpgradeStore.UpdateCategoryList(categoryList, campaign, drawnSubmarine, applicableCategories) end

---@private
---@param deltaTime number
---@param parent CS.Barotrauma.GUICustomComponent
function CS.Barotrauma.UpgradeStore.UpdateSubmarinePreview(deltaTime, parent) end

---@param prefabFrame CS.Barotrauma.GUIComponent
---@param prefab CS.Barotrauma.UpgradePrefab
---@param category CS.Barotrauma.UpgradeCategory
---@param campaign CS.Barotrauma.CampaignMode
function CS.Barotrauma.UpgradeStore.UpdateUpgradeEntry(prefabFrame, prefab, category, campaign) end

---@private
---@param text CS.Barotrauma.GUITextBlock
---@param upgradePrefab CS.Barotrauma.UpgradePrefab
---@param currentLevel integer
function CS.Barotrauma.UpgradeStore.UpdateUpgradePercentageText(text, upgradePrefab, currentLevel) end

---@private
---@param point CS.Microsoft.Xna.Framework.Point
---@param parentComponent CS.Barotrauma.GUIComponent
---@param anchor? CS.Barotrauma.Anchor
---@return CS.Barotrauma.RectTransform
---@overload fun(x: number, y: number, parentComponent: CS.Barotrauma.GUIComponent, anchor?: CS.Barotrauma.Anchor, scaleBasis?: CS.Barotrauma.ScaleBasis): CS.Barotrauma.RectTransform
function CS.Barotrauma.UpgradeStore.rectT(point, parentComponent, anchor) end

---@class CS.Barotrauma.UpgradeStore.BuyButtonFrame
---@field BuyButton CS.Barotrauma.GUIButton
---@field Layout CS.Barotrauma.GUILayoutGroup
---@field MaterialCostList CS.Barotrauma.GUIListBox
---@field PriceText CS.Barotrauma.GUITextBlock
---@overload fun(Layout: CS.Barotrauma.GUILayoutGroup, MaterialCostList: CS.Barotrauma.GUIListBox, BuyButton: CS.Barotrauma.GUIButton, PriceText: CS.Barotrauma.GUITextBlock): CS.Barotrauma.UpgradeStore.BuyButtonFrame
CS.Barotrauma.UpgradeStore.BuyButtonFrame = {}

---@class CS.Barotrauma.UpgradeStore.CategoryData
---@field Category CS.Barotrauma.UpgradeCategory
---@field Prefabs CS.Barotrauma.UpgradePrefab[]
---@field SinglePrefab CS.Barotrauma.UpgradePrefab
---@overload fun(category: CS.Barotrauma.UpgradeCategory, prefabs: CS.Barotrauma.UpgradePrefab[]): CS.Barotrauma.UpgradeStore.CategoryData
---@overload fun(category: CS.Barotrauma.UpgradeCategory, prefab: CS.Barotrauma.UpgradePrefab): CS.Barotrauma.UpgradeStore.CategoryData
CS.Barotrauma.UpgradeStore.CategoryData = {}

---@class CS.Barotrauma.UpgradeStore.ProgressBarFrame
---@field ProgressBar CS.Barotrauma.GUIProgressBar
---@field ProgressText CS.Barotrauma.GUITextBlock
---@overload fun(ProgressText: CS.Barotrauma.GUITextBlock, ProgressBar: CS.Barotrauma.GUIProgressBar): CS.Barotrauma.UpgradeStore.ProgressBarFrame
CS.Barotrauma.UpgradeStore.ProgressBarFrame = {}

---@class CS.Barotrauma.UpgradeStore.UpgradeFrame
---@field BuyButton CS.Barotrauma.Option<CS.Barotrauma.UpgradeStore.BuyButtonFrame>
---@field Description CS.Barotrauma.GUITextBlock
---@field Frame CS.Barotrauma.GUIFrame
---@field Icon CS.Barotrauma.GUIImage
---@field Name CS.Barotrauma.GUITextBlock
---@field ProgressBar CS.Barotrauma.Option<CS.Barotrauma.UpgradeStore.ProgressBarFrame>
---@overload fun(Frame: CS.Barotrauma.GUIFrame, Icon: CS.Barotrauma.GUIImage, Name: CS.Barotrauma.GUITextBlock, Description: CS.Barotrauma.GUITextBlock, BuyButton: CS.Barotrauma.Option<CS.Barotrauma.UpgradeStore.BuyButtonFrame>, ProgressBar: CS.Barotrauma.Option<CS.Barotrauma.UpgradeStore.ProgressBarFrame>): CS.Barotrauma.UpgradeStore.UpgradeFrame
CS.Barotrauma.UpgradeStore.UpgradeFrame = {}

---@enum CS.Barotrauma.UpgradeStore.UpgradeStoreUserData
CS.Barotrauma.UpgradeStore.UpgradeStoreUserData = {
    BuyButton = 0,
    BuyButtonLayout = 1,
    ProgressBarLayout = 2,
    IncreaseLabel = 3,
    PriceLabel = 4,
    MaterialCostList = 5,
}

---@enum CS.Barotrauma.UpgradeStore.UpgradeTab
CS.Barotrauma.UpgradeStore.UpgradeTab = {
    Upgrade = 0,
    Repairs = 1,
    Customize = 2,
}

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

---@class CS.Barotrauma.ValueNode: CS.Barotrauma.EditorNode
---@field protected BackgroundColor CS.Microsoft.Xna.Framework.Color
---@field Type CS.System.Type
---@field Value any
---@field private WrappedText string
---@field private nodeValue any
---@field private valueTextSize CS.Microsoft.Xna.Framework.Vector2
---@field private wrappedText string
---@overload fun(type: CS.System.Type, name: string): CS.Barotrauma.ValueNode
CS.Barotrauma.ValueNode = {}

---@protected
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.ValueNode.DrawFront(spriteBatch) end

---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.ValueNode.GetDrawRectangle() end

---@param element CS.System.Xml.Linq.XElement
---@return CS.Barotrauma.EditorNode
function CS.Barotrauma.ValueNode.LoadValueNode(element) end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.ValueNode.Save() end

---@return CS.System.Xml.Linq.XElement
function CS.Barotrauma.ValueNode.ToXML() end

---@class CS.Barotrauma.VideoPlayer
---@field IsPlaying boolean
---@field private background CS.Barotrauma.GUIFrame
---@field private backgroundColor CS.Microsoft.Xna.Framework.Color
---@field private borderSize integer
---@field private buttonSize CS.Microsoft.Xna.Framework.Point
---@field private callbackOnStop fun()
---@field private currentVideo CS.Barotrauma.Media.Video
---@field private filePath string
---@field private objectiveFrameHeight integer
---@field private objectiveText CS.Barotrauma.GUITextBlock
---@field private objectiveTitle CS.Barotrauma.GUITextBlock
---@field private okButton CS.Barotrauma.GUIButton
---@field private scaledVideoResolution CS.Microsoft.Xna.Framework.Point
---@field private textContent CS.Barotrauma.GUITextBlock
---@field private textFrame CS.Barotrauma.GUIFrame
---@field private textHeight integer
---@field private title CS.Barotrauma.GUITextBlock
---@field private titleHeight integer
---@field private useTextOnRightSide boolean
---@field private videoFrame CS.Barotrauma.GUIFrame
---@field private videoView CS.Barotrauma.GUICustomComponent
---@overload fun(): CS.Barotrauma.VideoPlayer
CS.Barotrauma.VideoPlayer = {}

---@param ignoreChildren? boolean
---@param order? integer
function CS.Barotrauma.VideoPlayer.AddToGUIUpdateList(ignoreChildren, order) end

---@private
---@param videoSettings CS.Barotrauma.VideoPlayer.VideoSettings
---@param textSettings CS.Barotrauma.VideoPlayer.TextSettings
function CS.Barotrauma.VideoPlayer.AdjustFrames(videoSettings, textSettings) end

---@private
---@return CS.Barotrauma.Media.Video
function CS.Barotrauma.VideoPlayer.CreateVideo() end

---@private
---@param button CS.Barotrauma.GUIButton
---@param userData any
---@return boolean
function CS.Barotrauma.VideoPlayer.DisposeVideo(button, userData) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param rect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.VideoPlayer.DrawVideo(spriteBatch, rect) end

---@param contentPath string
---@param videoSettings CS.Barotrauma.VideoPlayer.VideoSettings
---@param textSettings CS.Barotrauma.VideoPlayer.TextSettings
---@param contentId CS.Barotrauma.Identifier
---@param startPlayback boolean
---@overload fun(contentPath: string, videoSettings: CS.Barotrauma.VideoPlayer.VideoSettings, textSettings: CS.Barotrauma.VideoPlayer.TextSettings, contentId: CS.Barotrauma.Identifier, startPlayback: boolean, objective: CS.Barotrauma.LocalizedString, onStop: (fun()))
function CS.Barotrauma.VideoPlayer.LoadContent(contentPath, videoSettings, textSettings, contentId, startPlayback) end

function CS.Barotrauma.VideoPlayer.Play() end

function CS.Barotrauma.VideoPlayer.Remove() end

function CS.Barotrauma.VideoPlayer.Stop() end

function CS.Barotrauma.VideoPlayer.Update() end

---@class CS.Barotrauma.VideoPlayer.TextSettings
---@field Text CS.Barotrauma.LocalizedString
---@field Width integer
---@overload fun(element: CS.System.Xml.Linq.XElement): CS.Barotrauma.VideoPlayer.TextSettings
---@overload fun(textTag: CS.Barotrauma.Identifier, width: integer): CS.Barotrauma.VideoPlayer.TextSettings
CS.Barotrauma.VideoPlayer.TextSettings = {}

---@class CS.Barotrauma.VideoPlayer.VideoSettings
---@field File string
---@overload fun(file: string): CS.Barotrauma.VideoPlayer.VideoSettings
CS.Barotrauma.VideoPlayer.VideoSettings = {}

---@class CS.Barotrauma.VisualSlot
---@field EquipButtonRect CS.Microsoft.Xna.Framework.Rectangle
---@field IsHighlighted boolean
---@field Color CS.Microsoft.Xna.Framework.Color
---@field Disabled boolean
---@field DrawOffset CS.Microsoft.Xna.Framework.Vector2
---@field EquipButtonState CS.Barotrauma.GUIComponent.ComponentState
---@field HighlightColor CS.Microsoft.Xna.Framework.Color
---@field HighlightScaleUpAmount number
---@field HighlightTimer number
---@field InteractRect CS.Microsoft.Xna.Framework.Rectangle
---@field InventoryKeyIndex integer
---@field IsMoving boolean
---@field QuickUseButtonToolTip CS.Barotrauma.LocalizedString
---@field QuickUseTimer number
---@field Rect CS.Microsoft.Xna.Framework.Rectangle
---@field SlotSprite CS.Barotrauma.Sprite
---@field State CS.Barotrauma.GUIComponent.ComponentState
---@field SubInventoryDir integer
---@field private currentHighlightColor CS.Microsoft.Xna.Framework.Color
---@field private currentHighlightState number
---@field private fadeInDuration number
---@field private fadeOutDuration number
---@field private highlightCoroutine CS.Barotrauma.CoroutineHandle
---@field private offScreenRect CS.Microsoft.Xna.Framework.Rectangle
---@overload fun(rect: CS.Microsoft.Xna.Framework.Rectangle): CS.Barotrauma.VisualSlot
CS.Barotrauma.VisualSlot = {}

---@return boolean
function CS.Barotrauma.VisualSlot.MouseOn() end

--- Moves the current border highlight animation (if one is running) to the new slot
---@param newSlot CS.Barotrauma.VisualSlot
function CS.Barotrauma.VisualSlot.MoveBorderHighlight(newSlot) end

---@param color CS.Microsoft.Xna.Framework.Color
---@param fadeInDuration number
---@param fadeOutDuration number
---@param scaleUpAmount? number
function CS.Barotrauma.VisualSlot.ShowBorderHighlight(color, fadeInDuration, fadeOutDuration, scaleUpAmount) end

---@private
---@return fun(): CS.Barotrauma.CoroutineStatus
function CS.Barotrauma.VisualSlot.UpdateBorderHighlight() end

---@enum CS.Barotrauma.VoiceMode
CS.Barotrauma.VoiceMode = {
    Disabled = 0,
    PushToTalk = 1,
    Activity = 2,
}

---@class CS.Barotrauma.Voting
---@field private voteCountMax table<CS.Barotrauma.Networking.VoteType, integer>
---@field private voteCountNo table<CS.Barotrauma.Networking.VoteType, integer>
---@field private voteCountYes table<CS.Barotrauma.Networking.VoteType, integer>
---@overload fun(): CS.Barotrauma.Voting
CS.Barotrauma.Voting = {}

---@param inc CS.Barotrauma.Networking.IReadMessage
function CS.Barotrauma.Voting.ClientRead(inc) end

--- Returns true if the given data is valid for the given vote type, returns false otherwise. If it returns false, the message must be discarded or reset by the caller, as it is now malformed :)
---@param msg CS.Barotrauma.Networking.IWriteMessage
---@param voteType CS.Barotrauma.Networking.VoteType
---@param data any
---@return boolean
function CS.Barotrauma.Voting.ClientWrite(msg, voteType, data) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@return integer
function CS.Barotrauma.Voting.GetVoteCountMax(voteType) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@return integer
function CS.Barotrauma.Voting.GetVoteCountNo(voteType) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@return integer
function CS.Barotrauma.Voting.GetVoteCountYes(voteType) end

---@param connectedClients fun(): CS.Barotrauma.Networking.Client
function CS.Barotrauma.Voting.ResetVotes(connectedClients) end

---@private
---@param subListBox CS.Barotrauma.GUIListBox
---@param userData CS.Barotrauma.SubmarineInfo
---@param votes integer
---@param type CS.Barotrauma.CharacterTeamType
function CS.Barotrauma.Voting.SetSubVoteText(subListBox, userData, votes, type) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@param value integer
function CS.Barotrauma.Voting.SetVoteCountMax(voteType, value) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@param value integer
function CS.Barotrauma.Voting.SetVoteCountNo(voteType, value) end

---@param voteType CS.Barotrauma.Networking.VoteType
---@param value integer
function CS.Barotrauma.Voting.SetVoteCountYes(voteType, value) end

---@private
---@param listBox CS.Barotrauma.GUIListBox
---@param userData any
---@param votes integer
function CS.Barotrauma.Voting.SetVoteText(listBox, userData, votes) end

---@param clients fun(): CS.Barotrauma.Networking.Client
---@param voteType CS.Barotrauma.Networking.VoteType
function CS.Barotrauma.Voting.UpdateVoteTexts(clients, voteType) end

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

---@class CS.Barotrauma.Voting.SubmarineVoteInfo
---@field SubmarineInfo CS.Barotrauma.SubmarineInfo
---@field TransferItems boolean
---@overload fun(submarineInfo: CS.Barotrauma.SubmarineInfo, transferItems: boolean): CS.Barotrauma.Voting.SubmarineVoteInfo
CS.Barotrauma.Voting.SubmarineVoteInfo = {}

---@class CS.Barotrauma.VotingInterface
---@field private SubmarineColor CS.Microsoft.Xna.Framework.Color
---@field TimedOut boolean
---@field VoteRunning boolean
---@field private createdForResolution CS.Microsoft.Xna.Framework.Point
---@field private currentVoteType CS.Barotrauma.Networking.VoteType
---@field private frame CS.Barotrauma.GUIFrame
---@field private getMaxVotes fun(): integer
---@field private getNoVotes fun(): integer
---@field private getYesVotes fun(): integer
---@field private maxVotes integer
---@field private noVoteButton CS.Barotrauma.GUIButton
---@field private noVotes integer
---@field private onVoteEnd fun()
---@field private timer number
---@field private voteCounter CS.Barotrauma.GUITextBlock
---@field private votePassed boolean
---@field private votedTextBlock CS.Barotrauma.GUITextBlock
---@field private votingOnText CS.Barotrauma.RichString
---@field private votingTextBlock CS.Barotrauma.GUITextBlock
---@field private votingTime number
---@field private votingTimer CS.Barotrauma.GUIProgressBar
---@field private yesVoteButton CS.Barotrauma.GUIButton
---@field private yesVotes integer
---@overload fun(): CS.Barotrauma.VotingInterface
CS.Barotrauma.VotingInterface = {}

---@param starter CS.Barotrauma.Networking.Client
---@param from CS.Barotrauma.Networking.Client
---@param to CS.Barotrauma.Networking.Client
---@param amount integer
---@param votingTime number
---@return CS.Barotrauma.VotingInterface
function CS.Barotrauma.VotingInterface.CreateMoneyTransferVotingInterface(starter, from, to, amount, votingTime) end

---@param starter CS.Barotrauma.Networking.Client
---@param info CS.Barotrauma.SubmarineInfo
---@param type CS.Barotrauma.Networking.VoteType
---@param transferItems boolean
---@param votingTime number
---@return CS.Barotrauma.VotingInterface
function CS.Barotrauma.VotingInterface.CreateSubmarineVotingInterface(starter, info, type, transferItems, votingTime) end

---@private
function CS.Barotrauma.VotingInterface.CreateVotingGUI() end

---@param passed boolean
---@param yesVoteFinal integer
---@param noVoteFinal integer
function CS.Barotrauma.VotingInterface.EndVote(passed, yesVoteFinal, noVoteFinal) end

---@param from CS.Barotrauma.Networking.Client
---@param to CS.Barotrauma.Networking.Client
---@param transferAmount integer
---@param yesVoteCount integer
---@param noVoteCount integer
---@param votePassed boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.VotingInterface.GetMoneyTransferVoteResultMessage(from, to, transferAmount, yesVoteCount, noVoteCount, votePassed) end

---@private
---@param info CS.Barotrauma.SubmarineInfo
---@param type CS.Barotrauma.Networking.VoteType
---@param yesVoteCount integer
---@param noVoteCount integer
---@param votePassed boolean
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.VotingInterface.GetSubmarineVoteResultMessage(info, type, yesVoteCount, noVoteCount, votePassed) end

---@private
---@param starter CS.Barotrauma.Networking.Client
---@param type CS.Barotrauma.Networking.VoteType
function CS.Barotrauma.VotingInterface.Initialize(starter, type) end

function CS.Barotrauma.VotingInterface.Remove() end

---@private
---@param from CS.Barotrauma.Networking.Client
---@param to CS.Barotrauma.Networking.Client
---@param amount integer
function CS.Barotrauma.VotingInterface.SendMoneyTransferVoteEndMessage(from, to, amount) end

---@private
---@param info CS.Barotrauma.SubmarineInfo
---@param type CS.Barotrauma.Networking.VoteType
function CS.Barotrauma.VotingInterface.SendSubmarineVoteEndMessage(info, type) end

---@private
---@param vote integer
function CS.Barotrauma.VotingInterface.SetGUIToVotedState(vote) end

---@private
---@param starter CS.Barotrauma.Networking.Client
---@param from CS.Barotrauma.Networking.Client
---@param to CS.Barotrauma.Networking.Client
---@param amount integer
function CS.Barotrauma.VotingInterface.SetMoneyTransferVotingText(starter, from, to, amount) end

---@private
---@param starter CS.Barotrauma.Networking.Client
---@param info CS.Barotrauma.SubmarineInfo
---@param transferItems boolean
---@param type CS.Barotrauma.Networking.VoteType
function CS.Barotrauma.VotingInterface.SetSubmarineVotingText(starter, info, transferItems, type) end

---@param deltaTime number
function CS.Barotrauma.VotingInterface.Update(deltaTime) end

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
---@field IsOwnWallet boolean
---@field RewardDistribution integer
---@field Owner CS.Barotrauma.Option<CS.Barotrauma.Character>
---@field private balance integer
---@field private rewardDistribution integer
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

---@return string
function CS.Barotrauma.Wallet.GetOwnerLogName() end

---@param amount integer
function CS.Barotrauma.Wallet.Give(amount) end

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

---@class CS.Barotrauma.WaterRenderer
---@field WaterEffect CS.Microsoft.Xna.Framework.Graphics.Effect
---@field WaterTexture CS.Microsoft.Xna.Framework.Graphics.Texture2D
---@field WavePos CS.Microsoft.Xna.Framework.Vector2
---@field IndoorsSurfaceBottomColor CS.Barotrauma.WaterVertexData
---@field IndoorsSurfaceTopColor CS.Barotrauma.WaterVertexData
---@field IndoorsVertices table<CS.Barotrauma.EntityGrid, CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]>
---@field IndoorsWaterColor CS.Barotrauma.WaterVertexData
---@field PositionInBuffer integer
---@field PositionInIndoorsBuffer table<CS.Barotrauma.EntityGrid, integer>
---@field private basicEffect CS.Microsoft.Xna.Framework.Graphics.BasicEffect
---@field private buffersToRemove CS.Barotrauma.EntityGrid[]
---@field private tempCorners CS.Microsoft.Xna.Framework.Vector3[]
---@field private tempVertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionColorTexture[]
---@field vertices CS.Microsoft.Xna.Framework.Graphics.VertexPositionTexture[]
---@field waterColor CS.Microsoft.Xna.Framework.Color
---@field BlurAmount number
---@field DefaultBufferSize integer
---@field DefaultIndoorsBufferSize integer
---@field DistortionScale CS.Microsoft.Xna.Framework.Vector2
---@field DistortionStrength CS.Microsoft.Xna.Framework.Vector2
---@field Instance CS.Barotrauma.WaterRenderer
---@overload fun(graphicsDevice: CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice): CS.Barotrauma.WaterRenderer
CS.Barotrauma.WaterRenderer = {}

function CS.Barotrauma.WaterRenderer.Dispose() end

---@param graphicsDevice CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param cam CS.Barotrauma.Camera
---@param texture CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@param transform CS.Microsoft.Xna.Framework.Matrix
function CS.Barotrauma.WaterRenderer.RenderAir(graphicsDevice, cam, texture, transform) end

---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param texture CS.Microsoft.Xna.Framework.Graphics.RenderTarget2D
---@param cam CS.Barotrauma.Camera
function CS.Barotrauma.WaterRenderer.RenderWater(spriteBatch, texture, cam) end

function CS.Barotrauma.WaterRenderer.ResetBuffers() end

---@param vel CS.Microsoft.Xna.Framework.Vector2
---@param deltaTime number
function CS.Barotrauma.WaterRenderer.ScrollWater(vel, deltaTime) end

---@class CS.Barotrauma.WaterVertexData
---@field private DistortStrengthX number
---@field private DistortStrengthY number
---@field private WaterAlpha number
---@field private WaterColorStrength number
---@overload fun(distortStrengthX: number, distortStrengthY: number, waterColorStrength: number, waterAlpha: number): CS.Barotrauma.WaterVertexData
CS.Barotrauma.WaterVertexData = {}
