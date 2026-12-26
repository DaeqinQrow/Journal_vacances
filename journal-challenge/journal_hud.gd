extends CanvasLayer 

@export var prev_page_button: BaseButton
@export var next_page_button: BaseButton
@export var page_label: Label # optionnel, pour le test
@export var flip_overlay: ColorRect
@export var total_pages: int = 22 # nombre de pages placeholder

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
		flip_overlay.hide()

func turn_to_page(target_page: int, dir: float) -> void:
	if JournalManager.current_state != JournalManager.GAMESTATE.JOURNAL:
		return
	JournalManager.current_state = JournalManager.GAMESTATE.ANIMATING

	# 1. Préparer front_tex (état actuel) et back_tex (état cible)
	# ... mise à jour des textures / viewports ...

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
		flip_overlay.hide()

	JournalManager.current_state = JournalManager.GAMESTATE.JOURNAL

func _on_prev_page_pressed() -> void:
	turn_to_page(current_page - 2, -1)

func _on_next_page_pressed() -> void:
	turn_to_page(current_page + 2, 1)

func go_to_page(index: int) -> void:
	var max_index := maxi(total_pages - 1, 0)
	current_page = clampi(index, 0, max_index)
	_refresh_page_ui()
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
	if JournalManager.current_state == JournalManager.GAMESTATE.PLAYING:
		if Input.is_action_just_pressed("Journal"):
			JournalManager.current_state = JournalManager.GAMESTATE.ANIMATING
			self.show()
			var tween = get_tree().create_tween()
			tween.tween_property(self, "offset", Vector2(0, 0), 0.5)
			await tween.finished
			JournalManager.current_state = JournalManager.GAMESTATE.JOURNAL
	if JournalManager.current_state == JournalManager.GAMESTATE.JOURNAL:
		if Input.is_action_just_pressed("Journal"):
			JournalManager.current_state = JournalManager.GAMESTATE.ANIMATING
			var tween = get_tree().create_tween()
			tween.tween_property(self, "offset", Vector2(0, 600), 0.5)
			await tween.finished
			self.hide()
			JournalManager.current_state = JournalManager.GAMESTATE.PLAYING


func _on_texture_button_5_pressed() -> void:
	if current_page > 12:
		turn_to_page(12, -1)
	if current_page < 12:
		turn_to_page(12, 1)
	if current_page == 0:
		return
