extends Control


@export var Pages : Array[PackedScene]
@export var l_container : Control
@export var r_container : Control

var l_shown_page : Control
var r_shown_page : Control

var l_buffer_page : Control
var r_buffer_page : Control

var page_index : int = 0
var l_page_counter: int = 0
var r_page_counter: int = 0

func _ready() -> void:
	# ---- Initialisation -----
	l_shown_page = Pages[page_index].instantiate()
	l_container.add_child(l_shown_page)
	
	page_index += 1
	r_shown_page = Pages[page_index].instantiate()
	r_container.add_child(r_shown_page)
	
	page_index += 1
	r_buffer_page = Pages[page_index].instantiate()
	
	# --------------------------

func _input(_event: InputEvent) -> void:
	var direction := Input.get_axis("Prev", "Next")
	tourner_page(direction)

func tourner_page(vers):
	if vers == 0:
		return
	
	page_index += vers
	
	if page_index < 1:
		page_index = 1
	if page_index > Pages.size()-2:
		page_index = Pages.size()-2
	
	if vers > 0:
		#var r_clear_container := r_container.get_child(0)
		#r_clear_container.queue_free()
		#var l_clear_container := l_container.get_child(0)
		#l_clear_container.queue_free()
		
		l_shown_page = r_buffer_page
		r_shown_page = Pages[page_index].instantiate()
		r_buffer_page = Pages[page_index+1].instantiate()
		
		l_container.add_child(l_shown_page)
		r_container.add_child(r_shown_page)
		
		print(page_index)
		print(l_shown_page.name + " et " + r_shown_page.name + " affichées")
		print(r_buffer_page.name)
		
	
	if vers < 0:
		
		
		print(l_shown_page.name + " et " + r_shown_page.name + " affichées")
		var clear_container := l_container.get_child(0)
		clear_container.queue_free()
	
	
	#if pageIndex %2 == 0:
		#l_page_counter += 1
		#left_page = Pages[pageIndex].instantiate()
		#LeftPageContainer.add_child(left_page)
			#
	#if pageIndex %2 != 0:
		#r_page_counter += 1
		#right_page = Pages[pageIndex].instantiate()
		#RightPageContainer.add_child(right_page)
	#
	#if l_page_counter >= 2:
		#var buffer_clear:= LeftPageContainer.get_child(0)
		#buffer_clear.queue_free()
		#l_page_counter = 1
		#
	#if r_page_counter >= 2:
		#var buffer_clear:= RightPageContainer.get_child(0)
		#buffer_clear.queue_free()
		#r_page_counter = 1
