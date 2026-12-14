extends  Control
@onready var buttons: VBoxContainer = $buttons
@onready var settings: Panel = $settings
@onready var pause_menu: Control = $"."
@onready var player: CharacterBody2D = $"../.."


func _ready() -> void:
	buttons.visible = false
	settings.visible = false
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and not event.is_echo():
		if get_tree().paused:
			get_tree().paused = false
			pause_menu.visible = false
		else:
			get_tree().paused = true
			pause_menu.visible = true
			buttons.visible = true
			settings.visible = false

		get_viewport().set_input_as_handled()

func _on_resume_pressed() -> void:
	get_tree().paused = false
	pause_menu.visible = false

func _on_options_pressed() -> void:
	buttons.visible = false
	settings.visible = true


func _on_restart_level_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()



func _on_quit_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_back_pressed() -> void:
	buttons.visible = true
	settings.visible = false
