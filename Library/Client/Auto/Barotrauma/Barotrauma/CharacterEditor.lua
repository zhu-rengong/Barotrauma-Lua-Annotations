---@meta
--- Auto-generated from Barotrauma
--- Namespace: Barotrauma.CharacterEditor

---@class Barotrauma.CharacterEditor.CharacterEditorScreen: Barotrauma.EditorScreen
---@field Instance Barotrauma.CharacterEditor.CharacterEditorScreen
---@field Cam Barotrauma.Camera
---@field private ShowExtraRagdollControls System.Boolean
---@field SpawnedCharacter Barotrauma.Character
---@field private MiddleWall Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup
---@field private AllStructures System.Collections.Generic.IEnumerable<Barotrauma.MapEntity>
---@field private VisibleSpecies System.Collections.Generic.List<Barotrauma.Identifier>
---@field private VanillaCharacters System.Collections.Generic.IEnumerable<Barotrauma.CharacterFile>
---@field private CharacterParams Barotrauma.CharacterParams
---@field private AnimParams System.Collections.Generic.List<Barotrauma.AnimationParams>
---@field private CurrentAnimation Barotrauma.AnimationParams
---@field private RagdollParams Barotrauma.RagdollParams
---@field private Textures System.Collections.Generic.List<Microsoft.Xna.Framework.Graphics.Texture2D>
---@field private cam Barotrauma.Camera
---@field private character Barotrauma.Character
---@field private spawnPosition Microsoft.Xna.Framework.Vector2
---@field private editCharacterInfo System.Boolean
---@field private editRagdoll System.Boolean
---@field private editAnimations System.Boolean
---@field private editLimbs System.Boolean
---@field private editJoints System.Boolean
---@field private editIK System.Boolean
---@field private drawSkeleton System.Boolean
---@field private drawDamageModifiers System.Boolean
---@field private showParamsEditor System.Boolean
---@field private showSpritesheet System.Boolean
---@field private isFrozen System.Boolean
---@field private autoFreeze System.Boolean
---@field private limbPairEditing System.Boolean
---@field private uniformScaling System.Boolean
---@field private lockSpriteOrigin System.Boolean
---@field private lockSpritePosition System.Boolean
---@field private lockSpriteSize System.Boolean
---@field private recalculateCollider System.Boolean
---@field private copyJointSettings System.Boolean
---@field private showColliders System.Boolean
---@field private displayWearables System.Boolean
---@field private displayBackgroundColor System.Boolean
---@field private onlyShowSourceRectForSelectedLimbs System.Boolean
---@field private unrestrictSpritesheet System.Boolean
---@field private jointCreationMode Barotrauma.CharacterEditor.CharacterEditorScreen.JointCreationMode
---@field private isDrawingLimb System.Boolean
---@field private newLimbRect Microsoft.Xna.Framework.Rectangle
---@field private jointStartLimb Barotrauma.Limb
---@field private jointEndLimb Barotrauma.Limb
---@field private anchor1Pos Microsoft.Xna.Framework.Vector2 | nil
---@field private holdTimer System.Double
---@field private spriteSheetZoom System.Single
---@field private spriteSheetMinZoom System.Single
---@field private spriteSheetMaxZoom System.Single
---@field private hideBodySheet System.Boolean
---@field private backgroundColor Microsoft.Xna.Framework.Color
---@field private cameraOffset Microsoft.Xna.Framework.Vector2
---@field private selectedJoints System.Collections.Generic.List<Barotrauma.LimbJoint>
---@field private selectedLimbs System.Collections.Generic.List<Barotrauma.Limb>
---@field private editedCharacters System.Collections.Generic.HashSet<Barotrauma.Character>
---@field private isEndlessRunner System.Boolean
---@field private spriteSheetRect Microsoft.Xna.Framework.Rectangle
---@field private scaledMouseSpeed Microsoft.Xna.Framework.Vector2
---@field private min System.Int32
---@field private max System.Int32
---@field private wallGroups Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup[]
---@field private wallCollisionsEnabled System.Boolean
---@field private characterIndex System.Int32
---@field private currentCharacterIdentifier Barotrauma.Identifier
---@field private selectedJob Barotrauma.Identifier
---@field private visibleSpecies System.Collections.Generic.List<Barotrauma.Identifier>
---@field private vanillaCharacters System.Collections.Generic.IEnumerable<Barotrauma.CharacterFile>
---@field private rightArea Barotrauma.GUILayoutGroup
---@field private leftArea Barotrauma.GUILayoutGroup
---@field private centerArea Barotrauma.GUIFrame
---@field private totalMassText Barotrauma.GUITextBlock
---@field private characterSelectionPanel Barotrauma.GUIFrame
---@field private fileEditPanel Barotrauma.GUIFrame
---@field private modesPanel Barotrauma.GUIFrame
---@field private buttonsPanel Barotrauma.GUIFrame
---@field private optionsPanel Barotrauma.GUIFrame
---@field private minorModesPanel Barotrauma.GUIFrame
---@field private ragdollControls Barotrauma.GUIFrame
---@field private jointControls Barotrauma.GUIFrame
---@field private animationControls Barotrauma.GUIFrame
---@field private limbControls Barotrauma.GUIFrame
---@field private spriteSheetControls Barotrauma.GUIFrame
---@field private backgroundColorPanel Barotrauma.GUIFrame
---@field private animSelection Barotrauma.GUIDropDown
---@field private freezeToggle Barotrauma.GUITickBox
---@field private animTestPoseToggle Barotrauma.GUITickBox
---@field private showCollidersToggle Barotrauma.GUITickBox
---@field private jointScaleBar Barotrauma.GUIScrollBar
---@field private limbScaleBar Barotrauma.GUIScrollBar
---@field private spriteSheetZoomBar Barotrauma.GUIScrollBar
---@field private copyJointsToggle Barotrauma.GUITickBox
---@field private recalculateColliderToggle Barotrauma.GUITickBox
---@field private resetSpriteOrientationButtonParent Barotrauma.GUIFrame
---@field private characterInfoToggle Barotrauma.GUITickBox
---@field private ragdollToggle Barotrauma.GUITickBox
---@field private animsToggle Barotrauma.GUITickBox
---@field private limbsToggle Barotrauma.GUITickBox
---@field private paramsToggle Barotrauma.GUITickBox
---@field private jointsToggle Barotrauma.GUITickBox
---@field private spritesheetToggle Barotrauma.GUITickBox
---@field private skeletonToggle Barotrauma.GUITickBox
---@field private lightsToggle Barotrauma.GUITickBox
---@field private damageModifiersToggle Barotrauma.GUITickBox
---@field private ikToggle Barotrauma.GUITickBox
---@field private lockSpriteOriginToggle Barotrauma.GUITickBox
---@field private extraRagdollControls Barotrauma.GUIFrame
---@field private createJointButton Barotrauma.GUIButton
---@field private createLimbButton Barotrauma.GUIButton
---@field private deleteSelectedButton Barotrauma.GUIButton
---@field private duplicateLimbButton Barotrauma.GUIButton
---@field private modesToggle Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private minorModesToggle Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private buttonsPanelToggle Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private optionsToggle Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private characterPanelToggle Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private fileEditToggle Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
---@field private corners Microsoft.Xna.Framework.Vector2[]
---@field private textures System.Collections.Generic.List<Microsoft.Xna.Framework.Graphics.Texture2D>
---@field private texturePaths System.Collections.Generic.List<System.String>
---@field private animationWidgets System.Collections.Generic.Dictionary<System.String, Barotrauma.Widget>
---@field private jointSelectionWidgets System.Collections.Generic.Dictionary<System.String, Barotrauma.Widget>
---@field private limbEditWidgets System.Collections.Generic.Dictionary<System.String, Barotrauma.Widget>
---@field private holdTime System.Single
---@field private spriteSheetOffsetY System.Int32
---@field private spriteSheetOffsetX System.Int32
---@field private screenTextTag System.String
---@field private innerScale Microsoft.Xna.Framework.Vector2
---@overload fun(): Barotrauma.CharacterEditor.CharacterEditorScreen
CS.Barotrauma.CharacterEditor.CharacterEditorScreen = {}

