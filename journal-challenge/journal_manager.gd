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
			"type": "label", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.PLAYER,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(130, 90),
			"size": Vector2(260, 48),
			"text": "Texte page 1",
			"locked": false,
		},
		{
			"id": "item_102",
			"type": "pin",
			"source": JournalTypes.Source.PLAYER,
			"position": Vector2(150, 120),
			"texture_path": "res://assets/pins/pin_star.png",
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
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(130, 90),
			"size": Vector2(260, 48),
			"text": "Texte page 2",
			"locked": false,
		},
		{
			"id": "item_102",
			"type": "pin",
			"source": JournalTypes.Source.PLAYER,
			"position": Vector2(310, 220),
			"texture_path": "res://assets/pins/pin_green.png",
			"locked": false,
		},
	],
}

var page_test_3: Dictionary = {
	"id": 3,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": [
		{
			"id": "item_101",
			"type": "label", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.PLAYER,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(130, 90),
			"size": Vector2(260, 48),
			"text": "Texte page 3",
			"locked": false,
		},
		{
			"id": "item_102",
			"type": "pin",
			"source": JournalTypes.Source.PLAYER,
			"position": Vector2(210, 220),
			"texture_path": "res://assets/pins/pin_blue.png",
			"locked": false,
		},
	],
}

var page_test_4: Dictionary = {
	"id": 1,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": [
		{
			"id": "item_101",
			"type": "label", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.PLAYER,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(130, 90),
			"size": Vector2(260, 48),
			"text": "Texte page 4",
			"locked": false,
		},
		{
			"id": "item_102",
			"type": "pin",
			"source": JournalTypes.Source.PLAYER,
			"position": Vector2(110, 120),
			"texture_path": "res://assets/pins/pin_blue.png",
			"locked": false,
		},
	],
}

var pages: Array[Dictionary] = [
	page_test_1,
	page_test_2,
	page_test_3,
	page_test_4,
]
