extends ProgressBar


var mash_power = 5.0 # How much progress per mash
var decay_rate = 20.0 # How fast it goes down per second

func _ready():
	value = 0

func _input(event):
	# Use 'ui_accept' (enter/space) or a custom action
	if event.is_action_pressed("mash_button"):
		value += mash_power

func _process(delta):
	# Make the progress decay over time
	if value > 0:
		value -= decay_rate * delta
	
	# Check if complete
	if value >= max_value:
		print("Task Complete!")
