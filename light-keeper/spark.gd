extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)
	move_somewhere()

func _on_body_entered(body):
	if body.has_method("add_light"):
		body.add_light()
		move_somewhere()

func move_somewhere():
	position = Vector2(randf_range(50, 1100), randf_range(50, 600))
