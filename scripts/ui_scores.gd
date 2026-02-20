extends CanvasLayer

@onready var score: Label = %score
var coin_score = Global.collected_coin


func increase():
	coin_score += 1
	Global.collected_coin = coin_score
	score.text= "Score: " + str(coin_score)
