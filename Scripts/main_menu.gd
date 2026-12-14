extends Control

func _on_play_game_pressed():
	get_tree().change_scene_to_file("res://main.tscn")

func _on_quit_game_pressed():
	get_tree().quit()

func _on_controls_pressed():
	$ControlsPopup.popup_centered()
