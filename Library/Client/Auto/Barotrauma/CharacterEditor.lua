---@meta

--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.CharacterEditor

---@class CS.Barotrauma.CharacterEditor.CharacterEditorScreen: CS.Barotrauma.EditorScreen
---@field private AllStructures fun(): CS.Barotrauma.MapEntity
---@field private AnimParams CS.Barotrauma.AnimationParams[]
---@field Cam CS.Barotrauma.Camera
---@field private CharacterParams CS.Barotrauma.CharacterParams
---@field private CurrentAnimation CS.Barotrauma.AnimationParams
---@field Instance CS.Barotrauma.CharacterEditor.CharacterEditorScreen
---@field private MiddleWall CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup
---@field private RagdollParams CS.Barotrauma.RagdollParams
---@field private ShowExtraRagdollControls boolean
---@field SpawnedCharacter CS.Barotrauma.Character
---@field private Textures CS.Microsoft.Xna.Framework.Graphics.Texture2D[]
---@field private VanillaCharacters fun(): CS.Barotrauma.CharacterFile
---@field private VisibleSpecies CS.Barotrauma.Identifier[]
---@field private anchor1Pos CS.Microsoft.Xna.Framework.Vector2 | nil
---@field private animSelection CS.Barotrauma.GUIDropDown
---@field private animTestPoseToggle CS.Barotrauma.GUITickBox
---@field private animationControls CS.Barotrauma.GUIFrame
---@field private animationWidgets table<string, CS.Barotrauma.Widget>
---@field private animsToggle CS.Barotrauma.GUITickBox
---@field private autoFreeze boolean
---@field private backgroundColor CS.Microsoft.Xna.Framework.Color
---@field private backgroundColorPanel CS.Barotrauma.GUIFrame
---@field private buttonsPanel CS.Barotrauma.GUIFrame
---@field private buttonsPanelToggle CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private cam CS.Barotrauma.Camera
---@field private cameraOffset CS.Microsoft.Xna.Framework.Vector2
---@field private centerArea CS.Barotrauma.GUIFrame
---@field private character CS.Barotrauma.Character
---@field private characterIndex integer
---@field private characterInfoToggle CS.Barotrauma.GUITickBox
---@field private characterPanelToggle CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private characterSelectionPanel CS.Barotrauma.GUIFrame
---@field private copyJointSettings boolean
---@field private copyJointsToggle CS.Barotrauma.GUITickBox
---@field private corners CS.Microsoft.Xna.Framework.Vector2[]
---@field private createJointButton CS.Barotrauma.GUIButton
---@field private createLimbButton CS.Barotrauma.GUIButton
---@field private currentCharacterIdentifier CS.Barotrauma.Identifier
---@field private damageModifiersToggle CS.Barotrauma.GUITickBox
---@field private deleteSelectedButton CS.Barotrauma.GUIButton
---@field private displayBackgroundColor boolean
---@field private displayWearables boolean
---@field private drawDamageModifiers boolean
---@field private drawSkeleton boolean
---@field private duplicateLimbButton CS.Barotrauma.GUIButton
---@field private editAnimations boolean
---@field private editCharacterInfo boolean
---@field private editIK boolean
---@field private editJoints boolean
---@field private editLimbs boolean
---@field private editRagdoll boolean
---@field private editedCharacters fun(): CS.Barotrauma.Character
---@field private extraRagdollControls CS.Barotrauma.GUIFrame
---@field private fileEditPanel CS.Barotrauma.GUIFrame
---@field private fileEditToggle CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private freezeToggle CS.Barotrauma.GUITickBox
---@field private hideBodySheet boolean
---@field private holdTimer number
---@field private ikToggle CS.Barotrauma.GUITickBox
---@field private isDrawingLimb boolean
---@field private isEndlessRunner boolean
---@field private isFrozen boolean
---@field private jointControls CS.Barotrauma.GUIFrame
---@field private jointCreationMode CS.Barotrauma.CharacterEditor.CharacterEditorScreen.JointCreationMode
---@field private jointEndLimb CS.Barotrauma.Limb
---@field private jointScaleBar CS.Barotrauma.GUIScrollBar
---@field private jointSelectionWidgets table<string, CS.Barotrauma.Widget>
---@field private jointStartLimb CS.Barotrauma.Limb
---@field private jointsToggle CS.Barotrauma.GUITickBox
---@field private leftArea CS.Barotrauma.GUILayoutGroup
---@field private lightsToggle CS.Barotrauma.GUITickBox
---@field private limbControls CS.Barotrauma.GUIFrame
---@field private limbEditWidgets table<string, CS.Barotrauma.Widget>
---@field private limbPairEditing boolean
---@field private limbScaleBar CS.Barotrauma.GUIScrollBar
---@field private limbsToggle CS.Barotrauma.GUITickBox
---@field private lockSpriteOrigin boolean
---@field private lockSpriteOriginToggle CS.Barotrauma.GUITickBox
---@field private lockSpritePosition boolean
---@field private lockSpriteSize boolean
---@field private max integer
---@field private min integer
---@field private minorModesPanel CS.Barotrauma.GUIFrame
---@field private minorModesToggle CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private modesPanel CS.Barotrauma.GUIFrame
---@field private modesToggle CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private newLimbRect CS.Microsoft.Xna.Framework.Rectangle
---@field private onlyShowSourceRectForSelectedLimbs boolean
---@field private optionsPanel CS.Barotrauma.GUIFrame
---@field private optionsToggle CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private paramsToggle CS.Barotrauma.GUITickBox
---@field private ragdollControls CS.Barotrauma.GUIFrame
---@field private ragdollToggle CS.Barotrauma.GUITickBox
---@field private recalculateCollider boolean
---@field private recalculateColliderToggle CS.Barotrauma.GUITickBox
---@field private resetSpriteOrientationButtonParent CS.Barotrauma.GUIFrame
---@field private rightArea CS.Barotrauma.GUILayoutGroup
--- Fps independent mouse input. The draw method is called multiple times per frame.
---@field private scaledMouseSpeed CS.Microsoft.Xna.Framework.Vector2
---@field private selectedJob CS.Barotrauma.Identifier
---@field private selectedJoints CS.Barotrauma.LimbJoint[]
---@field private selectedLimbs CS.Barotrauma.Limb[]
---@field private showColliders boolean
---@field private showCollidersToggle CS.Barotrauma.GUITickBox
---@field private showParamsEditor boolean
---@field private showSpritesheet boolean
---@field private skeletonToggle CS.Barotrauma.GUITickBox
---@field private spawnPosition CS.Microsoft.Xna.Framework.Vector2
---@field private spriteSheetControls CS.Barotrauma.GUIFrame
---@field private spriteSheetMaxZoom number
---@field private spriteSheetMinZoom number
---@field private spriteSheetRect CS.Microsoft.Xna.Framework.Rectangle
---@field private spriteSheetZoom number
---@field private spriteSheetZoomBar CS.Barotrauma.GUIScrollBar
---@field private spritesheetToggle CS.Barotrauma.GUITickBox
---@field private texturePaths string[]
---@field private textures CS.Microsoft.Xna.Framework.Graphics.Texture2D[]
---@field private totalMassText CS.Barotrauma.GUITextBlock
---@field private uniformScaling boolean
---@field private unrestrictSpritesheet boolean
---@field private vanillaCharacters fun(): CS.Barotrauma.CharacterFile
---@field private visibleSpecies CS.Barotrauma.Identifier[]
---@field private wallCollisionsEnabled boolean
---@field private wallGroups CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup[]
---@field private holdTime number
---@field private innerScale CS.Microsoft.Xna.Framework.Vector2
---@field private screenTextTag string
---@field private spriteSheetOffsetX integer
---@field private spriteSheetOffsetY integer
---@overload fun(): CS.Barotrauma.CharacterEditor.CharacterEditorScreen
CS.Barotrauma.CharacterEditor.CharacterEditorScreen = {}

