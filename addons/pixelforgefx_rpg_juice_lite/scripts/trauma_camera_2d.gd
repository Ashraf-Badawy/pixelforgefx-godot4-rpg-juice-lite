class_name TraumaCamera2D
extends Camera2D

@export var decay_rate: float = 2.2
@export var max_offset: Vector2 = Vector2(12.0, 12.0)
@export var pixel_snap: bool = true

var trauma: float = 0.0

func add_trauma(amount: float = 0.45) -> void:
	trauma = clampf(trauma + amount, 0.0, 1.0)

func _process(delta: float) -> void:
	if trauma > 0.0:
		trauma = maxf(trauma - decay_rate * delta, 0.0)
		var shake := trauma * trauma
		var ox := randf_range(-1.0, 1.0) * max_offset.x * shake
		var oy := randf_range(-1.0, 1.0) * max_offset.y * shake
		offset = Vector2(roundf(ox), roundf(oy)) if pixel_snap else Vector2(ox, oy)
	else:
		offset = Vector2.ZERO
