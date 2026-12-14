extends Camera2D
@onready var camera_2d: Camera2D = $"."



func sword_track():
	var tween = get_tree().create_tween()
	tween.tween_property(camera_2d, "offset", Vector2(0,-90), 0.75)

func zoom_change(amount,time):
	var tween = get_tree().create_tween()
	tween.tween_property(camera_2d, "zoom", amount, time)
