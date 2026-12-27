extends Node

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
	"id": 4,                 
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
			"texture_path": "res://assets/pins/pin_cyan.png",
			"locked": false,
		},
	],
}

var page_test_5: Dictionary = {
	"id": 5,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": []
		
}

var page_test_6: Dictionary = {
	"id": 6,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": [
		{
			"id": "item_101",
			"type": "line_edit", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.PLAYER,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(130, 90),
			"size": Vector2(260, 48),
			"text": "Texte modifiable",
			"locked": false,
		},
	],
}

var page_test_7: Dictionary = {
	"id": 7,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": []
		
}

var page_test_8: Dictionary = {
	"id": 8,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": []
		
}

var page_test_9: Dictionary = {
	"id": 9,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": []
		
}

var page_test_10: Dictionary = {
	"id": 10,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": [
		
	]
		
}

var page_test_11: Dictionary = {
	"id": 11,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": []
		
}

var page_test_12: Dictionary = {
	"id": 12,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": [
		{
			"id": "item_101",
			"type": "line_edit", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.PLAYER,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(230, 490),
			"size": Vector2(260, 48),
			"text": "Texte modifiable",
			"locked": false,
		},
		{
			"id": "item_102",
			"type": "label", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.GAME,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(300, 90),
			"size": Vector2(260, 48),
			"text": "Mathéo = vieux",
			"locked": true,
		},
		{
			"id": "item_103",
			"type": "label", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.GAME,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(250, 300),
			"size": Vector2(260, 48),
			"text": "ménan je rigole t'es jeune",
			"locked": true,
		},
		{
			"id": "item_104",
			"type": "pin", # "line_edit" | "label" | "pin"
			"source": JournalTypes.Source.GAME,
			"style": JournalTypes.TextStyle.POST_IT,
			"position": Vector2(250, 300),
			"size": Vector2(260, 48),
			"text": "ménan je rigole t'es jeune",
			"locked": true,
		},
		{
			"type": "pin",
			"source": JournalTypes.Source.PLAYER,
			"position": Vector2(210, 120),
			"texture_path": "res://assets/pins/pin_star.png",
			"locked": false,
		},
	]
		
}

var page_test_13: Dictionary = {
	"id": 13,                 
	"kind": JournalTypes.PageKind.CUSTOM,
	"special_id": "", # "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": []
		
}