function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.AddToGUIUpdateList() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CalculateMovementLimits() end

---@private
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CalculateSpritesheetRectangle() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CalculateSpritesheetZoom() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ClearSelection() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ClearWidgets() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CloneWalls() end

---@private
---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CopyLimb(limb) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateButtonsPanel() end

---@param name CS.Barotrauma.Identifier
---@param mainFolder string
---@param isHumanoid boolean
---@param contentPackage CS.Barotrauma.ContentPackage
---@param ragdoll CS.System.Xml.Linq.XElement
---@param config CS.System.Xml.Linq.XElement
---@param animations fun(): CS.Barotrauma.AnimationParams
---@return boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateCharacter(name, mainFolder, isHumanoid, contentPackage, ragdoll, config, animations) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateCharacterSelectionPanel() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateContextualControls() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateFileEditPanel() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateGUI() end

---@private
---@param fromLimb integer
---@param toLimb integer
---@param anchor1 CS.Microsoft.Xna.Framework.Vector2 | nil
---@param anchor2 CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateJoint(fromLimb, toLimb, anchor1, anchor2) end

---@private
---@param newElement CS.Barotrauma.ContentXElement
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateLimb(newElement) end

---@private
---@param toggleSize CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateMinorModesPanel(toggleSize) end

