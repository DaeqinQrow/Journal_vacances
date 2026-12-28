@tool
class_name PageTemplateRes
extends Resource

@export var id: int = 1
@export var kind: JournalTypes.PageKind = JournalTypes.PageKind.CUSTOM
@export var special_id: String = ""
@export var title: String = "Notes"
@export var bg_texture: Texture2D
@export var page_size: Vector2 = Vector2(520, 720)
@export var state: JournalTypes.PageState = JournalTypes.PageState.NORMAL
@export var items: Array[PageItemRes] = []
