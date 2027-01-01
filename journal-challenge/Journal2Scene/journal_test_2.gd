extends Control


@export var Pages : Array[PackedScene]
@export var l_container : Control
@export var r_container : Control

var l_shown_page : Control
var r_shown_page : Control

#var l_buffer_page : Control
#var r_buffer_page : Control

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

	
	# --------------------------

func _input(_event: InputEvent) -> void:
	var direction := Input.get_axis("Prev", "Next")
	tourner_page(direction)

func tourner_page(vers):
	if vers == 0:
		return
	
	page_index += vers*2
	
	if page_index < 1:
		page_index = 1
	if page_index > Pages.size()-2:
		page_index = Pages.size()-2
	
	if vers > 0:
		l_shown_page = Pages[page_index-1].instantiate()
		r_shown_page = Pages[page_index].instantiate()
		
		l_container.add_child(l_shown_page)
		r_container.add_child(r_shown_page)
		
		print(page_index)
		print(l_shown_page.name + " et " + r_shown_page.name + " affichées")
		
	if vers < 0:
		l_shown_page = Pages[page_index-1].instantiate()
		r_shown_page = Pages[page_index].instantiate()
		
		l_container.add_child(l_shown_page)
		r_container.add_child(r_shown_page)
		
		print(page_index)
		print(l_shown_page.name + " et " + r_shown_page.name + " affichées")
	