---@private
---@param toggleSize CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateModesPanel(toggleSize) end

---@private
---@param sourceRect CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateNewLimb(sourceRect) end

---@private
---@param toggleSize CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateOptionsPanel(toggleSize) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateTextures() end

--- Removes all selected joints and limbs in the params level (-> serializable). The method also recreates the ids and names, when required.
---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DeleteSelected() end

---@protected
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DeselectEditorSpecific() end

---@param deltaTime number
---@param graphics CS.Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime number
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawAnimationControls(spriteBatch, deltaTime) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param limb CS.Barotrauma.Limb
---@param joint CS.Barotrauma.LimbJoint
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param autoFreeze boolean
---@param allowPairEditing boolean
---@param holdPosition boolean
---@param rotationOffset? number
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawJointLimitWidgets(spriteBatch, limb, joint, drawPos, autoFreeze, allowPairEditing, holdPosition, rotationOffset) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawLimbEditor(spriteBatch) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param value number
---@param toolTip CS.Barotrauma.LocalizedString
---@param color CS.Microsoft.Xna.Framework.Color
---@param onClick fun(obj: number)
---@param circleRadius? number
---@param widgetSize? integer
---@param rotationOffset? number
---@param clockWise? boolean
---@param displayAngle? boolean
---@param autoFreeze boolean | nil
---@param wrapAnglePi? boolean
---@param holdPosition? boolean
---@param rounding? integer
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawRadialWidget(spriteBatch, drawPos, value, toolTip, color, onClick, circleRadius, widgetSize, rotationOffset, clockWise, displayAngle, autoFreeze, wrapAnglePi, holdPosition, rounding) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime number
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawRagdoll(spriteBatch, deltaTime) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime number
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawSpritesheetEditor(spriteBatch, deltaTime) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime number
---@param limb CS.Barotrauma.Limb
---@param limbScreenPos CS.Microsoft.Xna.Framework.Vector2
---@param spriteRotation? number
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawSpritesheetJointEditor(spriteBatch, deltaTime, limb, limbScreenPos, spriteRotation) end

---@private
---@param spriteBatch CS.Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos CS.Microsoft.Xna.Framework.Vector2
---@param widgetType CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WidgetType
---@param size integer
---@param color CS.Microsoft.Xna.Framework.Color
---@param toolTip CS.Barotrauma.LocalizedString
---@param onPressed fun()
---@param autoFreeze boolean | nil
---@param holdPosition? boolean
---@param onHovered fun()
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawWidget(spriteBatch, drawPos, widgetType, size, color, toolTip, onPressed, autoFreeze, holdPosition, onHovered) end

