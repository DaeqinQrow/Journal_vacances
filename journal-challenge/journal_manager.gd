extends  Node

var current_state: JournalTypes.GAMESTATE = JournalTypes.GAMESTATE.JOURNAL


var page_test_1: Dictionary = {
	"id": 1,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": [
		{
			"id": "item_101",
			"type": "line_edit", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.PLAYER,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(120, 90),
			"size": Vector2(260, 48),
			"text": "Première piste...",
			"locked": false,
		},
		{
			"id": "item_102",
			"type": "pin",
			"source": JournalTypes.Source.PLAYER,
			"position": Vector2(110, 220),
			"texture_path": "res://assets/bookmark.png",
			"locked": false,
		},
	],
}

var page_test_2: Dictionary = {
	"id": 2,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": [
		{
			"id": "item_101",
			"type": "label", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.PLAYER,
			"style": JournalTypes.TextStyle.PLAIN,
			"position": Vector2(300, 120),
			"size": Vector2(400, 48),
			"text": "Dernière trouvaille",
			"locked": false,
		},
	],
}



var pages: Array[Dictionary] = [
	page_test_1,
	page_test_2,
]
