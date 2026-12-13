extends CharacterBody2D

const SPEED := 280.0
const DRAIN_TIME := 15.5

var energy := 1.0

func _physics_process(delta):
	energy = max(energy - delta / DRAIN_TIME, 0.0)
	$PointLight2D.texture_scale = lerp(0.2, 1.0, energy)
	if energy <= 0.0:
		return

	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * SPEED
	move_and_slide()
func add_light():
	energy = min(energy + 0.25, 1.0)
