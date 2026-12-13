extends Area2D

var speed := 90.0

@onready var player = get_node("../player")

func _ready():
	body_entered.connect(_on_body_entered)
	respawn()
	
	if player.energy <= 0.0:
		return

func _physics_process(delta):
	position = position.move_toward(player.position, speed * delta)
	speed += 2.0 * delta

func _on_body_entered(body):
	if body == player:
		player.energy = max(player.energy - 0.3, 0.0)
		respawn()

func respawn():
	var corners = [Vector2(40, 40), Vector2(1112, 40), Vector2(40, 608), Vector2(1112, 608)]
	position = corners.pick_random()
