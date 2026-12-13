extends Area2D

var timer := 0.0
var dash := Vector2.ZERO

@onready var player = get_node("../player")

func _ready():
	body_entered.connect(_on_body_entered)
	respawn()

func _physics_process(delta):
	if player.energy <= 0.0:
		return
	timer += delta
	$Sprite2D.position = Vector2.ZERO
	if timer < 1.5:
		dash = position.direction_to(player.position)
		if timer > 1.0:
			$Sprite2D.position.x = randf_range(-3, 3)
	elif timer < 2.2:
		position += dash * 450.0 * delta
	else:
		timer = 0.0

func _on_body_entered(body):
	if body == player:
		player.energy = max(player.energy - 0.2, 0.0)
		respawn()

func respawn():
	timer = 0.0
	var corners = [Vector2(40, 40), Vector2(1112, 40), Vector2(40, 608), Vector2(1112, 608)]
	position = corners.pick_random()
