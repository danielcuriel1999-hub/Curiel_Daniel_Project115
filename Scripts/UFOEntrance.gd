
extends Area3D

@export_file("*.tscn") var ufo_interior_scene: String

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body is CharacterBody3D and body.is_in_group("player"):
		get_tree().call_deferred(
			"change_scene_to_file", ufo_interior_scene
		)