---@private
---@param name string
---@param innerColor CS.Microsoft.Xna.Framework.Color
---@param outerColor CS.Microsoft.Xna.Framework.Color | nil
---@param size? integer
---@param sizeMultiplier? number
---@param shape? CS.Barotrauma.WidgetShape
---@param initMethod fun(obj: CS.Barotrauma.Widget)
---@return CS.Barotrauma.Widget
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetAnimationWidget(name, innerColor, outerColor, size, sizeMultiplier, shape, initMethod) end

---@param tag string
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetCharacterEditorTranslation(tag) end

---@private
---@param targetPos CS.Microsoft.Xna.Framework.Vector2
---@param filter fun(arg: CS.Barotrauma.Limb): boolean
---@return CS.Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetClosestLimbOnRagdoll(targetPos, filter) end

---@private
---@param targetPos CS.Microsoft.Xna.Framework.Vector2
---@param filter fun(arg: CS.Barotrauma.Limb): boolean
---@return CS.Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetClosestLimbOnSpritesheet(targetPos, filter) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetCurrentCharacterIndex() end

---@private
---@param id string
---@param joint CS.Barotrauma.LimbJoint
---@param linkedId string
---@return CS.Barotrauma.Widget
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetJointSelectionWidget(id, joint, linkedId) end

---@private
---@param ID string
---@param limb CS.Barotrauma.Limb
---@param size? integer
---@param shape? CS.Barotrauma.WidgetShape
---@param initMethod fun(obj: CS.Barotrauma.Widget)
---@return CS.Barotrauma.Widget
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetLimbEditWidget(ID, limb, size, shape, initMethod) end

---@private
---@param limb CS.Barotrauma.Limb
---@return CS.Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetLimbPhysicRect(limb) end

---@private
---@param limb CS.Barotrauma.Limb
---@return CS.Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetLimbSpritesheetRect(limb) end

---@return CS.Barotrauma.CursorState
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetMouseCursorState() end

---@private
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetNextCharacterIdentifier() end

---@private
---@param sprite CS.Barotrauma.Sprite
---@return integer
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetOffsetY(sprite) end

---@private
---@param limbType string
---@param isLeft boolean
---@return CS.Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetOtherLimb(limbType, isLeft) end

---@private
---@param limb CS.Barotrauma.Limb
---@return fun(): CS.Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetOtherLimbs(limb) end

---@private
---@return CS.Barotrauma.Identifier
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetPreviousCharacterIdentifier() end

---@private
---@param sprite CS.Barotrauma.Sprite
---@return integer
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetTextureHeight(sprite) end

---@private
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetTotalMassText() end

---@private
---@param limb CS.Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.HandleLimbSelection(limb) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.HideWearables() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.IncreaseIndex() end

---@private
---@param limb1 CS.Barotrauma.Limb
---@param limb2 CS.Barotrauma.Limb
---@param joint1 CS.Barotrauma.LimbJoint
---@param joint2 CS.Barotrauma.LimbJoint
---@return boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.IsMatchingLimb(limb1, limb2, joint1, joint2) end

---@private
---@param key CS.Microsoft.Xna.Framework.Input.Keys
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Nudge(key) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.OnPostSpawn() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.OnPreSpawn() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.OnResolutionChanged() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.OpenDoors() end

function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.PrepareCharacterCopy() end

---@private
---@param l CS.Barotrauma.Limb
---@param size CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.RecalculateCollider(l, size) end

---@private
---@param l CS.Barotrauma.Limb
---@param newOrigin CS.Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.RecalculateOrigin(l, newOrigin) end

---@private
---@param ragdoll CS.Barotrauma.RagdollParams
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.RecreateRagdoll(ragdoll) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ReduceIndex() end

---@private
---@param characters fun(): CS.Barotrauma.Character
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Reset(characters) end

---@private
---@param character CS.Barotrauma.Character
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ResetParams(character) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ResetParamsEditor() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ResetVariables() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SaveSnapshot() end