---@private
---@nodiscard
---@return Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CalculateSpritesheetRectangle() end

function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Select() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ResetVariables() end

---@private
---@param characters? System.Collections.Generic.IEnumerable<Barotrauma.Character>
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Reset(characters) end

---@private
---@param character Barotrauma.Character
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ResetParams(character) end

---@protected
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DeselectEditorSpecific() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.OnResolutionChanged() end

---@nodiscard
---@param tag System.String
---@return Barotrauma.LocalizedString
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetCharacterEditorTranslation(tag) end

function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.AddToGUIUpdateList() end

---@param deltaTime System.Double
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Update(deltaTime) end

---@private
---@nodiscard
---@return Barotrauma.LocalizedString
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetTotalMassText() end

---@nodiscard
---@return Barotrauma.CursorState
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetMouseCursorState() end

---@param deltaTime System.Double
---@param graphics Microsoft.Xna.Framework.Graphics.GraphicsDevice
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Draw(deltaTime, graphics, spriteBatch) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateJointCreation() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateLimbCreation() end

---@private
---@param limb Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CopyLimb(limb) end

---@private
---@param sourceRect Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateNewLimb(sourceRect) end

---@private
---@param newElement Barotrauma.ContentXElement
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateLimb(newElement) end

---@private
---@param fromLimb System.Int32
---@param toLimb System.Int32
---@param anchor1? Microsoft.Xna.Framework.Vector2 | nil
---@param anchor2? Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateJoint(fromLimb, toLimb, anchor1, anchor2) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DeleteSelected() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CalculateMovementLimits() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CloneWalls() end

