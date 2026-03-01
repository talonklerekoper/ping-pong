extends AnimatableBody2D
## The game's paddles.
## Movement behavior is defined by [member movement_script]. See [PaddleMovement].


## The player associated with this paddle.
@export var player: int = 0

## Defines the movement behavior.
var movement_script: PaddleMovement = null


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if movement_script != null:
		movement_script.move(delta)

## Sets [member movement_script] to [param movement_script_val].
func set_movement_script(movement_script_val: PaddleMovement) -> void:
	movement_script = movement_script_val
