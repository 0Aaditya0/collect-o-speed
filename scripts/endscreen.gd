extends Panel


func _on_play_pressed() -> void:
	Global.speedrun_time=0
	Global.collected_coin=0
	Global.death_count=0
	get_tree().change_scene_to_file("res://scenes/game.tscn")

func _on_menu_pressed() -> void:
	Global.speedrun_time=0
	Global.collected_coin=0
	Global.death_count=0
	get_tree().change_scene_to_file("res://scenes/titlescreen.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()