---@private
---@param right System.Boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateWalls(right) end

---@private
---@param enabled System.Boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SetWallCollisions(enabled) end

---@private
---@nodiscard
---@param prefab Barotrauma.CharacterPrefab
---@return System.Boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ShowCreature(prefab) end

---@private
---@nodiscard
---@return Barotrauma.Identifier
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetNextCharacterIdentifier() end

---@private
---@nodiscard
---@return Barotrauma.Identifier
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetPreviousCharacterIdentifier() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetCurrentCharacterIndex() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.IncreaseIndex() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ReduceIndex() end

---@nodiscard
---@param speciesName Barotrauma.Identifier
---@param ragdoll? Barotrauma.RagdollParams
---@return Barotrauma.Character
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SpawnCharacter(speciesName, ragdoll) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.OnPreSpawn() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.OnPostSpawn() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ClearWidgets() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ClearSelection() end

---@private
---@param ragdoll? Barotrauma.RagdollParams
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.RecreateRagdoll(ragdoll) end

---@private
---@param position Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TeleportTo(position) end

---@nodiscard
---@param name Barotrauma.Identifier
---@param mainFolder System.String
---@param isHumanoid System.Boolean
---@param contentPackage Barotrauma.ContentPackage
---@param ragdoll System.Xml.Linq.XElement
---@param config? System.Xml.Linq.XElement
---@param animations? System.Collections.Generic.IEnumerable<Barotrauma.AnimationParams>
---@return System.Boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateCharacter(name, mainFolder, isHumanoid, contentPackage, ragdoll, config, animations) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ShowWearables() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.HideWearables() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateGUI() end

---@private
---@param toggleSize Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateMinorModesPanel(toggleSize) end

---@private
---@param toggleSize Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateModesPanel(toggleSize) end

