extends Area3D

var player_nearby = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_nearby = true
		print("Press F to access terminal")

func _on_body_exited(body):
	if body.is_in_group("player"):
		player_nearby = false

func _input(event):
	if event is InputEventKey:
		if event.pressed and not event.echo:
			if event.keycode == KEY_F and player_nearby:
				print("Security terminal activated")