---@private
---@param p CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(x: number, y: number): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ScreenToSim(p) end

function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Select() end

---@private
---@param value boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SetSpritesheetRestriction(value) end

---@private
---@param toggle CS.Barotrauma.GUITickBox
---@param value boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SetToggle(toggle, value) end

---@private
---@param enabled boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SetWallCollisions(enabled) end

---@private
---@param prefab CS.Barotrauma.CharacterPrefab
---@return boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ShowCreature(prefab) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ShowWearables() end

---@private
---@param p CS.Microsoft.Xna.Framework.Vector2
---@return CS.Microsoft.Xna.Framework.Vector2
---@overload fun(x: number, y: number): CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SimToScreen(p) end

---@param speciesName CS.Barotrauma.Identifier
---@param ragdoll CS.Barotrauma.RagdollParams
---@return CS.Barotrauma.Character
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SpawnCharacter(speciesName, ragdoll) end

---@private
---@param position CS.Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TeleportTo(position) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleJointCreationMode() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleLimbCreationMode() end

---@private
---@param name string
---@param value any
---@overload fun(name: CS.Barotrauma.Identifier, value: any)
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateAnimParam(name, value) end

---@private
---@param joint CS.Barotrauma.LimbJoint
---@param name string
---@param value any
---@overload fun(joint: CS.Barotrauma.LimbJoint, name: CS.Barotrauma.Identifier, value: any)
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateJointParam(joint, name, value) end

---@private
---@param limb CS.Barotrauma.Limb
---@param name string
---@param value any
---@overload fun(limb: CS.Barotrauma.Limb, name: CS.Barotrauma.Identifier, value: any)
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateLimbParam(limb, name, value) end

---@private
---@param editableParams CS.Barotrauma.EditableParams
---@param name CS.Barotrauma.Identifier
---@param value any
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateParam(editableParams, name, value) end

---@private
---@param name string
---@param value any
---@overload fun(name: CS.Barotrauma.Identifier, value: any)
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateRagdollParam(name, value) end

---@private
---@param ragdollSubParams CS.Barotrauma.RagdollParams.SubParam
---@param name CS.Barotrauma.Identifier
---@param value any
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateSubParam(ragdollSubParams, name, value) end

---@param deltaTime number
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Update(deltaTime) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateJointCreation() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateLimbCreation() end

---@private
---@param limb CS.Barotrauma.Limb
---@param updateAction fun(arg1: CS.Barotrauma.Limb, arg2: CS.Barotrauma.LimbJoint)
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateOtherJoints(limb, updateAction) end

---@private
---@param limb CS.Barotrauma.Limb
---@param updateAction fun(obj: CS.Barotrauma.Limb)
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateOtherLimbs(limb, updateAction) end

---@private
---@param limb CS.Barotrauma.Limb
---@param newRect CS.Microsoft.Xna.Framework.Rectangle
---@param resize boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateSourceRect(limb, newRect, resize) end

---@private
---@param right boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateWalls(right) end

---@private
---@param limbJoint CS.Barotrauma.LimbJoint
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ValidateJoint(limbJoint) end

---@enum CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Direction
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Direction = {
    Left = 0,
    Right = 1,
}

---@enum CS.Barotrauma.CharacterEditor.CharacterEditorScreen.JointCreationMode
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.JointCreationMode = {
    None = 0,
    Select = 1,
    Create = 2,
}

---@class CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field IsHidden boolean
---@field OpenState number
---@field dir CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Direction
---@field private isHidden boolean
---@field toggleButton CS.Barotrauma.GUIButton
---@overload fun(rectT: CS.Barotrauma.RectTransform, dir: CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Direction): CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton = {}

function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton.RefreshToggleButtonState() end

---@param deltaTime number
---@param hiddenPos CS.Microsoft.Xna.Framework.Vector2
---@param panel CS.Barotrauma.RectTransform
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton.UpdateOpenState(deltaTime, hiddenPos, panel) end

