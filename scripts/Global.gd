extends Node

var speedrun_time = 0
var collected_coin = 0
var death_count = 0
func end_game():
	if collected_coin==55:
		get_tree().change_scene_to_file("res://scenes/end_screen.tscn")