---@private
---@param toggle Barotrauma.GUITickBox
---@param value System.Boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SetToggle(toggle, value) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateButtonsPanel() end

---@private
---@param toggleSize Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateOptionsPanel(toggleSize) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateContextualControls() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateCharacterSelectionPanel() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateFileEditPanel() end

function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.PrepareCharacterCopy() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ResetParamsEditor() end

---@private
---@overload fun(name: Barotrauma.Identifier, value: System.Object)
---@param name System.String
---@param value System.Object
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateAnimParam(name, value) end

---@private
---@overload fun(name: Barotrauma.Identifier, value: System.Object)
---@param name System.String
---@param value System.Object
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateRagdollParam(name, value) end

---@private
---@param editableParams Barotrauma.EditableParams
---@param name Barotrauma.Identifier
---@param value System.Object
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateParam(editableParams, name, value) end

---@private
---@overload fun(joint: Barotrauma.LimbJoint, name: Barotrauma.Identifier, value: System.Object)
---@param joint Barotrauma.LimbJoint
---@param name System.String
---@param value System.Object
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateJointParam(joint, name, value) end

---@private
---@overload fun(limb: Barotrauma.Limb, name: Barotrauma.Identifier, value: System.Object)
---@param limb Barotrauma.Limb
---@param name System.String
---@param value System.Object
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateLimbParam(limb, name, value) end

---@private
---@param ragdollSubParams Barotrauma.RagdollParams.SubParam
---@param name Barotrauma.Identifier
---@param value System.Object
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.TryUpdateSubParam(ragdollSubParams, name, value) end

---@private
---@nodiscard
---@overload fun(x: System.Single, y: System.Single): Microsoft.Xna.Framework.Vector2
---@param p Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ScreenToSim(p) end

---@private
---@nodiscard
---@overload fun(x: System.Single, y: System.Single): Microsoft.Xna.Framework.Vector2
---@param p Microsoft.Xna.Framework.Vector2
---@return Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SimToScreen(p) end

---@private
---@nodiscard
---@param limb1 Barotrauma.Limb
---@param limb2 Barotrauma.Limb
---@param joint1 Barotrauma.LimbJoint
---@param joint2 Barotrauma.LimbJoint
---@return System.Boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.IsMatchingLimb(limb1, limb2, joint1, joint2) end

---@private
---@param limbJoint Barotrauma.LimbJoint
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ValidateJoint(limbJoint) end

---@private
---@nodiscard
---@param targetPos Microsoft.Xna.Framework.Vector2
---@param filter? fun(arg: Barotrauma.Limb): System.Boolean
---@return Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetClosestLimbOnRagdoll(targetPos, filter) end

---@private
---@nodiscard
---@param targetPos Microsoft.Xna.Framework.Vector2
---@param filter? fun(arg: Barotrauma.Limb): System.Boolean
---@return Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetClosestLimbOnSpritesheet(targetPos, filter) end

---@private
---@nodiscard
---@param limb Barotrauma.Limb
---@return Microsoft.Xna.Framework.Rectangle
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetLimbSpritesheetRect(limb) end

---@private
---@param limb Barotrauma.Limb
---@param newRect Microsoft.Xna.Framework.Rectangle
---@param resize System.Boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateSourceRect(limb, newRect, resize) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CalculateSpritesheetZoom() end

---@private
---@param limb Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.HandleLimbSelection(limb) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.OpenDoors() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SaveSnapshot() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleJointCreationMode() end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleLimbCreationMode() end

---@private
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime System.Single
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawAnimationControls(spriteBatch, deltaTime) end

---@private
---@nodiscard
---@param limb Barotrauma.Limb
---@return Microsoft.Xna.Framework.Vector2[]
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetLimbPhysicRect(limb) end

---@private
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawLimbEditor(spriteBatch) end

---@private
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime System.Single
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawRagdoll(spriteBatch, deltaTime) end

