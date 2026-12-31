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
@export var locked: bool = false

@export_subgroup("FOR CODE ONLY")
@export var item_pos: Vector2
@export var item_size: Vector2 
@export var item_text: String #Pour Label et Line edit
@export var item_texture: Texture2D #Pour Pin
