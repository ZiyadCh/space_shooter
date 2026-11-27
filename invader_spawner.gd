extends Node2D

class_name InvaderSpawner
@export var invader_scene: PackedScene

const rows = 4
const columns = 5
const horizontal_spacing = 200
const vertical_spacing = 52
const invader_height = 24
const start_y_position = -50
const invader_position_x_increment = 10
const invader_position_y_increment = 20

var movement_direction = 1
var enemies: Array = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for row in range(rows):
		for column in range(columns):
			var invader: Area2D = invader_scene.instantiate()
			invader.position = Vector2(column * horizontal_spacing, 
			start_y_position + row * vertical_spacing)
			add_child(invader)
			enemies.append(invader)