---@private
---@param limb Barotrauma.Limb
---@param updateAction fun(obj: Barotrauma.Limb)
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateOtherLimbs(limb, updateAction) end

---@private
---@param limb Barotrauma.Limb
---@param updateAction fun(arg1: Barotrauma.Limb, arg2: Barotrauma.LimbJoint)
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.UpdateOtherJoints(limb, updateAction) end

---@private
---@nodiscard
---@param limbType System.String
---@param isLeft System.Boolean
---@return Barotrauma.Limb
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetOtherLimb(limbType, isLeft) end

---@private
---@nodiscard
---@param limb Barotrauma.Limb
---@return System.Collections.Generic.IEnumerable<Barotrauma.Limb>
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetOtherLimbs(limb) end

---@private
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.CreateTextures() end

---@private
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime System.Single
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawSpritesheetEditor(spriteBatch, deltaTime) end

---@private
---@nodiscard
---@param sprite Barotrauma.Sprite
---@return System.Int32
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetTextureHeight(sprite) end

---@private
---@nodiscard
---@param sprite Barotrauma.Sprite
---@return System.Int32
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetOffsetY(sprite) end

---@private
---@param l Barotrauma.Limb
---@param size Microsoft.Xna.Framework.Vector2
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.RecalculateCollider(l, size) end

---@private
---@param l Barotrauma.Limb
---@param newOrigin? Microsoft.Xna.Framework.Vector2 | nil
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.RecalculateOrigin(l, newOrigin) end

---@private
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param deltaTime System.Single
---@param limb Barotrauma.Limb
---@param limbScreenPos Microsoft.Xna.Framework.Vector2
---@param spriteRotation? System.Single
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawSpritesheetJointEditor(spriteBatch, deltaTime, limb, limbScreenPos, spriteRotation) end

---@private
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param limb Barotrauma.Limb
---@param joint Barotrauma.LimbJoint
---@param drawPos Microsoft.Xna.Framework.Vector2
---@param autoFreeze System.Boolean
---@param allowPairEditing System.Boolean
---@param holdPosition System.Boolean
---@param rotationOffset? System.Single
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawJointLimitWidgets(spriteBatch, limb, joint, drawPos, autoFreeze, allowPairEditing, holdPosition, rotationOffset) end

---@private
---@param key Microsoft.Xna.Framework.Input.Keys
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Nudge(key) end

---@private
---@param value System.Boolean
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.SetSpritesheetRestriction(value) end

---@private
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos Microsoft.Xna.Framework.Vector2
---@param value System.Single
---@param toolTip Barotrauma.LocalizedString
---@param color Microsoft.Xna.Framework.Color
---@param onClick fun(obj: System.Single)
---@param circleRadius? System.Single
---@param widgetSize? System.Int32
---@param rotationOffset? System.Single
---@param clockWise? System.Boolean
---@param displayAngle? System.Boolean
---@param autoFreeze? System.Boolean | nil
---@param wrapAnglePi? System.Boolean
---@param holdPosition? System.Boolean
---@param rounding? System.Int32
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawRadialWidget(spriteBatch, drawPos, value, toolTip, color, onClick, circleRadius, widgetSize, rotationOffset, clockWise, displayAngle, autoFreeze, wrapAnglePi, holdPosition, rounding) end

---@private
---@param spriteBatch Microsoft.Xna.Framework.Graphics.SpriteBatch
---@param drawPos Microsoft.Xna.Framework.Vector2
---@param widgetType Barotrauma.CharacterEditor.CharacterEditorScreen.WidgetType
---@param size System.Int32
---@param color Microsoft.Xna.Framework.Color
---@param toolTip Barotrauma.LocalizedString
---@param onPressed fun()
---@param autoFreeze? System.Boolean | nil
---@param holdPosition? System.Boolean
---@param onHovered? fun()
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.DrawWidget(spriteBatch, drawPos, widgetType, size, color, toolTip, onPressed, autoFreeze, holdPosition, onHovered) end

