extends Node2D

const EMPTY_HOUSE := preload("res://Scenes/Items/empty_house.tscn")
const BASIC_HOUSE := preload("res://Scenes/Items/item.tscn")

var position_1 : Vector2
var position_2 : Vector2
var position_3 : Vector2

const SCALE_MULTIPLYER := 2.5

func summon_house(location: Vector2, house: Item):
	house.position = location
	house.scale *= SCALE_MULTIPLYER
	add_child(house)
	if get_parent():
		house.selected.connect(get_parent()._on_item_selected)


func tutorial() -> void:
	var house = EMPTY_HOUSE.instantiate()
	summon_house(position_2, house)

func _ready() -> void:
	position_1 = $house_marker_1.position
	position_2 = $house_marker_2.position
	position_3 = $house_marker_3.position
	
	
func normal_level() -> void:
	var positions = [position_1, position_2, position_3]
	for i in range(0,3):
		var house = BASIC_HOUSE.instantiate()
		summon_house(positions[i], house)
