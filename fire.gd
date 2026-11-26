extends Area2D

class_name Laser

@export var speed = 600


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y -=delta * speed
