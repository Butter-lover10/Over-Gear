extends CharacterBody2D
@onready var iframes: Timer = $Timers/Iframes
@onready var dash_timer: Timer = $Timers/Dash_Timer
@onready var dash_length: Timer = $Timers/Dash_Length
@onready var dash_effect: Timer = $Timers/Dash_Effect
@onready var player_animations: AnimatedSprite2D = $player_animations
@onready var hurt_box: Area2D = $"hurt box"
@onready var float_ray: RayCast2D = $float_ray
@onready var jump_ray: RayCast2D = $jump_ray
@onready var jump_time: Timer = $Timers/Jump_time
@onready var extra_animations: AnimatedSprite2D = $extra_animations
@onready var death_timer: Timer = $Timers/death_timer


#constants, they exist
var can_dash = true
var has_jumped = false
var dying = false
var saved_velocity = 0
const SPEED = 250.0
const JUMP_VELOCITY = -420.0
const DASH_SPEED = 1000
const DECCELERATION = 0.15
var is_dashing = false
var dash_count = 1
var is_hurting
var double_jump = false
var has_iframes = false
const coyote_time = 0.1
var coyote_timer = 0
const jump_buffer = 0.1
var buffer_timer = 0
var float_hight := 2.5
var float_force := 15.0
var damp := 40.0
var gravity := 9.8
var velolicty_reset = 50
var direction_thing = 0
var can_jump = false
var wall_jump_direction = 0.0
const WALL_SLIDE_SPEED = 130.0
const WALL_JUMP_PUSH_BACK = 1300.0
const WALL_JUMP_FREEZE = 0.22
var wall_jump_timer: float = 0.0
var is_in_roll_anim: bool = false

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	if direction == 1:
		direction_thing = 1
	if direction == -1:
		direction_thing = -1
		
	if is_dashing:
		can_jump = false
		
	if float_ray.is_colliding():
		var hit_y = float_ray.get_collision_point().y
		var current_hight = hit_y - global_position .y 
		var hight_error = current_hight - float_hight
		if not Input.is_action_pressed("jump"):
			velocity.y -= hight_error * float_force * delta

		velocity.y = move_toward(velocity.y, 0.0, damp * delta)
	else:
		velocity += get_gravity() * delta
		
	if jump_ray.is_colliding():
		wall_jump_direction = 0
		coyote_timer = coyote_time
		dash_count = 1

		if not can_jump:
			has_jumped = false
			can_jump = true
			double_jump = Global.player_heath <= 2
	else:
		coyote_timer = maxf(coyote_timer - delta, 0.0)
		can_jump = false
		

	if is_on_wall() and not float_ray.is_colliding() and velocity.y > 0  and Global.player_heath <= 0:
		velocity.y = min(velocity.y, WALL_SLIDE_SPEED)

	if Input.is_action_just_pressed("dash") and Global.player_heath <= 3:
		dash()

	if Input.is_action_just_pressed("jump"):
		if not has_jumped and can_jump:
			coyote_timer = 0
			has_jumped = true
			velocity.y = JUMP_VELOCITY
			
		elif double_jump:
			double_jump = false
			has_jumped = true
			velocity.y = JUMP_VELOCITY * 1.1
			
		elif is_on_wall() and Global.player_heath <= 1:
			if wall_jump_direction != direction:
				player_animations.play("spin")
				is_in_roll_anim = true
				has_jumped = true
				velocity.y = JUMP_VELOCITY * 1.25
				
				var wall_normal = get_wall_normal()
				velocity.x = wall_normal.x * WALL_JUMP_PUSH_BACK
				wall_jump_timer = WALL_JUMP_FREEZE
				wall_jump_direction = sign(direction)
				
		
	if wall_jump_timer > 0:
		wall_jump_timer -= delta
		if wall_jump_timer <= 0:
			is_in_roll_anim = false

	if not is_dashing:
		if direction and not is_in_roll_anim:
			if Global.player_heath <= 4:
				velocity.x = lerp(velocity.x, direction * SPEED * 1.25, .72)
			else:
				velocity.x = lerp(velocity.x, direction * SPEED, .58)
			#player_animations.flip_h = (direction > 0)
		else:
			velocity.x = lerp(velocity.x, float(0), 1.2)

	if Global.player_heath == 0 and not dying:
		dying = true
		player_animations.play("death")
		death_timer.start()

	move_and_slide()
	update_animations(direction)
	
func dash():
	if dash_count > 0 and can_dash:
		can_dash = false
		saved_velocity = velocity.x
		is_dashing = true
		has_iframes = true
		if jump_ray.is_colliding():
			dash_timer.wait_time = 0.75
		else:
			dash_timer.wait_time = 0.25
		player_animations.play("dash")
		dash_count -= 1
		dash_timer.start()
		dash_length.start()
		velocity.x = direction_thing * DASH_SPEED

func dash_end():
	has_iframes = false
	is_dashing = false
	velocity.x = saved_velocity
	velocity.y = 0.0

func update_animations(direction: float) -> void:
	if not dying:
		if is_dashing:
			player_animations.play("dash")
			extra_animations.play("blank")
			return
		if has_iframes:
			player_animations.play("hurt")
			return
		if direction_thing == -1:
			player_animations.flip_h = false
			extra_animations.flip_h = true
		else:
			player_animations.flip_h = true
			extra_animations.flip_h = false
		if not jump_ray.is_colliding():
			if is_on_wall() and velocity.y > 0 and Global.player_heath <= 0:
				player_animations.play("wall_slide") 
				extra_animations.play("blank")
			else:
				player_animations.play("spin")
				extra_animations.play("flame")
		elif direction != 0:
			player_animations.play("run")
			extra_animations.play("blank")
		else:
			player_animations.play("idle")
			extra_animations.play("blank")


func _on_level_5_potral_area_entered(area: Area2D) -> void:
	Global.has_compleated = true
	if Global.best_time > Global.total_time:
		Global.best_time = Global.total_time
	Global.player_heath = 5
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_area_2d_area_entered(area: Area2D) -> void:
	Global.player_heath = 5
	get_tree().change_scene_to_file("res://scenes/level_#5.tscn")


func _on_hurt_box_body_entered(body: Node2D) -> void:
	if not has_iframes:
		Global.player_heath -= 1
		has_iframes = true
		iframes.start()
	


func _on_iframes_timeout() -> void:
	has_iframes = false


func _on_death_timer_timeout() -> void:
	Global.player_heath = 5
	get_tree().change_scene_to_file("res://scenes/death.tscn")


func dash_cooldown_over() -> void:
	can_dash = true
