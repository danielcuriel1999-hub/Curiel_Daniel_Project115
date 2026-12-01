
extends Area3D

@export var tic_tac_ufo: Node3D

var triggered := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if triggered:
		return

	if body.is_in_group("player"):
		triggered = true
		if tic_tac_ufo:
			tic_tac_ufo.hide()
