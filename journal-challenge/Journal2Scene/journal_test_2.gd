extends Control


@export var Pages : Array[PackedScene]
@export var LeftPageContainer : Control
@export var RightPageContainer : Control

var left_page : Control
var right_page : Control

var right_buffer : Control
var left_buffer : Control

var pageIndex : int = 0
var l_page_counter: int = 0
var r_page_counter: int = 0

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
		pageIndex = 0
	if pageIndex > Pages.size()-1:
		pageIndex = Pages.size()-1
	
	if pageIndex %2 == 0:
		l_page_counter += 1
		left_page = Pages[pageIndex].instantiate()
		LeftPageContainer.add_child(left_page)
			
	if pageIndex %2 != 0:
		r_page_counter += 1
		right_page = Pages[pageIndex].instantiate()
		RightPageContainer.add_child(right_page)
	
	if l_page_counter >= 2:
		var buffer_clear:= LeftPageContainer.get_child(0)
		buffer_clear.queue_free()
		l_page_counter = 1
		
	if r_page_counter >= 2:
		var buffer_clear:= RightPageContainer.get_child(0)
		buffer_clear.queue_free()
		r_page_counter = 1
