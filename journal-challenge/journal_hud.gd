extends CanvasLayer 

@export var prev_page_button: BaseButton
@export var next_page_button: BaseButton
@export var page_label: Label # optionnel, pour le test

@export var total_pages: int = 22 # nombre de pages placeholder
var current_page: int = 0

func _ready() -> void:
	if prev_page_button:
		prev_page_button.pressed.connect(_on_prev_page_pressed)
	if next_page_button:
		next_page_button.pressed.connect(_on_next_page_pressed)
	_refresh_page_ui()

func _on_prev_page_pressed() -> void:
	go_to_page(current_page - 2)

func _on_next_page_pressed() -> void:
	go_to_page(current_page + 2)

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


func _input(_event: InputEvent) -> void:
	if Input.is_action_pressed("Prev"):
		_on_prev_page_pressed()
	if Input.is_action_pressed("Next"):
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
	go_to_page(12)
