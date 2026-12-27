extends CanvasLayer 

@export var prev_page_button: BaseButton
@export var next_page_button: BaseButton
@export var page_label: Label # optionnel, pour le test
@export var flip_overlay: ColorRect
@export var total_pages: int = 15 # nombre de pages placeholder
@export var l_page_container: Control
@export var r_page_container: Control


var current_page: int = 0
var _flip_mat: ShaderMaterial

func _ready() -> void:
	if prev_page_button:
		prev_page_button.pressed.connect(_on_prev_page_pressed)
	if next_page_button:
		next_page_button.pressed.connect(_on_next_page_pressed)
	_refresh_page_ui()
	if flip_overlay and flip_overlay.material is ShaderMaterial:
		_flip_mat = flip_overlay.material as ShaderMaterial
		_flip_mat.set_shader_parameter("progress", 0.0)
	
	render_spread(current_page)


func turn_to_page(target_page: int, dir: float) -> void:
	if JournalManager.current_state != JournalTypes.GAMESTATE.JOURNAL:
		return

	if _flip_mat:
		_flip_mat.set_shader_parameter("direction", dir)
		_flip_mat.set_shader_parameter("progress", 0.0)
		flip_overlay.show()

		var tween := create_tween()
		tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
		tween.tween_method(
			func(p: float) -> void: _flip_mat.set_shader_parameter("progress", p),
			0.0,
			1.0,
			0.45
		)
		
		await tween.finished

	# 2. Valider l'index réel + masquer l'overlay
	go_to_page(target_page)
	if _flip_mat:
		_flip_mat.set_shader_parameter("progress", 0.0)


func _on_prev_page_pressed() -> void:
	turn_to_page(current_page - 2, -1)

func _on_next_page_pressed() -> void:
	turn_to_page(current_page + 2, 1)
	print(current_page)

func go_to_page(index: int) -> void:
	var max_index := maxi(total_pages - 1, 0)
	current_page = clampi(index, 0, max_index)
	_refresh_page_ui()
	render_spread(current_page)
	print("Pages affichées : %d et %d / %d" % [current_page, current_page + 1, max_index])

func _refresh_page_ui() -> void:
	var max_index := maxi(total_pages - 1, 0)
	if prev_page_button:
		prev_page_button.disabled = current_page <= 0
	if next_page_button:
		next_page_button.disabled = current_page >= max_index
	if page_label:
		page_label.text = "Pages affichées : %d et %d. Total pages: %d" % [current_page, current_page + 1, total_pages]


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Prev"):
		_on_prev_page_pressed()
	if event.is_action_pressed("Next"):
		_on_next_page_pressed()
	if JournalManager.current_state == JournalTypes.GAMESTATE.PLAYING:
		if Input.is_action_just_pressed("Journal"):
			JournalManager.current_state = JournalTypes.GAMESTATE.ANIMATING
			self.show()
			var tween = get_tree().create_tween()
			tween.tween_property(self, "offset", Vector2(0, 0), 0.5)
			await tween.finished
			JournalManager.current_state = JournalTypes.GAMESTATE.JOURNAL
	if JournalManager.current_state == JournalTypes.GAMESTATE.JOURNAL:
		if Input.is_action_just_pressed("Journal"):
			JournalManager.current_state = JournalTypes.GAMESTATE.ANIMATING
			var tween = get_tree().create_tween()
			tween.tween_property(self, "offset", Vector2(0, 600), 0.5)
			await tween.finished
			self.hide()
			JournalManager.current_state = JournalTypes.GAMESTATE.PLAYING


func _on_texture_button_5_pressed() -> void:
	if current_page > 12:
		turn_to_page(12, -1)
	if current_page < 12:
		turn_to_page(12, 1)
	if current_page == 12:
		return

func render_spread(left_index: int) -> void:
	_clear_container(l_page_container)
	_clear_container(r_page_container)

	if left_index >= 0 and left_index < JournalManager.pages.size():
		render_page_data(JournalManager.pages[left_index], l_page_container)

	var right_index := left_index + 1
	if right_index >= 0 and right_index < JournalManager.pages.size():
		render_page_data(JournalManager.pages[right_index], r_page_container)

func _clear_container(container: Control) -> void:
	if container == null:
		return
	for child in container.get_children():
		child.queue_free()

func render_page_data(page_data: Dictionary, page_side: Control) -> void:
	var items: Array = page_data.get("items", [])
	for item: Dictionary in items:
		var item_type: String = str(item.get("type", ""))
		match item_type:
			"line_edit":
				var le := LineEdit.new()
				le.position = item.get("position", Vector2.ZERO)
				le.size = item.get("size", Vector2(240, 40))
				le.text = str(item.get("text", ""))
				le.editable = not bool(item.get("locked", false))
				
				page_side.add_child(le)

			"label":
				var lbl := Label.new()
				lbl.position = item.get("position", Vector2.ZERO)
				lbl.size = item.get("size", Vector2(280, 60))
				lbl.text = str(item.get("text", ""))
				
				page_side.add_child(lbl)

			"pin":
				var pin := TextureRect.new()
				pin.position = item.get("position", Vector2.ZERO)
				pin.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
				var tex_path: String = str(item.get("texture_path", ""))
				
				if tex_path != "" and ResourceLoader.exists(tex_path):
					pin.texture = load(tex_path)
					
				page_side.add_child(pin)
