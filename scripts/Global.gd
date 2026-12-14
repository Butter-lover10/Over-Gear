extends Node
var total_time = 0.00
var player_heath = 5
var boss_defeated = 0
signal zoom_camera
signal fade # (amount, black screen time)
var dramatic_fade = false
signal fade_over
var best_time = 100000000000000000.0
var has_compleated = false