---@private
---@nodiscard
---@param name System.String
---@param innerColor Microsoft.Xna.Framework.Color
---@param outerColor? Microsoft.Xna.Framework.Color | nil
---@param size? System.Int32
---@param sizeMultiplier? System.Single
---@param shape? Barotrauma.WidgetShape
---@param initMethod? fun(obj: Barotrauma.Widget)
---@return Barotrauma.Widget
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetAnimationWidget(name, innerColor, outerColor, size, sizeMultiplier, shape, initMethod) end

---@private
---@nodiscard
---@param id System.String
---@param joint Barotrauma.LimbJoint
---@param linkedId? System.String
---@return Barotrauma.Widget
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetJointSelectionWidget(id, joint, linkedId) end

---@private
---@nodiscard
---@param ID System.String
---@param limb Barotrauma.Limb
---@param size? System.Int32
---@param shape? Barotrauma.WidgetShape
---@param initMethod? fun(obj: Barotrauma.Widget)
---@return Barotrauma.Widget
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.GetLimbEditWidget(ID, limb, size, shape, initMethod) end

---@return Barotrauma.CharacterEditor.CharacterEditorScreen
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.__new() end

---@class Barotrauma.CharacterEditor.Wizard: System.Object
---@field IsCopy System.Boolean
---@field SourceCharacter Barotrauma.CharacterParams
---@field SourceRagdoll Barotrauma.RagdollParams
---@field SourceAnimations System.Collections.Generic.IEnumerable<Barotrauma.AnimationParams>
---@field Instance Barotrauma.CharacterEditor.Wizard
---@field private name Barotrauma.Identifier
---@field private isHumanoid System.Boolean
---@field private canEnterSubmarine Barotrauma.CanEnterSubmarine
---@field private canWalk System.Boolean
---@field private texturePath System.String
---@field private xmlPath System.String
---@field private contentPackage Barotrauma.ContentPackage
---@field private limbXElements System.Collections.Generic.Dictionary<System.String, System.Xml.Linq.XElement>
---@field private limbGUIElements System.Collections.Generic.List<Barotrauma.GUIComponent>
---@field private jointXElements System.Collections.Generic.List<System.Xml.Linq.XElement>
---@field private jointGUIElements System.Collections.Generic.List<Barotrauma.GUIComponent>
---@field private activeView Barotrauma.CharacterEditor.Wizard.View
---@field private currentTab Barotrauma.CharacterEditor.Wizard.Tab
---@field instance Barotrauma.CharacterEditor.Wizard
---@overload fun(): Barotrauma.CharacterEditor.Wizard
CS.Barotrauma.CharacterEditor.Wizard = {}

---@param character Barotrauma.CharacterParams
---@param ragdoll Barotrauma.RagdollParams
---@param animations System.Collections.Generic.IEnumerable<Barotrauma.AnimationParams>
function CS.Barotrauma.CharacterEditor.Wizard.CopyExisting(character, ragdoll, animations) end

---@nodiscard
---@param text System.String
---@return Barotrauma.LocalizedString
function CS.Barotrauma.CharacterEditor.Wizard.GetCharacterEditorTranslation(text) end

function CS.Barotrauma.CharacterEditor.Wizard.Reset() end

---@param tab Barotrauma.CharacterEditor.Wizard.Tab
function CS.Barotrauma.CharacterEditor.Wizard.SelectTab(tab) end

function CS.Barotrauma.CharacterEditor.Wizard.AddToGUIUpdateList() end

---@param ragdollElement System.Xml.Linq.XElement
---@param characterElement? System.Xml.Linq.XElement
---@param animations? System.Collections.Generic.IEnumerable<Barotrauma.AnimationParams>
function CS.Barotrauma.CharacterEditor.Wizard.CreateCharacter(ragdollElement, characterElement, animations) end

---@return Barotrauma.CharacterEditor.Wizard
function CS.Barotrauma.CharacterEditor.Wizard.__new() end

