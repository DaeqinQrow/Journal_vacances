class_name JournalTypes
extends RefCounted

enum GAMESTATE {PLAYING, JOURNAL, PAUSE, ANIMATING, ENDGAME }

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

enum PageState {
	NORMAL,
	BURNED,
	SEALED,
	OLD,
	DARK,
}


# Exemple de structure d'une page