---@class CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup
---@field Entities CS.Barotrauma.MapEntity[]
---@overload fun(entities: CS.Barotrauma.MapEntity[]): CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup = {}

---@return CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup.Clone() end

---@enum CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WidgetType
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WidgetType = {
    Rectangle = 0,
    Circle = 1,
}

---@class CS.Barotrauma.CharacterEditor.Wizard
---@field Instance CS.Barotrauma.CharacterEditor.Wizard
---@field IsCopy boolean
---@field SourceAnimations fun(): CS.Barotrauma.AnimationParams
---@field SourceCharacter CS.Barotrauma.CharacterParams
---@field SourceRagdoll CS.Barotrauma.RagdollParams
---@field private activeView CS.Barotrauma.CharacterEditor.Wizard.View
---@field private canEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field private canWalk boolean
---@field private contentPackage CS.Barotrauma.ContentPackage
---@field private currentTab CS.Barotrauma.CharacterEditor.Wizard.Tab
---@field private isHumanoid boolean
---@field private jointGUIElements CS.Barotrauma.GUIComponent[]
---@field private jointXElements CS.System.Xml.Linq.XElement[]
---@field private limbGUIElements CS.Barotrauma.GUIComponent[]
---@field private limbXElements table<string, CS.System.Xml.Linq.XElement>
---@field private name CS.Barotrauma.Identifier
---@field private texturePath string
---@field private xmlPath string
---@field instance CS.Barotrauma.CharacterEditor.Wizard
---@overload fun(): CS.Barotrauma.CharacterEditor.Wizard
CS.Barotrauma.CharacterEditor.Wizard = {}

function CS.Barotrauma.CharacterEditor.Wizard.AddToGUIUpdateList() end

---@param character CS.Barotrauma.CharacterParams
---@param ragdoll CS.Barotrauma.RagdollParams
---@param animations fun(): CS.Barotrauma.AnimationParams
function CS.Barotrauma.CharacterEditor.Wizard.CopyExisting(character, ragdoll, animations) end

---@param ragdollElement CS.System.Xml.Linq.XElement
---@param characterElement CS.System.Xml.Linq.XElement
---@param animations fun(): CS.Barotrauma.AnimationParams
function CS.Barotrauma.CharacterEditor.Wizard.CreateCharacter(ragdollElement, characterElement, animations) end

---@param text string
---@return CS.Barotrauma.LocalizedString
function CS.Barotrauma.CharacterEditor.Wizard.GetCharacterEditorTranslation(text) end

function CS.Barotrauma.CharacterEditor.Wizard.Reset() end

---@param tab CS.Barotrauma.CharacterEditor.Wizard.Tab
function CS.Barotrauma.CharacterEditor.Wizard.SelectTab(tab) end

---@class CS.Barotrauma.CharacterEditor.Wizard.CharacterView: CS.Barotrauma.CharacterEditor.Wizard.View
---@field private instance CS.Barotrauma.CharacterEditor.Wizard.CharacterView
---@overload fun(): CS.Barotrauma.CharacterEditor.Wizard.CharacterView
CS.Barotrauma.CharacterEditor.Wizard.CharacterView = {}

---@protected
---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.CharacterEditor.Wizard.CharacterView.Create() end

---@return CS.Barotrauma.CharacterEditor.Wizard.CharacterView
function CS.Barotrauma.CharacterEditor.Wizard.CharacterView.Get() end

function CS.Barotrauma.CharacterEditor.Wizard.CharacterView.Release() end

---@class CS.Barotrauma.CharacterEditor.Wizard.RagdollView: CS.Barotrauma.CharacterEditor.Wizard.View
---@field private instance CS.Barotrauma.CharacterEditor.Wizard.RagdollView
---@overload fun(): CS.Barotrauma.CharacterEditor.Wizard.RagdollView
CS.Barotrauma.CharacterEditor.Wizard.RagdollView = {}

---@protected
---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.Create() end