---@enum Barotrauma.CharacterEditor.CharacterEditorScreen.JointCreationMode
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.JointCreationMode = {
    None = 0,
    Select = 1,
    Create = 2,
}

---@class Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup: System.Object
---@field Entities System.Collections.Generic.List<Barotrauma.MapEntity>
---@overload fun(entities: System.Collections.Generic.List<Barotrauma.MapEntity>): Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup = {}

---@nodiscard
---@return Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup.Clone() end

---@param entities System.Collections.Generic.List<Barotrauma.MapEntity>
---@return Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WallGroup.__new(entities) end

---@enum Barotrauma.CharacterEditor.CharacterEditorScreen.Direction
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.Direction = {
    Left = 0,
    Right = 1,
}

---@class Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton: System.Object
---@field OpenState System.Single
---@field IsHidden System.Boolean
---@field dir Barotrauma.CharacterEditor.CharacterEditorScreen.Direction
---@field toggleButton Barotrauma.GUIButton
---@field private isHidden System.Boolean
---@overload fun(rectT: Barotrauma.RectTransform, dir: Barotrauma.CharacterEditor.CharacterEditorScreen.Direction): Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton = {}

function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton.RefreshToggleButtonState() end

---@param deltaTime System.Single
---@param hiddenPos Microsoft.Xna.Framework.Vector2
---@param panel Barotrauma.RectTransform
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton.UpdateOpenState(deltaTime, hiddenPos, panel) end

---@param rectT Barotrauma.RectTransform
---@param dir Barotrauma.CharacterEditor.CharacterEditorScreen.Direction
---@return Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton
function CS.Barotrauma.CharacterEditor.CharacterEditorScreen.ToggleButton.__new(rectT, dir) end

---@enum Barotrauma.CharacterEditor.CharacterEditorScreen.WidgetType
CS.Barotrauma.CharacterEditor.CharacterEditorScreen.WidgetType = {
    Rectangle = 0,
    Circle = 1,
}

---@enum Barotrauma.CharacterEditor.Wizard.Tab
CS.Barotrauma.CharacterEditor.Wizard.Tab = {
    None = 0,
    Character = 1,
    Ragdoll = 2,
}

---@class Barotrauma.CharacterEditor.Wizard.CharacterView: Barotrauma.CharacterEditor.Wizard.View
---@field private instance Barotrauma.CharacterEditor.Wizard.CharacterView
---@overload fun(): Barotrauma.CharacterEditor.Wizard.CharacterView
CS.Barotrauma.CharacterEditor.Wizard.CharacterView = {}

---@nodiscard
---@return Barotrauma.CharacterEditor.Wizard.CharacterView
function CS.Barotrauma.CharacterEditor.Wizard.CharacterView.Get() end

function CS.Barotrauma.CharacterEditor.Wizard.CharacterView.Release() end

---@protected
---@nodiscard
---@return Barotrauma.GUIMessageBox
function CS.Barotrauma.CharacterEditor.Wizard.CharacterView.Create() end

---@return Barotrauma.CharacterEditor.Wizard.CharacterView
function CS.Barotrauma.CharacterEditor.Wizard.CharacterView.__new() end

---@class Barotrauma.CharacterEditor.Wizard.RagdollView: Barotrauma.CharacterEditor.Wizard.View
---@field private instance Barotrauma.CharacterEditor.Wizard.RagdollView
---@overload fun(): Barotrauma.CharacterEditor.Wizard.RagdollView
CS.Barotrauma.CharacterEditor.Wizard.RagdollView = {}

---@nodiscard
---@return Barotrauma.CharacterEditor.Wizard.RagdollView
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.Get() end

function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.Release() end

---@protected
---@nodiscard
---@return Barotrauma.GUIMessageBox
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.Create() end

