extends CharacterBody2D


const SPEED = 125.0
const JUMP_VELOCITY = -300.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	#Go to Menu Screen
	if Input.is_action_just_pressed("menu"):
		Global.speedrun_time=0
		Global.collected_coin=0
		Global.death_count=0
		get_tree().change_scene_to_file("res://scenes/titlescreen.tscn")
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	#Get Direction: left:-1, none:0 , right:1
	var direction := Input.get_axis("move_left", "move_right")
	#Flips Sprite as per direction moving
	
	if direction<0:
		animated_sprite.flip_h= true
	elif direction>0:
		animated_sprite.flip_h=false
	
	#Choose Animation
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	#Does Movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
