extends Control


@export var Pages : Array[PackedScene]
@export var LeftPageContainer : Control
@export var RightPageContainer : Control

var pageIndex : int = 1

func _ready() -> void:
	var left_page = Pages[pageIndex].instantiate()
	pageIndex += 1
	var right_page = Pages[pageIndex].instantiate()
	
	LeftPageContainer.add_child(left_page)
	RightPageContainer.add_child(right_page)
	LeftPageContainer.get_children()
