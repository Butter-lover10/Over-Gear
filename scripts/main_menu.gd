extends Control
@onready var main_buttons: VBoxContainer = $"Main buttons"
@onready var settings: Panel = $settings
@onready var hidden_options: VBoxContainer = $"Hidden options"
@onready var best_time: Button = $"best time"
@onready var label: Label = $"best time/Label"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_buttons.visible = true
	settings.visible = false
	if Global.has_compleated == false:
		best_time.visible = false
	if Global.boss_defeated == 0:
		hidden_options.visible = false
	label.text = "%.2f" % Global.best_time
	



func _on_start_pressed() -> void:
	Global.total_time = 0
	print("Start pressed")
	get_tree().change_scene_to_file("res://scenes/level_#1.tscn")

func _on_options_pressed() -> void:
	print("options pressed")
	main_buttons.visible = false
	settings.visible = true



func _on_quit_pressed() -> void:
	print("quit pressed")
	get_tree().quit()


func _on_back_pressed() -> void:
	main_buttons.visible = true
	settings.visible = false


func _on_boss_survival_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/endless_boss_fight.tscn")