---@private
---@param parent Barotrauma.RectTransform
---@param elementSize System.Int32
---@param id System.Int32
---@param name? System.String
---@param limbType? Barotrauma.LimbType
---@param sourceRect? Microsoft.Xna.Framework.Rectangle | nil
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.CreateLimbGUIElement(parent, elementSize, id, name, limbType, sourceRect) end

---@private
---@param parent Barotrauma.RectTransform
---@param elementSize System.Int32
---@param id1? System.Int32
---@param id2? System.Int32
---@param anchor1? Microsoft.Xna.Framework.Vector2 | nil
---@param anchor2? Microsoft.Xna.Framework.Vector2 | nil
---@param jointName? System.String
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.CreateJointGUIElement(parent, elementSize, id1, id2, anchor1, anchor2, jointName) end

---@return Barotrauma.CharacterEditor.Wizard.RagdollView
function CS.Barotrauma.CharacterEditor.Wizard.RagdollView.__new() end

---@class Barotrauma.CharacterEditor.Wizard.View: System.Object
---@field IsCopy System.Boolean
---@field SourceAnimations System.Collections.Generic.IEnumerable<Barotrauma.AnimationParams>
---@field SourceCharacter Barotrauma.CharacterParams
---@field SourceRagdoll Barotrauma.RagdollParams
---@field Name Barotrauma.Identifier
---@field IsHumanoid System.Boolean
---@field CanEnterSubmarine Barotrauma.CanEnterSubmarine
---@field CanWalk System.Boolean
---@field ContentPackage Barotrauma.ContentPackage
---@field TexturePath System.String
---@field XMLPath System.String
---@field LimbXElements System.Collections.Generic.Dictionary<System.String, System.Xml.Linq.XElement>
---@field LimbGUIElements System.Collections.Generic.List<Barotrauma.GUIComponent>
---@field JointXElements System.Collections.Generic.List<System.Xml.Linq.XElement>
---@field JointGUIElements System.Collections.Generic.List<Barotrauma.GUIComponent>
---@field Box Barotrauma.GUIMessageBox
---@field private box Barotrauma.GUIMessageBox
CS.Barotrauma.CharacterEditor.Wizard.View = {}

---@protected
---@nodiscard
---@return Barotrauma.GUIMessageBox
function CS.Barotrauma.CharacterEditor.Wizard.View.Create() end

function CS.Barotrauma.CharacterEditor.Wizard.View.Release() end

---@protected
function CS.Barotrauma.CharacterEditor.Wizard.View.ParseLimbsFromGUIElements() end

---@protected
function CS.Barotrauma.CharacterEditor.Wizard.View.ParseJointsFromGUIElements() end

---@protected
---@nodiscard
---@param limbName System.String
---@return Barotrauma.LimbType
function CS.Barotrauma.CharacterEditor.Wizard.View.ParseLimbType(limbName) end

---@nodiscard
---@param elements System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@param isHumanoid System.Boolean
---@return System.Boolean
---@return System.String # missingType
function CS.Barotrauma.CharacterEditor.Wizard.View.IsValid(elements, isHumanoid) end

---@nodiscard
---@param elements System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@param type System.String
---@return System.Boolean
function CS.Barotrauma.CharacterEditor.Wizard.View.HasAtLeastOneLimbOfType(elements, type) end

---@nodiscard
---@param elements System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@param type System.String
---@return System.Boolean
function CS.Barotrauma.CharacterEditor.Wizard.View.HasOnlyOneLimbOfType(elements, type) end

---@private
---@nodiscard
---@param element System.Xml.Linq.XElement
---@param type System.String
---@return System.Boolean
function CS.Barotrauma.CharacterEditor.Wizard.View.IsType(element, type) end

---@protected
---@nodiscard
---@generic T : Barotrauma.CharacterEditor.Wizard.View
---@param generic0 userdata
---@param instance T
---@return T
---@return T # instance
function CS.Barotrauma.CharacterEditor.Wizard.View.Get(generic0, instance) end