---@private
---@param parent CS.Barotrauma.RectTransform
---@param elementSize integer
---@param id1? integer
---@param id2? integer
---@param anchor1 CS.Microsoft.Xna.Framework.Vector2 | nil
---@param anchor2 CS.Microsoft.Xna.Framework.Vector2 | nil
---@param jointName? string
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.CreateJointGUIElement(parent, elementSize, id1, id2, anchor1, anchor2, jointName) end

---@private
---@param parent CS.Barotrauma.RectTransform
---@param elementSize integer
---@param id integer
---@param name? string
---@param limbType? CS.Barotrauma.LimbType
---@param sourceRect CS.Microsoft.Xna.Framework.Rectangle | nil
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.CreateLimbGUIElement(parent, elementSize, id, name, limbType, sourceRect) end

---@return CS.Barotrauma.CharacterEditor.Wizard.RagdollView
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.Get() end

function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.Release() end

---@enum CS.Barotrauma.CharacterEditor.Wizard.Tab
CS.Barotrauma.CharacterEditor.Wizard.Tab = {
    None = 0,
    Character = 1,
    Ragdoll = 2,
}

---@class CS.Barotrauma.CharacterEditor.Wizard.View
---@field Box CS.Barotrauma.GUIMessageBox
---@field CanEnterSubmarine CS.Barotrauma.CanEnterSubmarine
---@field CanWalk boolean
---@field ContentPackage CS.Barotrauma.ContentPackage
---@field IsCopy boolean
---@field IsHumanoid boolean
---@field JointGUIElements CS.Barotrauma.GUIComponent[]
---@field JointXElements CS.System.Xml.Linq.XElement[]
---@field LimbGUIElements CS.Barotrauma.GUIComponent[]
---@field LimbXElements table<string, CS.System.Xml.Linq.XElement>
---@field Name CS.Barotrauma.Identifier
---@field SourceAnimations fun(): CS.Barotrauma.AnimationParams
---@field SourceCharacter CS.Barotrauma.CharacterParams
---@field SourceRagdoll CS.Barotrauma.RagdollParams
---@field TexturePath string
---@field XMLPath string
---@field private box CS.Barotrauma.GUIMessageBox
CS.Barotrauma.CharacterEditor.Wizard.View = {}

---@protected
---@return CS.Barotrauma.GUIMessageBox
function CS.Barotrauma.CharacterEditor.Wizard.View.Create() end

---@param elements fun(): CS.System.Xml.Linq.XElement
---@param type string
---@return boolean
function CS.Barotrauma.CharacterEditor.Wizard.View.HasAtLeastOneLimbOfType(elements, type) end

---@param elements fun(): CS.System.Xml.Linq.XElement
---@param type string
---@return boolean
function CS.Barotrauma.CharacterEditor.Wizard.View.HasOnlyOneLimbOfType(elements, type) end

---@private
---@param element CS.System.Xml.Linq.XElement
---@param type string
---@return boolean
function CS.Barotrauma.CharacterEditor.Wizard.View.IsType(element, type) end

---@param elements fun(): CS.System.Xml.Linq.XElement
---@param isHumanoid boolean
---@return boolean
---@return string
function CS.Barotrauma.CharacterEditor.Wizard.View.IsValid(elements, isHumanoid) end

---@protected
function CS.Barotrauma.CharacterEditor.Wizard.View.ParseJointsFromGUIElements() end

---@protected
---@param limbName string
---@return CS.Barotrauma.LimbType
function CS.Barotrauma.CharacterEditor.Wizard.View.ParseLimbType(limbName) end

---@protected
function CS.Barotrauma.CharacterEditor.Wizard.View.ParseLimbsFromGUIElements() end

function CS.Barotrauma.CharacterEditor.Wizard.View.Release() end

---@protected
---@generic T
---@param generic0 userdata
---@param instance T
---@return T
---@return T
function CS.Barotrauma.CharacterEditor.Wizard.View.Get(generic0, instance) end
