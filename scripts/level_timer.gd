extends CanvasLayer
var time = Global.total_time
@onready var label: Label = $"../Label"
@onready var label1: Label = $"../Label"
@onready var label2: Label = $"../Label"


#func _physics_process(delta: float) -> void:
#	time += delta
#	Global.total_time = time
	

#func update_timer() -> void:
	#label.text = "%.2f" % time
	#label1.text = "%.2f" % time
	#label2.text = "%.2f" % time
