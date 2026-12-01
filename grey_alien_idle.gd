
extends Node3D

func _ready() -> void:
	var simulator = find_child(
		"PhysicalBoneSimulator3D",
		true,
		false
	) as PhysicalBoneSimulator3D

	if simulator:
		simulator.physical_bones_start_simulation()
	else:
		push_warning("Physical bone simulator not found")
