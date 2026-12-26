class_name JournalTypes
extends RefCounted

enum PageKind {
	CUSTOM,
	MAP,
	GLOSSARY,
	INDEX,
}

enum Source {
	GAME,
	PLAYER,
}

enum TextStyle {
	PLAIN,
	POST_IT,
	BOXED,
}




# Exemple de structure d'une page
var page_001: Dictionary = {
	"id": "page_001",                 # ID unique (String)
	"kind": PageKind.CUSTOM,
	"special_id": "",                 # ex: "map", "glossary", "index" si page spéciale
	"title": "Notes",
	"items": [                        # Array[Dictionary]
		{
			"id": "item_101",
			"type": "line_edit",        # "line_edit" | "label" | "pin"
			"source": Source.PLAYER,
			"style": TextStyle.POST_IT,
			"position": Vector2(120, 90),
			"size": Vector2(260, 48),
			"text": "Première piste...",
			"locked": false,
		},
		{
			"id": "item_102",
			"type": "pin",
			"source": Source.PLAYER,
			"position": Vector2(410, 220),
			"texture_path": "res://pins/pin_red.png",
			"locked": false,
		},
	],
}
