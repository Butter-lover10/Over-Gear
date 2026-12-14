extends Node2D
@onready var heart_1: AnimatedSprite2D = $"Panel/hearts/Control/HBoxContainer/heart#1"
@onready var heart_2: AnimatedSprite2D = $"Panel/hearts/Control/HBoxContainer/heart#2"
@onready var heart_3: AnimatedSprite2D = $"Panel/hearts/Control/HBoxContainer/heart#3"
@onready var heart_4: AnimatedSprite2D = $"Panel/hearts/Control/HBoxContainer/heart#4"
@onready var heart_5: AnimatedSprite2D = $"Panel/hearts/Control/HBoxContainer/heart#5"

func _physics_process(delta: float) -> void:
	match Global.player_heath:
		4:
			heart_5.play("dead")
		3:
			heart_4.play("dead")
		2:
			heart_3.play("dead")
		1:
			heart_2.play("dead")
		0:
			heart_1.play("dead")
