extends Area2D

@export var speed = 400
var direction = Vector2.ZERO

@onready var collision_rect: CollisionShape2D = $CollisionShape2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var boundaries : float
var rect 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	boundaries = collision_rect.shape.get_rect().size.x
	rect = get_viewport().get_visible_rect()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var input = Input.get_axis("move_left","move_right")
	if input > 0:
		direction = Vector2.RIGHT
		sprite.play("right")
	elif input < 0 :
		direction = Vector2.LEFT
		sprite.play("left")
	else:
		direction = Vector2.ZERO
		sprite.play("up")

	var delta_movement = speed * delta * direction.x
	position.x += delta_movement
	position.x = clamp(position.x,rect.position.x,rect.end.x)
