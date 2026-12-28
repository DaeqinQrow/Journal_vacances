@tool
class_name PageItemRes
extends Resource

enum ItemType { LABEL, LINE_EDIT, PIN }
enum VisualStyle { CLASSIC, BURNED, SPILLED, UV, CREEPY }
enum FormatType { PLAIN, POST_IT, LINED, BOXED }

@export var id: String = ""
@export var type: ItemType 
@export var source: JournalTypes.Source 
@export var style: VisualStyle
@export var container_kind: FormatType 
@export var position: Vector2 = Vector2.ZERO
@export var size: Vector2 = Vector2(240, 48)
@export var text: String = ""
@export var locked: bool = false
@export var pin_texture: Texture2D
