extends ProgressBar

@export var speed = 20 # Percent per second
var current_progress = 0

signal rob_complete

func _process(delta):
	if current_progress < max_value:
		current_progress += speed * delta
		value = current_progress
	else:
		if current_progress == max_value:
			emit_signal("rob_complete")
