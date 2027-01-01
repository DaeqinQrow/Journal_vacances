extends Control


@export var Pages : Array[PackedScene]
@export var LeftPageContainer : Control
@export var RightPageContainer : Control

var left_page : Control
var right_page : Control

var right_buffer : Control
var left_buffer : Control

var pageIndex : int = 0

func _ready() -> void:
	pass
	#for page in Pages:
		#if pageIndex %2 == 0:
			#left_page = Pages[pageIndex].instantiate()
			#LeftPageContainer.add_child(left_page)
		#if pageIndex %2 != 0:
			#right_page = Pages[pageIndex].instantiate()
			#RightPageContainer.add_child(right_page)
		#var timer := get_tree().create_timer(1)
		#await  timer.timeout
		#pageIndex += 1
	
	
	#var left_child = LeftPageContainer.get_child(0)
	#left_child.queue_free()

func _input(_event: InputEvent) -> void:
	var direction := Input.get_axis("Prev", "Next")
	tourner_page(direction)



func tourner_page(vers):
	if vers == 0:
		return
	
	pageIndex += vers
	
	if pageIndex < 0:
		pageIndex = Pages.size()
	if pageIndex > Pages.size():
		pageIndex = 0
	
	
	print(pageIndex)
	
