@tool
extends Control

@export var page_data: PageTemplateRes:
	set(value):
		page_data = value
		_sync_editor_preview()

@onready var _bg_rect: TextureRect = $BackgroundRect
@onready var _items_root: Control = $ItemsRoot

func _ready() -> void:
	_sync_editor_preview()

func _sync_editor_preview() -> void:
	if not is_node_ready():
		return
	if page_data == null:
		return

	custom_minimum_size = page_data.page_size
	size = page_data.page_size

	if _bg_rect:
		_bg_rect.texture = page_data.bg_texture
		_bg_rect.size = page_data.page_size

	if _items_root == null:
		return

	for child in _items_root.get_children():
		child.queue_free()

	for item in page_data.items:
		if item == null:
			continue

		var max_pos := (page_data.page_size - item.size).max(Vector2.ZERO)
		item.position = item.position.clamp(Vector2.ZERO, max_pos)

		var ctrl: Control
		match item.type:
			PageItemRes.ItemType.PIN:
				var tex_rect := TextureRect.new()
				tex_rect.texture = item.pin_texture
				tex_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
				ctrl = tex_rect
			PageItemRes.ItemType.LINE_EDIT:
				var le := LineEdit.new()
				le.text = item.text
				le.editable = not item.locked
				ctrl = le
			_:
				var lbl := Label.new()
				lbl.text = item.text
				ctrl = lbl

		ctrl.position = item.position
		ctrl.size = item.size
		ctrl.modulate = Color(1, 1, 1, 0.75) if item.locked else Color.WHITE
		_items_root.add_child(ctrl)
