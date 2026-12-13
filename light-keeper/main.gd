extends Node2D

var time := 0.0

@onready var player = $player
@onready var label = $HUD/Label

func _process(delta):
	if player.energy > 0.0:
		time += delta
		label.text = "Time: %d   Light: %d%%" % [time, ceili(player.energy * 100)]
	else:
		label.text = "Your light went out! You lasted %d seconds. Press R." % time
		if Input.is_physical_key_pressed(KEY_R):
			get_tree().reload_current_scene()
