extends CanvasLayer 

@export var bookmarks_container: VBoxContainer
@export var tabs_container: HBoxContainer

@export var bookmark_count: int = 3
@export var tab_defs: Array[Dictionary] = [
	{ "id": "notebook", "label": "Carnet", "page": 0 },
	{ "id": "game_log", "label": "Journal", "page": 2 },
	{ "id": "map", "label": "Map", "page": 4 },
	{ "id": "glossary", "label": "Glossaire", "page": 6 },
	{ "id": "index", "label": "Index", "page": 8 },
]

const BOOKMARK_SCENE: PackedScene = preload("res://book_mark.tscn")
const TAB_SCENE: PackedScene = preload("res://tab.tscn")

var tabs: Array[TextureButton] = []
var bookmarks: Array[TextureButton] = []

func _ready() -> void:
	_setup_tabs()
	_setup_bookmarks()

func _setup_tabs() -> void:
	if tabs_container == null:
		push_warning("tabs_container non assigné.")
		return

	for i in range(tab_defs.size()):
		var def: Dictionary = tab_defs[i]
		var tab_btn := TAB_SCENE.instantiate() as TextureButton
		if tab_btn == null:
			push_error("tab.tscn doit avoir une racine TextureButton.")
			continue

		tab_btn.name = "Tab_%s" % def.get("id", str(i))
		if tab_btn.has_meta("label"): # optionnel si tu as un Label enfant
			pass
		var lbl := tab_btn.get_node_or_null("Label") as Label
		if lbl:
			lbl.text = str(def.get("label", ""))

		tabs_container.add_child(tab_btn)
		tabs.append(tab_btn)

		var tab_id: String = str(def.get("id", ""))
		var target_page: int = int(def.get("page", 0))
		tab_btn.pressed.connect(_on_tab_pressed.bind(tab_id, target_page))

func _setup_bookmarks() -> void:
	if bookmarks_container == null:
		push_warning("bookmarks_container non assigné.")
		return

	for i in range(bookmark_count):
		var bm_btn := BOOKMARK_SCENE.instantiate() as TextureButton
		if bm_btn == null:
			push_error("book_mark.tscn doit avoir une racine TextureButton.")
			continue

		var target_page: int = i * 2 # doubles pages paires : 0, 2, 4...
		bm_btn.name = "Bookmark_%d" % i
		bookmarks_container.add_child(bm_btn)
		bookmarks.append(bm_btn)

		bm_btn.pressed.connect(_on_bookmark_pressed.bind(i, target_page))

func _on_tab_pressed(tab_id: String, target_page: int) -> void:
	match tab_id:
		"notebook":
			print("TAB Carnet -> ouvrir page %d (carnet joueur)" % target_page)
		"game_log":
			print("TAB Journal -> ouvrir page %d (journal jeu)" % target_page)
		"map":
			print("TAB Map -> ouvrir double page carte (page %d)" % target_page)
		"glossary":
			print("TAB Glossaire -> ouvrir glossaire (page %d)" % target_page)
		"index":
			print("TAB Index -> ouvrir index (page %d)" % target_page)
		_:
			print("TAB inconnu : %s (page %d)" % [tab_id, target_page])

func _on_bookmark_pressed(bookmark_index: int, target_page: int) -> void:
	match bookmark_index:
		0:
			print("BOOKMARK 0 -> sauter à la page %d" % target_page)
		1:
			print("BOOKMARK 1 -> sauter à la page %d" % target_page)
		_:
			print("BOOKMARK %d -> sauter à la page %d" % [bookmark_index, target_page])
			
			
			


func _input(_event: InputEvent) -> void:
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
