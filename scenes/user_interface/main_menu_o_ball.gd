extends Node2D
## The visual ball display inside of the "O" in the main menu.

@onready var ball = $%Ball

var velocity = Vector2(65, 65)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var collision = ball.move_and_collide(velocity * delta)
	if collision:
		if abs(collision.get_normal().x) == 1:
			velocity.x *= -1
		if abs(collision.get_normal().y) == 1:
			velocity.y *= -1
