extends Node2D

var money_collected := 0
var weight_accumulated := 0
var level := 0

const BLACK_COVER := preload("res://Scenes/UI/Cover.tscn")
const HOMES := preload("res://Scenes/Level/homes.tscn")
const TEXT_BOX := preload("res://Scenes/UI/text_box.tscn")


@onready var canvas_layer := $CanvasLayer
@onready var homes := $Homes
@onready var sound_player := $tick_tocks
@onready var steps_sound := $steps_sound

func _ready() -> void:
	homes.tutorial()


func _on_item_selected(weight: int, value: int, security: float, item_name: String) -> void:
	print("Got singal selected and these values: " + str(weight) + ", " + str(value) + ", "
		  + str(security) + ", " + item_name)
	var cover = BLACK_COVER.instantiate()
	canvas_layer.add_child(cover)
	fade_to_black()
	
	
func _start_rob():
	sound_player.play()
	steps_sound.play()
	var text_box = TEXT_BOX.instantiate()
	canvas_layer.add_child(text_box)
	
func fade_to_black() -> void:
	var mat = $CanvasLayer/Cover.material as ShaderMaterial
	
	var tween = create_tween()
	tween.connect("finished", _start_rob)
	tween.tween_method(
		func(v): mat.set_shader_parameter("_Progress", v),
		0.0,
		1.0,
		1.0
	)
	
	
func unfade() -> void:
	var mat = $CanvasLayer/Cover.material as ShaderMaterial
	
	var tween = create_tween()
	tween.tween_method(
		func(v): mat.set_shader_parameter("_Progress", v),
		1.0,
		0.0,
		1.0
	)


func delete_homes() -> void:
	homes.queue_free()
	
func level_cleared() -> void:
	return
	
