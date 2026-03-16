class_name Item extends Node2D

var weight : int
var value : int
var security : float
var item_name : String
signal selected(weight: int, value: int, security: float, item_name: String)

@onready var value_displayer := $stat_displayer/value_displayer
@onready var weight_displayer := $stat_displayer/weight_displayer
@onready var security_displayer := $stat_displayer/security_displayer
@onready var name_displayer := $name_panel/name_displayer

func _init() -> void:
	weight = 0
	value = 0
	security = 0.0
	item_name = "A House"
	print("House instatinated")

func _ready() -> void:
	set_information()

func set_information() -> void:
	weight_displayer.text = "Weight: " + str(weight)
	value_displayer.text = "Value: " + str(value)
	security_displayer.text = "Security: " + str(security * 10)
	name_displayer.text = item_name
	
func display_information() -> void:
	value_displayer.show()
	weight_displayer.show()
	security_displayer.show()
	name_displayer.show()
	
func hide_infromation() -> void:
	value_displayer.hide()
	weight_displayer.hide()
	security_displayer.hide()
	name_displayer.hide()
	
func _on_area_2d_mouse_entered() -> void:
	display_information()
	
func _on_area_2d_mouse_exited() -> void:
	hide_infromation()

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
			selected.emit(weight, value, security, item_name)
