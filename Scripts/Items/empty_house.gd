class_name Empty_House extends Item

func _init() -> void:
	weight = 0
	value = 50
	security = 0.0
	print("Empty house instantiated")
	
func _ready() -> void:

	item_name = "Empty House"
	print("Empty house ready")
	set_information()
