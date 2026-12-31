extends Control


@export var Pages : Array[PackedScene]
@export var LeftPageContainer : Control
@export var RightPageContainer : Control

var pageIndex : int = 1

func _ready() -> void:
	LeftPageContainer.add_child(Pages[pageIndex].instantiate())
	pageIndex += 1
	RightPageContainer.add_child(Pages[pageIndex].instantiate())
