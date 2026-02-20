extends Area2D

@onready var ui_scores: CanvasLayer = %UI_scores
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _on_body_entered(body: Node2D) -> void:
	ui_scores.increase()
	Global.end_game()
	animation_player.play("pickup")
