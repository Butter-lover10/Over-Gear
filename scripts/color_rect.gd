extends ColorRect
@onready var fades: ColorRect = $"."



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.fade.connect(fade)
	if Global.dramatic_fade == true:
		fade(2,2,-1)
		Global.dramatic_fade = false
	else:
		Global.fade.emit(1,0,-1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func fade(length, black_screen_time, direction): # positive direction is fadein
	if black_screen_time != 0:
		await get_tree().create_timer(black_screen_time).timeout
	if direction == 1:
		var tween = get_tree().create_tween()
		tween.tween_property(fades,"color",Color(), length)
	else:
		var tween = get_tree().create_tween()
		tween.tween_property(fades, "color", Color(0.0, 0.0, 0.0, 0.0), length)
	Global.fade_over.emit(direction)
