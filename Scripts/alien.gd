
extends Node3D

@onready var ragdoll: PhysicalBoneSimulator3D = find_child(
	"PhysicalBoneSimulator3D", true, false
) as PhysicalBoneSimulator3D

func _ready() -> void:
	if ragdoll == null:
		push_error("Ragdoll simulator not found!")
		return

	ragdoll.active = true
	ragdoll.physical_bones_start_simulation()
