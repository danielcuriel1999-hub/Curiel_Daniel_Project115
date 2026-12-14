extends Area3D

@export var tictac: Node3D

func _on_body_entered(body):
	print("Trigger detected: ", body.name)

	if body is CharacterBody3D:
		if is_instance_valid(tictac):
			tictac.queue_free()
			print("TicTac removed!")
		else:
			print("TicTac is not assigned!")
