extends Label

var endtime = Global.speedrun_time

func _ready() -> void:
	endtimer()
	deathcounter()

func endtimer():
	# Format time with two decimal places
	var formatted_time = str(endtime)
	var decimal_index = formatted_time.find(".")
	
	if decimal_index > 0:
		formatted_time = formatted_time.left(decimal_index + 3)  # Take only two decimal places
		
	%Label2.text = "Time: "+ formatted_time + "s"

func deathcounter():
	%Label3.text = "Deaths: "+ str(Global.death_count)
